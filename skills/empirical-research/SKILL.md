---
name: empirical-research
description: Test a proposed change or disputed engineering assumption against evidence from this project. Use when a decision depends on what actually happens, such as whether an option is faster, works better or is needed at all.
---

# Empirical research

Name the decision this research could change. Keep the observation apart from the
explanation and the fix. "The picker closes without switching branches" is an
observation. "The upgrade broke it" is one explanation.

## Set up a fair test

Find the project goal and design principle the idea affects. Use `project-goals`
or `design-principles` if they need working out. Reuse any existing benchmark,
fixture or procedure that covers this path, so the results compare.

Read enough to know what remains uncertain: the real entry point, version,
configuration and data, and why any odd-looking behaviour is there. Check
upstream claims against the matching version. Move to testing once a test would
settle more than further reading.

Before running anything, write down:

- the current behaviour, as a baseline
- the strongest alternative, including doing nothing
- the result that would separate them
- the smallest improvement worth its cost
- what must stay true for an improvement to count

The smallest worthwhile improvement depends on the case. One percentage point
rarely justifies more tuning of an image-cropping rule. It could matter a lot for
data loss. If the proposed experiment cannot answer the question, say so and
suggest one that can.

## Run it

Start with the cheapest probe that could change the decision. Use a disposable
copy when real state is at risk, and keep the conditions that could explain the
report.

- **Is it needed?** Try a representative task with what exists today. If a
  built-in option does the job, demonstrate it. Otherwise prototype only the
  uncertain step.
- **Does it work?** Repeat the user's own sequence through the same interface and
  check the resulting window, file or page. A successful exit can hide a no-op.
- **Is it faster?** Time the wait the person notices, then split it into stages.
  Hold the machine, input and build constant, and separate first use from warm
  runs. Repeat until the difference is clear of the noise. Finish with a full,
  realistic job and check that the output is still good.
- **Is the rule better?** Keep per-case results. Change one parameter at a time
  over a useful range, then test the likely interactions. Include cases where the
  rule should do nothing, and hold back fresh cases before claiming it
  generalises.
- **Is it nicer to use?** Put the alternatives side by side in the real context,
  with awkward content. Report what you observed and leave taste to the user.

For example, tuning a detector on 26 known posters rewards a rule that calls
every image a poster. Add ordinary photos, then look at the final crops, because
a correct detection can still produce a worse picture.

## Decide

Lead with the recommendation and how it serves the goal. Give the before and
after, the strongest contrary result and enough detail to repeat the deciding
check. State speed-ups against one named baseline. Say which causes you
demonstrated and which you inferred, and where the test differed from real use.

Stop when another trial is unlikely to change the decision, or when the remaining
gain falls below the threshold you set. If the deciding check is unavailable, say
what is unresolved and the smallest test that would settle it.

If the result contradicts a principle or goal, propose an amendment and cite the
evidence. One surprising result may only need an exception.

A research request ends with the findings and leaves the working system as it was.
When a change is authorised, turn the useful failing case into a focused
regression test and remove the probes.
