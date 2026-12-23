# Task 04 - Claim Registration Acceptance Criteria

## US01 - Select an Insurance Policy

**Scenario: Eligible Policy**

- Given I am logged in and have an eligible insurance policy.
- When I select the policy and continue.
- Then the selected policy should be linked to my draft claim.

**Scenario: No Eligible Policy**

- Given I do not have an eligible policy for the incident.
- When I try to continue.
- Then the portal should display a message saying that no eligible policy is available and should not allow me to proceed.

## US02 - Enter Incident Details

**Scenario: Valid Incident Details**

- Given I have selected an eligible policy.
- When I enter the incident date, type and description correctly and save.
- Then all the entered details should be saved in my draft claim.

**Scenario: Invalid Incident Details**

- Given I have selected an eligible policy.
- When I enter a future date or leave the description empty and try to save.
- Then an error message should be displayed for the invalid field and the incorrect details should not be saved.

## US03 - Review and Submit a Claim

**Scenario: Successful Claim Submission**

- Given my draft contains an eligible policy and valid incident details.
- When I review the details and click Submit.
- Then the claim should be created with the status as Submitted.

**Scenario: Duplicate Claim Submission**

- Given I have already submitted my claim.
- When I click the Submit button again.
- Then the existing claim should remain unchanged and no duplicate claim should be created.

## US04 - Receive a Claim Reference Number

**Scenario: Display Claim Reference**

- Given my claim has been submitted successfully.
- When I open the confirmation page.
- Then the portal should display a unique reference number for my claim.

**Scenario: Failed Claim Submission**

- Given my claim submission was unsuccessful.
- When I check the submission result.
- Then no new reference number should be generated and the portal should display a message that the claim was not submitted.
