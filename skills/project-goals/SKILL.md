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
  experience. Pair it with a check for that loss. Say who decides the
  remaining cases and what evidence they need.

When a check is weakened or removed, ask which commitments it protected.
Let it go if it covered only deliberately retired behaviour or if equivalent
protection remains. In review, report any remaining risk and recommend a
remedy without editing the code. When implementing, restore coverage or
get the user's agreement before accepting a material gap.

## Example — a local gig guide

A reader planning tonight can find a show, see when and where it is, and
verify it at the source. Citywide coverage is outside this release. These
checks are proposals.

Each week, independently list eligible performances from the configured
sources. Exclude cancellations and count separate showings of the same act.
Match performances to public listings one to one, requiring the right time
and venue. Report both the share of eligible performances matched and the share
of public listings matched. Duplicates and ineligible listings lower the
second figure even at full coverage. Flag missing sources and unresolved
conflicts before claiming coverage.

| Part | When and what to check | Who decides |
| --- | --- | --- |
| Import | On each import, trace times and venues to source records. | An editor resolves conflicting sources. |
| Matching | When matching changes, replay two listings for one show and a second performance by the same artist. Verify the grouping and both public listings. | An editor decides ambiguous matches. |
| Review | On re-import, unchanged evidence leaves settled decisions intact. Track the weekly review rate alongside wrong merges. | The guide's owner decides how much manual review is acceptable. |
| Browsing | Before release, follow a show's official link from its card on a phone. | A reader judges how easily they can confirm the show. |

## Give the decision

When defining goals, prioritise outcomes and name the baseline needed for any
unsettled target. When assessing readiness, lead with the overall verdict.
Identify the limiting subsystem. Distinguish a failed requirement from one
that remains unverified. Point implementers and reviewers to the same evidence.

Keep agreed goals near the project brief and link to checks and measurements
where they live. If a measure rewards the wrong behaviour, propose a revision
separately from the verdict against the existing goal.
