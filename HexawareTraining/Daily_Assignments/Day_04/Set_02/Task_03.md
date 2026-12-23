# Task 3 - Impediment Log

Airline Web Check-in | Sprint Simulation

| Field | Details |
|---|---|
| ID | IMP-01 |
| Reported | Day 4 |
| Story Affected | US04 - Purchase a seat upgrade (8 points) |
| Problem | The payment gateway sandbox stopped responding during integration testing. |
| Impact | The team is unable to test successful payments, failed payments or seat upgrade confirmation. Because of this, US04 cannot satisfy the Definition of Done. |
| Owner | Scrum Master (follow-up); Dev 4 (technical checks) |
| Escalation Path | Scrum Master → Airline Payment Integration Lead → Payment Provider Support |
| Expected Resolution | End of Day 6 (target of two working days from the report) |
| Status | Still open on Day 5. During the sample review, access remains unavailable on Day 8. |

## How the Scrum Master Handles the Impediment

1. Ask Dev 4 to check the issue by sending a test request and record the error message without exposing any login credentials.
2. Report the problem to the payment integration lead on Day 4. Request a support ticket from the payment provider and ask for an estimated recovery time.
3. Allow developers to continue testing the interface and error-handling process using mock payment responses. However, these mock tests cannot replace actual integration testing.
4. Discuss with the Product Owner and Developers and prioritise regular check-in, free seat selection and boarding pass generation while the payment issue is unresolved.
5. Follow up on the support ticket every day. If the service is not restored by Day 6, escalate the issue to the integration lead and update the Product Owner about the delay.
6. Once the service is available again, Dev 4 and Dev 6 should perform real sandbox tests for both successful and failed payments. They must also confirm that a seat is assigned only after a successful payment. Close the impediment only after all these checks are completed successfully.

The Scrum Master is responsible for coordinating the removal of the blocker, while the payment provider is responsible for restoring its service. If US04 is still incomplete, it will be moved back to the Product Backlog, where the Product Owner can decide its priority.
