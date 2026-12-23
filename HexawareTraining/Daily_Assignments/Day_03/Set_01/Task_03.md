# Task 03 - INVEST Validation

I = Independent, N = Negotiable, V = Valuable, E = Estimable, S = Small, T = Testable.

The first review uses the draft versions of US04 and US08 shown below. The other stories are unchanged.

| Story | I | N | V | E | S | T | Review note |
|---|---|---|---|---|---|---|---|
| US01 | Yes | Yes | Yes | Yes | Yes | Yes | Product list and availability. |
| US02 | Yes | Yes | Yes | Yes | Yes | Yes | Keyword matching and results; reference story. |
| US03 | Yes | Yes | Yes | Yes | Yes | Yes | Filter existing catalogue. |
| US04 | Yes | Yes | Yes | No | No | No | 'All details' has no clear boundary. |
| US05 | Yes | Yes | Yes | Yes | Yes | Yes | Cart persistence and stock validation. |
| US06 | Yes | Yes | Yes | Yes | Yes | Yes | Update quantity and recalculate total. |
| US07 | Yes | Yes | Yes | Yes | Yes | Yes | Address form and service area validation. |
| US08 | No | Yes | Yes | No | No | No | Bundles checkout, payment and tracking. |
| US09 | Yes | Yes | Yes | Yes | Yes | Yes | Order state and customer-facing status. |
| US10 | Yes | Yes | Yes | Yes | Yes | Yes | Display estimate supplied by delivery operations. |
| US11 | Yes | Yes | Yes | Yes | Yes | Yes | Send one dispatch notification. |
| US12 | Yes | Yes | Yes | Yes | Yes | Yes | Retrieve orders belonging to the signed-in customer. |

## Rewritten stories

*US04 - Original:* As a customer, I want to see all product details so that I can make a good choice.

*Rewritten:* As a customer, I want to see the price, pack size and stock status of an item so that I can choose the right product.

Reason: Price, pack size and stock status give a clear and testable scope.

*US08 - Original:* As a customer, I want to check out, pay in every possible way and track delivery so that I can receive my order.

*Rewritten:* As a customer, I want to confirm my cart as a cash-on-delivery order so that I can receive groceries without paying online.

Reason: Limits the first release to cash on delivery. Address and tracking remain separate stories.

Both rewritten stories pass the six INVEST checks given the stated release assumptions. Independence means the stories are separately scoped and can be tested with suitable test data; integration still needs to be planned (for example, cart and address before live checkout).
