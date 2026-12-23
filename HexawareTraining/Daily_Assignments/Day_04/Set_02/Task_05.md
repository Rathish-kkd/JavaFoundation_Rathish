# Task 5 - Sprint Review

Insurance Claims Portal | Day 8 (Sample Review)

**Sprint Goal:** Enable customers to submit insurance claims, verify claim details, track claim status and receive updates through the online portal.

**Participants:** Product Owner, Scrum Master, six developers, insurance operations team and a customer service representative.

## Agenda (35 minutes)

| Time | Topic | Lead |
|---|---|---|
| 5 min | Review the sprint goal and discuss the overall progress | Product Owner |
| 15 min | Demonstrate the completed insurance claim features | Developers |
| 5 min | Discuss the pending work and any blockers | Dev 4 / Scrum Master |
| 10 min | Gather feedback and decide changes to the product backlog | Everyone |

## Demonstration script

Use a sample insurance claim in the test environment to demonstrate the completed features.

| Story | Demo action | Expected result / acceptance criteria | Sample outcome |
|---|---|---|---|
| US01 - Submit Insurance Claim | Enter the required details and submit a new claim. Also try submitting without filling mandatory fields. | Claim is submitted successfully when all required details are provided. Missing information displays an error message. | Done |
| US02 - Verify Claim Details | Open the submitted claim and check the entered information. Try continuing with incomplete details. | Correct claim details are displayed. Incomplete information prevents further processing. | Done |
| US03 - Track Claim Status | Search for a submitted claim and check its current status. | The portal displays the correct claim status and provides updated information. | Done |
| US05 - Receive Claim Notifications | Complete a claim status update and check the notification. | Customer receives a notification when the claim status changes. | Done |
| US04 - Process Claim Approval | Explain the claim approval process and show the pending issue. | Approved claims should be updated successfully, while rejected claims should display the correct reason without changing the approval status. | Not Done: verification pending |

## Sprint outcome and feedback

In this simulation, 16 out of the planned 24 story points have met the Definition of Done. The remaining 8 points are related to US04.

The main goal of the sprint is achieved because customers can submit claims, verify their details, track claim status and receive notifications. However, the claim approval feature is still incomplete and is not included in the usable increment.

Ask stakeholders whether the claim status information is easy to understand and whether the notifications provide the required details. Record their actual feedback during the review.

The Product Owner will review the feedback and update the product backlog by prioritising US04 and any newly identified requirements for the next sprint.
