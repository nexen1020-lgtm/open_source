# Expression threshold calibration

Use the same camera, resolution, and lighting used for the demo. Have each teammate sit centered at a comfortable distance and keep their head still while recording one label at a time.

```sh
.venv/bin/python tools/debug_values.py --device /dev/video0 --seconds 5 --csv /tmp/howdy-expression-values.csv
```

The tool samples these labels in order: neutral, left wink, right wink, mouth open, and smile. The left/right labels refer to the person's anatomical eyes. Press Enter only after the person is ready to hold or repeat the requested expression for the sampling interval. It reports the sample count and median, 10th percentile, and 90th percentile for each metric. A frame is recorded only when exactly one face is detected.

Run the tool once per teammate. The CSV is optional and contains facial measurements, not images; keep it out of the repository and share only the aggregate values needed for the class report. For a shared WSL installation, use a different CSV path per teammate or write down the summary before the next person runs it.

## Current prototype thresholds

- Wink: target eye EAR `< min(0.20, that eye's neutral EAR × 0.72)`, other eye EAR `> max(0.16, its neutral EAR × 0.55)`, and the open-eye EAR must exceed the closed-eye EAR by `0.035`.
- Mouth open: MAR `> 0.50`.
- Smile: mouth-width/face-width ratio `>= neutral ratio × 1.12`.
- The challenge currently requires 3 consecutive frames; the randomized run selects unique expressions.

These are starting values, not validated security thresholds. Test each expression 10 times per teammate and record passes, failures, and false passes while remaining neutral. Adjust thresholds only after comparing the measurements across all teammates; avoid choosing a value that passes one person but also accepts neutral expressions.

The results below are from standalone expression checks in the Docker demo using `--timeout 30 --hold 2`. They do not measure the integrated `sudo` flow. Neutral false-pass trials have not been recorded yet.

| Participant | Neutral | Left wink | Right wink | Mouth open | Smile | Neutral false passes |
| --- | --- | --- | --- | --- | --- | --- |
| P1 (you) | Not measured | 10/10 | 9/10 | 10/10 | 10/10 | Not measured |
| P2 | Not measured | 10/10 | 10/10 | 10/10 | 10/10 | Not measured |
| P3 | Not measured | 9/10 | 10/10 | 10/10 | 10/10 | Not measured |
| P4 | Not measured | 10/10 | 10/10 | 10/10 | 10/10 | Not measured |

Expression challenge total: 158/160 successful attempts (98.75%). Every participant reached at least 9/10 for each expression. The neutral false-pass target is still unverified.
