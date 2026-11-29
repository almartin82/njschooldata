"""Acquire and optionally publish complete NJDOE ACCESS, NJGPA and ESSA files.

Run list_static_sources.R first (installed package; temporary R caches). Then:
  python3 data-raw/hold_static_sources.py --urls /scratch/njschooldata-static-urls.csv \
      --scratch /scratch [--publish --tag sources-YYYY-MM-DD]
No workbook is rewritten. Publication verifies anonymous release recovery before
appending to the existing manifest and runtime requests. Existing entries stay intact.
"""
import argparse
import csv
import hashlib
import io
import json
from pathlib import Path
import subprocess
import time
from datetime import datetime, timezone
from urllib.request import Request, urlopen
from urllib.parse import unquote, urlsplit
from zipfile import ZipFile

ROOT = Path(__file__).resolve().parents[1]
REPO = "almartin82/njschooldata"
TAG = "sources-2026-11-28-wp1"
UA = ("Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 "
      "(KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36")


def acquire(url):
    for attempt in range(3):
        try:
            with urlopen(Request(url, headers={"User-Agent": UA}), timeout=90) as r:
                content = r.read()
                final = r.url
            if not content.startswith(b"PK"):
                raise ValueError(f"Response is not XLSX bytes: {url}")
            with ZipFile(io.BytesIO(content)) as z:
                if "xl/workbook.xml" not in z.namelist():
                    raise ValueError(f"ZIP is not an Excel workbook: {url}")
            return content, final
        except Exception:
            if attempt == 2:
                raise
            time.sleep(2 * (attempt + 1))


def gh(*args):
    return subprocess.check_output(["gh", *args], text=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--urls", required=True, type=Path)
    parser.add_argument("--scratch", required=True, type=Path)
    parser.add_argument("--publish", action="store_true")
    parser.add_argument("--tag", default=TAG)
    parser.add_argument("--register-existing", action="store_true",
                        help="Verify and register an already published release after an interrupted run")
    args = parser.parse_args()
    base = ROOT / "inst/extdata/source-contract/contracts/new_jersey_release_sources"
    held = json.loads((base / "artifact-manifest.json").read_text())
    held_by_url = {a["source_identity"]: a for a in held["artifacts"]}
    artifacts = []
    for row in csv.DictReader(args.urls.open()):
        family, year, subject = row["family"], row["end_year"], row["subject"]
        name = f"njschooldata-{family}-{year}" + (f"-{subject}" if subject else "") + ".xlsx"
        path = args.scratch / name
        content, final = acquire(row["url"])
        if len(content) > 25_000_000:
            raise ValueError(f"Storage stop: file exceeds 25 MB: {name}")
        path.write_bytes(content)
        previous = held_by_url.get(row["url"])
        if previous is not None:
            if (len(content) != previous["byte_length"] or
                    hashlib.sha256(content).hexdigest() != previous["sha256"]):
                raise ValueError(f"Publisher bytes differ from held source: {row['url']}")
            print(name, "already held, bytes identical", flush=True)
            continue
        artifacts.append({
            "artifact_id": name.removesuffix(".xlsx"), "byte_length": len(content),
            "lineage": {"kind": "source"},
            "publisher_identity": {"file_name": unquote(Path(urlsplit(row["url"]).path).name), "provider": "New Jersey Department of Education",
                "retrieved_at": datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%S.000000Z"),
                "source_type": "xlsx", "url": final},
            "runtime_dependencies": [],
            "selectors": {"end_year": year, "family": {"access": "assessment_access", "njgpa": "assessment_njgpa"}.get(family, family), "file_id": name.removesuffix(".xlsx")},
            "sha256": hashlib.sha256(content).hexdigest(), "source_identity": row["url"],
            "tier": "shipped", "_path": path,
        })
        print(name, len(content), flush=True)
    print("TOTAL", len(artifacts), sum(a["byte_length"] for a in artifacts), flush=True)
    if not args.publish or not artifacts:
        return
    # Upload while draft: publishing makes the release and its tag immutable.
    # GitHub also permanently reserves the tag of a deleted immutable release.
    if not args.register_existing:
        gh("release", "create", args.tag, "--repo", REPO, "--title", "NJDOE static sources " + args.tag,
           "--notes", "Unmodified NJDOE ACCESS, NJGPA and ESSA accountability workbooks.", "--draft")
        for a in artifacts:
            gh("release", "upload", args.tag, str(a["_path"]), "--repo", REPO)
        gh("release", "edit", args.tag, "--repo", REPO, "--draft=false")
    release = json.loads(gh("api", f"repos/{REPO}/releases/tags/{args.tag}"))
    assets = {a["name"]: a for a in release["assets"]}
    for a in artifacts:
        path = a.pop("_path")
        asset = assets[path.name]
        # Verify public delivery without a token, using curl for HTTPS redirects.
        recovered = subprocess.check_output(["curl", "--fail", "--location", "--retry", "3", asset["browser_download_url"]])
        if len(recovered) != a["byte_length"] or hashlib.sha256(recovered).hexdigest() != a["sha256"]:
            raise ValueError(f"Published asset differs: {path.name}")
        a["storage"] = {"asset_id": asset["id"], "asset_name": path.name,
            "backend": "release_asset", "download_url": asset["browser_download_url"],
            "release_id": release["id"], "repository": REPO, "tag": args.tag}
    manifest = json.loads((base / "artifact-manifest.json").read_text())
    contract = json.loads((base / "contract.json").read_text())
    old_urls = {a["source_identity"] for a in manifest["artifacts"]}
    if old_urls.intersection(a["source_identity"] for a in artifacts):
        raise ValueError("Source URL already held; refusing replacement")
    manifest["artifacts"].extend(artifacts)
    for a in artifacts:
        contract["runtime_requests"].append({"alternatives": [[a["artifact_id"]]],
            "function": "nj_release_source", "parser_version": "publisher-bytes-v1",
            "schema_version": "1", "selectors": {"family": a["selectors"]["family"],
            "file_id": a["artifact_id"]}, "workspace_bytes": 0})
    for name, data in (("artifact-manifest.json", manifest), ("contract.json", contract)):
        (base / name).write_text(json.dumps(data, indent=2, sort_keys=True) + "\n")


if __name__ == "__main__":
    main()
