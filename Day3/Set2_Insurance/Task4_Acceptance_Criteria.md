# Task 4 – Acceptance Criteria

## Story 1: Register Insurance Claim

**Scenario 1: Successful claim registration**

- **Given:** The policyholder has entered valid policy and incident details.
- **When:** The policyholder submits the claim.
- **Then:** The system should register the claim and generate a unique claim ID.

**Scenario 2: Invalid policy number**

- **Given:** The policyholder enters an invalid or unrecognized policy number.
- **When:** The policyholder submits the claim.
- **Then:** The system should display a validation error and prevent claim registration.

## Story 2: Enter Policy Details

**Scenario: Valid policy details**

- **Given:** The policyholder is on the claim registration page.
- **When:** The policyholder enters a valid policy number.
- **Then:** The system should verify the policy and display the associated policy details.

## Story 3: Enter Incident Details

**Scenario: Complete incident information**

- **Given:** The policyholder has entered valid policy details.
- **When:** The policyholder provides the incident date, type and description.
- **Then:** The system should accept and save the incident information for claim submission.