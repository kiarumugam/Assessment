# Stripe payment gateway

Stripe is a payment gateway that you connect to Chargebee to collect recurring and one-time payments. Stripe processes each charge, and Chargebee manages the subscription, the invoice, and the [follow-up on failed payments](https://www.chargebee.com/docs/payments/2.0/dunning/dunning).

For example, a customer's $1,200 annual plan renews on June 1. Chargebee creates the invoice, Stripe charges the card, and Chargebee marks the invoice as paid.

To use Stripe, you [connect your Stripe account](#connect-stripe-to-chargebee), [choose a checkout integration](#choose-a-checkout-integration), and [configure webhooks](#configure-webhooks). Webhooks are the messages that Stripe sends to Chargebee about refunds, disputes, and card updates.

## How Stripe works with Chargebee

A payment that a customer makes goes through four steps:

1. The customer enters card details at checkout.
2. Chargebee creates the invoice and sends the charge to Stripe.
3. Stripe charges the card.
4. Chargebee receives the result from Stripe and updates the invoice.

Step 4 ends differently in each situation:

| Situation | What happens | Result in Chargebee |
|---|---|---|
| Payment succeeds | Stripe charges the card. | Invoice is marked as paid. |
| Card is declined | Stripe declines the charge. | Failed payment is recorded, and the invoice stays unpaid. See [Card declined or processor declined](#troubleshooting). |
| Refund in Stripe, with webhooks configured | You refund the payment in your Stripe account. Stripe returns the money to the card and sends a webhook. | Refund is recorded. |
| Refund in Stripe, without webhooks | You refund the payment in your Stripe account. Stripe returns the money to the card, and no webhook reaches Chargebee. | Refund is missing, and the payment still shows as collected. See [Configure webhooks](#configure-webhooks). |

**Try it:** select a situation and follow the $1,200 payment from the customer to Stripe and back. Select **Refund in Stripe** and turn off **Webhooks configured** to see what Chargebee misses without webhooks.

<iframe class="flow" src="stripe-workflows.html#payment" title="Payment flow, interactive" width="100%" height="380" scrolling="no" loading="lazy"></iframe>

<!--
Description of the diagram: A payment goes through four steps. 1. The customer enters card details at checkout. 2. Chargebee creates the invoice and routes the charge to Stripe. 3. Stripe processes the charge. 4. Chargebee receives webhooks from Stripe and updates the payment status, including refunds and disputes.
-->

With one Stripe account, you can collect cards, bank debits, wallets, and local payment methods. See [Supported payment methods](#supported-payment-methods).

## Choose a checkout integration

The checkout integration decides how customers enter card details for Stripe payments. Two terms help you compare the options:

- PCI compliance: the Payment Card Industry Data Security Standard (PCI DSS) is the set of security rules for a business that handles card numbers. The less card data reaches your servers, the less work it takes to comply. See [PCI Recommendations and Integration Types](https://www.chargebee.com/docs/billing/2.0/data-privacy-security/pci-recommendation-integration-types).
- 3D Secure: a step in which the customer's bank confirms the customer's identity, for example with a one-time code, before it approves a payment. See [3D Secure and strong customer authentication](#3d-secure-and-strong-customer-authentication).

Three of the four options replace the card number with a token, a stand-in value, before it reaches your servers. These three options keep the PCI compliance effort low and support 3D Secure:

| Integration | How it works | Best for | PCI compliance effort | 3D Secure |
|---|---|---|---|---|
| [Hosted pages](https://www.chargebee.com/docs/billing/2.0/hosted-capabilities/hosted-pages-features) | Chargebee's hosted checkout and portal collect the card details and run 3D Secure when required. | Lowest engineering effort | Low | Yes |
| [Chargebee.js](https://www.chargebee.com/checkout-portal-docs/) | You embed Chargebee.js, and it collects the card details and runs 3D Secure in your checkout. | An embedded checkout | Low | Yes |
| Stripe.js with the API | You use [Stripe.js](https://docs.stripe.com/js) to collect the card details and run 3D Secure, and then pass the token to the [Chargebee API](https://apidocs.chargebee.com/docs/api). | A custom checkout | Low | Yes |
| API with raw card details | Your servers send the card details to the Chargebee API. | Not recommended | High | Limited |

For the 3D Secure flow of each integration, see [Stripe 3DS Implementation](https://www.chargebee.com/docs/payments/2.0/payment-gateways-and-configuration/stripe-3ds-implementation).

## What you need before you start

To connect Stripe and collect payments, you need:

| Requirement | Details |
|---|---|
| Stripe account | A test or live account. Activate the account for live charges before you collect live payments. |
| Plan | Stripe is available on all Chargebee plans. On the Starter plan, you can connect one gateway for each payment method. |
| Supported country | Stripe account country: must be on the [Stripe global availability](https://stripe.com/global) list.<ul><li>India and Indonesia: Stripe gives access by invitation.</li></ul>Customer location: customers worldwide can generally pay you.<ul><li>Limits: card network, currency, regulations, and card issuer can still limit a payment. See [Stripe's supported card brands](https://docs.stripe.com/payments/cards#supported-card-brands).</li><li>Russia: payments from Russian financial institutions or instruments might fail.</li></ul> |
| Supported currency | More than 100 currencies are supported. Availability varies by Stripe account country and card network, so confirm each currency in both lists:<br />[Chargebee supported currencies](https://www.chargebee.com/docs/billing/2.0/site-configuration/supported-currencies)<br />[Stripe supported currencies](https://docs.stripe.com/currencies) |
| Payment methods | Enable each payment method in Chargebee and in your Stripe account. Availability depends on your Stripe account country. |
| 3D Secure | Turn on [Enable 3D Secure](#3d-secure-and-strong-customer-authentication) when you sell in markets that require strong customer authentication (SCA), and for all payments in Indian rupees (INR) through Stripe India. |
| Stripe API version for webhooks | Select version [`2026-01-28.clover`](https://docs.stripe.com/changelog/clover#2026-01-28.clover) when you create the webhook destination in Stripe. See [Configure webhooks](#configure-webhooks). |

## Set up Stripe

Set up and test Stripe on your Chargebee [test site](https://www.chargebee.com/docs/billing/2.0/getting-started/sites-intro) first, and then repeat the setup on your live site. The setup has four tasks: connect Stripe, configure card settings, configure webhooks, and test the connection.

**Try it:** mark each task as done to track your setup. **Show steps** opens the steps for a task.

<iframe class="flow" src="stripe-workflows.html#setup" title="Setup workflow, interactive" width="100%" height="400" scrolling="no" loading="lazy"></iframe>

<!--
Description of the diagram: Setup workflow with four tasks in order. Task 1, Connect Stripe: add Stripe as a gateway and sign in to your Stripe account (starts in Chargebee, continues in Stripe). Task 2, Configure card settings: choose prepaid cards, card retention, and 3D Secure (in Chargebee). Task 3, Configure webhooks: copy the Notification URL and add it as a destination in Stripe (starts in Chargebee, continues in Stripe). Task 4, Test the connection: add a test card to a customer and compare the result (on the Chargebee test site). When the test passes, repeat the four tasks on your live site.
-->

### Connect Stripe to Chargebee

You connect Stripe from the Chargebee site. You sign in to Stripe and approve the connection, so there are no Stripe API keys to copy or paste. Connect your test site and your live site separately. Payments from your test site appear only in your Stripe sandbox account.

To connect Stripe to Chargebee:

1. Go to **Settings** > **Configure Chargebee** > **Payment Gateways**.
2. Select **Add Gateway**, and then select **Stripe**.
3. Select **Connect to an existing account**. If you do not have a Stripe account, select **Create one**.
4. Sign in to Stripe and complete the steps that Stripe shows.

<img src="stripe-add-gateway.gif" alt="Recording of steps 1 and 2. The pointer opens Payment Gateways, selects Add Gateway, and the Stripe tile is highlighted in the list of gateways." width="760">

<!--
Description of the recording: The recording shows steps 1 and 2. On the Payment Gateways page, the pointer selects Add Gateway in the upper-right corner. The Add a gateway page opens with a list of gateways. The Stripe tile is highlighted in the list. Steps 3 and 4 are not in the recording. After you select Stripe, a dialog opens with a Connect to an existing account button and a Create one link, and the sign-in continues on the Stripe site.
-->

After you sign in, Chargebee opens the Configure Stripe page, where you manage payment methods and webhooks. To move existing payment data to Stripe, submit the **Migration Request Form** from the same dialog. See [Migration](https://www.chargebee.com/docs/billing/2.0/data-operations/migration).

### Configure card settings

Card settings apply to card payments through Stripe. Every other payment method has its own setup guide. See [Supported payment methods](#supported-payment-methods).

To configure card settings:

1. Go to **Settings** > **Configure Chargebee** > **Payment Gateways** > **Stripe**.
2. Under **Payment methods**, select **Manage** next to **Cards**.
3. Choose the card settings from the table that follows these steps.
4. Select **Save**.

<img src="stripe-card-settings.gif" alt="Recording of steps 1 to 4. The pointer opens Stripe from the list of gateways, selects Manage next to Cards, turns on Enable 3D Secure, and moves to Save." width="760">

<!--
Description of the recording: The recording shows steps 1 to 4. On the Payment Gateways page, the pointer selects the Stripe gateway. The Configure Stripe page opens. Under Payment methods, the pointer selects Manage next to Cards. The Cards settings open with three toggles: Allow prepaid cards, Always retain card information in Stripe when customer updates it, and Enable 3D Secure. The pointer turns on Enable 3D Secure and moves to Save.
-->

You can configure these card settings:

| Setting | Description | Options |
|---|---|---|
| **Allow prepaid cards** | Sets whether customers can pay with prepaid cards. | Choose on or off.<br />On: customers can pay with prepaid cards.<br />Off: prepaid cards are not accepted. |
| **Always retain card information in Stripe when customer updates it** | Sets where updated cards are stored for existing customers when you use more than one gateway. See [What does the retain card information setting do?](https://www.chargebee.com/docs/payments/2.0/kb/billing/what-does-the-retain-card-information-setting-do-in-chargebee) | Choose on or off.<br />On: cards stay in Stripe, even if [Smart Routing](https://www.chargebee.com/docs/payments/2.0/payment-gateways-and-configuration/gateway_settings#smart-routing) moves payments to another gateway.<br />Off: customers move to the new gateway gradually, as they update their cards. |
| **Enable 3D Secure** | Authenticates card payments with 3D Secure when it applies. See [3D Secure and strong customer authentication](#3d-secure-and-strong-customer-authentication). | Choose on or off.<br />On: card payments are authenticated with 3D Secure when it applies.<br />Off: 3D Secure requests are not handled. |

If you collect direct debit payments, send the direct debit notification emails from one system only. To have Chargebee send them, turn off the notifications in Stripe and turn them on in Chargebee. When both are on, customers receive two emails.

The Configure Stripe page also has a **Radar Settings** section, for fraud screening of Stripe payments with Stripe Radar. See [Stripe Radar](https://www.chargebee.com/docs/payments/2.0/fraud-management/stripe-radar).

### Configure webhooks

Webhooks notify Chargebee of changes to Stripe transactions, so that payment information in Chargebee stays up to date. Refunds, [disputes and chargebacks](https://www.chargebee.com/docs/payments/2.0/others/chargeback), and the [automated account updater](#automated-account-updater) depend on webhooks.

> ⚠️ When you create the webhook destination in Stripe, select Stripe API version [`2026-01-28.clover`](https://docs.stripe.com/changelog/clover#2026-01-28.clover) under **Versions**, and not a later version. If that version is not listed, [contact Chargebee Support](https://www.chargebee.com/docs/billing/2.0/kb/getting-started/how-to-contact-chargebees-support-team).

To configure webhooks:

1. In Chargebee, go to **Settings** > **Configure Chargebee** > **Payment Gateways** > **Stripe**.
2. Under **Webhooks**, select **Copy** next to **Notification URL**.
3. Sign in to your [Stripe account](https://dashboard.stripe.com/webhooks).
4. On the Home page, select the **Open Workbench** icon.
5. On the **Webhooks** tab, select **+ Add destination**.
6. In the Events form, select **Your account**, select every event in [Webhook events to select in step 6](#webhook-events), and then select **Continue**.
7. Under **Destination type**, select **Webhook endpoint**.
8. Enter a **Destination name** and a description. In **Endpoint URL**, paste the Notification URL that you copied in step 2.
9. Select **Create destination**.

<img src="stripe-webhook-url.gif" alt="Recording of steps 1 and 2. The pointer opens Stripe from the list of gateways, moves down to the Webhooks section, and points to Copy next to Notification URL." width="760">

<!--
Description of the recording: The recording shows steps 1 and 2, which you do in Chargebee. The pointer goes to Settings, Configure Chargebee, Payment Gateways, and selects the Stripe gateway. On the Configure Stripe page, the pointer moves down to the Webhooks section, which has a Notification URL field with a Copy button. The URL in the recording is an example value. Steps 3 to 9 happen in the Stripe dashboard and are not in the recording.
-->

<details id="webhook-events">
<summary>Webhook events to select in step 6</summary>

Chargebee needs these 21 events, grouped by area:

| Area | Events |
|---|---|
| Charges | `charge.succeeded`<br />`charge.failed`<br />`charge.expired` |
| Refunds | `charge.refunded`<br />`charge.refund.updated` |
| Disputes and reviews | `charge.dispute.funds_withdrawn`<br />`charge.dispute.closed`<br />`review.closed` |
| Payment intents and setup intents | `payment_intent.succeeded`<br />`payment_intent.payment_failed`<br />`setup_intent.succeeded`<br />`setup_intent.setup_failed` |
| Cards and payment methods | `customer.card.updated`<br />`customer.source.updated`<br />`payment_method.updated`<br />`payment_method.automatically_updated`<br />`payment_method.card_automatically_updated` |
| Sources, mandates, and bank transfers | `source.chargeable`<br />`source.transaction.created`<br />`mandate.updated`<br />`customer_cash_balance_transaction.created` |

</details>

For the meaning of each event, see [Stripe event types](https://docs.stripe.com/api/events/types). To send Chargebee events to your own systems, see [Webhook Settings](https://www.chargebee.com/docs/billing/2.0/site-configuration/webhook_settings).

### Test the connection

Test Stripe on your Chargebee test site by adding a test card to a customer. You choose Stripe as the gateway when you add the card, so the test does not depend on your Smart Routing rules.

To test the connection:

1. On your test site, go to **Customers**, and open a customer.
2. In the **Payment Methods** section, select **Add Card**.
3. In **Gateway Account**, select your Stripe gateway.
4. Select **Test Cards**, and select a card number from the list. The number fills the **Number** field.
5. Enter any three digits in **CVV**, and choose a future date in **Expiry Month** and **Expiry Year**.
6. Select **Submit**.
7. Confirm that the result matches the one that the **Test Cards** list gives for the card.
8. To test a charge, select **Create New Subscription** on the customer page, and create a subscription that uses the card.

<img src="stripe-test-card.gif" alt="Recording of steps 1 to 6. The pointer opens a customer from Customers, selects Add Card, selects the Stripe gateway in Gateway Account, opens Test Cards, and then points to CVV, Expiry Month, Expiry Year, and Submit." width="760">

<!--
Description of the recording: The recording shows steps 1 to 6. The pointer selects Customers in the left navigation and opens a customer. On the customer page, the pointer goes to the Payment Methods section and selects Add Card. The Add Credit Card form opens with the fields First Name, Last Name, Number, CVV, Expiry Month, Expiry Year, and Gateway Account. The pointer opens Gateway Account and selects the Stripe gateway, and then selects Test Cards next to the Number field. A list of test cards opens: Valid Account, Prepaid Card, Verification Error Card, and Transaction Error Card. The pointer then points to CVV, Expiry Month, Expiry Year, and Submit. The recording ends before the card is submitted, so steps 7 and 8 are not in the recording.
-->

The **Test Cards** list has a card that succeeds, a prepaid card, a card that fails verification, and a card that fails on every charge. For more test cards, see [Stripe testing](https://docs.stripe.com/testing).

For cards that customers add at checkout, [Smart Routing](https://www.chargebee.com/docs/payments/2.0/payment-gateways-and-configuration/gateway_settings#smart-routing) chooses the gateway by payment method and currency. To send those cards to Stripe, select **Manage Rules** under **Smart Routing** on the **Payment Gateways** page, and choose Stripe in **Choose a payment gateway**. A rule change applies only to payment methods that are added after the change.

<img src="smart-routing-manage-rules.png" alt="Payment Gateways page with Manage Rules highlighted under Smart Routing" width="760">

<!--
Description of the screenshot: The Payment Gateways page in Chargebee. On the right, the Smart Routing card has a Manage Rules button. Smart Routing selects the gateway by payment method and currency.
-->

## Hold funds with auth and capture

Chargebee normally charges a card as soon as the invoice is created. With Stripe, auth and capture separates the two: it places a hold on a customer's card and collects the funds later. Use it when fulfillment is delayed, for example when you charge a customer only after you ship an order. Auth and capture is available for one-time charges, through the [Chargebee API](https://apidocs.chargebee.com/docs/api/transactions) only, and a hold lasts up to 7 days.

**Try it:** authorize a $1,200 payment, and then select what happens to the hold to see where the money goes. One option shows what happens when you try to capture a different amount.

<iframe class="flow" src="stripe-workflows.html#auth" title="Auth and capture, interactive" width="100%" height="440" scrolling="no" loading="lazy"></iframe>

<!--
Description of the diagram: Step 1, authorize the payment: the card is verified and the amount is put on hold. Step 2, the hold is active for up to 7 days. The hold ends in one of three ways. Capture: you capture within 7 days, and the full authorized amount is collected. Void: you void the authorization, the hold is released, and no funds are collected. Expire: 7 days pass with no action, and the funds return to the card. Create a new authorization to collect. A fourth option, capture a different amount, shows that a capture of more than the authorized amount, or of part of it, is not supported, and that the amount stays on hold.
-->

To hold and collect funds:

1. [Authorize](https://apidocs.chargebee.com/docs/api/transactions/create-an-authorization-payment) the payment for the amount that you plan to collect. Chargebee verifies the card and places a hold on that amount. The customer is not able to spend the amount on hold, and you have not collected it yet.
2. Within 7 days, end the hold in one of two ways:
    - To collect the funds, [capture](https://apidocs.chargebee.com/docs/api/invoices/create-invoice-for-items-and-one-time-charges) the payment. You create the invoice for the one-time charge and pass the ID of the authorization in `authorization_transaction_id`. A capture collects the full authorized amount, in one capture.
    - To release the funds, [void](https://apidocs.chargebee.com/docs/api/transactions/void-an-authorization-transaction) the authorization. The full amount is available on the card again.

Auth and capture has five limits:

- Payment method: card payments only.
- Amount: a partial capture, or a capture of more than the authorized amount, is not supported. To collect a different amount, void the authorization and authorize the new amount.
- Number of captures: multiple captures are not supported. Each authorization has one capture.
- Expiry: an authorization expires after 7 days, and the funds return to the card. To collect after that, create a new authorization.
- Renewals: auth and capture does not apply to subscription renewals.

## Archive or remove Stripe

To stop using Stripe, you can archive the gateway or remove it. The two actions affect customers differently:

- Archive: existing customers continue to pay through Stripe, and Stripe is not offered to new customers.
- Remove: Stripe is unavailable to all customers.

To archive Stripe, go to **Settings** > **Configure Chargebee** > **Payment Gateways** > **Stripe**, and select **Archive**.

<img src="gateway-archive.png" alt="Configure Stripe page with the Archive link highlighted below the gateway account ID" width="380">

<!--
Description of the screenshot: The left side of the Configure Stripe page, with the display name, the gateway account ID, a Reconnect link, and an Archive link, which is highlighted.
-->

You can remove Stripe only after you migrate the cards and subscriptions that are linked to it and take it out of your Smart Routing rules. Until then, archive it. See the article on [removing an existing payment gateway](https://www.chargebee.com/docs/payments/2.0/kb/billing/why-cant-i-remove-my-existing-payment-gateway)

After you remove Stripe, the Notification URL that you pasted in Stripe stops working. When you add Stripe again, Chargebee creates a new Notification URL, and you paste the new URL in Stripe.

## Supported payment methods

After you connect Stripe, enable each payment method in Chargebee and in your Stripe account. Availability depends on your Stripe account country. Expand a type to see its payment methods and the setup guide for each.

<details>
<summary>Cards</summary>

Card payment methods:

| Payment method | Setup guide |
|---|---|
| Cards | [Configure card settings](#configure-card-settings) |
| South Korean cards | [South Korean Cards via Stripe](https://www.chargebee.com/docs/payments/2.0/payment-gateways-and-configuration/stripe-south-korean-cards) |
| Cartes Bancaires | [Cartes Bancaires](https://www.chargebee.com/docs/payments/2.0/payment-gateways-and-configuration/cartes-bancaires) |

</details>

<details>
<summary>Bank transfers and direct debit</summary>

Bank payment methods:

| Payment method | Setup guide |
|---|---|
| ACH | [ACH Payments via Stripe](https://www.chargebee.com/docs/payments/2.0/payment-gateways-and-configuration/ach-payments-stripe) |
| ACH Credit Transfer | [ACH Credit Transfer via Stripe](https://www.chargebee.com/docs/payments/2.0/payment-gateways-and-configuration/ach-credit-transfer-via-stripe) |
| SEPA | [SEPA Payments via Stripe](https://www.chargebee.com/docs/payments/2.0/payment-gateways-and-configuration/sepa-stripe) |
| BACS | [BACS via Stripe](https://www.chargebee.com/docs/payments/2.0/payment-gateways-and-configuration/stripe-bacs) |
| BECS | [BECS via Stripe](https://www.chargebee.com/docs/payments/2.0/payment-gateways-and-configuration/stripe-becs) |
| BECS NZ | [BECS NZ via Stripe](https://www.chargebee.com/docs/payments/2.0/payment-gateways-and-configuration/stripe-becs-nz) |
| Automated Bank Transfer | [Automated Bank Transfer via Stripe](https://www.chargebee.com/docs/payments/2.0/payment-gateways-and-configuration/stripe-automated-bank-transfer) |
| Pay by Bank | [Pay by Bank via Stripe](https://www.chargebee.com/docs/payments/2.0/payment-gateways-and-configuration/stripe-pay-by-bank) |
| PayTo | [PayTo via Stripe](https://www.chargebee.com/docs/payments/2.0/payment-gateways-and-configuration/stripe-pay-to) |
| UPI | [UPI via Stripe](https://www.chargebee.com/docs/payments/2.0/payment-gateways-and-configuration/stripe-upi) |

</details>

<details>
<summary>Wallets</summary>

Wallet payment methods:

| Payment method | Setup guide |
|---|---|
| Apple Pay | [Apple Pay via Stripe](https://www.chargebee.com/docs/payments/2.0/payment-gateways-and-configuration/apple-pay_via_stripe) |
| Google Pay | [Google Pay via Stripe](https://www.chargebee.com/docs/payments/2.0/payment-gateways-and-configuration/gpay-stripe) |
| Amazon Pay | [Amazon Pay via Stripe](https://www.chargebee.com/docs/payments/2.0/payment-gateways-and-configuration/stripe-amazonpay) |
| Cash App Pay | [Cash App Pay via Stripe](https://www.chargebee.com/docs/payments/2.0/payment-gateways-and-configuration/stripe-cashapp-pay) |
| Revolut Pay | [Revolut Pay via Stripe](https://www.chargebee.com/docs/payments/2.0/payment-gateways-and-configuration/stripe-revolut-pay) |
| Kakao Pay | [Kakao Pay via Stripe](https://www.chargebee.com/docs/payments/2.0/payment-gateways-and-configuration/stripe-kakao-pay) |
| Naver Pay | [Naver Pay via Stripe](https://www.chargebee.com/docs/payments/2.0/payment-gateways-and-configuration/stripe-naver-pay) |
| PayPay | [PayPay via Stripe](https://www.chargebee.com/docs/payments/2.0/payment-gateways-and-configuration/stripe-paypay) |
| Alipay | [Alipay via Stripe](https://www.chargebee.com/docs/payments/2.0/payment-gateways-and-configuration/stripe-alipay) |
| WeChat Pay | [WeChat Pay via Stripe](https://www.chargebee.com/docs/payments/2.0/payment-gateways-and-configuration/stripe-wechat-pay) |
| Bizum | [Bizum via Stripe](https://www.chargebee.com/docs/payments/2.0/payment-gateways-and-configuration/stripe-bizum) |

</details>

<details>
<summary>Local and other payment methods</summary>

Local, voucher, buy now pay later, and stablecoin payment methods:

| Payment method | Setup guide |
|---|---|
| Klarna | [Klarna via Stripe](https://www.chargebee.com/docs/payments/2.0/payment-gateways-and-configuration/stripe-klarna) |
| iDEAL | [iDEAL via Stripe](https://www.chargebee.com/docs/payments/2.0/payment-gateways-and-configuration/stripe-ideal) |
| Bancontact | [Bancontact via Stripe](https://www.chargebee.com/docs/payments/2.0/payment-gateways-and-configuration/stripe-bancontact) |
| Boleto | [Boleto via Stripe](https://www.chargebee.com/docs/payments/2.0/payment-gateways-and-configuration/stripe-boleto) |
| PromptPay | [PromptPay via Stripe](https://www.chargebee.com/docs/payments/2.0/payment-gateways-and-configuration/stripe-promptpay) |
| PayNow | [PayNow via Stripe](https://www.chargebee.com/docs/payments/2.0/payment-gateways-and-configuration/stripe-paynow) |
| Pix | [Pix via Stripe](https://www.chargebee.com/docs/payments/2.0/payment-gateways-and-configuration/stripe-pix) |
| Stablecoin | [Stablecoin via Stripe](https://www.chargebee.com/docs/payments/2.0/payment-gateways-and-configuration/stripe-stablecoin) |

</details>

Sofort via Stripe is deprecated and is closed to new setups. If you already use Sofort, it continues to work. See [Sofort via Stripe](https://www.chargebee.com/docs/payments/2.0/payment-gateways-and-configuration/stripe-sofort).

## 3D Secure and strong customer authentication

3D Secure (3DS) adds a card authentication step that meets strong customer authentication (SCA) rules, such as the rules under the second Payment Services Directive (PSD2) in Europe. Stripe can request 3D Secure authentication when SCA, the card issuer, or Stripe's fraud rules require it. Chargebee handles the request only when 3D Secure is turned on, so turn it on before you sell in an SCA market.

To turn on 3D Secure, select **Manage** next to **Cards**, turn on **Enable 3D Secure**, and select **Save**. See [Configure card settings](#configure-card-settings).

<img src="gateway-enable-3d-secure.png" alt="Cards settings with the Enable 3D Secure toggle highlighted" width="760">

<!--
Description of the screenshot: The Cards settings for Stripe, with Enable 3D Secure highlighted. Its description says that card payments are authenticated with 3D Secure when applicable.
-->

3D Secure works with hosted pages, Chargebee.js, and Stripe.js. See [Choose a checkout integration](#choose-a-checkout-integration). For setup, see [Stripe 3DS Implementation](https://www.chargebee.com/docs/payments/2.0/payment-gateways-and-configuration/stripe-3ds-implementation) and [PSD2 and Strong Customer Authentication](https://www.chargebee.com/docs/payments/2.0/others/psd2-sca).

## Automated account updater

When a customer's card is replaced or renewed, Chargebee receives the updated card details through the card networks and Stripe. Customers do not have to update the card themselves, and fewer payments fail because of outdated card details.

The automated account updater works only when these two [webhook events](#webhook-events) are enabled:

- `payment_method.automatically_updated`
- `payment_method.card_automatically_updated`

## Stripe India requirements

Chargebee supports card payments through Stripe India. Stripe India groups accounts by currency, INR and non-INR, and each group has its own requirements:

| Stripe India account | Requirement at checkout |
|---|---|
| INR | 3D Secure is mandatory. See [Stripe 3DS Implementation](https://www.chargebee.com/docs/payments/2.0/payment-gateways-and-configuration/stripe-3ds-implementation). |
| Non-INR, services | Billing address and card address are mandatory. Stripe receives the addresses when they change. |
| Non-INR, physical goods | Billing address, shipping address, and card address are mandatory. Stripe receives the billing address when it changes, and the shipping address with every transaction. |

To make the address fields mandatory:

1. Go to **Settings** > **Configure Chargebee** > **Checkout and Self-Serve Portal**.
2. Select the **Fields** tab.
3. Turn on the address fields under **Billing** and **Shipping**. Under **Payments**, turn on **Address Fields**.
4. To help customers finish checkout faster, choose a source in **In checkout, prefill address information from**.

<img src="checkout-address-fields.gif" alt="Recording of steps 1 to 4. The pointer opens Checkout and Self-Serve Portal, selects the Fields tab, and points to Billing, Shipping, Payments, the Address Fields toggle, and the prefill address setting." width="760">

<!--
Description of the recording: The recording shows steps 1 to 4. The pointer goes to Settings, Configure Chargebee, and opens Checkout and Self-Serve Portal. The pointer selects the Fields tab. The list on the left has Billing, Shipping, and Payments sections, and the pointer points to each one. In the Payments section, the pointer points to the Address Fields toggle and to the setting named In checkout, prefill address information from. No setting is changed in the recording.
-->

For more information, see [Checkout and Self-Serve Portal fields](https://www.chargebee.com/docs/billing/2.0/hosted-capabilities/configure-fullpage-fieldslabels) and [Stripe India for INR and non-INR transactions](https://www.chargebee.com/docs/payments/2.0/kb/billing/stripe-india-for-inr-and-noninr-transactions).

Chargebee shares the plan name with Stripe for every transaction, for auditing.

A non-INR account for physical goods does not support these three cases:

- One-time charges for customers without a subscription. Such customers have no linked shipping address.
- [Consolidated invoicing](https://www.chargebee.com/docs/billing/2.0/invoices-credit-notes-and-quotes/consolidated-invoicing) with different shipping addresses.
- Pay now with a different shipping address.

For the Reserve Bank of India (RBI) rules on recurring card payments, see [Stripe RBI e-Mandate Impacts](https://www.chargebee.com/docs/payments/2.0/payment-gateways-and-configuration/stripe-rbi-e-mandates).

## Knowledge base articles

Answers to questions that customers ask about the Stripe payment gateway, in three groups. Select a question to open the answer.

### Frequently asked questions

Short answers to common questions.

<details>
<summary>Do I have to configure the Chargebee webhook in Stripe?</summary>

Chargebee recommends it. Without webhooks, Chargebee does not receive refunds, disputes, or automatic card updates from Stripe. See [Configure webhooks](#configure-webhooks).

</details>

<details>
<summary>Does Chargebee manage disputes and chargebacks for Stripe payments?</summary>

Yes. Chargebee supports chargeback management for Stripe, based on the dispute webhooks that Stripe sends, so the webhooks must be configured. See [Chargeback management](https://www.chargebee.com/docs/payments/2.0/others/chargeback) and [Configure webhooks](#configure-webhooks).

</details>

<details>
<summary>Should I set up Stripe on my test site first?</summary>

Yes. Complete the setup on your Chargebee test site with Stripe in test mode, test a payment, and then repeat the setup on your live site. See [Test the connection](#test-the-connection).

</details>

<details>
<summary>Do I need Stripe API keys to connect Stripe?</summary>

No. You connect by signing in to Stripe when you add the gateway. A custom checkout with Stripe.js does need API keys. See [Which API keys do I need to set up Stripe.js?](https://www.chargebee.com/docs/payments/2.0/kb/billing/which-api-keys-do-i-need-to-set-up-stripejs-where-can-i-find-them)

</details>

<details>
<summary>What happens to webhooks when I remove Stripe from Chargebee?</summary>

The Notification URL stops working. When you add Stripe again, Chargebee creates a new Notification URL, and you paste the new URL in Stripe. See [Archive or remove Stripe](#archive-or-remove-stripe).

</details>

<details>
<summary>Is auth and capture supported for renewals?</summary>

No. With Stripe, auth and capture is available for one-time charges, through the [Chargebee API](https://apidocs.chargebee.com/docs/api/transactions) only, with a hold of up to 7 days. See [Hold funds with auth and capture](#hold-funds-with-auth-and-capture).

</details>

### How to

Steps for a task.

<details>
<summary>How do I build a custom checkout with Stripe.js and still use Chargebee?</summary>

Use Stripe.js to collect the card details and run 3D Secure, and then pass the result to the Chargebee API. Card data stays off your servers, so the PCI compliance effort is low.

To charge a new card at checkout:

1. Turn on **Enable 3D Secure** in the card settings. See [Configure card settings](#configure-card-settings).
2. In your checkout, collect the card with [Stripe.js](https://docs.stripe.com/js), and complete the 3D Secure flow with the Stripe Payment Intents API.
3. Pass the PaymentIntent ID to the Chargebee API in the `payment_intent` gateway token field, and then make the API call that you need.

To save a new card without a charge, complete the 3D Secure flow with a Stripe SetupIntent in step 2, and pass the SetupIntent ID in the same field. You can charge the stored card later.

See [Choose a checkout integration](#choose-a-checkout-integration) and [Stripe 3DS Implementation](https://www.chargebee.com/docs/payments/2.0/payment-gateways-and-configuration/stripe-3ds-implementation).

</details>

<details>
<summary>How do I hold funds on a card until I ship an order?</summary>

Use auth and capture with Stripe through the [Chargebee API](https://apidocs.chargebee.com/docs/api/transactions). It works for one-time charges, and a hold lasts up to 7 days.

To hold funds until you ship:

1. When the customer places the order, [authorize the payment](https://apidocs.chargebee.com/docs/api/transactions/create-an-authorization-payment) for the full order amount. Chargebee verifies the card and places a hold.
2. When you ship the order, [capture](https://apidocs.chargebee.com/docs/api/invoices) the funds. A capture collects the full authorized amount, in one capture.
3. If the order is cancelled, [void the authorization](https://apidocs.chargebee.com/docs/api/transactions/void-an-authorization-transaction). The funds return to the card.

If 7 days pass before you ship, the hold expires and the funds return to the card. Create a new authorization to collect. See [Hold funds with auth and capture](#hold-funds-with-auth-and-capture).

</details>

<details>
<summary>How do I reduce failed payments from outdated cards?</summary>

Turn on the automated account updater. Chargebee then receives new card details when a customer's card is replaced or renewed, and the customer does not have to update the card.

To turn on the automated account updater:

1. In Chargebee, go to **Settings** > **Configure Chargebee** > **Payment Gateways** > **Stripe**, and copy the **Notification URL** under **Webhooks**.
2. In Stripe, open the webhook destination that uses this URL. If there is none, add one. See [Configure webhooks](#configure-webhooks).
3. In the list of events, select `payment_method.automatically_updated` and `payment_method.card_automatically_updated`, along with the other [events that Chargebee needs](#webhook-events).
4. Save the changes in Stripe.

See [Automated account updater](#automated-account-updater).

</details>

<details>
<summary>How do I stop payments from prepaid cards?</summary>

Turn off prepaid cards in the card settings for Stripe.

To stop payments from prepaid cards:

1. Go to **Settings** > **Configure Chargebee** > **Payment Gateways** > **Stripe**.
2. Under **Payment methods**, select **Manage** next to **Cards**.
3. Turn off **Allow prepaid cards**.
4. Select **Save**.

Prepaid cards are no longer accepted through Stripe. See [Configure card settings](#configure-card-settings).

</details>

<details>
<summary>How do I move to a new Stripe account?</summary>

Connect the new Stripe account, and then have Stripe and Chargebee move the stored cards. New signups use the new account as soon as it is connected. Stored cards stay in the old account until Stripe migrates them.

Before you start, note these points:

- Both Stripe accounts must be active.
- Payments are not collected during the move. You collect them after the move is complete.
- For more than 10 customer records, the Chargebee migration team does the mapping. For 10 or fewer, you update the records yourself in Chargebee, with [Bulk Operations](https://www.chargebee.com/docs/billing/2.0/data-operations/bulk-operations), or with the API.

To move to a new Stripe account:

1. Turn off auto collection for all customers, so that no payment fails during the move.
2. Go to **Settings** > **Configure Chargebee** > **Payment Gateways**, select **Add Gateway**, select **Stripe**, and sign in to the new Stripe account.
3. On the **Payment Gateways** page, select **Manage Rules** under **Smart Routing**, and choose the new Stripe account in **Choose a payment gateway**.
4. Run a test payment on the new account. See [Test the connection](#test-the-connection).
5. Ask Stripe Support to migrate the card data from the old account to the new account, and to keep the original customer IDs. Stripe gives you a file that maps each old card ID to the new card ID.
6. Go to **Import & Export Data**, raise a migration request, and send the file from Stripe to the Chargebee migration team.
7. After Chargebee updates the payment methods, turn on auto collection again.

The mapping usually takes 5 to 8 business days after Chargebee receives the file. Ask Stripe for its timeline before you start. For the full process, see [I'm moving to a new Stripe account in Chargebee](https://www.chargebee.com/docs/payments/2.0/kb/billing/im-moving-to-a-new-stripe-account-in-chargebee-what-are-the-steps-to-be-followed) and [How to move to a new Stripe account](https://www.chargebee.com/docs/payments/2.0/kb/billing/how-to-move-to-a-new-stripe-account).

</details>

### Troubleshooting

Causes and fixes for a problem.

<details>
<summary>Card declined or processor declined</summary>

The customer's bank declined the Stripe payment. The decline is usually temporary. Common causes:

- A high level of recent activity on the card
- A wrong card number or expiry date at checkout
- Insufficient funds, or a card that is over its limit
- The fraud filters of the bank

To resolve a declined card:

1. Retry the card later.
2. If the declines continue, collect more card details at checkout. Go to **Settings** > **Configure Chargebee** > **Checkout and Self-Serve Portal**, select the **Fields** tab, and turn on the fields under **Payments** that the linked article shows.
3. In Stripe, find the payment and read its label. If Stripe marked the payment as fraudulent and you trust the customer, use the Mark as safe option in Stripe. See [Stripe Radar](https://www.chargebee.com/docs/payments/2.0/fraud-management/stripe-radar).
4. If the payment has no label, ask the customer to contact the bank that issued the card.

See [Card declined troubleshooting](https://www.chargebee.com/docs/payments/2.0/kb/billing/im-getting-card-declined-or-processor-declined-error-whats-going-on).

</details>

<details>
<summary>Expired Card</summary>

The card is past its expiry date, so the bank rejects the Stripe charge.

To resolve an expired card:

1. Ask the customer to update the card in the [Self-Serve Portal](https://www.chargebee.com/docs/billing/2.0/hosted-capabilities/self-serve-portal).
2. To prevent the error for other customers, turn on the [automated account updater](#automated-account-updater), which updates a card when the bank replaces or renews it.

</details>

<details>
<summary>This Connect account cannot currently make live charges</summary>

Checkout fails with this error from Stripe when your Stripe account is not fully activated. Stripe might need more information from you before it allows live charges.

To activate the Stripe account:

1. Sign in to the Stripe Dashboard.
2. Select the Activate Account link. It is often in the upper-left corner.
3. Complete the activation steps that Stripe shows.

The error stops after the account is activated. If there is no activation link, contact Stripe Support. See [Connect live charges error](https://www.chargebee.com/docs/payments/2.0/kb/billing/stripe-error-this-connect-account-cannot-currently-make-live-charges).

</details>

<details>
<summary>Customer does not have a linked card with ID card_...</summary>

The payment failed at Stripe because the customer's card was deleted from Stripe. Chargebee still holds a reference to the deleted card. The error usually appears when you start a payment for the customer from the Chargebee site.

To fix the error:

1. To confirm the cause, open the logs in Stripe and look for a `DELETE` request with a URL in the form `/v1/customerID/source/cardID`.
2. Ask the customer for the card details.
3. In Chargebee, open the customer, and select **Add Card** in the **Payment Methods** section to add the card again.

See [Linked card ID error](https://www.chargebee.com/docs/payments/2.0/kb/billing/error-payment-collection-failed-customer-does-not-have-a-linked-card-with-id-card-whats-going-on).

</details>

<details>
<summary>As per Indian regulations, goods export transactions require a billing and shipping address</summary>

A Stripe India account received a payment without an address that Stripe requires. The error appears when the address fields are not mandatory in the Chargebee checkout.

To fix the error:

1. Make the address fields mandatory at checkout. If you sell services, make the billing address and the card address mandatory. If you sell physical goods, make the billing address, the shipping address, and the card address mandatory. See [Stripe India requirements](#stripe-india-requirements).
2. If you sell in Indian rupees (INR), turn on **Enable 3D Secure**. See [Configure card settings](#configure-card-settings).
3. If the error continues, go to **Settings** > **Configure Chargebee** > **Payment Gateways** > **Stripe**, and select **Reconnect**, so that the changes take effect.

See the [knowledge base article](https://www.chargebee.com/docs/payments/2.0/kb/billing/error-as-per-indian-regulations-goods-export-transactions-require-a-billing-and-shipping-address).

</details>

<details>
<summary>Stripe sends emails about webhook delivery issues</summary>

Stripe is not able to deliver events to Chargebee. The usual cause is an outdated Notification URL in Stripe, for example after Stripe was removed from Chargebee and added again.

To fix the webhook delivery:

1. In Chargebee, go to **Settings** > **Configure Chargebee** > **Payment Gateways** > **Stripe**, and copy the **Notification URL** under **Webhooks**.
2. In Stripe, open the webhook endpoint that sends events to Chargebee.
3. Compare the endpoint URL with the URL that you copied. If the two differ, replace the endpoint URL in Stripe and save the change.

See [Stripe webhook delivery issues](https://www.chargebee.com/docs/payments/2.0/kb/billing/why-are-we-receiving-external-stripe-webhook-delivery-issues-emails-from-stripe).

</details>

<details>
<summary>setup_intent_authentication_failure when a customer updates a payment method</summary>

Stripe returns this error when 3D Secure authentication fails while a customer updates a payment method. The bank or the card issuer did not authenticate the card, so there is no setting to change in Chargebee.

To resolve the error:

1. Ask the customer to update the payment method again with a different card.
2. If the customer wants to keep the same card, ask the customer to contact the bank or card issuer to find out why the authentication failed.

See [setup_intent_authentication_failure while updating payment method](https://www.chargebee.com/docs/payments/2.0/kb/billing/setupintentauthenticationfailure-while-updating-payment-method).

</details>

For other errors, see [Payment errors](https://www.chargebee.com/docs/payments/2.0/payment-errors/payment-errors).

## Related content

- [Stripe 3DS Implementation](https://www.chargebee.com/docs/payments/2.0/payment-gateways-and-configuration/stripe-3ds-implementation)
- [Payment Gateways overview](https://www.chargebee.com/docs/payments/2.0/payment-gateways-and-configuration/gateway_settings)
- [Testing with Stripe sandbox](https://www.chargebee.com/docs/payments/2.0/kb/billing/testing-with-stripe-sandbox)
- [Payment errors](https://www.chargebee.com/docs/payments/2.0/payment-errors/payment-errors)
