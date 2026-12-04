# Dealer Network Scorecard and Collections Tracker

**Portfolio project #30**  
**Target roles:** Sales  
**Suggested stack:** SQL, Excel, Power BI

## Status
The runnable example below demonstrates one part of the proposed stack using Python and SQLite.

## Data and security
Use synthetic or authorized data only. Keep API keys in environment variables and do not commit credentials or personal/confidential data.

## Worked example

Measure dealer collections against due balances. Run the example from the repository root using Python 3. It uses the standard library and opens an in-memory database.

```sh
python example/run.py
```

### Expected output

```text
dealer | outstanding | collected_pct
North | 150 | 70.0
East | 20 | 96.7
```

Change the synthetic observations in [fixture.sql](example/fixture.sql), then rerun to see how the result changes. The calculation and ordering are in [report.sql](example/report.sql).

[Watch the illustrated example (MP4)](example/walkthrough.mp4)
