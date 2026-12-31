# Task 2 notes, full detail: Metered Billing rewrite

This file is the full record behind `task-2-notes.md`. Read the notes first.

## Summary

The live page holds the right facts in an order that is hard to use: concepts sit inside steps, settings are nested three levels deep, and the worked example gives a price and a quantity with no result. I rewrote it so that each section does one job and makes sense when read alone. I tested what a test site allowed, corrected nine labels and claims, and listed what needs a site that runs Metered Billing under "Not verified".

| File | What it is |
|---|---|
| `task-2-metered-billing.md` | Rewritten page |
| `task-2-metered-billing-preview.html` | Same page rendered, with a light and dark switch. Open it in a browser to use the calculator |
| `usage-charge-calculator.html` | Interactive calculator that the page embeds |

## Approach

1. Read the live page and the pages it depends on.
2. Read each section alone, as an assistant retrieves it, and noted where a section needed another section to make sense.
3. Tested each claim that a Chargebee test site allowed.
4. Rewrote the page, and then compared it with the live page section by section, so that no fact was lost.
5. Mapped eleven customer questions to the sections that answer them.

Structure follows Diátaxis: explanation, requirements, tasks, reference, and then knowledge base items. Style follows the Microsoft Writing Style Guide: imperative task headings in place of the live page's gerunds, one action in each step, a lead-in sentence above every procedure and table, bold for labels seen on screen, and sentence-style capitals. The page describes behavior and does not quote messages from the screen.

## Supporting references

I used the live page and the Chargebee pages that it depends on:

| Reference | Used for |
|---|---|
| [Metered Billing](https://www.chargebee.com/docs/billing/2.0/usage-based-billing/metered_billing), the live page | Every fact on the page |
| Chargebee's Usage-Based Billing overview | Reasons to move to Advanced Usage-Based Billing |
| Four Chargebee knowledge base articles: base fee, MRR, deleted pending invoice, configuration | Knowledge base items |
| Chargebee test site | Navigation paths, labels, and the invoice flow |

## What changed

The main changes, each with its reason:

| Change | Reason |
|---|---|
| Definition and a worked example with numbers at the top | A reader or an assistant gets the answer before any background |
| Explanation, steps, and reference kept apart | The live page mixes concepts into steps |
| One settings table with options, defaults, and limits | The live page spreads them over nested bullets inside the steps |
| Requirements and limits in "What you need before you start" | The limits appeared only in passing notes |
| One worked example for all three calculation methods | The live example has $10.45 and 250 units and no result |
| Pause, cancel, and upgrade behavior as tables | The conditions were hard to follow in prose |
| "Fix usage that is missing from an invoice" as its own section | The live page states the rule in passing. A customer meets it as a problem |
| "Charge a base fee with a usage fee" as a setup task | It was one FAQ answer, and it is a common pricing model |
| Reasons to move to Advanced Usage-Based Billing | The live page recommends the move three times and gives no reason. The comparison is my arrangement of Chargebee's published facts and needs product review |
| Link text that names its destination | The live page uses "here" and "screenshot below" |

Left out on purpose: the live page names two industries as use cases. A worked example with numbers replaces them.

## Corrections

I saw each of these on the test site, unless the row says otherwise:

| Live page | Rewrite |
|---|---|
| Setting named **Metered Billing** | **Metered Billing & Usage Based Billing**, with the two other names a site can show |
| **Apply** saves the settings | **Apply** appears only after a setting changes |
| Long question-style setting names | **Invoice closing behavior**, **Auto-close delay**, **Invoice display date** |
| Override described with no label | **Allow overriding via Chargebee interface** |
| Not mentioned | **Auto-close delay** is hidden when invoices close manually |
| **Close this Invoice**, then **Confirm** | **Close this invoice**, then **Proceed** |
| Invoices in "draft state" | Pending. The live page contradicts itself, and the test site shows Pending |
| Example names two calculation methods | All three methods, as the live page's own settings section lists |
| 50-day limit under the automatic closing option | Maximum for **Auto-close delay**. From the live page |

## Verified on a test site

I went through the settings, the subscription form, and the invoice flow on a Chargebee test site with Claude in Chrome. I created one pending invoice and closed it. No setting was saved.

- Path **Settings** > **Configure Chargebee** > **Billing LogIQ**.
- Default delay of 2 hours, the 10-minute option, and the custom option.
- Both invoice date options, and the MRR setting, which is off by default.
- Three options under **Invoicing Options**, with exact labels.
- Invoices are created in the Pending status. Closing one assigns the invoice number and changes the status to Payment Due.
- Metered option on the addon form. The plan form on the test site has no metered option.

## Not verified

The test site runs Advanced Usage-Based Billing, and only Chargebee Support can turn it off. These claims keep the meaning of the live page and need a subject matter expert or a site that runs Metered Billing:

- Step that chooses manual or automated mode, and the setting names on a Metered Billing site.
- Control that marks a plan or addon as metered. The page describes it and quotes no label.
- Usage calculation setting. It is not on the test site's settings page.
- **Add Usage**, **Usage details**, **Duration**, **All Sources**, and **Delete Usage**. The test site shows a **Usage Summary** section in their place.
- **Refresh** and **View Usage PDF** on a pending invoice.
- Full Access role rule, the future date rule, the permanent metered setting, and the lifetime usage limit.
- Pause, cancel, and upgrade behavior, and the figures in the upgrade example.
- Invoice statuses Paid, Not Paid, and Posted after closing. The test invoice showed Payment Due.
- **Mandatory** adds the addon to every new subscription. This comes from Chargebee's applicable addons page.
- How a customer turns on Flexible MRR. The page links to Chargebee's MRR article.

## One inconsistency in the live page

The live page says that usage counts only for "the previous billing period". Its example then names a current period of June 15 to July 15, usage for May 15 to June 15, and a July 15 renewal. These do not agree. The rewrite says that an invoice includes usage dated within the period that the invoice covers, with a June 15 renewal as the example.

## What else is on the page

The live page links four articles as bare titles. The page ends with 12 items in three groups, each titled with the customer's question: 5 FAQ items with short answers, and 2 how-to items and 5 troubleshooting items with causes and steps. Four items follow Chargebee articles. I wrote three from the facts on this page (invoice stuck in Pending, usage added and amount unchanged, invoice bills one usage record), and Chargebee Support should review them.

The page has four recordings of the test site, four diagrams with light and dark versions, three screenshots, and one calculator. Names and ids are masked. Two things to know about them:

- `add-usage-dialog.png` and `usage-details-list.png` are Chargebee's own screenshots from the live page, because the test site has no **Add Usage** button. They need fresh captures.
- `attach-metered-addon.gif` shows a sample addon that is not metered, renamed on screen, because the test site has no metered addon. The steps are the same.

Each recording, diagram, and screenshot has a text description in an HTML comment.

## Readiness for AI assistants

An assistant retrieves one section at a time and reads only visible text. I tested the page against that in three ways:

- Read each section and each knowledge base item alone, and rewrote any that needed another section to make sense.
- Kept every fact in text. The calculator repeats the three methods and the worked example that the page states above it.
- Wrote eleven customer questions and mapped each to the one section that answers it. Three examples:

| Customer question | Section that answers it |
|---|---|
| Why is usage missing from my invoice? | Fix usage that is missing from an invoice |
| How long does Chargebee wait before it closes an invoice? | Site settings |
| Can I change a metered plan back to non-metered? | Create a metered plan or addon |

All eleven map to one section. This is a manual test of structure. I did not run the page through a retrieval system.

## Assumptions

- The page stays a Metered Billing page. Customers still run it, and Advanced Usage-Based Billing has its own pages.
- One page is wanted, because the brief says to rewrite the page.
- Manual metered billing uses only the invoice display date. This is how I read the manual mode dialog on the live page.
- Headings are imperative, as the Microsoft guide asks. If Chargebee's house style prefers gerunds, the headings need one more pass.

## AI tools and how I used them

- Claude Code read the live page, ran the section-by-section comparison, and drafted text from the verified claims.
- Claude in Chrome opened the test site settings, the subscription form, and the invoice flow, so that each label and step was confirmed on screen.
- A screen recorder and ffmpeg produced the recordings. Python drew the diagrams and highlights. pandoc builds the preview.
- My part: the scope, the rule that a label is written only as seen on screen, the structure, the wording rules, and the review of every change over several passes.

## What I would do next

- Confirm the "Not verified" list on a site that runs Metered Billing, and replace the two Chargebee screenshots.
- Confirm the billing period rule with a subject matter expert.
- Confirm that the page is listed in the Usage Based Billing sidebar.
- Split the page into four pages under one parent: overview, setup, billing, and reference. I kept one page because a split changes URLs, redirects, and the sidebar.
- Run the eleven questions through the documentation assistant and compare its answers with the page.
