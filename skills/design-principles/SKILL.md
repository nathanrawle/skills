---
name: design-principles
description: Decide an engineering trade-off, critique a proposed design against the project's intent, or distil durable principles from past decisions. Use when more than one approach can meet the requirement and the choice matters.
---

# Design principles

With a proposal, make a recommendation. With just a project, identify the
principles behind its recurring decisions and flag any that conflict.

Name the decision in terms of what someone will gain, lose or have to
maintain. Find the current requirement and the closest previous decision.
Check what has changed since then. A workaround in the code tells you what
happened. Look for a user correction, accepted proposal or test that explains
why it mattered.

## Principles for the decision

Apply the few that change the choice. Specific project commitments take
precedence over these defaults.

- **Organise around the user's next decision.** Give the common action a
  short, predictable path. Picking a branch can open the right worktree
  without asking which Git operation to perform. Keep exceptional actions
  like replay and repair explicit. Preserve familiar shortcuts and focus
  when the underlying machinery changes.
- **Represent what we actually know.** An unknown end time is a valid fact
  about a listing. A convenient default can become a lie on the public page.
  Distinguish identity from similarity, missing from conflicting information,
  and an authoritative update from a suggestion. Automate the unambiguous
  cases. Put the conflicting evidence together where a person can resolve it.
- **Protect the work that cannot be recreated.** Separate originals, manual
  decisions and unfinished edits from indexes, caches and derived output.
  Design recovery around the first group. Where the user has confirmed that
  all state is disposable, a tested rebuild can retire an entire migration
  path. Check what the rebuild actually restores before recommending it.
- **Give each rule one owner.** When the same bug keeps surfacing along
  different paths, trace where each reconstructs the answer. Share the
  decision that must agree. Keep genuinely different failure and recovery
  paths separate. Put stable facts about a new source in configuration.
  If the configuration needs loops and branching, ordinary code may be
  easier to read, test and change.
- **Use the capabilities you already have.** Let the package manager batch
  installs and the native parser decide what is valid. Check the versions
  and platforms the project supports. Weigh the lifetime cost of a wrapper,
  compatibility path or home-grown replacement against a mature dependency.
  Seek agreement before adding a runtime dependency.
- **Make progress and failure legible.** Show the last meaningful change
  and what remains. Preserve completed work through interruption. Let
  independent work continue where safe, report what failed and give the
  user a credible way to retry. A busy animation cannot establish progress.
- **Keep the solution proportionate to the risk.** If each review uncovers
  another special case, step back. Which failures matter at this scale?
  Offer the simpler design and name the behaviour it gives up. Protect
  critical behaviours with fast, focused tests that exercise the real
  interface and can fail for the right reason.

## Make the call

Compare credible alternatives, including leaving things alone, against the
same outcome and constraints. State which principle wins when they pull
in different directions, the cost you accept and what would reverse the
choice. If one disputed fact decides it, check that fact. Use
`empirical-research` for a comparison that needs an experiment.

Make reversible calls within the brief. When the remaining choice depends on
what the user values, explain the trade-off and recommend a course. A request
for critique ends with the judgement unless changes were also requested.

When asked to define or revise principles, keep only ones that rule out a
plausible alternative. Give each a reason, a past decision it explains and
a case where it should yield. Try it against a different decision before
calling it durable. Mark inferred preferences as proposals and keep local
exceptions local. When recording an agreed change, update the project's
existing source of guidance and retire any rule it replaces.
