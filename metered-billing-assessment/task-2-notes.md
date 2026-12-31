# Task 2 notes: Metered Billing rewrite

## Approach

1. Read the live page and the pages it depends on.
2. Audited the page for retrieval readiness: can each section be understood when an assistant retrieves that section alone?
3. Tested every testable claim in a Chargebee test site.
4. Rewrote the page with the Diátaxis types kept apart: explanation, how-to, and reference.
5. Ran a retrieval check with ten customer questions.

## Assumptions

- The page stays a Metered Billing page. Chargebee's own documentation shows that customers still run manual and automated metered billing, and Advanced Usage-Based Billing has its own set of pages.
- One page, because the brief says to rewrite the page. A split is proposed under "What I would do next".
- Style: Microsoft Style Guide conventions. Headings follow the guide's heading rules, described under "Headings". Bold for UI labels, imperative numbered steps, one action per step, no contractions, active voice.
- The page does not quote UI messages. It describes the behavior.

## What I changed and why

| Change | Reason |
|---|---|
| Added a two-sentence definition at the top | A reader or an assistant gets the answer before any background. |
| Kept one short callout that recommends Advanced Usage-Based Billing | The live page opens with the same recommendation. An earlier draft also told readers how to recognize a site on the newer option from the left navigation. I removed that, because it came from my own test site and not from a customer need: a customer knows which option the site has enabled. |
| Placed "Fix usage that is missing from an invoice" after the billing tasks | A reader meets this problem after adding usage and closing an invoice, not before setup. The rule also appears in step 3 of the cycle. |
| Wrote every setting description as a sentence that starts with a verb | The cells started with "What", "Whether", and "How", which were fragments and not parallel. The Microsoft guide asks for parallel table entries. |
| Separated explanation, steps, and reference | The live page mixes concepts into steps. Each section now has one job. |
| Moved settings into one reference table | Options, defaults, and limits were spread across nested bullets. |
| Moved the requirements and limits into "What you need before you start" | The limits appeared only in passing notes. The section sits before setup and states each one as something the reader needs. |
| Merged the calculation examples into one worked example | The live page gives $10.45 and 250 units but no result, and a separate example for the most recent record. One set of three usage records now shows the result of each method. |
| Turned pause, cancel, and upgrade behavior into tables | The conditions were hard to follow in prose. |
| Kept a short FAQ at the end | Each question is one a customer types into search or asks the assistant. Each answer is two or three sentences that stand alone and link to the section with the detail. |
| Added reasons to move to Advanced Usage-Based Billing | The live page says the newer option is recommended and gives no reason. A "stay when / move when" table now gives the reasons side by side. The reasons come from the live page and from Chargebee's Usage-Based Billing overview. Chargebee does not publish a side-by-side comparison, so the table is my arrangement and needs product review. |
| Replaced "here" links and "screenshot below" references | Link text now names the destination. |
| Stated the legacy positioning once | The live page states it three times. |

## Headings

I compared every heading with the heading rules of the Microsoft Writing Style Guide.

| Rule | What I did |
|---|---|
| Parallel structure at each level | A section that is a task starts with an imperative verb, with no gerunds. A section that explains starts with "How", such as "How Metered Billing works". A section that is a lookup, such as "Site settings" and "Effects of subscription changes", is a short noun phrase, which the guide recommends for headings that are not tasks. |
| Customer language, and usually no product or feature name | Removed "concepts" and "reference". The page title carries the product name, so most headings do not repeat it. |
| No two headings in a row without text | Removed the grouping headings that had only subheadings below them. |
| Short, with the main idea first | Shortened each heading. |
| Sentence-style capitalization, no end punctuation | Applied throughout. "Metered Billing" and "Advanced Usage-Based Billing" keep their capitals as product names. |

I also compared the headings with usage billing pages from Stripe, Recurly, and Paddle, and with Chargebee's own setup page for Advanced Usage-Based Billing. Their procedure headings start with a plain verb, such as "Create a meter" and "Manage usage for subscriptions". I used the same pattern and plain verbs.

The live page uses gerund headings, such as "Configuring Metered Billing". I changed them to the imperative because the brief asks for Microsoft conventions. If the Chargebee house style prefers gerunds, the headings need one more pass.

The order of the sections still follows Diátaxis: explanation first, then procedures, then reference.

## Content audit

I reviewed the finished page end to end as a content strategist would, and fixed what I found.

| Area | Finding | Fix |
|---|---|---|
| Terminology | "Billing period" and "billing cycle" named the same thing. "Waiting period" and "wait time" named the auto-close delay. | One term each: billing period, auto-close delay. |
| Terminology | The feature name was "metered billing" in three headings and "Metered Billing" in the text. | "Metered Billing" for the feature everywhere. Lowercase only for the two modes. |
| Style guide | Steps used "click". The Microsoft guide asks for "select", which works for mouse, keyboard, and touch. | Every step now uses "select". |
| Style guide | Limits were a list of "cannot" sentences. The Microsoft guide asks writers to say what the customer can do. | "What you need before you start" is a requirements table that says what the reader needs, marked Required or Optional, with an example. It sits before the setup steps. The same wording is used in the steps and the FAQ. |
| Headings | "Calculate a usage charge" promised a task, but Chargebee does the calculation. "Fix usage that is missing from an invoice" promised a fix and gave only the rule. | The first is now "How Chargebee calculates the usage charge". The second now has four steps. The steps combine procedures that the live page documents separately, so a product review is needed. |
| Structure | "Charge a base fee with a usage fee" is a setup task but sat among the lookup sections. A sentence about the metered icon sat under the pending invoice options. | Both moved under "Set up Metered Billing". |
| Redundancy | Pause behavior was explained in three places. A term, "mixed subscription", was defined and never used. | The other places now give one sentence and link to "Usage on paused subscriptions". The unused term is removed. |
| Internal links | Most sections named another section without a link. The opening paragraph and the five steps of the cycle had no links. | 30 or more cross-links added. Every mention of a task, setting, or limit links to its section. |
| External links | One link was titled "Enable Advanced Usage-Based Billing" and opened the overview page. Support was named without a link in one place. | Link text now matches the destination. Related content lists every page the text refers to. |
| Missing context | "Site settings", "Effects of subscription changes", and the limits list did not name Metered Billing in their first sentence. | Each section now names the feature in its first sentence, so the section stands alone when retrieved. |
| Discoverability | The page never used the words customers search for. | The opening paragraph says the model is also called usage-based or consumption-based billing. The knowledge base articles use the words customers type, such as "stuck in Pending". |
| Accessibility | Alt text mixed three patterns. The calculator told readers that blue bars are billed, which depends on color. | Recordings start with "Recording of". Screenshots describe the screen. The calculator hint now points to the text label on each bar. |
| Accessibility | Note text in the preview had low contrast in dark mode. | Preview style fixed. This affects the preview only. |

Kept on purpose: "addon" (Chargebee's spelling on screen, where the Microsoft guide uses "add-on"), and the "Note" and "Important" labels. The Microsoft guide labels its notes, and a screen reader or an assistant that reads the Markdown does not see the highlight.

The pricing models named for a metered plan or addon (per unit, tiered, volume, stairstep) are every Chargebee pricing model other than flat fee. The live page states only that flat fee is not supported. Please confirm the list. "Consumption-based" in the opening paragraph follows the live page, which says "billing per usage or consumption".

## Readability for a new reader

A reader who is new to billing found the page too technical, so I made these changes:

| Change | Reason |
|---|---|
| The opening paragraph has a worked example with numbers: $10.45 for each GB, 250 GB, $2,612.50. | "Charge customers for what they use, such as API calls" did not say what is counted or what the customer pays. The numbers are the same as in the calculation section. |
| "How Metered Billing works" has four numbered stages in place of five steps, and says which stage happens once and which repeat | The five steps mixed setup and the repeating cycle. I tried a four-column stage table with linked topics and removed it: that layout suits a landing page with many subpages, and here it repeated the section headings and the diagram below it. |
| "Bill a subscription for usage" names and links its tasks | "The first three tasks" made the reader count headings. |
| Prorated and Self-Serve Portal have a link and a short meaning | Both were used without explanation. |
| The permanence note has a warning symbol | It is the one decision on the page that cannot be undone. |

## Redundancy pass

I read the page for content that is stated more than once and kept each fact in one place:

| Repeated content | Where it stays |
|---|---|
| The two modes, in the intro sentence, the table, and a knowledge base article | The table in "Choose manual or automated mode". The intro and the article point to it. |
| What each calculation method bills, in three tables and an article | One definition table and one worked example table in "How Chargebee calculates the usage charge". The two tables do different jobs: the first defines each method, the second shows the numbers. The site settings table and the article link to it. |
| The requirements, in the intro sentence above the requirements table and again before the add usage steps | The requirements table. |
| The base fee steps and example, in the section and in an article | "Charge a base fee with a usage fee". The article gives the short answer and links to it. |
| The reason to act before an invoice closes | The requirements table and "Close a pending invoice". |

Kept on purpose: each FAQ answer repeats one fact from a section. An assistant retrieves an FAQ answer alone, so the answer has to be complete without the section.

## Knowledge base articles on the page

The questions and articles sit at the end of the page under "Knowledge base articles", in three groups: frequently asked questions (5), how to (2), and troubleshooting (5). Each item is expandable, so the page stays short to scan while the full text stays in the Markdown for search and for an assistant. The groups match the reader's intent: a quick answer, steps for a task, or a fix for a problem.

I tried the articles as a second page with a left navigation and brought them back. The left navigation existed only in the preview, so a reviewer reading the Markdown file could miss the second page.

A three-page split by Diátaxis type (concepts, tasks, settings and billing rules) is the next step I would take on a docs site. See "What I would do next".

Run `sh build-preview.sh` to rebuild the preview.

## Page structure

The sections follow the order in which a customer needs them. Each group has one job, which is the Diátaxis principle the rewrite follows.

| Order | Sections | Job | Why it sits here |
|---|---|---|---|
| 1 | Opening paragraph and callout | Define | A reader or an assistant gets the answer to "what is Metered Billing" before anything else. |
| 2 | How Metered Billing works, Choose manual or automated mode, How Chargebee calculates the usage charge | Explain | The reader has to understand pending invoices and pick a mode before any step makes sense. The mode comes before the calculation, because the calculation applies to automated mode only. |
| 3 | What you need before you start | Prepare | Requirements come after the explanation, so the terms are known, and before the first step, so nothing blocks the reader midway. |
| 4 | Set up Metered Billing | Do, once for each site | Site settings first, then the catalog, in the order the product requires. The base fee setup is a catalog task, so it sits here. |
| 5 | Bill a subscription for usage | Do, every billing period | The usual path comes first: add usage, view or delete usage, close the invoice. The option for a single subscription comes last, so it does not interrupt the path. |
| 6 | Fix usage that is missing from an invoice | Troubleshoot | It follows the billing tasks, because the problem appears after usage is added and an invoice is created. |
| 7 | Site settings, Effects of subscription changes, Usage on paused subscriptions | Look up | Tables that a reader returns to. They sit after the tasks, and the tasks link to them. |
| 8 | Move to Advanced Usage-Based Billing | Decide what is next | It comes last among the content sections, because it matters after the reader knows Metered Billing. |
| 9 | Frequently asked questions, Related content | Find and leave | Short answers that link back into the page, then links out. |

Heading levels: one title, second-level headings for the groups above, and third-level headings only for the tasks inside "Set up Metered Billing" and "Bill a subscription for usage" and for the questions. No level is skipped.

## Knowledge base articles

The live page links four Chargebee knowledge base articles under "Articles & FAQs", as bare titles. The rewrite has seven articles under "Knowledge base articles", as expandable items. Each title is a question in the words a customer would use, such as "My customer's invoice is stuck in Pending. How do I send it?". Each article gives the cause, the steps, and a link to the matching section or Chargebee article. The text is in the page source, so a reader and an assistant both get the answer without opening another page.

The FAQ and the articles do different jobs. The FAQ gives a short answer of two or three sentences. An article starts from a problem and walks through causes and steps. The FAQ has five questions. I removed two that an article and a section already answer in full: missing usage, and a base fee with usage.

| Article | Source |
|---|---|
| Invoice stuck in Pending | Written by me from the facts on this page. No Chargebee article covers it. |
| Usage added, amount did not change | Written by me from the facts on this page. |
| Invoice bills only one usage record | Written by me from the usage calculation methods. |
| Monthly fee plus usage | Chargebee's base fee article, which I read. It confirms the steps in "Charge a base fee with a usage fee". |
| Metered addon not counted in MRR | Chargebee's MRR article, which I read. It reads like an internal support note. Please confirm how a customer turns on Flexible MRR. |
| Deleted or voided pending invoice | Chargebee's article, which I read. The steps follow it. |
| Turn on Metered Billing and pick a mode | Chargebee's configuration article and this page. |

Items to confirm: the three articles I wrote need a review by Chargebee Support, because a support team owns this kind of content. That **Mandatory** adds the addon to every new subscription comes from Chargebee's applicable addons page. I did not create a subscription to test it.

## Coverage map

I compared the finished page with the live page, section by section, so that every topic and scenario on the live page has a place in the rewrite. The reason for each move is in the last column.

| Live page | Where it is in the rewrite | What changed and why |
|---|---|---|
| Callout that recommends Advanced Usage-Based Billing | Callout under the opening paragraph, and "Move to Advanced Usage-Based Billing" | Kept. Moved below the definition so the reader learns what Metered Billing is first. The reasons to move are now stated, because the live page gives none. |
| Overview: use cases, pending invoices, who the feature suits, the Full Access rule, the two modes, pending invoices without metered items | Opening paragraph, "How Metered Billing works", "Choose manual or automated mode", "What you need before you start" | One long section did six jobs. Each job now has its own section, so a reader or an assistant finds one answer in one place. |
| Configuring Metered Billing: path, manual mode, automated mode, every setting | "Enable and configure Metered Billing" for the steps, "Site settings" for the options | The live page nests the options three levels deep inside the steps. Steps tell the reader what to do. The table lets the reader look up one option, its default, and its limits. |
| Usage calculation options, described inside the configuration steps and again in the tracking section | "How Chargebee calculates the usage charge" | Explained once, with one worked example for all three methods. The live example gives a price and a quantity and no result. |
| Defining Plans/Addons as Metered Components | "Create a metered plan or addon" | Same steps. "Metered components" became "metered plan or addon", the words on screen. The two restrictions moved to "What you need before you start" and to a note at the step. |
| Tracking Usage: add usage, view, filter, delete, the billing period rule, the usage report, bulk import, limits | "Add usage to a subscription", "View or delete usage", "Fix usage that is missing from an invoice", "Close a pending invoice", "What you need before you start" | The live section mixes two tasks, one rule, and four limits. Each task has its own steps. The rule became a troubleshooting section, because a customer meets it as "my usage is missing". |
| Closing an invoice in pending status | "Close a pending invoice" | Same steps, with the labels seen on screen. A recording replaces the screenshot. |
| Subscriptions with Metered Components: metered icon, three invoicing options, precedence | "Keep invoices pending for one subscription", and one sentence under "Create a metered plan or addon" | The three options became a table, one row for each option, with the exact labels. |
| Upgrading and downgrading, Canceling | "Effects of subscription changes" | Three prose sections became one table that a reader can scan by change type. The upgrade example is kept with the same figures. |
| Pausing: in-term and out-of-term resumption | "Usage on paused subscriptions" | Five bullets became a table of three situations. The two Chargebee terms are kept so that a search for them finds the section. |
| FAQ: base fee for a metered plan | "Charge a base fee with a usage fee", and a knowledge base article | Promoted to a setup task with steps, a recording, and a worked invoice, because it is a common pricing model and not an edge case. |

Facts restored in this pass. Each one is on the live page and had been dropped or changed during editing:

- The separate steps for manual mode and automated mode, with **Enable**. I did not see these labels on the test site.
- Manual metered billing uses only the invoice display date. This is my reading of the live page's manual mode dialog.
- The flat fee pricing model is not available for metered plans and addons.
- The dialog for closing an invoice lists existing notes, and a note can be removed.
- A subscription with only metered plans and addons is billed at the end of the billing period after an upgrade or downgrade.
- "In-term resumption" and "out-of-term resumption".
- Metered Billing suits businesses that bill at more than one frequency in a single subscription.
- The paused subscription row for a subscription with no usage before the pause is back to the meaning of the live page.

What the rewrite adds that the live page does not have: one worked example for all three calculation methods, an interactive calculator, a troubleshooting section for missing usage, a requirements table, reasons to move to Advanced Usage-Based Billing, two diagrams, three recordings, cross-links between sections, hidden text for each recording and diagram, and this record of what was verified.

Left out on purpose: the live page names two industries as use cases, telecommunication and SaaS with overage charges. The rewrite uses one worked example with numbers in the opening paragraph. Naming industries adds no fact that a reader can act on.

## Corrections

Each correction below was seen on screen in the test site, unless marked otherwise.

| Live page | Rewrite | Evidence |
|---|---|---|
| Click **Metered Billing** | **Metered Billing & Usage Based Billing**, with the two other names sites may show | Test site shows **Usage Based Billing**. Chargebee's Usage-Based Billing overview gives the combined name. |
| Click **Apply** to save | **Apply** appears after a setting changes | Test site. A Draft badge, **Discard**, and **Apply** appear only after a change. |
| Long question-style setting names | **Invoice closing behavior**, **Auto-close delay**, **Invoice display date** | Test site. |
| Override described without a label | **Allow overriding via Chargebee interface** | Test site. |
| Not mentioned | **Auto-close delay** is not shown when you close invoices manually | Test site. |
| **Close this Invoice**, then **Confirm** | **Close this invoice**, then **Proceed** | Test site. I created a pending invoice and closed it. |
| Checkbox text says invoices are in "draft state" | The page uses Pending throughout | The live page contradicts itself. The test site shows Pending. |
| Example mentions only sum and most recent | All three methods listed | The live page's own settings section lists three. |
| The 50-day limit sits under the automatic closing option | Listed as the maximum for **Auto-close delay** | My reading of the live page. Needs confirmation. |

## Verified on screen, no change needed

- The path **Settings** > **Configure Chargebee** > **Billing LogIQ**.
- The default wait of 2 hours, the 10-minute option, and the custom option.
- Both invoice date options.
- The MRR setting.
- The three subscription options under **Invoicing Options**, with exact labels.
- Invoices are created in the Pending status.
- Closing an invoice assigns the invoice number and changes the status to Payment Due.
- **Create Plan** and **Create Addon** on the **Plans** and **Addons** pages.
- The metered option on the addon form. The plan form has no metered option on the test site.
- **Usages** appears in the left navigation of a site that runs Advanced Usage-Based Billing.
- **Usages** is an operation under **Bulk Operation** in **Import & Export Data**.
- The MRR setting is off by default.
- Only Chargebee Support can turn off Advanced Usage-Based Billing. The settings page says so.

## Not verified

The test site runs Advanced Usage-Based Billing, and turning it off needs Chargebee Support. These claims keep the meaning of the live page and need a check by a subject matter expert or on a site that runs Metered Billing.

- The step that chooses manual or automated mode.
- The setting names on a site that runs Metered Billing. The names in the rewrite come from a site that runs Advanced Usage-Based Billing.
- The control that marks a plan or addon as metered. The rewrite describes the control and does not quote a label. On the test site, plans have no such control and addons need a metered feature.
- The usage calculation setting. It is not on the settings page of the test site.
- **Add Usage**, **Usage details**, **Duration**, **All Sources**, and **Delete Usage**. The test site shows a **Usage Summary** section in their place.
- **Refresh** and **View Usage PDF** on a pending invoice. Neither appeared on a pending invoice without usage.
- The Full Access role rule.
- The requirements in "What you need before you start": the future date rule, the closed invoice rule, the permanent metered setting, the pricing models, and the lifetime usage limit.
- Pause, cancel, and upgrade behavior, and the figures in the upgrade example.
- The usage report and its PDF on the Self-Serve Portal.
- The invoice statuses Paid, Not Paid, and Posted after closing. I saw Payment Due only.

## Question for the subject matter expert

The live page says usage counts only for "the previous billing period". Its example then names a current period of June 15 to July 15, usage for May 15 to June 15, and "the July 15 renewal cycle". These do not agree. The rewrite says a pending invoice includes usage dated within the period the invoice covers, with a June 15 renewal as the example. Please confirm.

## Preview

The preview file, task-2-metered-billing-preview.html, has a **Light** and **Dark** switch at the top right. The switch changes the page, both diagrams, and the calculator. It belongs to the preview only. The Markdown page follows the reader's system setting through standard HTML.

## Media

The page uses media only where it shows something the text cannot show as well. Each one shows something the text cannot show as well. I built more and removed the ones that repeated the text.

| File | Type | Why it is on the page | Source |
|---|---|---|---|
| metered-billing-cycle.png | Diagram | Shows the three phases of the cycle, who acts in each phase, and the invoice status. A hidden description below the diagram says the same in text. | Drawn from the page content, in the colors of the test site. |
| metered-billing-cycle-dark.png | Diagram | The same diagram for readers who use dark mode. The page picks the right file with a `picture` element. | Drawn by the same script with a dark palette. |
| usage-charge-calculator.html | Interactive calculator | The reader picks a method, changes the usage under each bar, and sees the charge update. Each method card shows its own charge. "Try it" buttons load four situations, such as one large spike or usage reported after the period. | Mine. Per unit pricing only. Compares usage dates by day. Uses the navy, blue, and orange of the Chargebee interface. Follows the reader's light or dark setting. |
| metered-billing-settings.gif | Screen recording | Shows the settings and what changes when you close invoices manually. | Test site. Ends on an unsaved draft. No setting was saved. |
| close-pending-invoice.gif | Screen recording | Shows the invoice go from Pending to Payment Due when it is closed. | Test site. I closed a test invoice of $16.00 for a sample customer. Names and ids are masked. |
| usage-dates-on-invoice.png and its dark version | Diagram | Shows which usage an invoice includes, under "Fix usage that is missing from an invoice". | Drawn by me from the rule on the live page. A recording is not possible here: the test site has no **Add Usage**, no usage list, and no **Refresh** on a pending invoice. |
| create-metered-addon.gif | Screen recording | Shows where the metered option sits on the addon form. | Test site. The recording stops before **Create**, so no addon was saved. The test site runs Advanced Usage-Based Billing, so a line about metered features appears under the option. A site on Metered Billing may not show that line. The plan form on the test site has no metered option, so there is no recording for plans. |
| attach-metered-addon.gif | Screen recording | Shows where a metered addon is attached to the base fee plan, under "Charge a base fee with a usage fee". | Test site. The recording stops before **Add**, so nothing was attached. The addon shown is a sample addon that is not metered, renamed on screen, because the test site has no metered addon. The steps are the same. |
| usage-on-paused-subscription.png and its dark version | Diagram | Shows the two pause situations as two bars, under "Usage on paused subscriptions". Each block is labelled Active or Paused and gives one example usage date with its result. The example uses days of one month, from the 1st to the next 1st, so the reader has no month names to track. The table below it keeps the rules as text. | Drawn by me from the pause rules on the live page. The dates are my example. |
| upgrade-from-metered-plan.png and its dark version | Diagram | Shows the upgrade example as a timeline with the two invoices, under "Effects of subscription changes". The numbers are from Chargebee's page. |
| subscription-invoicing-options.png | Screenshot | Shows the three options with their exact labels. | Test site. |
| add-usage-dialog.png | Screenshot | Shows the fields of the **Add Usage** dialog. | Chargebee's own screenshot from the live page, unchanged. My test site runs Advanced Usage-Based Billing and has no **Add Usage** button, so I could not capture it. The capture is dated 2023 and needs a fresh one. |
| usage-details-list.png | Screenshot | Shows the filters and where to delete a usage record. | Chargebee's own screenshot from the live page, unchanged, with its red highlights. The filter reads "All sources" in the capture and "All Sources" in the live page text. Needs confirmation and a fresh capture. |

The screenshots are at Retina resolution with the account, customer, and record names masked and the test site banner hidden. Each screenshot has black highlights on the controls that the step names. The GIF has a text transcript and the diagram has a text description. Both sit in an HTML comment directly below the media. A comment does not show on the rendered page, and it stays in the Markdown source for a pipeline that ingests the source. A pipeline that removes comments before ingestion does not see it, so I would confirm how the documentation assistant ingests pages. The calculator is linked and embedded. A pulsing "Try it" marker invites the reader to change the numbers. The pulse stops after the first interaction and when the reader has asked the system to reduce motion. A one-line script sets the height of the frame to fit the calculator. A Markdown viewer that removes scripts shows the frame at a fixed height. A Markdown viewer that removes embedded frames still shows the link.

## Retrieval check

Each question should be answered by one section, read alone.

| Customer question | Section that answers it |
|---|---|
| What is Metered Billing? | Opening paragraph |
| Should I use Metered Billing or Advanced Usage-Based Billing? | Move to Advanced Usage-Based Billing |
| Why is usage missing from my invoice? | Fix usage that is missing from an invoice |
| Why are my invoices pending? | How Metered Billing works |
| What is the difference between manual and automated metered billing? | Choose manual or automated mode |
| How does Chargebee calculate the usage charge? | How Chargebee calculates the usage charge |
| How long does Chargebee wait before it closes an invoice? | Site settings |
| Who can add usage? | What you need before you start |
| Can I change a metered plan back to non-metered? | Create a metered plan or addon |
| What happens to usage when a subscription is paused? | Usage on paused subscriptions |
| How do I charge a base fee plus usage? | Charge a base fee with a usage fee |

Result: eleven of eleven questions map to one section. This is a manual check of structure. I did not run the page through a retrieval system.

## Tools and how I used them

- Claude Code (Anthropic) as the working assistant. It read the live page, ran the audit, drove the test site, and drafted the rewrite from the verified claim list.
- Claude in Chrome to open the test site and test settings, the subscription form, and the invoice flow.
- A screen recorder and ffmpeg for the settings GIF.
- Python (Pillow) to annotate the screenshots and to draw the cycle diagram.
- HTML and JavaScript for the usage charge calculator.
- My part: the scope decision, the rule that a label is written only as seen on screen, the choice of Diátaxis, and the review of each claim and flag.

## What I would do next

- Confirm the unverified list on a site that runs Metered Billing.
- Split the page into four pages under one parent, each with one job: an overview (how Metered Billing works, the two modes, the usage calculation, when to move to Advanced Usage-Based Billing), a setup page, a billing page (add usage, view or delete usage, close an invoice, fix missing usage), and a reference page (site settings, subscription changes, paused subscriptions, what you need before you start). I kept one page here because the task is to rewrite this page, and a split changes URLs, redirects, and the sidebar, which needs the docs team. The headings and cross-links are written so that each section can move to its own page without a rewrite.
- Replace the two screenshots taken from the live page (the dialog for adding usage, and the usage list) with new captures from a site that runs Metered Billing, including the open **Delete Usage** menu.
- Add a screenshot of the metered option on the plan or addon page from a site that runs Metered Billing.
- Add the page to the Usage Based Billing sidebar if it is not listed there. I did not find it listed, but I did not expand the sidebar by hand.
- Run the eleven questions through the documentation assistant and compare the answers.
