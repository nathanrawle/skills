---
name: empirical-research
description: Investigate a proposed change, performance complaint or disputed engineering assumption by checking sources and running a targeted comparison. Use when the decision depends on what actually happens in this project.
---

# Empirical research

Identify the decision the research should change. Separate the observation
from the proposed explanation and fix. A picker that closes without switching
branches is an observation. A changed dependency is one possible explanation.

## Pick the cheapest check that could change your mind

Find the relevant project goal, design principle and constraint. Use
`project-goals` or `design-principles` if those need working out. Check for
an existing project skill, benchmark, fixture or release procedure that
already exercises this path. Reuse its definitions so the results compare.

Trace the actual entry point, version, configuration and data. Read prior
decisions before proposing to remove an odd-looking behaviour. For upstream
claims, check the matching documentation, source or change history. Use
reports from other users to find conditions to reproduce. Stop reading when
the remaining uncertainty is something you can test directly.

Name the current behaviour, the strongest competing explanation or alternative,
and the observation that would distinguish them. Decide what must stay true
for an apparent improvement to count. Challenge the proposed experiment if
it cannot answer the question.

## Run the comparison

Start with a small, reversible probe. Use a disposable repository, home,
database or isolated server when real state is at risk. Keep the parts of the
environment that could explain the report. Choose the method to fit the claim.

- **New capability.** Try a representative task with what exists today.
  Prototype only the uncertain step in the proposed approach. Compare the
  work saved with the extra setup, maintenance and new ways it can fail.
  If a built-in option already does the job, demonstrate it.
- **Behaviour.** Replay the user's sequence through the same interface. Vary
  one meaningful condition. If invoking the command works but the shortcut
  fails, follow the binding, arguments and target selection until the paths
  diverge. Assert the resulting window, files or public page. A successful
  exit alone can miss a no-op.
- **Speed.** Time the wait the person experiences first. Split it into stages
  to locate the cost. Compare on the same machine, input and build conditions.
  Separate first use from warm runs. Repeat noisy measurements and check that
  the same work finished with acceptable output. Faster first paint can hide
  a slower first usable selection.
- **Heuristics.** Keep the baseline and per-case results. Try meaningful
  values for each parameter before a small grid of likely interactions.
  Include examples where the rule should stay out of the way. Inspect the
  individual gains and regressions. Reserve fresh cases for any claim that
  the chosen settings generalise.
- **Interaction design.** Put alternatives in the same realistic context
  with awkward content and the relevant screen sizes. Try the task. Separate
  what you observed from a preference only the user can settle.

For example, maximising poster detections on 26 known flyers rewards a rule
that labels every image a poster. Compare ordinary photos too, then inspect
the actual card crops. A correct rectangle can still produce a worse card.

## Decide and stop

Recommend what to do and explain how it serves the original goal. Include
the strongest contrary result and the trade-off. Show enough to repeat the
decisive check, usually a command or interaction sequence, the conditions
and the before and after observations. Distinguish findings from inferred
causes. A simulated platform, a different browser version or a shortened
workload limits what you can claim.

Stop when another trial is unlikely to change the decision. If a decisive
check is unavailable, state precisely what is unresolved and the smallest
test that would settle it. Keep research probes disposable. Carry a useful
failing case into a focused regression test when implementing an authorised
change. Leave the working system unchanged for a research-only request.
