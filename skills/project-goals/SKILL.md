---
name: project-goals
description: Define or audit how to tell whether a project and its subsystems are succeeding. Use when setting outcomes, targets or acceptance criteria, reviewing progress, or judging a claim that something is ready.
---

# Project goals

With just a repository, draft a short account of success for the current release
and the parts it depends on. For a narrower request, trace that part back to the
project outcome it serves.

## Recover the intent

Start with the person using the system. Finish the sentence "This was worth
building if someone can now …", then name the behaviour they already rely on
that has to survive.

Read the brief, the current guidance and the user's corrections. The most useful
corrections are the ones where the tests passed and the user still had to step
in. Note which release and audience each promise covers, and what is out of
scope.

Label the source of each goal or number.

- **Agreed.** The user or the project brief set it. Name the source.
- **Proposed.** You are suggesting it. Say why.
- **Observed.** It is a measurement or a tuning value. It becomes a target only
  when someone agrees to it.

## Choose measures

Write the outcome and one end-to-end check that would convince a sceptical user.
Then follow the path through the system. Give a subsystem its own measure if it
can spoil the outcome alone, or if a poor result would change what happens next.

Combine scenarios and measurements where useful.

- **A scenario** shows that a behaviour works. Choose awkward cases and give a
  clear pass condition.
- **A measure over real use** shows how often it works. Define the population
  and include whatever was skipped.

Set a number when the user would notice the difference or act on it. Take it
from their expectation, the best existing alternative or a measured baseline,
and record the conditions with it. For a timing, say where the clock starts and
stops. "A full relink takes under two seconds on this laptop" is a target for
one script. The next script needs its own.

Then ask how the number could improve while the experience gets worse, and pair
it with a check for that. A faster picker that lands in the wrong window has
regressed. So has a quicker test suite that misses critical failures.

## Worked example — a local gig guide

Someone planning tonight can find a show, see when and where it is, and check it
at the source. Complete coverage of the city is out of scope. Every target below
would start as proposed.

| Part | Check | What it catches |
| --- | --- | --- |
| Whole guide | Fetch this week's events from each configured source. Match them to the published listings and explain every gap or difference. | Tests pass while real shows go missing or appear wrong. |
| Import | Trace each published time and venue to its source. | A guess that looks authoritative. |
| Matching | Import two conflicting listings for one show and one listing for a second performance. Expect two shows. | Duplicates, or a real second show hidden by merging. |
| Review | Measure the share of distinct events requiring manual review. Repeat the import unchanged and expect no repeated questions. | Manual work that automation should have handled. |
| Browsing | Find a show on a phone and follow its official link. | Correct data behind a misleading card or dead link. |

The headline measure is the share of distinct, in-scope source events published
with the correct time and venue. Read the review rate beside wrong merges,
because publishing everything would also empty the queue.

## Report

**When defining goals**, give the outcome, scope and checks in priority order, with
requirements separate from aspirations. Where a target is missing, propose one
or name the baseline to measure first.

**When assessing progress**, lead with a verdict on the whole project. Name the part
that limits it, any requirement that failed and anything still unmeasured. Judge
against the agreed goal, and put any suggested change to that goal separately.

**When maintaining goals**, keep the agreed criteria beside the project brief and
link to measurements where they live. When evidence shows that a goal rewards
the wrong thing, propose the amendment with that evidence.
