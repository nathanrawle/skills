---
name: project-goals
description: Define or audit how to tell whether a project and its subsystems are succeeding. Use to set outcomes and acceptance criteria, review progress, or decide whether the evidence supports a claim of readiness.
---

# Project goals

With just a repository, draft a short account of success for the current
release and the parts it depends on. For a narrower request, follow that
part back to the project outcome it serves.

Start with the person using the system. What should they be able to do,
under what conditions, and what should they no longer have to worry about?
Try to finish the sentence “This was worth building if someone can now …”
Then name the behaviour they already rely on that must survive the change.

## Recover the intent

Read the brief, current project guidance, relevant decisions and evidence
from actual use. Look for corrections, especially cases where the software
passed its tests and the user still had to intervene. Check which release,
environment and audience the promise covers. Keep explicit exclusions visible.

Distinguish agreed goals from your proposals. An existing threshold may
describe a tuning choice, a benchmark result or a release requirement. Trace
it to its source before using it to accept or reject work. When the project
is young, propose the smallest observable success for the current question.

## Connect the parts to the outcome

Write a short statement of success and the end-to-end check that would
convince a sceptical user. Follow the path through the system. Give a
subsystem its own measure where it can independently spoil the outcome or
where a poor result would change what we do next.

For each important claim, make clear how to check it again, what we know
today and what result would change the decision. Link to the source, test
or measurement. An observed task with a clear pass condition can be enough.
For rates, define the population and denominator, including skipped cases.
For timings, say where the clock starts and stops.

Ask how the number could improve while the experience gets worse. Pair the
gain with a check for that loss. Pick the distinction that matters here.

- For a frequently used tool, measure time to the first useful action and
  check where the user lands. Opening a picker quickly is little help if
  accepting an item leaves you in the wrong window.
- For a maintenance command, check fresh setup, a repeat run and recovery
  after partial failure. Verify what changed and what stayed untouched.
- For a long-running job, distinguish queueing, setup and productive work.
  Time a complete representative job, check output quality and try a
  cancellation followed by retry. Keep cold and warm results separate.

## Worked example — a local gig guide

Someone planning tonight can find a show, tell when and where it is and
verify it at the source. An editor can resolve conflicting listings at a
glance. Comprehensive coverage is outside this release.

Take two listings that disagree about the same show and one listing for
a second performance by the same artist. Follow all three through import,
review, publication and re-import.

| Part | Proposed check | Failure the check catches |
| --- | --- | --- |
| Import | Trace each time and venue back to the supplied listing. | A guessed value looks authoritative. |
| Matching | Expect two performances from the three listings. Check which records were grouped. | Deduplication hides a genuine second show. |
| Review | Resolve conflicting fields in one view and repeat the import unchanged. | The editor has to reconstruct or repeat a decision. |
| Browsing | Find both shows on a phone and follow each official link. | Correct database rows lead to misleading cards or dead ends. |

Track manual decisions saved alongside wrong merges and duplicate public
listings. An empty review queue by itself would reward publishing everything.

## Set the goal or assess it

When defining goals, give the outcome, scope and checks in priority order.
Separate requirements from aspirations. Where a target is missing, offer a
justified candidate or a baseline check. Never turn the latest result into
a passing threshold by default.

When assessing progress, lead with what the evidence supports for the project
as a whole. Show which subsystem limits it and which requirement, if any,
failed. Keep unmeasured outcomes distinct from failures.

If asked to maintain goals, put the agreed criteria near the existing project
brief. Link to changing measurements where they live. Keep a proposed change
to the goal separate from the assessment against the original one.
