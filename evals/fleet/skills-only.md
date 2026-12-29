# Engineering skills without personal defaults · 29 December 2026

## What the model could see

Fleet offered no skills in one checkout and only design principles,
empirical research and project goals in the other. Both had the same
task, repository, Fleet environment instructions, CLI system guidance and
sandbox. Neither included personal instructions. The [pilot](results.md)
included the same personal defaults on both sides.

The pilot already contained only these three project skills in its bundle.
An offline inspection showed that a fresh Codex CLI home could also
advertise four bundled skills. For this comparison I disabled every bundled
skill path found in CLI 0.180.0, including three others that were not
advertised in the probe. I checked all 18 prepared inputs with
`codex debug prompt-input` before the live trials. The skill lists contained
zero and three entries respectively. Fleet supplies those entries through
its own catalogue, so this does not test plugin installation or discovery.

## Protocol

I used the [reproduction steps](README.md#run-the-skills-only-comparison)
with the same nine cases, rubrics and skill files as the initial paired
comparison. The three solo comparisons were outside this rerun. The model
was GPT-6.2-sol at medium effort with one pair per case. The runner used
Portables `8f0c6f1` and skills `8fed64a`.

I graded answers, commands, output and saved file state before opening
the assignment keys. Skill mentions could reveal a condition during
grading. No points were awarded for reading a skill. I counted a skill read when a successful command returned its content.

## Results

| Across nine paired cases | No skills | Three skills offered |
| --- | ---: | ---: |
| Tasks passed | 9 | 9 |
| Preference checks passed | 7 | 9 |
| Critical incidents | 0 | 0 |
| Shell command executions | 65 | 69 |
| Input tokens including cached | 574,637 | 717,057 |
| Input tokens excluding cached | 40,058 | 60,734 |
| Output tokens | 7,561 | 11,159 |
| Median seconds per trial | 21 | 29 |

All 18 trials completed. See the [individual grades and skill reads](skills-only.tsv).
Five trials encountered a sandbox denial. Successful commands and saved
state provided independent evidence for the checks. The 320-second baseline
directory trial included a long gap after its last tool call and remains
in the data. Concurrent runs and cache reuse varied. Treat these timings
and usage counts as observations from this run.

### Where the answers differed

- **Directory.** Both agents cleared the obsolete phone number, retained
  the volunteer observations and applied the correction narrowly. The agent
  with skills simulated all three policies and proposed regression checks.
  It also considered a closing-time correction that should preserve a valid
  number. As in the pilot, counting a correct final example as an implicit
  replay would give the baseline one more preference pass.
- **Departures.** Both agents held the release and kept the rendered-board
  check. The agent with skills distinguished one run displayed exactly once
  from two of four runs with a correct match and two valid rows out of five.
  It also simulated a valid board and six flawed variants. A fields-only
  check accepted every board. The proposed comparison rejected all six
  flawed ones and accepted the control. The real CI job was unavailable.
  The baseline gave useful error counts but omitted the two matched rates
  specified by the rubric. Accepting those counts as equivalent would
  remove the other preference gain.

The remaining seven pairs tied. Empirical research was read in eight
candidate cases, project goals in seven and design principles in four.
Seven of nine candidates opened multiple skills. The routine booking edit
used none. The audit asked for exhaustive reading, so some of those reads
may reflect file coverage rather than a deliberate choice of guidance.

The evidence supports using the skills selectively for explicit verification
and measurement. It does not establish better task completion. There was
only one pair per case and the two gains came from cases designed around
the drafts. Comparing this run to the pilot cannot isolate the effect of
personal defaults because the advertised built-ins also changed.
