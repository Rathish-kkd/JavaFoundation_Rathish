# Task 03 - INVEST Review

I checked the user stories using the INVEST criteria: Independent (I), Negotiable (N), Valuable (V), Estimable (E), Small (S) and Testable (T).

| Story | I | N | V | E | S | T | Review |
|---|---|---|---|---|---|---|---|
| US01 | Yes | Yes | Yes | Yes | Yes | Yes | Clear purpose and requirements. |
| US02 | No | Yes | Yes | Yes | Yes | Yes | Initially depended on completing the booking process. |
| US03 | Yes | Yes | Yes | Yes | Yes | No | Successful booking was not clearly defined. |
| US04 | Yes | Yes | Yes | Yes | Yes | Yes | Clear purpose and requirements. |
| US05 | Yes | Yes | Yes | Yes | Yes | Yes | Clear purpose and requirements. |
| US06 | Yes | Yes | Yes | Yes | Yes | No | The result after cancellation was not clearly mentioned. |
| US07 | No | Yes | Yes | Yes | Yes | Yes | Initially combined rescheduling and cancellation. |
| US08 | Yes | Yes | Yes | Yes | Yes | Yes | Clear purpose and requirements. |
| US09 | Yes | Yes | Yes | Yes | Yes | Yes | Clear purpose and requirements. |
| US10 | Yes | Yes | Yes | Yes | Yes | Yes | Clear purpose and requirements. |
| US11 | Yes | Yes | Yes | Yes | Yes | Yes | Clear purpose and requirements. |
| US12 | Yes | Yes | Yes | Yes | Yes | Yes | Clear purpose and requirements. |

## Rewrites

| Story | First Draft | Reason for Change | Revised Story |
|---|---|---|---|
| US02 | As a patient, I want to see slots only while booking, so that I can choose a time. | It was dependent on the booking process and could not be tested separately. | As a patient, I want to see a doctor's available dates and time slots, so that I can choose a suitable time. |
| US03 | As a patient, I want booking to work properly, so that I can visit the hospital. | The word "properly" was unclear and the expected result was not defined. | As a patient, I want to book one available slot for a selected doctor, so that I can arrange my hospital visit. |
| US06 | As a patient, I want to cancel easily, so that I do not have to go. | The cancellation result was not clearly explained. | As a patient, I want to cancel an upcoming appointment from my account, so that the slot can be used by another patient. |
| US07 | As a patient, I want to reschedule and cancel before viewing changes, so that I know my appointment status. | It combined two different activities into one story. | As a patient, I want to see the latest date, time and status of my appointment, so that I can check whether a change or cancellation worked. |

## Final Review

After making the changes, the user stories are clearer and easier to understand. Each story has a separate purpose and can be estimated and tested individually.

Existing doctor details, available slots and appointment records can be used as test data. Although some stories share booking information, they can still be tested separately. Acceptance criteria will help the team verify whether each feature works as expected.
