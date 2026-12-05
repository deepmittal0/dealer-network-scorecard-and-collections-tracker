# Dealer Network Scorecard and Collections Tracker

![Python 3.12](https://img.shields.io/badge/Python-3.12-177e89?style=flat) ![SQL SQLite](https://img.shields.io/badge/SQL-SQLite-177e89?style=flat) [![Portfolio checks](https://github.com/deepmittal0/dealer-network-scorecard-and-collections-tracker/actions/workflows/portfolio.yml/badge.svg)](https://github.com/deepmittal0/dealer-network-scorecard-and-collections-tracker/actions/workflows/portfolio.yml)

Compares dealer collections with amounts due and highlights balances that still need follow-up.

## Business impact

Measured on the bundled synthetic fixture. These figures describe the example workload.

| Metric | Sample result |
|---|---:|
| Open balance | 3300 |
| Lowest score | 47.6 |
| Dealers over 60 days | 1 |

Start follow-up with West. Score weights are 70% collections and 30% age of the oldest invoice. DSO uses closing receivables and 30 days of credit sales.

## Architecture

```mermaid
flowchart TD
    A["Dealer observations · CSV"] --> B["Typed SQLite table"]
    B --> C["Dealer Management rules"]
    C --> D["Decision rows"]
    C --> E["Three aggregate KPIs"]
    D --> F["Report view"]
    E --> F
```

## Features

- Inspect [input definitions](docs/data-dictionary.md) and change the [synthetic data](data/observations.csv).
- Trace a decision through the [query](sql/report.sql) and [metric formulas](docs/interpretation.md).
- Export report rows as CSV for downstream analysis.


## Tech stack

Python 3.12 · SQLite 3.37+ (STRICT tables). The main report uses the Python standard library.

## Screenshots and demo

![Measured sample results for Dealer Network Scorecard and Collections Tracker](assets/report-view.png)

[Open the HTML dashboard source](docs/dashboard.html) · [Original illustrated walkthrough](https://github.com/deepmittal0/dealer-network-scorecard-and-collections-tracker/blob/project-improvements/example/walkthrough.mp4)


## Quick start

From the repository root, with Python 3.12 installed:

```sh
python report.py
python report.py --input data/observations.csv --csv
```

Open `docs/dashboard.html` in a browser for the bundled sample view. The live CLI recalculates every time it runs.

## Sample output

First decision row. [Full output](docs/sample-output.json).

```json
{
  "dealer": "West",
  "outstanding": 1700,
  "dso_days": 6.38,
  "oldest_bucket": "61+",
  "score": 47.6
}
```

## Folder tree

```text
.github/
.gitignore
.pre-commit-config.yaml
assets/
data/
docs/
example/
portfolio-metadata.json
report.py
requirements-dev.txt
sql/
tests/
```

## Tests

```sh
python -m pip install -r requirements-dev.txt
python -m pytest --cov=report --cov-fail-under=60
```

The coverage gate applies to the reporting module. The reference fixture, CSV export, JSON output, malformed header and empty input are tested.


## Roadmap

Validate the decision rule on a larger authorised sample, record failure cases, and measure the effect on the decision described above.

## Author and contact

Deep Mittal · Bengaluru · [GitHub](https://github.com/deepmittal0) · [LinkedIn](https://www.linkedin.com/in/deepmittal0/) · [Email](mailto:itsdeepmittal@gmail.com)
