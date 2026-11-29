"""Hold unmodified NJDOE IDEA-618 archives and PARCC/NJSLA workbooks.

Generate --urls with list_assessment_sped_sources.R. Files captured during the
live-baseline run may be reused with --reuse; otherwise re-pull each source.
Run the fetchers on the captured bytes before publishing and compare held output
against those live baselines afterward.
Missing publications are reported individually, never inferred as empty data.
Use a fresh --tag for each batch: published releases are immutable.
"""
import argparse
import csv
import hashlib
import io
import json
from datetime import datetime, timezone
from pathlib import Path
import subprocess
import time
from urllib.request import Request, urlopen
from urllib.parse import unquote, urlsplit
from zipfile import ZipFile

ROOT = Path(__file__).resolve().parents[1]
REPO = "almartin82/njschooldata"
UA = ("Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 "
      "(KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36")


def validate(content, suffix):
    if not content.startswith(b"PK"):
        raise ValueError("Not a ZIP/Excel response")
    with ZipFile(io.BytesIO(content)) as archive:
        if archive.testzip() is not None:
            raise ValueError("Corrupt ZIP member")
        if suffix == ".xlsx" and "xl/workbook.xml" not in archive.namelist():
            raise ValueError("ZIP is not an Excel workbook")


def acquire(url, suffix):
    for attempt in range(3):
        try:
            with urlopen(Request(url, headers={"User-Agent": UA}), timeout=90) as response:
                content, final = response.read(), response.url
            validate(content, suffix)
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
    parser.add_argument("--family", required=True, choices=["sped", "assessment"])
    parser.add_argument("--reuse", action="store_true")
    parser.add_argument("--publish", action="store_true")
    parser.add_argument("--register-existing", action="store_true")
    parser.add_argument("--tag", required=True)
    args = parser.parse_args()
    base = ROOT / "inst/extdata/source-contract/contracts/new_jersey_release_sources"
    manifest = json.loads((base / "artifact-manifest.json").read_text())
    held = {a["source_identity"]: a for a in manifest["artifacts"]}
    artifacts = []
    for row in csv.DictReader(args.urls.open()):
        if row["family"] != args.family:
            continue
        path = args.scratch / row["file"]
        if args.reuse:
            if not path.exists():
                print("NOT HELD: no captured publisher file:", row["url"], flush=True)
                continue
            content, final = path.read_bytes(), row["url"]
        else:
            content, final = acquire(row["url"], path.suffix)
            path.write_bytes(content)
            time.sleep(0.25)
        validate(content, path.suffix)
        digest = hashlib.sha256(content).hexdigest()
        previous = held.get(row["url"])
        if previous:
            if len(content) != previous["byte_length"] or digest != previous["sha256"]:
                raise ValueError("Publisher bytes differ from held source: " + row["url"])
            print("ALREADY HELD", path.name, flush=True)
            continue
        if len(content) > 25_000_000:
            raise ValueError("Storage stop: file exceeds 25 MB: " + path.name)
        artifacts.append({
            "artifact_id": row["id"], "byte_length": len(content),
            "lineage": {"kind": "source"},
            "publisher_identity": {"file_name": unquote(Path(urlsplit(row["url"]).path).name),
                "provider": "New Jersey Department of Education",
                "retrieved_at": datetime.fromtimestamp(path.stat().st_mtime, timezone.utc).strftime("%Y-%m-%dT%H:%M:%S.000000Z"),
                "source_type": path.suffix[1:], "url": final},
            "runtime_dependencies": [],
            "selectors": {"end_year": row["end_year"], "family": args.family,
                          "file_id": row["id"]},
            "sha256": digest, "source_identity": row["url"], "tier": "shipped",
            "_path": path,
        })
        print(path.name, len(content), flush=True)
    print("TOTAL", len(artifacts), sum(a["byte_length"] for a in artifacts), flush=True)
    if not args.publish or not artifacts:
        return
    if not args.register_existing:
        existing = subprocess.run(["gh", "release", "view", args.tag, "--repo", REPO],
                                  capture_output=True)
        if existing.returncode:
            notes = ("Unmodified NJDOE IDEA-618 public-reporting archives."
                     if args.family == "sped" else
                     "Unmodified NJDOE PARCC/NJSLA publisher workbooks.")
            gh("release", "create", args.tag, "--repo", REPO, "--draft",
               "--title", "NJDOE source files " + args.tag, "--notes",
               notes)
        release = json.loads(gh("release", "view", args.tag, "--repo", REPO,
                                "--json", "assets"))
        uploaded = {a["name"] for a in release["assets"]}
        for a in artifacts:
            if a["_path"].name not in uploaded:
                gh("release", "upload", args.tag, str(a["_path"]), "--repo", REPO)
        gh("release", "edit", args.tag, "--repo", REPO, "--draft=false")
    release = json.loads(gh("api", f"repos/{REPO}/releases/tags/{args.tag}"))
    assets = {a["name"]: a for a in release["assets"]}
    for a in artifacts:
        path = a.pop("_path")
        asset = assets[path.name]
        recovered = subprocess.check_output(["curl", "--silent", "--show-error", "--fail",
            "--location", "--retry", "3", asset["browser_download_url"]])
        if len(recovered) != a["byte_length"] or hashlib.sha256(recovered).hexdigest() != a["sha256"]:
            raise ValueError("Published asset differs: " + path.name)
        a["storage"] = {"asset_id": asset["id"], "asset_name": path.name,
            "backend": "release_asset", "download_url": asset["browser_download_url"],
            "release_id": release["id"], "repository": REPO, "tag": args.tag}
    manifest["artifacts"].extend(artifacts)
    contract = json.loads((base / "contract.json").read_text())
    for a in artifacts:
        contract["runtime_requests"].append({"alternatives": [[a["artifact_id"]]],
            "function": "nj_release_source", "parser_version": "publisher-bytes-v1",
            "schema_version": "1", "selectors": a["selectors"].copy(), "workspace_bytes": 0})
        del contract["runtime_requests"][-1]["selectors"]["end_year"]
    for name, data in (("artifact-manifest.json", manifest), ("contract.json", contract)):
        (base / name).write_text(json.dumps(data, indent=2, sort_keys=True) + "\n")


if __name__ == "__main__":
    main()
