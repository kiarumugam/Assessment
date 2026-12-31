# Task 1 notes, full detail: Stripe payment gateway

This file is the full record behind `task-1-notes.md`. Read the notes first.

## Summary

The draft read well and was wrong in nine places, and it left out the one detail that makes the webhook setup work. I compared every claim with Chargebee's published Stripe pages, tested the steps on a Chargebee test site, and rewrote the page. Five points need an answer from the product manager or the payments team before the page is published. They are listed under "Open questions", with what the page does until then.

| File | What it is |
|---|---|
| `task-1-stripe-payment-gateway.md` | Customer-ready page |
| `task-1-stripe-payment-gateway-preview.html` | Same page rendered, with a light and dark switch. Open it in a browser to use the interactive workflows |
| `stripe-workflows.html` | Three interactive workflows that the page embeds |

## Approach

1. Listed every factual claim in the draft.
2. Compared each claim with the supporting references.
3. Opened each screen on a Chargebee test site with a Stripe test account connected, and wrote every label as it appears.
4. Corrected, removed, or flagged each claim, and added what a reader needs to finish the setup.
5. Compared the finished page with the two live Stripe pages a second time, section by section.

Structure follows Diátaxis: explanation, choice of integration, requirements, tasks, reference, and then knowledge base items. Style follows the Microsoft Writing Style Guide: imperative task headings, one action in each step, a lead-in sentence above every procedure and table, bold for labels seen on screen, and sentence-style capitals.

## Supporting references

The brief mentions supporting references, and none came with the draft. I used Chargebee's published pages:

| Reference | Used for |
|---|---|
| [Stripe](https://www.chargebee.com/docs/payments/2.0/payment-gateways-and-configuration/stripe) | Checkout integrations, countries, currencies, payment methods |
| [Stripe Prerequisites & Configuration](https://www.chargebee.com/docs/payments/2.0/payment-gateways-and-configuration/stripe-configuration) | Requirements, connection, card settings, webhooks, testing, auth and capture, account updater, Stripe India |
| [Stripe 3DS Implementation](https://www.chargebee.com/docs/payments/2.0/payment-gateways-and-configuration/stripe-3ds-implementation) | 3D Secure and strong customer authentication |
| [Payment Gateways overview](https://www.chargebee.com/docs/payments/2.0/payment-gateways-and-configuration/gateway_settings) | Smart Routing |
| Nine Chargebee knowledge base articles | Webhooks, archive and remove, prepaid cards, sandbox testing, moving to a new Stripe account, and five error messages |
| Chargebee test site | Navigation paths, labels, and the order of steps |

## Draft errors corrected

The references contradict each of these claims in the draft:

| Draft | Correction |
|---|---|
| "Many payment gateways, one account" | One Stripe account gives many payment methods, not many gateways |
| "You enable each method in both Chargebee." | Each method is enabled in Chargebee and in the Stripe account |
| Connect at Settings > Configure Chargebee > Payment Methods | The path is **Payment Gateways**. The draft's own steps say so |
| "On the flow plan, you can connect 3 gateways per payment method." | No "flow plan" exists in the references. The Starter plan allows one gateway for each payment method |
| Test "on your live site with Stripe in test mode" | Test cards are for the test site. A reader who followed the draft would test on a live site |
| "Add payment gateway" | The button is **Add Gateway** |
| Sofort listed as supported | Sofort through Stripe is deprecated and closed to new setups. Removed |
| Direct debit notifications as step 4 of the card settings | It is a note about direct debit, not a card setting. Moved out of the steps |
| "SetupIntentAuthenticationFailure" | The error is `setup_intent_authentication_failure` |

## Omissions added

A reader could not finish the setup from the draft without these:

| Added | Why |
|---|---|
| Stripe API version `2026-01-28.clover` for the webhook destination | Chargebee requires this version for its webhooks. Without it, the webhook setup appears to work and then fails. This was the most serious gap |
| Link targets | The draft had link text with no addresses |
| Order of the webhook steps | The draft sent the reader to Stripe and then back to Chargebee for the URL in the middle of a step. The steps now start in Chargebee |
| Steps for the test | The draft listed test cards with no steps |
| Archive compared with remove | The draft said only that a site with subscriptions can archive. The page now says what each action does to existing and new customers |
| First-use explanations of PCI compliance, 3D Secure, tokens, and webhooks | The draft used each term with no explanation or link |
| Results of a declined card and of a refund made in Stripe, with and without webhooks | The draft covered only a payment that succeeds |
| **Radar Settings** and a link to Chargebee's Stripe Radar page | The section is on the Configure Stripe screen, and neither the draft nor the two live Stripe pages mention it. I found Chargebee's page for it in the docs sitemap |

## Open questions

Each question below is one that I tested on the test site or traced through the references, and that still has no answer. The last column says what the page does until then.

Five need an answer before the page is published:

| Question | What I tested or read | What the page does now |
|---|---|---|
| Does the account updater send a new CVV? | The draft and the live configuration page both say so. Card networks do not share CVV values, and no test site can trigger an account update | Says "updated card details" and leaves CVV out |
| Are webhooks required or recommended? | The live Stripe page says required for disputes, refunds, and the account updater. Chargebee's knowledge base article on the same question says recommended | Says that Chargebee recommends webhooks, and names what depends on them |
| Which webhook instructions are current? | The Configure Stripe screen on the test site says Developers > Webhooks > Add endpoint, with all events. The live page says Workbench, with 21 events | Follows the live page |
| Is `2026-01-28.clover` still the required API version? | The live page and the webhook article name it with no link. A blank Stripe test account has no dashboard sign-in, so I did not see the version list | Keeps the version and links it to Stripe's changelog |
| Does Chargebee record a refund made in Stripe automatically? | The live configuration page says webhooks are required for refunds. The Stripe Radar page and a knowledge base article on linking refunds both describe recording the refund in Chargebee by hand | Says that Chargebee records the refund when webhooks are configured, as the configuration page implies |

Four do not block publishing:

| Question | What I tested or read | What the page does now |
|---|---|---|
| Does Stripe Indonesia need its own setup? | The references say that Stripe gives access in India and Indonesia by invitation, and give checkout requirements for India only. None of the 3,031 pages in the docs sitemap covers Indonesia | States the invitation rule for both countries and documents India only |
| What does "Limited" 3D Secure support cover for raw card details? | The overview page and the 3D Secure page use the word and do not define it | Keeps "Limited" and marks the option as not recommended |
| Which article on moving to a new Stripe account is current? | Two knowledge base articles cover it. One says to remove the old account first, and the other says to keep both accounts configured | Does not tell the reader to remove the old account |
| Does the connect dialog appear every time? | The first time I selected **Stripe**, the dialog opened. The second time, Chargebee went straight to Stripe | Describes the dialog |

## Verified on a test site

I connected a blank Stripe test account to a Chargebee test site and went through each screen with Claude in Chrome. Nothing on the site was saved or submitted during testing, apart from the gateway connection.

| Screen | What the test changed on the page |
|---|---|
| Payment Gateways | "Add payment gateway" became **Add Gateway** |
| Dialog that opens from **Stripe** | The steps name **Connect to an existing account** and **Create one**. The dialog confirms that the test site and the live site connect separately |
| Configure Stripe | Added **Payment methods**, **Cards**, **Manage**, and the location of **Archive** and **Notification URL** |
| Card settings | "Prepaid cards" became **Allow prepaid cards**. Added **Enable 3D Secure**, which the draft never located, and the **Save** step |
| Customer page | The draft and the sandbox article add the card from the subscription. The subscription page has no control for that, so the steps start from the customer |
| Add Credit Card form | **Gateway Account** sends the card to Stripe, so the test needs no routing change. The page points to **Test Cards** in place of a table of card numbers |
| Checkout and Self-Serve Portal, **Fields** tab | The draft said "Payment (Card)". The section is **Payments** |

A blank Stripe test account has no dashboard sign-in, so three items rest on Chargebee's published pages and not on the screen:

- Stripe dashboard labels in the webhook steps. They come from Chargebee's page.
- The result of each test card. The page sends the reader to the **Test Cards** list for the result.
- The last test step, a subscription that charges the test card.

## What else is on the page

- Knowledge base items: 18 items in three groups, each titled with the customer's question or the error text. The 6 FAQ items are short. The 5 how-to items and 7 troubleshooting items have a one-line answer, the cause where one applies, and numbered steps, written from the nine Chargebee articles.
- Recordings: each of the five procedures has one recording of the real test site after its last step, so the steps stay a tight list. Names, the site name, the gateway ID, and the Notification URL are masked or replaced with dummy values. The recordings cover the Chargebee side of each task.
- Interactive workflows: three, for the payment flow, the setup, and auth and capture. Every fact in a workflow is also in the page text.
- Text descriptions: each recording, screenshot, and workflow has one in an HTML comment.

## Readiness for AI assistants

An assistant retrieves one section at a time and reads only visible text. I tested the page against that in three ways:

- Read each section and each knowledge base item alone, and rewrote the first sentence of any that did not name Stripe.
- Compared each interactive workflow with the text around it. A fact that lived only in a workflow is now in a sentence or a table, because an assistant does not read embedded content.
- Wrote twelve customer questions and mapped each to the one section that answers it. Three examples:

| Customer question | Section that answers it |
|---|---|
| Which Stripe API version do I select for webhooks? | Configure webhooks |
| What happens when I refund in Stripe and webhooks are not configured? | How Stripe works with Chargebee |
| Can I capture part of an authorized amount? | Hold funds with auth and capture |

All twelve map to one section. This is a manual test of structure. I did not run the page through a retrieval system.

## Assumptions

- The supporting references are Chargebee's published pages, as listed.
- One page is wanted. Chargebee splits this content into an overview page and a configuration page. The draft merged them, so I kept one page.
- The reader is an admin or a developer who sets up payments, not a buyer who is still choosing a gateway.
- Stripe India stays on this page, in the position the live configuration page gives it.
- The **Migration Request Form** sentence links to the Migration page of the docs, as the closest published page.
- The 21 webhook events match the live page. The six group names are mine, to make the list easy to scan.
- Four statements extend the references by one step, and the page states them as the logical result: a declined charge leaves the invoice unpaid, a refund made in Stripe without webhooks still shows as collected, a hold leaves the rest of the card balance free, and a different amount needs a void and a new authorization.

## AI tools and how I used them

- Claude Code fetched the reference pages, compared the draft with them claim by claim, and drafted text from the verified claims.
- Claude in Chrome opened the test site screens, so that each label and step was confirmed on screen.
- A screen recorder and ffmpeg produced the recordings. Python drew the highlights. pandoc builds the preview.
- My part: the decision on each conflict and each unverified claim, the structure, the wording rules, and the review of every change over several passes.

## What I would do next

- Get answers to the five questions that come before publishing.
- Confirm the four statements that extend the references, with a test charge and an authorization through the API.
- Sign in to a full Stripe account, confirm the Workbench labels, and record the Stripe side of the webhook setup.
- Run the four test cards and the subscription charge on a test site.
- Ask how the docs site embeds interactive content. The page uses an iframe, and a site component might replace it.
- Ask whether this stays one page or returns to an overview page and a configuration page.
- Run the twelve questions through the documentation assistant and compare its answers with the page.
