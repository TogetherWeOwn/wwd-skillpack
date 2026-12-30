---
name: wwd
description: Choose and order the WW*D advisors when asked for WW*D advice, when the right advisor is unclear, or when a decision spans scope, software delivery, and data trust.
---

# Choose the advisor by the decision

If the user names one advisor, start there. Otherwise ask what decision would change the next action. Use only the relevant steps below. Open each selected skill by name or by its sibling path.

1. **Decide what to keep.** Use [wwed](../wwed/SKILL.md) first when the question is whether work should exist, what costs too much time, or whether to automate it. Question the requirement, delete needless work, simplify, accelerate, then automate. Preserve required checks and human decisions. Stop if nothing remains.
2. **Prove what remains.** Choose the advisor that can resolve the uncertainty.
   - Use [wwpd](../wwpd/SKILL.md) for software design, app schemas, migrations, errors, and readiness to ship. Check the behavior a user depends on.
   - Use [wwdd](../wwdd/SKILL.md) for data pipelines, metric definitions, conflicting figures, models, and experiments. Reconcile the result with its source or run an evaluation.
   - If both apply, follow the dependency. For a dashboard with disputed revenue, settle the definition with wwdd before wwpd changes the display. For missing events caused by an app defect, have wwpd fix collection before wwdd checks the counts.
3. **Check outgoing figures.** Use the separate analytics-verify skill last for each numerical claim in a deliverable. If unavailable, check each claim against its source and flag any missing proof. Never claim that an unavailable check ran.

A question about deleting a pipeline goes to wwed. A failed app migration goes to wwpd. A drop in model accuracy goes to wwdd, even if the user asks "What's next?"

For a full delivery workflow, use the separate team skill if available. Skip this family for unrelated work. Give one recommendation, the next action, and the evidence. Do authorized reversible work and stop at any required approval.

Based on the [WW*D Advisory Family](https://github.com/davekim917/bootstrap#wwd-advisory-family).
