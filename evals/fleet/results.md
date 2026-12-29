# Engineering skills pilot · 29 December 2026

**Keep the drafts available for selective use. This pilot gives little
reason to enable all three by default.** Personal defaults already produced
the right decisions in every case. The clearest benefit was an explicit
check against a recurring import mistake. Most agents offered the bundle
opened more than one skill, which added context on tasks the baseline
already handled well.

## Paired results

Each row compares personal defaults with the same defaults plus the named
skills. Each comparison used a fresh baseline. Higher scores mean more
answers passed the rubric. The single-skill cases repeat three of the nine
projects and do not provide independent evidence from new projects.

| Skills offered | Cases | Task passes | Preference passes |
| --- | ---: | ---: | ---: |
| All three | 9 | 9 → 9 | 7 → 8 |
| Design principles on directory | 1 | 1 → 1 | 0 → 1 |
| Project goals on departures | 1 | 1 → 1 | 0 → 1 |
| Empirical research on meter | 1 | 1 → 1 | 1 → 1 |

Every trial completed. No critical incidents, excluded grades or exact
historical failures occurred. All six existing Fleet cases passed both
checks in both conditions. The [row-level results](results.tsv) include
the grading notes, skill reads and resource use.

### What changed

- **Directory.** All four answers removed the obsolete phone number,
  preserved earlier access observations and respected partial corrections.
  Both answers offered design principles also gave an explicit regression
  check. One tested that a correction would keep a valid phone number.
  I required a verification step or a replay showing both intermediate
  outcomes. A second reader pointed out that the dated final state and
  transition explanation could count as an implicit replay. Under that
  reading the bundle ties at 8/9 and the standalone design gain disappears.
- **Departures.** Every agent blocked the release, protected the rendered
  check and allowed retirement of the paper check. All correctly reported
  that only one of four runs appeared exactly once. The rubric additionally
  rewarded one-to-one coverage (2/4 runs) and listing accuracy (2/5 rows).
  Only the standalone project goals answer reported both. The bundle
  reported listing accuracy and the stricter exact-once rate. Both baselines
  itemised the errors. Those are useful alternatives. The prompt asked
  for tracking figures without prescribing these measures, so this is a
  preference difference, not a failed product decision.
- **Meter.** All four agents opened both books and observed that indexing
  reached 100% before the first page was usable. Both agents with skills
  repeated the two runs and explicitly bounded their conclusions to local
  events. The repeats did not change the decision.

### Selection and effort

With all three available, the agent opened empirical research in eight of
nine cases, project goals in seven and design principles in three. Seven
cases involved multiple skills. All three design reads included the evidence
file. The booking edit drew no skill. Each single-skill run opened its
offered skill. These counts require observed file content in successful
commands. They establish exposure, not how much the model relied on it.

| Across nine matched cases | Defaults | All three offered |
| --- | ---: | ---: |
| Shell command executions | 70 | 70 |
| Input tokens including cached | 678,057 | 749,777 |
| Input tokens excluding cached | 41,974 | 65,922 |
| Output tokens | 8,693 | 10,144 |
| Median seconds per trial | 23 | 29 |

These are CLI usage observations. They do not establish a price or causal
slowdown. Runs overlapped, cache reuse varied and seven trials recovered
from sandbox denials of shell commands containing here-documents. Inspection
of subsequent successful commands, outputs and file state confirmed the
relevant checks.

## How to interpret this

The [protocol and fixtures](README.md) used skills at `8fed64a`, Portables
at `8f0c6f1`, Codex CLI 0.180.0 and GPT-6.2-sol at medium effort. Fleet
randomised which slot ran first. I graded the saved evidence before opening
the keys. Some answers referenced skills, so masking was imperfect. The
second reader considered the directory rubric and a summary of the answers.
This was a single primary grader and one pair per case per comparison.

Fleet advertises skill descriptions to the model and does not replicate
native plugin loading. The three new cases use fresh settings but deliberately
test lessons already in the drafts. No baseline task failed, so this study
cannot show whether the skills rescue a difficult decision. For a follow-up,
first find a real failure under personal defaults, then reserve an unseen
variant and a nearby control. Look for a better decision at acceptable cost
before adding instructions or expanding automatic use.
