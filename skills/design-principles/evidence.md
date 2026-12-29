# Evidence for the principles

## Shift left

The user explicitly adopted this approach in December 2026 after discussing
[Lauren Tan's reply](https://x.com/poteto/status/2137671948754923576) to
[Muratcan Koylan](https://x.com/muratcan/status/2137663635300499768).
The order of interventions draws on [Tan's talk](https://www.youtube.com/watch?v=O_zcc6Xl12g&t=123s)
and [pstack's correction workflow](https://github.com/cursor/plugins/blob/main/pstack/skills/correct/SKILL.md).
It applies across the principles below. A cheap, recoverable one-off may
need only a local fix.

The preference for preventing repeat mistakes predates the name. The user
asked how to prevent duplicate media across imports (24–25 May), how to
prevent a shell fault recurring (20 September) and whether a broken shortcut
had counterparts elsewhere (9 October).

On 21 September the user asked whether improving a skill could stop an agent
requesting another review after receiving a clean one. On 23 September they
reported that an agent had ignored written instructions to stop looping.
That supports looking beyond prose. The order of remedies came later.

In November the user restricted experimental speech models to development.
Filtering the production catalogue and testing the built worker were
implementation choices.

## Earlier decisions

These paraphrased requests and corrections from April to November 2026 mostly
concern a local gig guide, personal shell and terminal tooling, and a voice app.

| Principle | Status | Basis | Counterexample or gap |
| --- | --- | --- | --- |
| Start with what is already here | Stated | Written into personal guidance and the gig guide's founding brief in April. Applied to a shell helper and the voice app in October. | Accepted a face-detection library in May after asking about lighter options. |
| Keep the effort in proportion | Stated | Simplicity was in the April guidance. Deferred an unobserved data conflict in April, closed or deferred unlikely failures in August, asked for pragmatic test coverage in September and rejected elaborate locking in October. | Still asked for thorough, adversarial review of plans and changes. |
| Get the person to their next action | Repeated | Asked for window reuse in May, preserved focus and a single branch picker in August, separate replay and repair commands in May, and familiar shortcuts carried into a new terminal tool in October. | The general wording is an agent's. |
| Record what is known, show what helps | Repeated | On 9 May, chose to retain secondary evidence omitted by a later review (Sheffield Live `18fff535`). Cut most provenance labels from event cards. | On 26 April, accepted clearing a known end time when an authoritative refresh omitted it (tested in `523e4727`). Both examples come from the gig guide. |
| Retire superseded designs | Repeated | Removed a superseded review system and its data in May, dropped a renamed option's aliases in July, discarded a redundant picker in August and left legacy cleanup out in September. | All were pre-release or personal tools. No case was found of live outside users, so the compatibility question is inferred. |
| Protect what cannot be recreated | Repeated | Required uncommitted work to survive a repository conversion in July. Separated final output from temporary files in October. | Declined a backup of a copied database in May and accepted losing a config file in July. |
| Give each rule one owner | Inferred | Proposed moving title clean-up from display code into import for every venue in May, and chose partial over full configuration in April. | The clearest diagnosis of the repeated-bug pattern reads like agent analysis the user passed on. The advice on loops and branches is an agent's conclusion. |
| Make progress and failure legible | Repeated | Asked for agent status in September, readable test progress and distinct waiting states in October, and section counts in November. | Mostly later and mostly interface polish. Saving completed parts was found in the code, with no matching request. |

## Limits

The initial search covered prompts without the agents' replies. Selected
decisions were checked against commits. May is over-represented, June and
July are sparse, and professional work is missing. Treat absence from this
table as unknown.

## Testing a revision

Start with mistakes agents make unaided. Use those to design the trial,
then test on fresh cases that did not shape the draft. Include decisions
where the skill should change nothing. Decide in advance what counts as a
sound answer and what would distinguish the user's preference.

Give fresh agents the same situation with and without the skill. Hold the
model and tools constant and hide the outcome. Try both implementation and
review. Compare decisions, evidence and avoidable interventions. Score
correctness separately from agreement with the user. Identical good answers
give little evidence of added value. Check whether the skill was actually
selected before drawing conclusions about its wording.
