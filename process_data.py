#!/usr/bin/env python3
"""Standardize ride CSV column names and write processed copies."""

import argparse
import csv
from pathlib import Path
import sys


ALIASES = {
    "Start station name": "start_station",
    "start station name": "start_station",
    "start_station_name": "start_station",
    "Start date": "start_time",
    "starttime": "start_time",
    "started_at": "start_time",
    "start station longitude": "start_longitude",
    "start_lng": "start_longitude",
    "start station latitude": "start_latitude",
    "start_lat": "start_latitude",
    "End station name": "end_station",
    "end station name": "end_station",
    "end_station_name": "end_station",
    "End date": "end_time",
    "stoptime": "end_time",
    "ended_at": "end_time",
    "end station longitude": "end_longitude",
    "end_lng": "end_longitude",
    "end station latitude": "end_latitude",
    "end_lat": "end_latitude",
    "Member type": "member_status",
    "usertype": "member_status",
    "member_casual": "member_status",
    "rideable_type": "bike_type",
    "Gender": "gender",
    "gender": "gender",
    "Zip code": "zip_code",
    "postal code": "zip_code",
    "birth year": "birth_year",
    "Bike number": "bike_id",
    "bikeid": "bike_id",
}
STANDARD_ATTRIBUTES = frozenset(ALIASES.values())


def collect_csv_files(inputs: list[Path], output_dir: Path) -> list[Path]:
    output_root = output_dir.resolve()
    files = set()

    for item in inputs:
        if not item.exists():
            raise FileNotFoundError(f"Input does not exist: {item}")
        if item.is_dir():
            candidates = item.rglob("*")
        elif item.is_file() and item.suffix.lower() == ".csv":
            candidates = (item,)
        else:
            raise ValueError(f"Input must be a CSV file or directory: {item}")

        for candidate in candidates:
            if not candidate.is_file() or candidate.suffix.lower() != ".csv":
                continue
            resolved = candidate.resolve()
            if output_root == resolved or output_root in resolved.parents:
                continue
            files.add(resolved)

    if not files:
        raise ValueError("No CSV files found in the provided inputs.")

    ordered_files = sorted(files)
    output_names: dict[str, Path] = {}
    for source in ordered_files:
        output_name = f"processed_{source.name}"
        if output_name in output_names:
            raise ValueError(
                f"Output filename collision for {source} and "
                f"{output_names[output_name]}: {output_name}"
            )
        output_names[output_name] = source

    return ordered_files


def normalize_value(attribute: str, value: str, source: Path, row_number: int) -> str:
    stripped = value.strip()
    if stripped.upper() in {"NULL", r"\N"}:
        return ""

    if attribute != "gender" or not stripped:
        return value

    gender_values = {
        "male": "male",
        "female": "female",
        "1": "male",
        "2": "female",
        "0": "",
    }
    try:
        return gender_values[stripped.lower()]
    except KeyError as error:
        raise ValueError(
            f"Unsupported gender value {value!r} in {source} at row {row_number}"
        ) from error


def process_csv(source: Path, output: Path) -> None:
    with source.open("r", encoding="utf-8-sig", newline="") as input_file:
        reader = csv.reader(input_file)
        try:
            original_headers = next(reader)
        except StopIteration as error:
            raise ValueError(f"CSV has no header row: {source}") from error

        columns = [
            (index, ALIASES.get(header.strip(), header.strip()))
            for index, header in enumerate(original_headers)
        ]
        columns = [
            (index, name) for index, name in columns if name in STANDARD_ATTRIBUTES
        ]
        if not columns:
            raise ValueError(f"CSV has no supported ride attributes: {source}")

        headers = [name for _, name in columns]
        if len(headers) != len(set(headers)):
            raise ValueError(f"Column names collide after standardization: {source}")

        with output.open("w", encoding="utf-8", newline="") as output_file:
            writer = csv.writer(output_file)
            writer.writerow(headers)
            for row_number, row in enumerate(reader, start=2):
                writer.writerow(
                    [
                        normalize_value(name, row[index], source, row_number)
                        for index, name in columns
                    ]
                )


def main() -> int:
    parser = argparse.ArgumentParser(
        description=(
            "Standardize ride CSV headers. Directories are searched recursively; "
            "all outputs go to ./data_processed without subfolders."
        )
    )
    parser.add_argument(
        "inputs",
        nargs="+",
        type=Path,
        help="one or more CSV files and/or directories containing CSV files",
    )
    args = parser.parse_args()

    output_dir = Path.cwd() / "data_processed"
    try:
        files = collect_csv_files(args.inputs, output_dir)
        output_dir.mkdir(parents=True, exist_ok=True)
        for source in files:
            output = output_dir / f"processed_{source.name}"
            process_csv(source, output)
            print(f"{source} -> {output}")
    except (OSError, UnicodeError, csv.Error, ValueError) as error:
        print(f"process_data.py: error: {error}", file=sys.stderr)
        return 1

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
