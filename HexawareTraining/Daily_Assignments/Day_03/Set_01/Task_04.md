# Task 04 - Acceptance Criteria

## US02 - Search products
- Given the catalogue contains apples and rice
- When the customer searches for "apple"
- Then matching apple products are displayed and unrelated rice products are excluded.

Negative scenario:
- Given no product matches "dragonfruit"
- When the customer searches for it
- Then a no-results message is displayed.

## US05 - Add products to cart
- Given milk is available and the cart is empty
- When the customer adds one pack of milk
- Then the cart displays one pack with its price.

## US06 - Update cart quantity
- Given the cart contains one pack of milk priced at Rs. 30 and three packs are in stock
- When quantity is changed to three
- Then the cart displays three packs and an item subtotal of Rs. 90.

## US08 - Place order
- Given the cart has available items, a valid serviceable address and cash on delivery is selected
- When the customer confirms the order
- Then the order is saved with a unique order ID and a confirmation is displayed.

## US09 - View order status
- Given a customer's order has been dispatched
- When the customer opens their order details
- Then the status is shown as Dispatched.
