# Vocareum Python lab: Rainfall report

**Reference example only.** Adapt the lab and optional grading scripts for your course and test them in Vocareum before assigning them to students.

Students run a small Python program that reads a CSV and prints rainfall totals by weather station. They then add a column that counts wet days. The same exercise runs with the lab image’s Python or in Conda, using one `requirements.txt`.

## Use this lab

1. Download `vocareum-python-lab-starter.zip` from GitHub Releases, or use the files in [`startercode/`](startercode/). In the assignment part’s **Configure Workspace**, put the files directly in [Starter Code](https://help.vocareum.com/en/articles/9341349-navigating-the-vocareum-files-browser), not inside an extra folder.
2. In the [student instructions](startercode/README.md), keep only the setup option you want students to use. Use **Image Python** if the image supports `pip install --user`. Use **Conda** if you need a specific Python version or Conda packages. Neither option needs `sudo`.
3. In a fresh Student View, follow the instructions and compare the report with the expected output. Run `python3 -m pip check` for Image Python or `python -m pip check` in the activated Conda environment. For Image Python, check before setup too so you can spot newly introduced conflicts. Try the student task yourself before releasing the lab.

## Optional: add the example grader

The grader checks `wet_days(csv_path)` against two test CSVs, for one point each. It does not check the printed table. The unmodified starter earns 0 because students have not added the function yet.

1. In **Configure Workspace**, put [`grade.sh`](scripts/grade.sh) and [`grade.py`](scripts/grade.py) in `/voc/scripts/`, not in Starter Code. Make `grade.sh` executable (`chmod +x /voc/scripts/grade.sh`). Get these files from the repository; the Starter Code ZIP intentionally leaves them out.
2. Add a rubric criterion named **Wet days** with a maximum of **2** points. Match the name exactly. To change the tests or scoring, edit `CASES` in `grade.py` and update the rubric maximum to match the number of cases.
3. In Student View, submit both the unmodified starter and a completed solution. Check for **0/2** and **2/2** respectively, and read the feedback. If using Canvas, verify grade passback separately with an authorised enrolled test student. See [Teacher – Manage course](https://qut.atlassian.net/wiki/spaces/ITS/pages/2937749642).

This grader uses Bash and Python’s standard library. If your version needs other packages, install them in the grading environment; student installs do not carry over. The example imports student code directly, so it is not a security sandbox. See [Vocareum’s custom grading guide](https://help.vocareum.com/en/articles/14120536-using-custom-grading-scripts-in-vocareum-labs) for setup details.

## Adapt it for your class

| To change… | Edit… |
| --- | --- |
| The data | [`rainfall.csv`](startercode/rainfall.csv). Keep one row per station per day, with numeric `rain_mm` values. If you change column names, update the script too. |
| The exercise | [`rainfall.py`](startercode/rainfall.py) and the [student instructions](startercode/README.md). Update the expected output after changing the data or code. |
| Python packages | [`requirements.txt`](startercode/requirements.txt). Keep `tabulate` while the script imports it. Pin versions you have tested and use approved package sources. |
| Conda Python version or Conda-only packages | [`environment.yml`](startercode/environment.yml). Keep `pip` in `environment.yml` and list the packages it should install in `requirements.txt`. If you rename the environment, update the activation command in the student instructions. |

For an Image Python-only lab, you can leave out `environment.yml`. Keep solutions and credentials out of `startercode/`; students receive those files.

## Maintain the download

Publish a tagged GitHub release after testing in Student View. The existing workflow attaches a ZIP with the contents of `startercode/` at its root. If Conda is not installed, `setup.sh --conda-only` can install Miniforge in the learner’s home directory. That fallback needs Linux x86_64 or aarch64, `curl`, `sha256sum`, and access to GitHub release assets. It verifies the installer against the checksum published with the release and does not change shell startup files.
