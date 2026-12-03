"""Bind retained original NJDOE files to their verified Pages publication.

Run: python3 data-raw/build_manifest.py GH_PAGES_COMMIT
The CSV inventory records hashes calculated from unchanged source bytes.
Existing v1 provenance and selectors stay intact; the v2 delivery contract
contains the same original files for the canonical resolver.
"""
import csv
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
REPO = "almartin82/njschooldata"
CID = "new_jersey_retained_sources"


def main():
    commit = sys.argv[1]
    if not re.fullmatch(r"[0-9a-f]{40}", commit):
        raise ValueError("Expected the verified gh-pages commit")
    with (ROOT / "data-raw/retained-sources.csv").open(newline="") as stream:
        rows = list(csv.DictReader(stream))
    base = ROOT / "inst/extdata/source-contract"
    old_path = base / "contracts/new_jersey_shipped_sources/artifact-manifest.json"
    old = json.loads(old_path.read_text())
    by_id = {a["artifact_id"]: a for a in old["artifacts"]}
    artifacts, requests = [], []
    for row in rows:
        a = by_id[row["artifact_id"]]
        assert a["lineage"]["kind"] == "source"
        assert (a["sha256"], a["byte_length"]) == (row["sha256"], int(row["byte_length"]))
        assert a["source_identity"]["url"] == row["source_url"]
        assert a["selectors"] == {"family": row["family"], "key": row["key"]}
        name = Path(row["path"]).name
        storage = dict(backend="github_pages", repository=REPO, asset_name=name,
                       published_commit=commit,
                       download_url=f"https://almartin82.github.io/njschooldata/historical-assets/{row['sha256']}/{name}")
        # The fleet v1 auditor still needs the original package path.
        a["storage"] = dict(storage, path=row["path"])
        selectors = dict(a["selectors"], file_id=row["artifact_id"])
        artifacts.append(dict(artifact_id=row["artifact_id"], byte_length=int(row["byte_length"]),
                              sha256=row["sha256"], source_identity=row["source_url"],
                              publisher_identity=a["source_identity"], tier="shipped",
                              selectors=selectors, storage=storage,
                              lineage=a["lineage"], runtime_dependencies=[]))
        requests.append(dict(function="nj_retained_source", selectors=dict(file_id=row["artifact_id"]),
                             alternatives=[[row["artifact_id"]]], workspace_bytes=0,
                             parser_version="nj-retained-source-v1", schema_version="source-file-v1"))
    def write(path, value):
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(json.dumps(value, indent=2) + "\n")
    write(old_path, old)
    write(ROOT / "data-raw/source-validation-spec/new_jersey_shipped_sources/artifact-manifest.json", old)
    contract = dict(schema_version="source-validation-contract/v2", contract_id=CID,
                    category="retained_historical_sources",
                    execution=json.loads((old_path.parent / "contract.json").read_text())["execution"],
                    selectors=[dict(name="file_id", required=True, multi_value=False),
                               dict(name="family", required=False, multi_value=False),
                               dict(name="key", required=False, multi_value=False)],
                    runtime_requests=requests)
    manifest = dict(schema_version="source-validation-artifact-manifest/v2", contract_id=CID,
                    package_repository=REPO, artifacts=artifacts)
    for prefix in (base / "contracts", ROOT / "data-raw/source-validation-spec"):
        write(prefix / CID / "contract.json", contract)
        write(prefix / CID / "artifact-manifest.json", manifest)
    registry_path = base / "registry.json"
    registry = json.loads(registry_path.read_text())
    registry["contracts"][CID] = dict(
        artifact_manifest=f"inst/extdata/source-contract/contracts/{CID}/artifact-manifest.json",
        contract=f"inst/extdata/source-contract/contracts/{CID}/contract.json")
    write(registry_path, registry)
    print(f"{len(artifacts)} original files bound to gh-pages {commit}")


if __name__ == "__main__":
    main()
