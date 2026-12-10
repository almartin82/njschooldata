"""Publish unchanged assessment files to Pages and register verified bytes.

Input CSV: artifact_id, family, end_year, url, path (private source-store path).
Acquisition is separate; this script never requests a publisher URL.
"""
import csv
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys
from datetime import datetime, timezone
from urllib.parse import unquote, urlsplit

ROOT = Path(__file__).resolve().parents[1]
REPO = "almartin82/njschooldata"


def git(*args, data=None, env=None):
    return subprocess.check_output(["git", *args], input=data, env=env, cwd=ROOT).decode().strip()


def main():
    rows = list(csv.DictReader(open(sys.argv[1])))
    scratch = Path(sys.argv[2])
    scratch.mkdir(parents=True, exist_ok=True)
    git("fetch", "origin", "gh-pages")
    parent = git("rev-parse", "FETCH_HEAD")
    env = dict(os.environ, GIT_INDEX_FILE=str(scratch / "pages.index"))
    git("read-tree", parent, env=env)
    for r in rows:
        content = Path(r["path"]).read_bytes()
        r["sha256"] = hashlib.sha256(content).hexdigest()
        r["byte_length"] = len(content)
        # Safe storage name; publisher filename remains separately recorded.
        r["asset_name"] = r["artifact_id"] + Path(r["path"]).suffix
        blob = git("hash-object", "-w", "--stdin", data=content)
        git("update-index", "--add", "--cacheinfo", "100644", blob,
            f"historical-assets/{r['sha256']}/{r['asset_name']}", env=env)
    tree = git("write-tree", env=env)
    commit = git("commit-tree", tree, "-p", parent, data=b"Retain original NJDOE assessment publications\n")
    git("push", "origin", f"{commit}:refs/heads/gh-pages")
    # Verify committed bytes independently of publication propagation.
    for r in rows:
        body = subprocess.check_output(["git", "show", f"{commit}:historical-assets/{r['sha256']}/{r['asset_name']}"], cwd=ROOT)
        assert hashlib.sha256(body).hexdigest() == r["sha256"]
    base = ROOT / "inst/extdata/source-contract/contracts/new_jersey_release_sources"
    manifest = json.loads((base / "artifact-manifest.json").read_text())
    contract = json.loads((base / "contract.json").read_text())
    for r in rows:
        if any(a["source_identity"] == r["url"] for a in manifest["artifacts"]):
            raise ValueError("Already registered: " + r["url"])
        selectors = dict(end_year=r["end_year"], family=r["family"], file_id=r["artifact_id"])
        manifest["artifacts"].append(dict(
            artifact_id=r["artifact_id"], byte_length=r["byte_length"], sha256=r["sha256"],
            lineage=dict(kind="source"), runtime_dependencies=[], selectors=selectors,
            source_identity=r["url"], tier="shipped",
            publisher_identity=dict(file_name=unquote(Path(urlsplit(r["url"]).path).name),
                provider="New Jersey Department of Education", url=r["url"],
                retrieved_at=datetime.fromtimestamp(Path(r["path"]).stat().st_mtime, timezone.utc).strftime("%Y-%m-%dT%H:%M:%S.000000Z"),
                source_type=Path(r["path"]).suffix[1:]),
            storage=dict(backend="github_pages", repository=REPO, asset_name=r["asset_name"],
                published_commit=commit, download_url=f"https://almartin82.github.io/njschooldata/historical-assets/{r['sha256']}/{r['asset_name']}")))
        contract["runtime_requests"].append(dict(function="nj_release_source",
            selectors=dict(family=r["family"],file_id=r["artifact_id"]),
            alternatives=[[r["artifact_id"]]], workspace_bytes=0,
            parser_version="publisher-bytes-v1", schema_version="1"))
    for name, doc in [("artifact-manifest.json",manifest),("contract.json",contract)]:
        (base/name).write_text(json.dumps(doc,indent=2,sort_keys=True)+'\n')
    print(commit, len(rows), sum(r["byte_length"] for r in rows))


if __name__ == "__main__":
    main()
