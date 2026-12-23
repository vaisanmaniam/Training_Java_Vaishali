# Day 3 – Set 1 – Task 5
## Prioritisation and Story Point Estimation

### Introduction

Before starting development, the team needs to decide which features are most important. For this, MoSCoW prioritisation is used. Fibonacci story points and Planning Poker are used to estimate the effort required for each user story.

### 1. MoSCoW Prioritisation

MoSCoW divides requirements into four categories:

| Priority | Meaning | Explanation |
|---|---|---|
| Must Have | Essential | Features required for the basic application to work. |
| Should Have | Important | Features that are important but not immediately essential. |
| Could Have | Optional | Additional features that improve the user experience. |
| Won't Have | Deferred | Features that will not be included in the current release. |

### 2. Prioritised Product Backlog

| ID | User Story | Priority | Story Points |
|---|---|---|---:|
| US01 | Browse Categories | Must Have | 3 |
| US02 | Search Products | Must Have | 5 |
| US03 | Filter Products by Price | Could Have | 3 |
| US04 | View Product Details | Must Have | 2 |
| US05 | Add Products to Cart | Must Have | 5 |
| US06 | Update Product Quantity | Must Have | 2 |
| US07 | Remove Products from Cart | Should Have | 2 |
| US08 | Secure Online Payment | Must Have | 8 |
| US09 | Select Delivery Address | Must Have | 3 |
| US10 | Choose Delivery Slot | Must Have | 5 |
| US11 | Track Order Status | Should Have | 5 |
| US12 | Receive Notifications | Could Have | 3 |
| **Total** | **12 Stories** | | **46** |

No story is assigned Won't Have in this initial backlog because all selected stories are planned for the product. Additional requirements can be deferred to future releases.

### 3. Fibonacci Story Points

Fibonacci estimation uses values such as:

**1, 2, 3, 5, 8, 13, 21**

Story points represent the relative effort, complexity and uncertainty involved in completing a user story. They do not represent the exact number of hours required.

| Points | Meaning |
|---:|---|
| 1 | Very simple |
| 2 | Simple |
| 3 | Moderate |
| 5 | Medium complexity |
| 8 | Complex |
| 13 | Very complex |

### 4. Planning Poker

Planning Poker is a team-based estimation technique.

The process followed is:

1. The Product Owner explains the user story.
2. Developers discuss the requirements.
3. Each developer selects a story point value.
4. All estimates are revealed together.
5. Differences in estimates are discussed.
6. The team agrees on a final estimate.

### 5. Sample Planning Poker Discussion

Consider US08 – Secure Online Payment.

| Developer | Initial Estimate |
|---|---:|
| Developer 1 | 5 |
| Developer 2 | 8 |
| Developer 3 | 13 |
| Developer 4 | 8 |

Developer 3 suggested 13 points because payment integration, transaction security and failure handling could involve additional complexity.

After discussion, the team agreed that an existing payment gateway could be integrated. Therefore, the final estimate was set to **8 story points**.

### 6. Reference Story Selection

**Selected Reference Story: US04 – View Product Details**

Story points: 2

This story was selected as the reference because its requirements are simple and easy to understand. The team can compare the complexity of other stories against it.

For example, searching for products requires more effort than displaying product details, so it receives 5 points instead of 2.

### Conclusion

MoSCoW helps the team identify important features, while Fibonacci estimation helps measure relative effort. Planning Poker encourages team discussion and helps reach a common estimation. The total estimated backlog size is 46 story points.