# Evidence for the principles

This summarises the user's engineering requests and corrections from April to
November 2026. Most come from three projects: a local gig guide, personal shell
and terminal tooling, and a voice-cloning app. Everything here is paraphrased.

| Principle | Status | Basis | Counterexample or gap |
| --- | --- | --- | --- |
| Start with what is already here | Stated | Written into personal guidance and the gig guide's founding brief in April. Applied to a shell helper and the voice app in October. | Accepted a face-detection library in May after asking about lighter options. |
| Keep the effort in proportion | Stated | Simplicity was in the April guidance. Deferred an unobserved data conflict in April, closed or deferred unlikely failures in August, asked for pragmatic test coverage in September and rejected elaborate locking in October. | Still asked for thorough, adversarial review of plans and changes. |
| Get the person to their next action | Repeated | Asked for window reuse in May, preserved focus and a single branch picker in August, separate replay and repair commands in May, and familiar shortcuts carried into a new terminal tool in October. | The general wording is an agent's. |
| Record what is known, show what helps | Repeated | Chose empty end times in April. In May, said that missing evidence does not invalidate earlier facts, and cut most provenance labels from event cards. | Mostly from the gig guide. |
| Replace the old design, then remove it | Repeated | Removed a superseded review system and its data in May, dropped a renamed option's aliases in July, discarded a redundant picker in August and left legacy cleanup out in September. | All were pre-release or personal tools. No case was found of live outside users, so the compatibility question is inferred. |
| Protect what cannot be recreated | Repeated | Required uncommitted work to survive a repository conversion in July. Separated final output from temporary files in October. | Declined a backup of a copied database in May and accepted losing a config file in July. |
| Give each rule one owner | Inferred | Proposed moving title clean-up from display code into import for every venue in May, and chose partial over full configuration in April. | The clearest diagnosis of the repeated-bug pattern reads like agent analysis the user passed on. The advice on loops and branches is an agent's conclusion. |
| Make progress and failure legible | Repeated | Asked for agent status in September, readable test progress and distinct waiting states in October, and section counts in November. | Mostly later and mostly interface polish. Saving completed parts was found in the code, with no matching request. |

## Limits

The evidence was found by keyword search over prompts, without the agents'
replies. May is over-represented, June and July are sparse, and professional
work is missing. Treat absence from this table as unknown.

## Testing a revision

Pick several past decisions that did not shape these principles. Give a fresh
agent the situation as it stood, once with the skill and once without, and hide
the outcome. Compare both answers with what the user chose. Look for cases where
the skill changed the answer, including for the worse. A principle that never
changes an answer can go.
