---
name: design-principles
description: Resolve engineering trade-offs, prevent recurring mistakes or distil project principles from past decisions. In PR review, assess the change against the brief and goals before reading the author's rationale.
---

# Design principles

Name the choice and who bears its cost. Start with the request and the
project's commitments. Use the few preferences below that change the answer.

When a **stated** preference settles a reversible choice, cite it and proceed.
Use **repeated** choices as defaults for reversible decisions. Treat
**inferred** principles as your own reasoning.
Consult [the evidence and exceptions](evidence.md) when that distinction
matters or when revising a principle.

## Shift left when a mistake matters (Stated)

When a correction recurs or a single failure is costly, ask what made the
mistake easy. Find the earliest place that has enough information to prevent
the whole class at reasonable cost.

1. **Remove the opportunity for error.** Make the safe operation the obvious
   API, use types to rule out invalid states or constrain the boundary.
   Remove misleading examples that the next contributor would copy.
2. **Catch what remains.** If correct use depends on the context, check it
   where that context is available. A lint error should point to the remedy.
   Demonstrate that the check rejects the original mistake for the right
   reason and still accepts a legitimate case.
3. **Keep judgement in prose.** Explain the trade-off and when to make an
   exception. If an agent has already ignored a clear instruction, look for
   a design change or automatic check before rewriting it. Retire reminders
   made redundant by enforcement.

For example, if experimental models keep leaking into production, select
eligible models when building the catalogue. Check the shipped worker also
rejects excluded models. Whether a model is good enough to ship still needs
a decision.

If prevention goes beyond the brief, propose it separately. In a review,
recommend the change and explain how to prove it. Leave the code untouched
unless changes were requested.

## Weigh the trade-offs

- **Start with what is already here (Stated).** Try the standard library,
  platform, existing tools and common utilities in that order. A mature
  dependency can save us from maintaining a difficult subsystem. Explain
  where lighter options fall short and get agreement before adding a runtime
  dependency, service or framework.
- **Keep the effort in proportion (Stated).** Choose the simplest design that
  meets the requirement well. Weigh likelihood, harm and recovery. An unseen
  failure that's easy to recover from can usually wait. If fixes keep exposing
  special cases, offer the simpler option and name what it gives up.
- **Get the person to their next action (Repeated).** Preserve familiar
  shortcuts and focus. Opening a branch can reuse its existing window.
  Keep repair and hard-to-undo choices explicit.
- **Record what is known, show what helps (Repeated).** Check what the source
  replaces. A complete authoritative refresh can clear an omitted end time.
  A partial update leaves unrelated fields alone. Keep cumulative evidence
  when a later report simply omits it. Show uncertainty where it changes a
  decision.
- **Protect what cannot be recreated (Repeated).** Separate originals,
  manual decisions and unfinished edits from derived state. Verify that
  valuable work survives the change.
- **Retire superseded designs (Repeated).** Before designing a migration,
  establish who still needs the old data. If the user confirms it's disposable,
  prefer a clean rebuild and verify the result. Check live clients and saved
  settings, then move callers before removing obsolete paths. Get explicit
  authorisation before discarding existing work.
- **Give each rule one owner (Inferred).** Share decisions that must agree.
  Similar workflows with different rollback obligations can stay separate.
  Prefer code when configuration starts to need loops and branching.
- **Make progress and failure legible (Repeated).** Distinguish waiting from
  working. Show measured progress, what survived failure and how to retry.

## Make or review the decision

In review, form an initial judgement from the request, project goals and
change before reading the author's rationale. Then check it against their
reasoning and evidence. Decide separately whether each finding is valid
and whether it merits a fix.

Compare plausible alternatives, including doing nothing. Resolve conflicts
by considering who is affected, reversibility and project maturity. Check
disputed facts. Use `empirical-research` when a comparison could settle one.

Make reversible calls within the brief. Ask about consequential trade-offs
that remain open. Give your recommendation, the deciding principle, the cost
you accept and what would change your mind. Apply the same standard to a
favoured proposal and its strongest alternative.

When revising guidance, test a candidate principle against a past decision
and a counterexample. Distinguish user corrections from agent suggestions.
Propose changes to preferences with evidence. For enforceable rules, point
to the mechanism that now protects them.
