---
name: project-goals
description: Define success for a project and its subsystems, choose acceptance criteria, or assess a change, PR or release against an agreed outcome. Use when deciding what to measure, protect or leave to judgement.
---

# Project goals

Start with the person using the system. What should they be able to do now,
under what conditions, and what must keep working? For a narrow change,
trace it back to the outcome it serves. For a whole project, identify the
current release, audience and exclusions.

Read the brief and the user's corrections, especially where tests passed and
someone still had to intervene. Distinguish **agreed** requirements and
aspirations from **proposed** targets and **observed** results. Cite the
source of a commitment. A measurement alone cannot set the passing mark.

## Make success observable and repeatable

For each important outcome, answer three questions.

- **What would convince us?** Give an end-to-end check with a pass condition.
  A scenario demonstrates one case. To judge reliability, count all eligible
  cases, including failures and skips. For timings, define the start, finish
  and conditions. A full relink under two seconds on one laptop is a useful
  target for that script.
- **Where would a regression surface?** Trace the outcome through the system.
  Give a subsystem its own measure where a failure could independently spoil
  the outcome or change a decision. Find the earliest point that can prevent
  or expose the regression. Say what enforces it and when the check runs.
  Flag gaps where success depends on someone remembering a manual step.
  Keep a check of the final result where the parts can pass in isolation.
- **What still needs judgement?** Ask how a better number could hide a worse
  experience. Pair it with a check for that loss. Identify the cases a person
  must still assess and the evidence they need.

## Example — a local gig guide

A reader planning tonight can find a show, see when and where it is, and
verify it at the source. Citywide coverage is outside this release. These
checks are proposals.

Compare a week's public listings with an independent list of distinct shows
from the configured sources. Measure the share published with the correct time
and venue. Account for missing sources and unresolved conflicts before claiming
coverage. Using the importer's own output as the denominator hides missed shows.

| Part | Repeatable check | Remaining question |
| --- | --- | --- |
| Import | Trace every published time and venue to its source. | Which source settles a conflict? |
| Matching | Replay two listings for one show and a second performance by the same artist. Verify the grouping and both public listings. | Which near matches need an editor? |
| Review | Re-import unchanged evidence. Settled questions stay settled. Track the share of shows needing review alongside wrong merges. | When does new evidence warrant reopening a decision? |
| Browsing | Follow each official link from a published card. | Can a reader confirm the show easily on a phone? |

## Give the decision

When defining goals, prioritise outcomes and name the baseline needed for any
unsettled target. When assessing readiness, lead with the overall verdict.
Identify the limiting subsystem. Distinguish a failed requirement from one
that remains unverified. Point implementers and reviewers to the same evidence.

Keep agreed goals near the project brief and link to checks and measurements
where they live. If a measure rewards the wrong behaviour, propose a revision
separately from the verdict against the existing goal.
