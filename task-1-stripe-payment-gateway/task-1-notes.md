# Task 1 notes: Stripe payment gateway

## Summary

The draft read well and was wrong in nine places. It also left out the one detail that makes the webhook setup work. I compared every claim with Chargebee's published Stripe pages, tested the steps on a Chargebee test site, and rewrote the page. Five questions need an answer before the page is published.

Open `task-1-stripe-payment-gateway-preview.html` in a browser to see the page rendered, with its three interactive workflows.

## What I fixed

The five most serious problems in the draft:

| Draft | Fix |
|---|---|
| No Stripe API version for the webhook destination | Added `2026-01-28.clover`. Without it, the webhook setup appears to work and then fails |
| Test "on your live site with Stripe in test mode" | Test cards are for the test site. A reader who followed the draft would test on a live site |
| "On the flow plan, you can connect 3 gateways per payment method." | No "flow plan" exists. The Starter plan allows one gateway for each payment method |
| Sofort listed as a supported payment method | Sofort through Stripe is deprecated and closed to new setups. Removed |
| Test cards with no steps, and link text with no addresses | Added the test steps and every link target |

I corrected six more errors and added five more omissions, such as the wrong menu path, the order of the webhook steps, and what archive and remove each do to customers.

## How I tested

I connected a blank Stripe test account to a Chargebee test site and went through each screen with Claude in Chrome. Every label on the page is written as it appears on screen. Testing changed the page in several places. For example, the draft adds the test card from the subscription, and the subscription page has no control for that, so the steps start from the customer.

A blank Stripe test account has no dashboard sign-in, so three items rest on Chargebee's published pages:

- Stripe dashboard labels in the webhook steps
- The result of each test card
- The last test step, a subscription that charges the test card

## Open questions

Each question is one that I tested or traced through the references, and that still has no answer.

1. Does the account updater send a new CVV? The draft and the live page say so. Card networks do not share CVV values, so the page leaves CVV out.
2. Are webhooks required or recommended? The live Stripe page says required, and a knowledge base article says recommended.
3. Which webhook instructions are current? The Configure Stripe screen says Developers > Webhooks with all events. The live page says Workbench with 21 events.
4. Is `2026-01-28.clover` still the required API version on the day of publishing?
5. Does Chargebee record a refund made in Stripe automatically? The configuration page implies it. The Stripe Radar page and one knowledge base article describe recording it by hand.

Four smaller questions do not block publishing: setup for Stripe Indonesia, what "Limited" 3D Secure covers, two conflicting articles on moving to a new Stripe account, and a connect dialog that opened only the first time.

## Conventions and assumptions

- Style follows the Microsoft Writing Style Guide. Structure follows Diátaxis: explanation, requirements, tasks, reference, and then knowledge base items.
- The supporting references are Chargebee's published Stripe pages and nine knowledge base articles, because none came with the draft.
- One page is wanted. Chargebee splits this content into two pages, and the draft merged them.
- Four statements extend the references by one step, such as a declined charge leaving the invoice unpaid. The detail file lists them.

## Readiness for AI assistants

An assistant retrieves one section at a time and reads only visible text. Each section names Stripe in its first sentence, every fact in an interactive workflow is also in the page text, and twelve customer questions each map to one section. This is a manual test. I did not run the page through a retrieval system.

## AI tools

- Claude Code compared the draft with the references claim by claim and drafted text from the verified claims.
- Claude in Chrome opened the test site screens, so that each label and step was confirmed.
- My part: the decision on each conflict and each unverified claim, the structure, the wording rules, and the review of every change.

## What I would do next

- Get answers to the five open questions.
- Sign in to a full Stripe account, confirm the Workbench labels, and run the test cards.
- Run the twelve customer questions through the documentation assistant and compare its answers with the page.

The full record is in [task-1-notes-detail.md](task-1-notes-detail.md): every error and omission, each screen tested, and all nine questions with what I tested or read.
