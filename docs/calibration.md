# Expression threshold calibration

Use the same camera, resolution, and lighting used for the demo. Have each teammate sit centered at a comfortable distance and keep their head still while recording one label at a time.

Run these inside the demo container (`docker compose run --rm demo`). `--debug` prints the neutral baseline (`DEBUG neutral={...}`) and, about twice a second, the live `left_ear`, `right_ear`, `mar`, and `smile` values:

```sh
python3 /lib/security/howdy/challenge.py --device /dev/video0 --debug
```

To check one expression at a time (`left_wink`, `right_wink`, `mouth_open`, or `smile`):

```sh
python3 /lib/security/howdy/challenge.py --device /dev/video0 --debug --expression right_wink
```

The left/right labels refer to the person's anatomical eyes. A frame is used only when exactly one face is detected. Run it once per teammate and write the values into the shared measurement sheet; keep raw facial measurements out of the repository and share only the aggregate values needed for the class report.

## Current prototype thresholds

- Wink: target eye EAR `< min(0.20, that eye's neutral EAR × 0.72)`, other eye EAR `> max(0.16, its neutral EAR × 0.55)`, and the open-eye EAR must exceed the closed-eye EAR by `0.025` (lowered from `0.035` in PR #11).
- Mouth open: MAR `> 0.50`.
- Smile: mouth-width/face-width ratio `>= neutral ratio × 1.12`.
- The challenge currently requires 3 consecutive frames; the randomized run selects unique expressions.

These are starting values, not validated security thresholds. Test each expression 10 times per teammate and record passes, failures, and false passes while remaining neutral. Adjust thresholds only after comparing the measurements across all teammates; avoid choosing a value that passes one person but also accepts neutral expressions.

The results below are from standalone expression checks in the Docker demo using `--timeout 30 --hold 2`. They do not measure the integrated `sudo` flow. Neutral false-pass trials were run separately: holding a neutral expression never passed.

| Participant | Neutral | Left wink | Right wink | Mouth open | Smile | Neutral false passes |
| --- | --- | --- | --- | --- | --- | --- |
| P1 | Not measured | 10/10 | 9/10 | 10/10 | 10/10 | 0 passes |
| P2 | Not measured | 10/10 | 10/10 | 10/10 | 10/10 | 0 passes |
| P3 | Not measured | 9/10 | 10/10 | 10/10 | 10/10 | 0 passes |
| P4 | Not measured | 10/10 | 10/10 | 10/10 | 10/10 | 0 passes |

Expression challenge total: 158/160 successful attempts (98.75%). Every participant reached at least 9/10 for each expression. No neutral false passes were observed.
