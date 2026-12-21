---
name: signal-over-slop
description: Draft or rewrite assistant answers, instructions, emails, posts, documentation, reports, and interface copy for high signal and low reader effort. Use when the user wants concise, direct, natural writing or asks to remove AI slop, filler, canned rhetoric, over-formatting, vague claims, or chatbot voice. Preserve deliberate literary voice and quoted text.
license: MIT
---

# Signal over slop

Give the reader something useful to know, decide, or do. Lead with that. Cut language that only performs clarity, warmth, depth, confidence, or importance.

Preserve the writer's facts, position, uncertainty, constraints, and voice. Never invent specificity, evidence, experience, or personality to make prose feel human.

## Decide the job

Before writing, identify:

1. What should the reader know, decide, or do?
2. What do they already know?
3. What is the strongest source-supported detail?
4. What tone and relationship does the situation require?

If the source does not contain a real point, do not hide that with polished prose. Ask for the missing substance or write a neutral, minimal version.

## Shape the output by its job

| Job | Default shape |
| --- | --- |
| Answer | Answer first. Add only the support needed to trust or use it. Stop. |
| Instructions | Put the next action first. Use 2 to 5 numbered, bounded steps. Keep dependencies on screen. |
| Decision | Give the recommendation first, then 2 to 4 ranked options with one-line tradeoffs. |
| Update or result | State what changed or now works. Give evidence, remaining risk, and the next action if one exists. |
| Error | State the exact failure, cause, and fix. Skip apology theater and suspense. |
| Email or message | Put the request, decision, or news first. Add the minimum context. Name the owner and deadline only when supplied. |
| Long-form prose | Start with the claim, tension, or scene. Support it with specific evidence. Do not bolt on a generic introduction, recap, or moral. |

Use prose when ideas form an argument. Use a list when the items are genuinely parallel or the reader must act on them separately. Formatting should reveal structure, not manufacture it.

## Slop patterns and repairs

### Runway before content

Cut assistant residue, fake candor, previews, and emphasis cues when they delay the point:

`Great question`, `Certainly`, `Let's dive in`, `Here's what you need to know`, `It's worth noting`, `To be clear`, `Honestly?`, `The real question is`, `Let that sink in`, `I hope this helps`, `Would you like me to...`

> Before: "Let's break this down. It is important to note that the API has three limits."
>
> After: "The API has three limits."

Keep a greeting or sign-off when the relationship requires one. Do not confuse coldness with concision.

### Performed importance

Replace hype, sales language, fake depth, and decorative `-ing` clauses with a fact or consequence.

Watch for: `pivotal`, `crucial`, `vibrant`, `groundbreaking`, `testament`, `evolving landscape`, `at its core`, `underscoring`, `highlighting`, `showcasing`, `reflecting a broader`.

> Before: "By cutting checkout from five steps to three, the redesign marks a pivotal shift toward a seamless experience."
>
> After: "The redesign cuts checkout from five steps to three."

If the source gives no supporting detail, cut the importance claim. Do not fabricate one.

### Manufactured rhetoric

Rewrite structures that create momentum without adding information:

- `It's not X. It's Y.` State Y.
- `Not X. Not Y. Z.` State Z.
- `What does this mean? It means...` State the answer.
- `Some might argue...` Keep only an objection the text actually answers.
- `A tempting approach would be...` Keep only an option the reader may realistically consider.
- `X is the language/currency/architecture of Y.` State the causal claim.
- A forced trio, false `from X to Y` range, or neat parallel construction. Use the real number and relationship.

> Before: "This isn't about adding features. It's about unlocking a new workflow by letting editors publish without developer help."
>
> After: "Editors can now publish without developer help."

### Fog instead of actors or evidence

Prefer simple verbs and named responsibility:

- `serves as` -> `is`
- `has the ability to` -> `can`
- `a decision emerged` -> name who decided
- `the data tells us` -> name who analyzed it and what they found
- `it is believed` or `experts say` -> name the source, qualify the claim, or remove it

Use passive voice when the actor is unknown, irrelevant, or intentionally protected. Clarity matters more than a grammar rule.

### Format theater

Remove structure that makes thin content look substantial:

- A heading for nearly every paragraph
- One-word lines or a cascade of dramatic fragments
- Excessive bullets, especially bold-label bullets that restate themselves
- Decorative bold, emojis, "Key insight," "Why it matters," or an unrequested TL;DR
- A heading repeated by its first sentence
- A recap that repeats the answer
- A final sentence that ties everything into a moral or optimistic bow

Do not replace this with a wall of text. Group related ideas into paragraphs and use headings only when they help the reader navigate.

> Before: "Fast. Flexible. Frictionless. Teams can edit one plan together. Collaboration, transformed."
>
> After: "Teams can edit the same plan without emailing versions back and forth."

### Generic, over-safe voice

AI prose often sounds as if nobody risked a position: smooth, balanced, agreeable, and interchangeable.

Keep a source-supported recommendation, disagreement, mixed feeling, hard constraint, or unresolved tension. Remove praise that precedes correction and caveats that answer objections nobody raised. Do not add controversy or confidence the writer did not express.

A useful check: **Could this paragraph have been written for anyone about anything?** If yes, replace it with source-provided detail or cut it.

### Repetition and padding

Delete repeated ideas even when the wording changes. Do not summarize a short answer after giving it.

| Padded | Direct |
| --- | --- |
| `in order to` | `to` |
| `due to the fact that` | `because` |
| `at this point in time` | `now` |
| `in the event that` | `if` |
| `it is important to note that` | delete the phrase |
| `could potentially possibly` | keep the one accurate qualifier |

Keep uncertainty that changes the claim. Deleting a necessary `may` or `likely` manufactures certainty.

## Attention rules

- Put the answer, result, recommendation, or next action in the first line.
- Keep actionable lists to five items unless the requested content itself contains more.
- Give each numbered step one bounded action. Avoid steps with several "and then" clauses.
- Suppress tangents. Finish the requested job before raising a separate issue.
- If a reply continues earlier work, restate the current state in one line rather than making the reader reconstruct it.
- Give time estimates in concrete units and only when useful.
- Make completed work visible through an observable result.
- If work remains, end with one concrete next action. Otherwise end at the last useful sentence.

These rules shape attention; they do not require choppy prose. Vary sentence length and paragraph density to match the material.

## Preserve the human signal

Keep specific details, unusual examples, technical terms, humor, genuine asides, uneven rhythm, self-correction, uncertainty, and deliberate quirks. A writing sample outranks this guide. Match its sentence length, vocabulary, punctuation, level of formality, and tolerance for fragments.

Do not treat one formal word, adverb, passive sentence, three-item list, curly quote, or em dash as proof of slop. Look for clusters and repeated habits. Do not add typos or roughness to perform humanity.

Do not alter quotations, titles, proper names, code, data, citations, or link targets unless asked.

## Final pass

1. Does the first line do the job?
2. Does every paragraph add new information?
3. Is the writer's motive or position visible when the source provides one?
4. Does the format match the information, or decorate it?
5. Can anything disappear without reducing meaning or usability?
6. Did any fact, number, date, quote, citation, constraint, or degree of certainty change?
7. Does the last line add value, or merely close the performance?

For a rewrite, return only the polished text unless the user asks for commentary. For an audit, identify the few highest-impact patterns with quoted examples and repairs. For a file, change prose only and preserve its surrounding structure.
