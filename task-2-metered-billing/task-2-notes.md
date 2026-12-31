# Task 2 notes: Metered Billing rewrite

## Summary

The live page holds the right facts in an order that is hard to use. Concepts sit inside steps, settings are nested three levels deep, and the worked example gives a price and a quantity with no result. I rewrote the page so that each section does one job and makes sense when read alone, and I tested what a Chargebee test site allowed.

Open `task-2-metered-billing-preview.html` in a browser to see the page rendered, with its interactive calculator.

## What I changed

The five changes that matter most:

| Change | Reason |
|---|---|
| Explanation, steps, and reference kept apart | The live page mixes concepts into steps |
| One settings table with options, defaults, and limits | The live page spreads them over nested bullets inside the steps |
| One worked example for all three calculation methods | The live example has $10.45 and 250 units and no result |
| "Fix usage that is missing from an invoice" as its own section | The live page states the rule in passing. A customer meets it as a problem |
| Reasons to move to Advanced Usage-Based Billing | The live page recommends the move three times and gives no reason |

I also compared the rewrite with the live page section by section, so that no fact was lost.

## How I tested

I went through the settings, the subscription form, and the invoice flow on a Chargebee test site with Claude in Chrome. I created one pending invoice and closed it. I corrected nine labels and claims, most of them from what the screen shows. For example, the live page says **Close this Invoice** and then **Confirm**, and the screen says **Close this invoice** and then **Proceed**. The live page also calls pending invoices "draft" in one place.

The test site runs Advanced Usage-Based Billing, and only Chargebee Support can turn it off. So these keep the meaning of the live page and need a site that runs Metered Billing:

- Step that chooses manual or automated mode
- **Add Usage**, **Delete Usage**, and the usage list
- Pause, cancel, and upgrade behavior

## One inconsistency in the live page

The live page says that usage counts only for "the previous billing period". Its example then names a current period of June 15 to July 15, usage for May 15 to June 15, and a July 15 renewal. These do not agree. The rewrite says that an invoice includes usage dated within the period that the invoice covers.

## Conventions and assumptions

- Style follows the Microsoft Writing Style Guide. Structure follows Diátaxis: explanation, requirements, tasks, reference, and then knowledge base items.
- Headings are imperative, as the Microsoft guide asks. If Chargebee's house style prefers gerunds, the headings need one more pass.
- The page stays a Metered Billing page. Customers still run it, and Advanced Usage-Based Billing has its own pages.
- One page is wanted, because the brief says to rewrite the page.
- Two screenshots are Chargebee's own, from the live page, because the test site has no **Add Usage** button.

## Readiness for AI assistants

An assistant retrieves one section at a time and reads only visible text. Each section makes sense alone, the calculator repeats facts that the page states in text, and eleven customer questions each map to one section. This is a manual test. I did not run the page through a retrieval system.

## AI tools

- Claude Code read the live page, ran the section-by-section comparison, and drafted text from the verified claims.
- Claude in Chrome opened the test site, so that each label and step was confirmed.
- My part: the scope, the rule that a label is written only as seen on screen, the structure, the wording rules, and the review of every change.

## What I would do next

- Confirm the unverified items on a site that runs Metered Billing, and replace the two Chargebee screenshots.
- Confirm the billing period rule with a subject matter expert.
- Split the page into an overview, a setup page, a billing page, and a reference page. I kept one page because a split changes URLs and redirects.

The full record is in [task-2-notes-detail.md](task-2-notes-detail.md): every change and correction, what was verified on screen, and the full list of what was not.
