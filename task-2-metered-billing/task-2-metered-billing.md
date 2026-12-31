# Metered Billing

Metered Billing lets you bill a customer for the amount they used in a billing period, instead of a fixed price. You record how much the customer used, and Chargebee turns that usage into the charge on the invoice.

For example, a cloud storage company charges $10.45 for each GB. A customer who stores 250 GB in June gets a June invoice of $2,612.50. This model is also called usage-based or consumption-based billing.

To use Metered Billing, you [mark a plan or addon as metered](#create-a-metered-plan-or-addon), [add usage to the subscription](#add-usage-to-a-subscription), and Chargebee [calculates the usage charge](#how-chargebee-calculates-the-usage-charge) before the invoice closes.

> For raw usage events and high usage volumes, Chargebee recommends [Advanced Usage-Based Billing](https://www.chargebee.com/docs/billing/2.0/usage-based-billing/understanding-usages), the newer usage billing option. To compare the two options, see [Move to Advanced Usage-Based Billing](#move-to-advanced-usage-based-billing).

## How Metered Billing works

Metered Billing has four stages. You do the first stage once. The other three repeat in every billing period:

1. You set up Metered Billing: [enable and configure it](#enable-and-configure-metered-billing) for your site, and [create a metered plan or addon](#create-a-metered-plan-or-addon).
2. You [add usage](#add-usage-to-a-subscription) to the subscription for the billing period.
3. When the billing period ends and the subscription renews, Chargebee creates the invoice in the Pending status and holds it. Chargebee [calculates the usage charge](#how-chargebee-calculates-the-usage-charge) from the usage dated within that billing period.
4. The invoice closes, either automatically after the [auto-close delay](#site-settings) or when you [close the invoice](#close-a-pending-invoice). Chargebee then assigns the invoice number, sends the invoice to the customer, and starts payment collection.

The diagram shows stages 2 to 4 on a timeline:

<picture>
  <source srcset="metered-billing-cycle-dark.png" media="(prefers-color-scheme: dark)">
  <img src="metered-billing-cycle.png" alt="Timeline of Metered Billing in three phases: the billing period, the wait while the invoice is pending, and the closed invoice. Each phase shows what Chargebee does, what you do, and the invoice status.">
</picture>

<!--
Description of the diagram: The diagram shows Metered Billing in three phases. During the billing period there is no invoice yet, and you can add usage as the customer uses your product. During the auto-close delay the invoice is in the Pending status: Chargebee creates the invoice and calculates the usage charge, and you add or review the usage of the period that ended. After the invoice closes, Chargebee assigns the invoice number and starts payment collection, and the status changes to Payment Due, Paid, Not Paid, or Posted.
-->

Chargebee can also create pending invoices for subscriptions that have no metered plan or addon. This gives you time to add charges before the customer receives the invoice. See [Keep invoices pending for one subscription](#keep-invoices-pending-for-one-subscription).

## Choose manual or automated mode

Metered Billing has two modes. Both create invoices in the Pending status. The modes differ in who adds the charges and who closes the invoice:

| Mode | Who adds the charges | Who closes the invoice |
|---|---|---|
| Manual metered billing | You add all applicable charges to the pending invoice. | You close the invoice. |
| Automated metered billing | Chargebee calculates the charges from the usage you add to the subscription. | Chargebee closes the invoice after the auto-close delay, or you close the invoice. |

You choose the mode when you [enable and configure Metered Billing](#enable-and-configure-metered-billing).

## How Chargebee calculates the usage charge

In automated metered billing, Chargebee turns the usage records of a billing period into one billable quantity. Chargebee then prices that quantity with the pricing model of the plan or addon. You choose the usage calculation method in the [site settings](#site-settings), and you can allow a different method for a specific metered plan or addon.

You can choose one of three methods:

| Method | Billable quantity |
|---|---|
| **Sum of All Usage** | Total of all usage records in the billing period. |
| **Most Recent Usage** | Usage record with the latest usage date. Chargebee compares the usage date and time, not the time you added the record. |
| **Max Usage** | Largest usage record in the billing period. |

For example, a metered plan costs $10.45 per GB on the per unit pricing model. In one billing period, you add three usage records: 60 GB dated June 11, 110 GB dated June 12, and 80 GB dated June 15. The charge depends on the method:

| Method | Billable quantity | Usage charge |
|---|---|---|
| **Sum of All Usage** | 60 + 110 + 80 = 250 GB | 250 × $10.45 = $2,612.50 |
| **Most Recent Usage** | 80 GB, the June 15 record | 80 × $10.45 = $836.00 |
| **Max Usage** | 110 GB, the June 12 record | 110 × $10.45 = $1,149.50 |

**Try it:** change the numbers in the usage charge calculator and watch the usage charge update. Select a method, change the usage records, the price, or the billing period, or select one of the ready-made situations.

<iframe id="usage-calc" src="usage-charge-calculator.html" title="Usage charge calculator" width="100%" height="620" scrolling="no" loading="lazy"></iframe>
<script>addEventListener("message",function(e){var f=document.getElementById("usage-calc");if(f&&e.data&&e.data.usageCalcHeight)f.style.height=e.data.usageCalcHeight+"px"})</script>

## What you need before you start

To bill a subscription by usage, you need:

| What you need | Requirement | Description |
|---|---|---|
| Full Access role | Required | Lets you [add usage](#add-usage-to-a-subscription). Custom roles do not include this permission. See [Users and roles](https://www.chargebee.com/docs/billing/2.0/site-configuration/account_settings). |
| Metered plan or addon | Required | Carries the usage charge on the subscription. See [Create a metered plan or addon](#create-a-metered-plan-or-addon). |
| Pricing model | Required | Per unit, tiered, volume, or stairstep. The flat fee pricing model is for plans and addons that are not metered. To charge a fixed fee with usage, see [Charge a base fee with a usage fee](#charge-a-base-fee-with-a-usage-fee). |
| Usage date | Required | Today or an earlier date, within the billing period that the invoice covers.<br />Example: June 12 for an invoice that covers June 1 to June 30. |
| Usage timing | Required | Add the usage of a billing period before the invoice for that billing period closes. After the invoice closes, the usage on the invoice is final. See [Close a pending invoice](#close-a-pending-invoice). |
| Higher usage volume | Optional | Each subscription can hold a set amount of usage over its lifetime. To find the limit for your site or to request an increase, [contact Chargebee Support](https://www.chargebee.com/docs/billing/2.0/kb/getting-started/how-to-contact-chargebees-support-team). |

## Set up Metered Billing

Set up Metered Billing once for your site, then mark the plans and addons that you bill by usage.

### Enable and configure Metered Billing

You enable Metered Billing once for your site, and the settings apply to every subscription. To override invoice closing for one subscription, see [Keep invoices pending for one subscription](#keep-invoices-pending-for-one-subscription).

To enable and configure Metered Billing:

1. Go to **Settings** > **Configure Chargebee** > **Billing LogIQ**.
2. Under **Billing & Invoices**, select **Metered Billing & Usage Based Billing**. Some sites show this option as **Metered Billing** or **Usage Based Billing**.
3. Choose [manual or automated metered billing](#choose-manual-or-automated-mode):
   - For manual metered billing, select **Enable** next to the manual mode, turn on the mode, and choose the invoice display date.
   - For automated metered billing, select **Enable** next to the automated mode, and then set each option described in [Site settings](#site-settings).
4. Select **Apply**. **Apply** appears after you change a setting.

![Recording of the settings page: the auto-close delay list, the invoice display date list, the override option, and the invoice closing behavior list](metered-billing-settings.gif)

<!--
Transcript of the recording:
1. The Auto-close delay list opens and shows 10 Minutes, 30 Minutes, 2 Hours, 5 Hours, and Custom.
2. The Invoice display date list opens and shows Date of invoice generation and Date of closing invoice.
3. The options menu next to Invoice closing behavior opens and shows Allow overriding via Chargebee interface.
4. The Invoice closing behavior list opens and Manually close invoices is selected.
5. The Auto-close delay setting is no longer shown. Discard and Apply appear at the top of the page.
-->

### Create a metered plan or addon

Mark a plan or addon as metered when you want to bill the plan or addon by usage. A metered plan or addon is also called a metered component. You can keep metered and non-metered plans and addons on the same site.

To create a metered plan or addon:

1. Go to **Product Catalog** > **Plans** or **Product Catalog** > **Addons**.
2. Select **Create Plan** or **Create Addon**. To change an existing plan or addon, open the plan or addon and edit it.
3. Enter the plan or addon details.
4. Select the option that marks the plan or addon as metered.
5. Optional: choose a [usage calculation method](#how-chargebee-calculates-the-usage-charge) for this plan or addon. This choice is available when your site allows a different method for a plan or addon.
6. Select **Create**.
7. Define the price points. See [Defining price points for a plan](https://www.chargebee.com/docs/billing/2.0/product-catalog/plans#defining-price-points-for-plan).

![Recording of the addon creation form: the addon details, the metered addon option selected, and the Create button](create-metered-addon.gif)

<!--
Transcript of the recording:
1. On the Create a New Addon page, the user enters the addon details, such as the internal name. Chargebee fills in the addon ID.
2. The user scrolls down and selects the option that marks the addon as metered.
3. The Create button is highlighted. The user selects Create and then defines the price.
-->

When you add a plan or addon to a subscription, a metered icon marks each metered plan and addon in the list.

> ⚠️ The metered setting of a plan or addon is permanent. After you select **Create**, the plan or addon stays metered, so decide before you create it.

### Charge a base fee with a usage fee

Use a plan for the base fee and a metered addon for the usage when you want one invoice to carry both. This is the setup for overage charges, where a customer pays a fixed fee and then pays for usage above what the fee includes. A metered plan bills by usage only, so the base fee sits on a plan that is not metered.

To charge a base fee with a usage fee:

1. [Create a plan](#create-a-metered-plan-or-addon) that is not metered. Use the flat fee pricing model, and set the base fee as the price.
2. [Create a metered addon](#create-a-metered-plan-or-addon) for the usage.
3. Open the plan. Under **Applicable Addons and Charges**, select **Attach** > **Addons**.
4. In **Addon**, choose the metered addon.
5. In **Applicability**, choose **Mandatory**. Chargebee then adds the addon to every subscription created for the plan. See [Applicable addons and charges](https://www.chargebee.com/docs/billing/2.0/product-catalog/applicable-addons-charges).
6. Select **Add**.
7. [Add usage](#add-usage-to-a-subscription) to the subscription for the addon.

![Recording of a plan page: the Attach menu under Applicable Addons and Charges, an addon chosen in the Addon field, and Mandatory chosen in the Applicability field](attach-metered-addon.gif)

<!--
Transcript of the recording:
1. On the plan page, under Applicable Addons and Charges, the user selects Attach and then Addons.
2. In the Addon field, the user chooses the addon.
3. In the Applicability field, the user chooses Mandatory. The Quantity and Billing Cycles fields appear, and the Add button becomes available.
-->

For example, a plan has a base fee of $100 for each month, and its metered addon costs $10.45 per GB. In one billing period, the customer uses 80 GB:

| Invoice line | Calculation | Amount |
|---|---|---|
| Plan, base fee | Fixed price | $100.00 |
| Metered addon, usage charge | 80 GB × $10.45 | $836.00 |
| Invoice total | | $936.00 |

## Bill a subscription for usage

When a subscription contains a metered plan or addon, you add usage for each billing period, and the invoice closes with the usage charge. In each billing period, you [add usage](#add-usage-to-a-subscription), [review the usage](#view-or-delete-usage), and [close the invoice](#close-a-pending-invoice). To hold the invoices of one subscription only, see [Keep invoices pending for one subscription](#keep-invoices-pending-for-one-subscription).

### Add usage to a subscription

You can add usage to a subscription in three ways:

- In the Chargebee interface, when you add a few usage records manually.
- With the **Usages** operation in [Bulk Operations](https://www.chargebee.com/docs/billing/2.0/data-operations/bulk-operations), when you add usage for many subscriptions at once.
- With the [Usages API](https://apidocs.chargebee.com/docs/api/usages), when your system reports usage automatically.

For the role and the usage dates that Chargebee accepts, see [What you need before you start](#what-you-need-before-you-start).

To add usage in the Chargebee interface:

1. Open the subscription details page.
2. Select **Add Usage**.
3. In **Date and time**, enter the date and time of the usage.
4. In **Plans and Addons**, select the metered plan or addon.
5. In **Quantity**, enter the number of units.
6. Optional: select **Add a note** and enter a note.
7. Select **Add**.

<img src="add-usage-dialog.png" alt="Add Usage dialog with the Date and time, Plans and Addons, and Quantity fields" width="680">

<!--
Description of the screenshot: Add Usage dialog with the Date and time, Plans and Addons, and Quantity fields.
-->

The subscription details page shows the usage for each metered plan or addon. To see each usage record, see [View or delete usage](#view-or-delete-usage).

### View or delete usage

You can see every usage record of a metered subscription and delete a record that is wrong.

To view or delete usage:

1. On the subscription details page, select **Usage details**.
2. Filter the list with **Duration** and **All Sources**.
3. To remove a usage record, select the ellipsis icon of the record, and then select **Delete Usage**.

<img src="usage-details-list.png" alt="Usage list of a metered plan with the date range and source filters highlighted, and a label that marks the ellipsis icon that opens Delete Usage" width="852">

<!--
Description of the screenshot: Usage list of a metered plan with the date range and source filters highlighted, and a label that marks the ellipsis icon that opens Delete Usage.
-->

### Close a pending invoice

When your site closes invoices manually, an invoice stays in the Pending status until you close it. When your site closes invoices automatically, you can also close an invoice before the [auto-close delay](#site-settings) ends. Close the invoice after you add all usage for the billing period, because the usage on a closed invoice is final.

To close a pending invoice:

1. Go to **Invoices & Credit Notes** and open the pending invoice.
2. Select **Refresh** to update the usage charges.
3. Optional: select **View Usage PDF** to see the usage breakdown.
4. Under **Invoice Actions**, select **Close this invoice**.
5. Optional: review the notes in the dialog. You can remove a note that the invoice already has and add a note for the customer. A note that you add appears first under **Invoice Notes** on the invoice. You can also add a comment for internal reference.
6. Select **Proceed**.

![Recording of a pending invoice being closed: the Pending status, Close this invoice, the Close invoice dialog, and the Payment Due status](close-pending-invoice.gif)

<!--
Transcript of the recording:
1. The invoice shows the Pending status. The invoice waits for usage.
2. Under Invoice Actions, the user selects Close this invoice. The Close invoice dialog opens with an optional note field.
3. The user selects Proceed.
4. The invoice status changes to Payment Due and Chargebee assigns the invoice number.
-->

After you close the invoice, Chargebee does the following:

- Assigns the next number in your invoice number sequence.
- Changes the invoice status from Pending to Payment Due, Paid, Not Paid, or Posted, and starts payment collection.
- Creates a usage report from the usage records of the billing period. You can email the report to the customer with the invoice. Customers can also download the report as a PDF from the [Self-Serve Portal](https://www.chargebee.com/docs/billing/2.0/hosted-capabilities/hosted-portal), the page where customers manage their own subscriptions.

### Keep invoices pending for one subscription

To control pending invoices for one subscription, use the options under **Invoicing Options** when you create the subscription. For the settings that apply to every subscription, see [Site settings](#site-settings).

**Invoicing Options** has three options for pending invoices:

| Option | Description |
|---|---|
| **Do not auto-close invoices** | Keeps the invoices of this subscription in the Pending status until you close them. Available when your site closes invoices automatically and **Allow overriding via Chargebee interface** is on. |
| **Generate all renewal invoices in pending state** | Creates every renewal invoice in the Pending status, even when the subscription has no metered plan or addon. The first invoice is not included. The invoices close automatically or manually, based on your site settings. |
| **Also generate first invoice in pending state** | Creates the first invoice of the subscription in the Pending status, along with the renewal invoices. Select this option when you need to add or import earlier usage to the first billing period. |

<img src="subscription-invoicing-options.png" alt="Three pending invoice options under Invoicing Options on the subscription creation page" width="680">

<!--
Description of the screenshot: Three pending invoice options under Invoicing Options on the subscription creation page.
-->

When **Do not auto-close invoices** is set in more than one place, Chargebee applies the setting in this order: the subscription first, then the customer record, then the site.

## Fix usage that is missing from an invoice

An invoice bills only the usage dated within its billing period. Usage with a date outside that billing period is left out.

For example, an invoice covers May 15 to June 15. Usage dated June 12 is on the invoice. Usage dated June 18 goes on the next invoice.

<picture>
  <source srcset="usage-dates-on-invoice-dark.png" media="(prefers-color-scheme: dark)">
  <img src="usage-dates-on-invoice.png" alt="Timeline of a billing period from May 15 to June 15. Usage dated May 28 and June 12 is billed. Usage dated May 10 is not on this invoice, and usage dated June 18 is on the next invoice.">
</picture>

<!--
Description of the diagram: The invoice created at the June 15 renewal covers the billing period from May 15 to June 15. A usage record of 60 GB dated May 28 and a usage record of 110 GB dated June 12 are inside the billing period and are billed. A usage record of 40 GB dated May 10 is before the billing period and is not on this invoice. A usage record of 80 GB dated June 18 is after the billing period and is on the next invoice.
-->

To find and fix the missing usage:

1. Open the usage list of the subscription. See [View or delete usage](#view-or-delete-usage).
2. Compare the date of the usage record with the billing period of the invoice.
3. If the usage date is wrong, delete the usage record and [add the usage](#add-usage-to-a-subscription) again with the correct date.
4. Open the pending invoice and select **Refresh** to update the usage charges.

Make these changes before the invoice closes. If the subscription was paused, see [Usage on paused subscriptions](#usage-on-paused-subscriptions).

## Site settings

To open the site settings for Metered Billing, see [Enable and configure Metered Billing](#enable-and-configure-metered-billing). Manual metered billing uses only the invoice display date. Automated metered billing uses all of these settings:

| Setting | Description | Options and limits |
|---|---|---|
| **Invoice closing behavior** | Determines who closes a pending invoice at the end of a billing period. | Choose who closes the invoice.<br />**Automatically close invoices**: Chargebee processes the usage, closes the invoice, and sends it to the customer.<br />**Manually close invoices**: you add or review charges and close the invoice. |
| **Allow overriding via Chargebee interface** | Lets users turn off automatic closing for a specific customer or subscription. See [Keep invoices pending for one subscription](#keep-invoices-pending-for-one-subscription). | Choose on or off. This setting is in the options menu next to **Invoice closing behavior**.<br />**On**: users can turn off automatic closing for a customer or subscription.<br />**Off**: every invoice follows the site setting. |
| **Auto-close delay** | Sets the wait time before a pending invoice closes. Use this time to add or review charges. | Choose a listed duration or enter a custom duration. This setting is not shown when you close invoices manually.<br />**Default**: 2 hours<br />**Minimum**: 10 minutes<br />**Maximum**: 50 days |
| **Invoice display date** | Sets the date that appears on the invoice. | Choose one date.<br />**Date of closing invoice**: the date the invoice closes.<br />**Date of invoice generation**: the date the subscription renews and the pending invoice is created. |
| Usage calculation method | Sets the method that turns usage records into a billable quantity. | Choose one method. You can allow a different method for a specific metered plan or addon. For what each method bills, see [How Chargebee calculates the usage charge](#how-chargebee-calculates-the-usage-charge).<br />**Sum of All Usage**<br />**Most Recent Usage**<br />**Max Usage** |
| **Include metered plans and addons in MRR calculations** | Includes metered plans and addons in monthly recurring revenue (MRR) in reports and analytics. | Choose whether usage counts toward MRR.<br />**On**: metered plans and addons count toward MRR.<br />**Off**: metered plans and addons do not count toward MRR. This is the default. |

## Effects of subscription changes

A change to a subscription affects metered and non-metered plans and addons differently. For a subscription that contains only metered plans and addons, the last column applies. Chargebee bills each part of the subscription as follows:

| Change | Non-metered plans and addons | Metered plans and addons |
|---|---|---|
| Upgrade or downgrade | [Prorated](https://www.chargebee.com/docs/billing/2.0/subscriptions/proration) charge is invoiced immediately. Prorated means charged only for the part of the billing period that is used. | Usage is billed at the end of the billing period. No usage is invoiced at the time of the change. |
| Cancellation, immediate or scheduled | Prorated charge is invoiced at cancellation. | Usage added up to the cancellation is billed on the same invoice. You can add usage while the subscription is active. |
| Pause | Not affected by Metered Billing. | Usage dated within the paused period is not billed. Usage dated within the active period is billed. See [Usage on paused subscriptions](#usage-on-paused-subscriptions). |

For example, a subscription runs from the 1st to the 31st. On the 15th, the customer upgrades from metered Plan-A to non-metered Plan-B and removes a non-metered addon:

<picture>
  <source srcset="upgrade-from-metered-plan-dark.png" media="(prefers-color-scheme: dark)">
  <img src="upgrade-from-metered-plan.png" alt="Timeline of a subscription from the 1st to the 31st. Metered Plan-A with $100 of usage runs until the upgrade on the 15th, and non-metered Plan-B, which costs $200, runs from the 15th. The invoice on the 15th has a prorated charge of $100 for Plan-B and a credit of $25 for the removed addon. The invoice on the 31st has $100 of Plan-A usage.">
</picture>

<!--
Description of the diagram: A subscription runs from the 1st to the 31st. It contains metered Plan-A with $100 of usage and a non-metered addon that costs $50. On the 15th, the customer upgrades to non-metered Plan-B, which costs $200 for a full billing period, and removes the addon. The invoice on the 15th contains a prorated charge of $100 for Plan-B and a credit of $25 for the removed addon. No usage is on that invoice. The invoice on the 31st, when the subscription renews, contains the $100 of Plan-A usage.
-->

For cancellation settings, see [Cancel a subscription](https://www.chargebee.com/docs/billing/2.0/subscriptions/cancellations). For subscriptions on one invoice, see [Consolidated invoicing and Metered Billing](https://www.chargebee.com/docs/billing/2.0/invoices-credit-notes-and-quotes/consolidated-invoicing#consolidated-invoicing-and-metered-billing).

## Usage on paused subscriptions

When you pause a subscription that contains a metered plan or addon, Chargebee bills usage only for the days the subscription was active. Usage dated within the paused period is not billed.

Chargebee uses two terms for when a paused subscription resumes:

- In-term resumption: the subscription resumes before the billing period ends.
- Out-of-term resumption: the subscription is still paused when the billing period ends, and resumes after the renewal date.

For example, a monthly subscription renews on the 1st and is paused on the 10th:

<picture>
  <source srcset="usage-on-paused-subscription-dark.png" media="(prefers-color-scheme: dark)">
  <img src="usage-on-paused-subscription.png" alt="Two bars for a monthly subscription that renews on the 1st. In the first bar, the subscription is active from the 1st, paused from the 10th to the 20th, and active again until the renewal: usage dated the 5th and the 25th is billed, and usage dated the 15th is not billed. In the second bar, the subscription is active from the 1st, paused from the 10th, and still paused at the renewal: usage dated the 5th is billed, and usage dated the 15th is not billed.">
</picture>

<!--
Description of the diagram: The example is a monthly subscription that renews on the 1st, when the invoice is created. In the first bar, an in-term resumption, the subscription is active from the 1st, paused on the 10th, and resumed on the 20th. Usage dated the 5th and usage dated the 25th are billed. Usage dated the 15th, inside the paused period, is not billed. In the second bar, an out-of-term resumption, the subscription is active from the 1st, paused on the 10th, and still paused when the billing period ends at the renewal on the 1st. Usage dated the 5th is billed. Usage dated the 15th, inside the paused period, is not billed. The dates are examples.
-->

What you can do with usage while the subscription is paused depends on whether the subscription had usage before the pause:

| Situation | What you can do | What is billed |
|---|---|---|
| In-term resumption: subscription is paused and had usage before the pause | Add usage dated before the pause. **Add Usage** stays available. | Usage dated before the pause. |
| In-term resumption: subscription is paused and had no usage before the pause | Usage details and **Add Usage** are unavailable for the paused period. | No usage for the paused period. |
| Out-of-term resumption: subscription is still paused when the billing period ends | No action is needed. | Usage dated within the active period is added to the invoice automatically. |

To pause or resume a subscription, see [Pause a subscription](https://www.chargebee.com/docs/billing/2.0/subscriptions/pause-subscription).

## Move to Advanced Usage-Based Billing

Advanced Usage-Based Billing is the newer usage billing option in Chargebee. Metered Billing suits businesses that send aggregated usage, handle low usage volumes, and bill at more than one frequency in a single subscription. Use this table to decide whether to stay on Metered Billing or move:

| Stay on Metered Billing when | Move to Advanced Usage-Based Billing when |
|---|---|
| You send Chargebee usage that your system already added up. | You want to send raw usage events and let Chargebee add them up. |
| Your usage volume is low. | Your usage volume is high. Metered Billing limits the usage that one subscription can hold over its lifetime. |
| One of the three [usage calculation methods](#how-chargebee-calculates-the-usage-charge) fits your pricing. | You need included usage, prepaid credits, or a mix of included and pay-as-you-go usage. |
| You [add usage](#add-usage-to-a-subscription) in the Chargebee interface, with a bulk operation, or through the API. | You also want to load usage from Amazon S3, or you want alerts when usage reaches a threshold. |

For the full feature list, see [Understanding Usage-Based Billing](https://www.chargebee.com/docs/billing/2.0/usage-based-billing/understanding-usages).

The way you move depends on your mode:

- From manual metered billing, turn off manual metered billing, and then enable Advanced Usage-Based Billing. You can do this yourself.
- From automated metered billing, [contact Chargebee Support](https://www.chargebee.com/docs/billing/2.0/kb/getting-started/how-to-contact-chargebees-support-team) to migrate your site.

After you enable Advanced Usage-Based Billing, only Chargebee Support can turn it off. Try Advanced Usage-Based Billing on a test site first. See [Setting up Advanced Usage-Based Billing](https://www.chargebee.com/docs/billing/2.0/usage-based-billing/setting-up-usage-based-billing).

## Knowledge base articles

Answers to questions that customers ask about Metered Billing, in three groups. Select a question to open the answer.

### Frequently asked questions

Short answers to common questions.

<details id="why-is-my-invoice-in-the-pending-status">
<summary>Why is my invoice in the Pending status?</summary>

A subscription that contains a metered plan or addon creates its invoice in the Pending status, so that you can add usage before the invoice closes. Chargebee sends the invoice and starts payment collection after the invoice closes. See [How Metered Billing works](#how-metered-billing-works). To send a pending invoice now, see [Close a pending invoice](#close-a-pending-invoice).

</details>

<details id="what-is-the-difference-between-manual-and-automated-metered-billing">
<summary>What is the difference between manual and automated metered billing?</summary>

In manual metered billing, you add the charges to each pending invoice and close the invoice. In automated metered billing, Chargebee calculates the charges from the usage you add and can close the invoice after the auto-close delay. See [Choose manual or automated mode](#choose-manual-or-automated-mode).

</details>

<details id="how-long-does-chargebee-wait-before-it-closes-a-pending-invoice">
<summary>How long does Chargebee wait before it closes a pending invoice?</summary>

Chargebee waits 2 hours by default. You can set the auto-close delay from 10 minutes to 50 days. See [Site settings](#site-settings).

</details>

<details id="who-can-add-usage">
<summary>Who can add usage?</summary>

Users with the Full Access role can add usage. Custom roles do not include this permission. See [What you need before you start](#what-you-need-before-you-start).

</details>

<details id="can-i-change-a-metered-plan-back-to-non-metered">
<summary>Can I change a metered plan back to non-metered?</summary>

No. The metered setting of a plan or addon is permanent, so decide before you create the plan or addon. See [Create a metered plan or addon](#create-a-metered-plan-or-addon).

</details>

### How to

Steps for a task.

<details id="how-do-i-turn-on-metered-billing-and-which-mode-do-i-pick">
<summary>How do I turn on Metered Billing, and which mode do I pick?</summary>

Pick the mode by who calculates the charges. For a comparison of the two modes, see [Choose manual or automated mode](#choose-manual-or-automated-mode).

To turn the mode on, go to **Settings** > **Configure Chargebee** > **Billing LogIQ**, open the Metered Billing settings, and select **Enable** next to the mode. For the full steps, see [Enable and configure Metered Billing](#enable-and-configure-metered-billing). Chargebee's article is [Configuring metered billing](https://www.chargebee.com/docs/billing/2.0/kb/ubb/configuring-metered-billing-pc-20).

</details>

<details id="how-do-i-charge-a-monthly-fee-plus-usage">
<summary>How do I charge a monthly fee plus usage?</summary>

Put the monthly fee on a plan and the usage on a metered addon. A metered plan bills by usage only, so the monthly fee needs a flat fee plan that is not metered. Attach the metered addon to the plan as a mandatory addon, and add usage for the addon. The invoice amount is the monthly fee plus the addon price multiplied by the usage.

To bill usage with no monthly fee, create a metered plan, add usage, and close the invoice.

For the steps, a recording, and a worked invoice, see [Charge a base fee with a usage fee](#charge-a-base-fee-with-a-usage-fee). Chargebee's article is [How to set metered billing for a plan with or without a base fee](https://www.chargebee.com/docs/billing/2.0/kb/ubb/how-to-set-metered-billing-for-a-plan-with-base-feewithout-base-fee-pc-20).

</details>

### Troubleshooting

Causes and fixes for a problem.

<details id="my-customers-invoice-is-stuck-in-pending-how-do-i-send-it">
<summary>My customer's invoice is stuck in Pending. How do I send it?</summary>

An invoice in the Pending status is waiting for usage. Chargebee sends the invoice and starts payment collection only after the invoice closes. One of these reasons keeps the invoice pending:

| Reason | Where to look |
|---|---|
| Subscription contains a metered plan or addon | Subscription details page. Every invoice of the subscription starts in the Pending status. |
| Your site closes invoices manually | **Invoice closing behavior** in the [site settings](#site-settings). |
| Auto-close delay has not ended | **Auto-close delay** in the site settings. The delay can be up to 50 days. |
| Subscription has its own pending invoice option | **Invoicing Options** on the subscription, set when the subscription was created. See [Keep invoices pending for one subscription](#keep-invoices-pending-for-one-subscription). |

To send the invoice now:

1. Add all usage for the billing period. See [Add usage to a subscription](#add-usage-to-a-subscription).
2. Open the pending invoice and select **Refresh**.
3. Under **Invoice Actions**, select **Close this invoice**, and then select **Proceed**.

To have Chargebee close future invoices for you, set **Invoice closing behavior** to **Automatically close invoices** and choose an **Auto-close delay** that gives you enough time to add usage.

</details>

<details id="i-added-usage-but-the-invoice-amount-did-not-change-why">
<summary>I added usage, but the invoice amount did not change. Why?</summary>

Chargebee bills a usage record only when the record belongs to the billing period of the invoice and the invoice is still pending. Go through these causes in order:

| Cause | What to do |
|---|---|
| Invoice still shows the earlier amount | Open the pending invoice and select **Refresh**. |
| Usage date is outside the billing period of the invoice | Delete the usage record and add it again with a date inside the billing period. See [Fix usage that is missing from an invoice](#fix-usage-that-is-missing-from-an-invoice). |
| Usage date is inside a paused period | Usage dated within a paused period is not billed. See [Usage on paused subscriptions](#usage-on-paused-subscriptions). |
| Usage calculation method uses a different usage record | With **Most Recent Usage** or **Max Usage**, one usage record sets the charge. See [The invoice bills only one of my usage records. Why?](#the-invoice-bills-only-one-of-my-usage-records-why) |
| Your site uses manual metered billing | In manual metered billing, you add the charges to the pending invoice yourself. See [Choose manual or automated mode](#choose-manual-or-automated-mode). |
| Invoice is already closed | Usage on a closed invoice is final. Add the usage of a billing period before its invoice closes. |

</details>

<details id="the-invoice-bills-only-one-of-my-usage-records-why">
<summary>The invoice bills only one of my usage records. Why?</summary>

The usage calculation method of your site, or of the plan or addon, decides which usage records Chargebee bills. **Sum of All Usage** adds every usage record. **Most Recent Usage** bills the usage record with the latest usage date. **Max Usage** bills the largest usage record.

To bill every usage record, choose **Sum of All Usage** as the usage calculation method in the [site settings](#site-settings). If a metered plan or addon has its own method, change the method on that plan or addon.

For a worked example of all three methods and a calculator, see [How Chargebee calculates the usage charge](#how-chargebee-calculates-the-usage-charge).

</details>

<details id="why-is-my-metered-addon-not-counted-in-mrr">
<summary>Why is my metered addon not counted in MRR?</summary>

Monthly recurring revenue (MRR) leaves out metered plans and addons by default. A metered addon on a plan that is not metered counts toward MRR only when two settings are on:

| Setting | Where it is |
|---|---|
| **Include metered plans and addons in MRR calculations** | Metered Billing [site settings](#site-settings). You turn it on. |
| Flexible MRR | Ask Chargebee Support to turn it on for your site. |

After both settings are on, MRR for a metered plan or addon comes from the usage of the previous billing period. MRR for plans and addons that are not metered comes from the current billing period. MRR values for past periods stay as they were.

Chargebee's article is [Metered addons not included in MRR calculations](https://www.chargebee.com/docs/billing/2.0/kb/product-catalog/metered-addons-not-included-in-mrr-calculationswhy).

</details>

<details id="i-deleted-or-voided-a-pending-invoice-how-do-i-get-it-back">
<summary>I deleted or voided a pending invoice. How do I get it back?</summary>

When a first invoice in the Pending status contains only metered plans and addons, Chargebee does not regenerate it after you delete or void it. The invoice is tied to the usage of the earlier billing period.

To regenerate the invoice, give the subscription one item that is not metered:

1. Add an addon or charge that is not metered to the subscription. The price can be $0.
2. To keep the $0 line off the invoice, go to **Settings** > **Configure Chargebee** > **Billing LogIQ** > **Zero Value Line Items**, and hide items with zero value.
3. Regenerate the invoice.

Chargebee's article is [Unable to regenerate pending invoice](https://www.chargebee.com/docs/billing/2.0/kb/invoices-credit-notes-and-quotes/unable-to-regenerate-pending-invoice).

</details>

## Related content

- [Setting up Advanced Usage-Based Billing](https://www.chargebee.com/docs/billing/2.0/usage-based-billing/setting-up-usage-based-billing)
- [Usages API](https://apidocs.chargebee.com/docs/api/usages)
- [Bulk Operations](https://www.chargebee.com/docs/billing/2.0/data-operations/bulk-operations)
- [Understanding Usage-Based Billing](https://www.chargebee.com/docs/billing/2.0/usage-based-billing/understanding-usages)
