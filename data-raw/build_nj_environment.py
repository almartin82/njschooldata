"""Rebuild the public IND_5C projection from the retained NJDOE Tableau workbook.

Run with python3 -I data-raw/build_nj_environment.py. Requires tableauhyperapi.
No requests are made. The complete original archive remains the source parent.
LOCAL is the displayed source text. No *_UNSUP field is exported.
"""

import csv
from pathlib import Path
import argparse
import hashlib
import json
import subprocess
import sys
import tempfile
import zipfile

root = Path(__file__).resolve().parents[1] / "inst/extdata/program-sources"
columns = [
    "COUNTY_CODE", "COUNTY_NAME", "DISTRICT_CODE", "DISTRICT_NAME", "INDICATOR",
    "REPORT_YEAR", "SCHOOL_YEAR", "FFY", "NUMERATOR", "DENOMINATOR", "LOCAL", "NOTES",
]
def build(source, output_path):
    from tableauhyperapi import Connection, HyperProcess, Telemetry
    manifest = json.loads((root.parent / "source-contract/contracts/new_jersey_shipped_sources/artifact-manifest.json").read_text())
    a = next(a for a in manifest["artifacts"] if a["artifact_id"] == "environment-profiles")
    data = source.read_bytes()
    if len(data) != a["byte_length"] or hashlib.sha256(data).hexdigest() != a["sha256"]:
        raise ValueError("Tableau source integrity mismatch")
    with tempfile.TemporaryDirectory(prefix="njschooldata-environment-") as directory:
        with zipfile.ZipFile(source) as archive:
            members = [n for n in archive.namelist() if "SPPAPR" in n and n.endswith(".hyper")]
            if len(members) != 1:
                raise ValueError("Expected one SPPAPR Hyper source")
            path = Path(directory) / "profiles.hyper"
            path.write_bytes(archive.read(members[0]))
        with HyperProcess(Telemetry.DO_NOT_SEND_USAGE_DATA_TO_TABLEAU,
                          parameters={"log_dir": directory}) as process:
            with Connection(process.endpoint, str(path)) as connection:
                tables = [t for t in connection.catalog.get_table_names("Extract")
                          if "SPPAPR" in str(t)]
                if len(tables) != 1:
                    raise ValueError("Expected one SPPAPR profile table")
                fields = ",".join('"' + name + '"' for name in columns)
                query = (f"SELECT {fields} FROM {tables[0]} WHERE \"INDICATOR\"='IND_5C' "
                         'ORDER BY "SCHOOL_YEAR","DISTRICT_CODE","COUNTY_CODE","REPORT_YEAR"')
                rows = connection.execute_list_query(query)
        with output_path.open("w", newline="") as output:
            writer = csv.writer(output)
            writer.writerow(columns)
            writer.writerows(rows)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--source", type=Path, help="Verified input; normally supplied by the R lease wrapper")
    parser.add_argument("--output", type=Path, default=root / "environment-5c.csv")
    args = parser.parse_args()
    if args.source:
        build(args.source, args.output)
    else:
        # Keep the resolver lease until Hyper has finished reading the archive.
        arguments = [str(Path(__file__).resolve()), "--source", "SOURCE", "--output", str(args.output.resolve())]
        quoted = ["path" if arg == "SOURCE" else json.dumps(arg) for arg in arguments]
        code = ('njschooldata:::.nj_with_retained("environment-profiles", function(path) { '
                'status <- system2(' + json.dumps(sys.executable) + ', shQuote(c('
                + ','.join(quoted) + '))); if (status != 0L) stop("Environment builder failed") })')
        subprocess.run(["Rscript", "--vanilla", "-e", code], check=True)


if __name__ == "__main__":
    main()
