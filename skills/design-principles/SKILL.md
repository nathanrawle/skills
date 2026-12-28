---
name: design-principles
description: Decide engineering trade-offs the way this user would. Use when choosing between workable designs, critiquing a proposal, or drawing out or revising a project's principles.
---

# Design principles

Make the call the user would make, and say which principle decided it.

The current request comes first, then the project's own commitments, then these
principles. Each one has a status:

- **Stated.** The user has put the rule into words. Decide with it.
- **Repeated.** The user has chosen this way several times, and an agent wrote
  the summary. Decide with it when the choice is easy to reverse.
- **Inferred.** The evidence is thinner. Offer it as your reasoning and leave
  the user's name off it.

[evidence.md](evidence.md) gives the basis and counterexamples. Read it when a
principle's standing affects the decision, or before revising one.

## Principles

### Start with what is already here (Stated)

Look in this order: the standard library, the platform, tools the project
already uses, common utilities, then a new dependency. Runtimes and services
count as dependencies. Say what the lighter options could not do, and agree a
new runtime dependency before adding it. A Bash helper stays in Bash.

*Yields when* the home-grown version means owning a hard problem. A small
face-detection library can earn its place in an image cropper once lighter
options have been checked. Look at its size, upkeep and reputation.

### Keep the effort in proportion (Stated)

Choose the simplest design that meets the requirement. Weigh how likely a
failure is, and how much it hurts, at this project's scale. A case nobody has
seen, with an easy recovery, can wait in the backlog. Test the critical
behaviour first and add edge cases as they prove real.

Whether a review finding is valid and whether it is worth fixing are separate
questions. When each fix uncovers another special case, stop patching. Offer a
simpler design and name what it gives up.

*Yields when* the failure would lose someone's work, expose a system or mislead
people without anyone noticing.

### Get the person to their next action (Repeated)

Keep the common path short and predictable. Choosing a branch opens its
worktree, or returns to the window that already has it, with focus where it was
left. Carry familiar shortcuts over when the tool underneath changes. Put
occasional work such as replay and repair behind explicit commands. Automate the
clear cases and bring people only the ambiguous ones.

*Yields when* the shortcut hides a choice that is hard to undo.

### Record what is known, show what helps (Repeated)

Store uncertainty honestly. An unknown end time stays empty. A detail missing
from today's import does not disprove what yesterday's import said.

Show uncertainty where it changes what the reader does. "Unconfirmed" earns a
place on an event card. The name of the feed it came from can sit on the detail
page, or nowhere.

*Yields when* the conflict is still hypothetical. Defer the machinery until a
real case turns up.

### Replace the old design, then remove it (Repeated)

When a better model takes over, finish the job: move the callers, then delete
the old code, tests, docs and aliases. A new layer over a design you have
rejected leaves two to maintain. Ask two questions before deleting:

- **Does anyone value the data?** If the user has said it is disposable, rebuild
  from source and check that the result works. Otherwise migrate it and verify
  the migration.
- **Does anything live depend on it?** (Inferred) Look for released interfaces,
  deployed clients, scheduled jobs, other machines and saved configuration. Give
  each real dependent a migration and a condition for ending support. If you
  looked and found none, remove the path.

Before a first release both answers are often no, which makes a clean
replacement cheaper than it looks.

### Protect what cannot be recreated (Repeated)

First work out whether the state matters. Originals, manual decisions and
uncommitted edits usually do. Caches, intermediate files and copies usually do
not, and can live somewhere temporary. Converting a repository's layout must
carry uncommitted changes across. A copy of a development database needs no
backup of its own.

### Give each rule one owner (Inferred)

When the same bug returns through different paths, find the decision each path
is reconstructing and share that. Code that only looks alike can stay separate.
Stable facts about a source fit in configuration. Once the configuration needs
loops and branches, ordinary code is easier to read and test.

### Make progress and failure legible (Repeated)

Show the current stage, what is finished and what remains. Distinguish working
from waiting, and say what the wait is for. Animation can show activity, but a
bar should fill only with measured work.

(Inferred) Save each completed part as it finishes, so an interruption costs
only the part in progress.

## Make the call

Describe the choice by what someone gains, loses or has to maintain. Find the
closest earlier decision and check what has changed since. Compare the credible
options, including doing nothing and deleting something.

These principles have no fixed ranking. When they conflict, decide from the
facts of the case: who is affected, what can be undone and how mature the
project is. If one disputed fact settles it, check that fact. Use
`empirical-research` when checking it takes an experiment.

Make reversible choices within the brief yourself. Ask when a choice is costly
to reverse and the request, the project and the stated principles leave it open.
Bring a recommendation with the question.

Give the recommendation, the principle that decided it, the cost you accept and
what would change your mind. Test the user's own preferred option as hard as the
others. A request for critique ends with the judgement.

## Draw out or revise principles

Work from what the user asked for, corrected or rejected. An agent's suggestion
or the code that resulted is weaker evidence, so label it as such.

Keep a principle if it rules out a plausible alternative. Give it a status, an
example and a case where it yields. When a decision contradicts one, propose an
amendment and cite the case. The user's confirmation is what makes a principle
Stated. Record agreed changes in the project's existing guidance and remove the
rule they replace.
