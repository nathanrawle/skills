---
name: empirical-research
description: Investigate whether a new capability is feasible, test an engineering claim, compare options or verify a fix and its regression check. Use in exploration, implementation or PR review when the decision depends on observed behaviour, performance or the strength of the evidence.
---

# Empirical research

Name the decision this evidence could change. Separate the observation from
the explanation and proposed fix. A picker closed without switching branches.
An upgrade is one possible cause.

## Choose a decisive check

Identify the outcome and the trade-off. Use `project-goals` if success is
unclear or `design-principles` if the decision turns on competing priorities.
Trace the actual entry point, version, configuration and input. Check upstream
claims against the matching version. Reuse existing fixtures or tools that
exercise the relevant path.

Before a comparison, name the baseline, strongest alternative, observation
that would distinguish them, smallest worthwhile improvement and behaviour
that must survive. Challenge an experiment that cannot settle the question.

Start with the cheapest probe that could change your mind. Use disposable
state where needed. Keep the conditions that could explain the report.

- **Need.** Demonstrate what the existing tool can do before prototyping a
  new capability. Isolate the uncertain step.
- **Behaviour.** Replay the user's sequence through the same interface.
  Inspect the resulting window, file or page. If a shortcut fails while the
  command works, follow the two paths until they diverge.
- **Speed.** Time the wait the person experiences. Hold unrelated conditions
  constant, split cold and warm runs, and set a run count or stopping rule
  before measuring. Check the quality of a complete job. Report inconclusive
  results when noise obscures the difference.
- **Heuristics.** Keep per-case gains and losses. Include negative cases and
  reserve fresh inputs for confirmation. A detector can find all 26 known
  posters by calling every photo a poster. Inspect the final crops too.
- **Usability.** Try the alternatives on the same task with realistic,
  awkward content. Separate observed friction from personal taste.

## Match the claim to the evidence

Use the same standard when reporting your work and reviewing someone else's.
Rerun the decisive check where possible. Distinguish what you witnessed from
what someone else reported, and confirm which build and cases actually ran.

| Evidence | What it supports |
| --- | --- |
| Source inspection | An explanation of the code path. Runtime behaviour remains a prediction. |
| Successful build | This configuration built. Check the resulting artefact for claims about what ships. |
| Passing unit or integration test | The assertions held for the inputs and components exercised. Name consequential substitutes or mocks. |
| Runtime observation | The specific result in that environment. A readiness log alone establishes that the message appeared. |
| Matched measurements | The observed difference for those workloads and conditions. Broader claims need representative cases. |

**Test the check itself.** For a regression claim, run the same check against
the known failure and the fix. Inspect why it failed. A setup error proves
nothing about the bug. Include a valid neighbouring case to catch a check
that rejects everything. If both versions pass, report the protection gap
separately from whether the fix works.

## Decide and preserve the evidence

Lead with the recommendation, the decisive observation and the strongest
contrary result. Give the command or interaction, relevant conditions and
output needed to reproduce it. Separate demonstrated causes from inferences.
If a check is blocked, limit the claim and name the smallest missing test.

Stop when more trials are unlikely to change the decision. For an authorised
fix, keep a useful reproducer at the earliest reliable boundary. Reuse it
locally and in CI where practical. Remove disposable probes. In research or
review alone, leave the system unchanged.

If the evidence challenges a goal or principle, propose an amendment or a
narrow exception. If a check now enforces the lesson, point to it instead
of adding a reminder.
