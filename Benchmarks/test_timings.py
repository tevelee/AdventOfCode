"""Write per-test timings from a Swift Testing JSONL event stream to CSV."""

import argparse
import csv
import json
import sys
from dataclasses import dataclass
from pathlib import Path


@dataclass
class TestTiming:
    status: str = "not run"
    started: float | None = None
    ended: float | None = None


def read_timings(path: Path) -> dict[str, TestTiming]:
    tests: dict[str, TestTiming] = {}
    with path.open() as stream:
        for line in stream:
            try:
                record = json.loads(line)
            except json.JSONDecodeError:
                if not line.endswith("\n"):
                    break  # The test process stopped while writing its final event.
                raise
            payload = record["payload"]
            if record["kind"] == "test" and payload["kind"] == "function":
                tests[payload["id"]] = TestTiming()
            elif record["kind"] == "event" and payload.get("testID") in tests:
                test = tests[payload["testID"]]
                match payload["kind"]:
                    case "testStarted":
                        test.started = payload["instant"]["absolute"]
                        test.status = "incomplete"
                    case "testSkipped":
                        test.status = "skipped"
                    case "issueRecorded" if payload["issue"]["isFailure"] and not payload["issue"]["isKnown"]:
                        test.status = "failed"
                    case "testEnded":
                        test.ended = payload["instant"]["absolute"]
                        if test.status != "failed":
                            test.status = "passed"
    return tests


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("stream", type=Path)
    args = parser.parse_args()
    writer = csv.writer(sys.stdout, lineterminator="\n")
    writer.writerow(["test_id", "status", "elapsed_ms"])
    for name, test in sorted(read_timings(args.stream).items()):
        elapsed = ""
        if test.started is not None and test.ended is not None:
            elapsed = f"{(test.ended - test.started) * 1000:.3f}"
        writer.writerow([name, test.status, elapsed])
