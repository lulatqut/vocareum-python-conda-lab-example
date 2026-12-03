# Rainfall report

The sample CSV contains three days of fictional rainfall readings for two Brisbane weather stations. Run the report, then change it to show how many days it rained at each station.

## Run the report

In the lab terminal, open the folder that contains `rainfall.py`. Follow the setup option your teacher specifies.

### Image Python

If you have an active Conda or virtual environment, deactivate it first. Setup installs the package for your user account, not system-wide.

```bash
bash setup.sh
python3 rainfall.py
```

### Conda

```bash
bash setup.sh --conda-only
```

If setup tells you to source `$HOME/miniforge3/etc/profile.d/conda.sh`, run the command it prints. Otherwise, use the lab’s existing Conda setup.

```bash
conda env create -f environment.yml
conda activate rainfall-lab
python -m pip install -r requirements.txt
python rainfall.py
```

Create the environment only once. In a new terminal, initialise Conda if needed and activate `rainfall-lab` again.

## Check your output

```text
Station           Total rain (mm)
--------------  -----------------
Brisbane City                16.0
Mount Coot-tha                9.0
```

## Your turn

1. Open `rainfall.py` and use `rainfall_totals` as a model for a new function, `wet_days(csv_path)`. It takes a `pathlib.Path` and returns a dictionary mapping each station to its wet-day count. Count only readings above `0` mm, and include stations with zero wet days.
2. Call `wet_days` from `main()` and add a `Wet days` column to the table.
3. Run the report again. Both stations should show **2** wet days, and the totals should stay the same.
4. Check an edge case: add a new station with a single `0` mm reading to `rainfall.csv`. Its row should show `0.0` mm and **0** wet days.
