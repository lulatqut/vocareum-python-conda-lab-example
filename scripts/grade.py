"""Example Vocareum grader for rainfall.py's wet_days function."""

import importlib.util
import sys
from pathlib import Path
from tempfile import TemporaryDirectory

CRITERION = "Wet days"
# One point per case: (description, CSV rows, expected counts).
CASES = [
    (
        "Mixed rainfall at two stations",
        "2026-03-01,North,2.0\n2026-03-01,South,0.0\n"
        "2026-03-02,North,0.5\n2026-03-02,South,3.0\n",
        {"North": 2, "South": 1},
    ),
    ("A station with no rain", "2026-03-01,Dry Creek,0.0\n", {"Dry Creek": 0}),
]


def grade():
    submission = Path.cwd() / "rainfall.py"
    try:
        spec = importlib.util.spec_from_file_location("submission", submission)
        student = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(student)
    except (Exception, SystemExit) as exc:
        return 0, [f"Could not load rainfall.py: {type(exc).__name__}."]

    wet_days = getattr(student, "wet_days", None)
    if not callable(wet_days):
        return 0, ["Define wet_days(csv_path) in rainfall.py."]

    score = 0
    feedback = []
    with TemporaryDirectory() as tmp:
        for number, (label, rows, expected) in enumerate(CASES, start=1):
            csv_path = Path(tmp) / f"case-{number}.csv"
            csv_path.write_text("date,station,rain_mm\n" + rows, encoding="utf-8")
            try:
                passed = wet_days(csv_path) == expected
            except (Exception, SystemExit) as exc:
                feedback.append(f"{label}: raised {type(exc).__name__}.")
                continue
            if passed:
                score += 1
                feedback.append(f"{label}: passed.")
            else:
                feedback.append(f"{label}: check the per-station counts.")
    return score, feedback


def main():
    grade_file, report_file = map(Path, sys.argv[1:])
    score, feedback = grade()
    grade_file.write_text(f"{CRITERION},{score}\n", encoding="utf-8")
    report_file.write_text(
        "\n".join(["VOC_NO_REPORT_OUTPUT", *feedback]) + "\n", encoding="utf-8"
    )


if __name__ == "__main__":
    main()
