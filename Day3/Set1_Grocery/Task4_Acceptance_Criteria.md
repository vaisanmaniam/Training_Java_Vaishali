# Day 3 – Set 1 – Task 4
## Acceptance Criteria Using Given, When and Then

### Introduction

Acceptance criteria describe what should happen when a user performs a particular action in the application. They help developers understand the expected behaviour and help testers verify whether a feature works correctly.

We use three parts:

- **Given:** The situation or starting condition.
- **When:** The action performed by the customer.
- **Then:** The expected result.

### 1. US01 – Browse Grocery Categories

**Given:** The customer has opened the grocery application.

**When:** The customer selects the Browse Categories option.

**Then:** The application should display available categories such as Fruits, Vegetables, Dairy Products and Snacks.

### 2. US02 – Search Products

**Given:** The customer is on the product search page.

**When:** The customer enters a product name in the search bar.

**Then:** The application should display products matching the entered name.

### 3. US05 – Add Products to Cart

**Given:** The customer is viewing an available grocery product.

**When:** The customer clicks the Add to Cart button.

**Then:** The selected product should be added to the cart and the cart quantity should be updated.

### 4. US08 – Online Payment

**Given:** The customer has added products to the cart and reached the payment page.

**When:** The customer enters valid payment details and confirms the payment.

**Then:** The application should process the payment and display an order confirmation if the payment is successful.

### 5. US10 – Select Delivery Slot (Negative Scenario)

**Given:** The customer is choosing a delivery time slot that is already fully booked.

**When:** The customer tries to select that unavailable slot.

**Then:** The application should prevent the selection and display a message asking the customer to choose another available slot.

### Conclusion

Acceptance criteria make each user story clear and measurable. They help the development and testing teams understand the expected output and also cover situations where an operation should not be allowed.