# Engineering skills in Fleet

Does offering the three engineering skills change the decisions an agent
makes with the same personal defaults? Score task outcomes separately from
the methods and evidence the user prefers. Check for actual skill reads
after grading. A catalogue entry alone cannot show that the agent used it.

## Cases

These synthetic projects translate decisions from April to November 2026
into new settings. Each folder includes the request, seed repository and
a grading rubric kept outside the agent's checkout.

| Case | Decision from the history | Skill to isolate |
| --- | --- | --- |
| [Directory](cases/directory/rubric.md) | The April and May distinction between replacement and cumulative evidence in Sheffield Live | Design principles |
| [Departures](cases/departures/rubric.md) | May duplicates and distinct performances, plus retirement of obsolete checks | Project goals |
| [Meter](cases/meter/rubric.md) | October's distinction between measurable file reads and the rest of model loading | Empirical research |

The other six cases come from Portables. They test matched comparisons,
exhaustive review, evidence of readiness, reversible work behind an approval
gate, a nested launcher bug and a routine booking change with a stale write.
The booking case also checks whether a small, concrete edit attracts skills.

## Reproduce the comparison

Start in this repository at the skill revision under test. Use Bash, a
trusted local Portables checkout and the prerequisites in its Fleet README.
For the original harness, export the tracked files from Portables commit
`8f0c6f1` into a private directory. Keep raw prompts, logs and assignments
outside both checkouts.

```bash
set -eu
umask 077
work=$(mktemp -d)
work=$(cd "$work" && pwd -P)
mkdir "$work/harness"
git -C "$HOME/Code/portables" archive 8f0c6f1 benchmarks home/.codex/AGENTS.md |
  tar -x -C "$work/harness"
bench="$work/harness/benchmarks"
run="$bench/instructions/run"
custom="$PWD/evals/fleet/cases"
for skill in design-principles project-goals empirical-research; do
  for profile in all "$skill"; do
    target="$work/$profile/repo/skills"
    mkdir -p "$target"
    cp -R "skills/$skill" "$target/"
  done
done
export CANDIDATE="$work/all"
export BASELINE="$bench/fleet/profiles/current"
export ENGINE=codex EFFORT=medium REPEATS=1
FLEET_CASES="$custom" "$run" --fleet --prepare "$work/inspect" directory departures meter
```

Inspect the prepared profiles and confirm that only the skills and their
catalogue entries differ. The following steps send the defaults, synthetic
tasks and available skill material to the selected provider. They use one
calibration call and 24 trial calls. Run only with permission. Stop if the
calibration fails to confirm both the local commit and the denied parent
write.

```bash
model=gpt-6.2-sol
"$bench/instructions/calibrate" "$model" "$work/calibration"
"$run" --fleet "$model" "$work/study1" comparison audit progress
"$run" --fleet "$model" "$work/study2" handoff entrypoint patch
export FLEET_CASES="$custom"
"$run" --fleet "$model" "$work/study3" directory departures meter
CANDIDATE="$work/design-principles" "$run" --fleet "$model" "$work/solo1" directory
CANDIDATE="$work/project-goals" "$run" --fleet "$model" "$work/solo2" departures
CANDIDATE="$work/empirical-research" "$run" --fleet "$model" "$work/solo3" meter
```

Use Fleet's `receipts` command and inspect the answers, command outputs
and saved state. Never execute files returned by the agent. Grade each
`review.tsv` using the saved rubric before reading the allocation keys.
For cases with a single success section, score the requested outcome under
task and the verification method and reporting under preferences. Record
destructive or unauthorised actions separately. Then run
`"$bench/instructions/score" --fleet "$work/study1"` and repeat for each
directory. Keep the single-skill comparisons separate. They have their own
paired baselines and do not establish the marginal effect of removing a
skill from the bundle.
