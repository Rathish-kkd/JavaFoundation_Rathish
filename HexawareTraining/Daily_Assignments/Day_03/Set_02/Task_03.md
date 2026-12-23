# Task 03 - INVEST Review

I - Independent, N - Negotiable, V - Valuable, E - Estimable, S - Small, T - Testable.

## Initial Review and Splitting

| Initial Story | Problem | Vertical Split |
|---|---|---|
| As a policyholder, I want to upload, view and replace claim documents, so that I can provide the required proof. | Contains multiple functions, making it difficult to estimate and complete in one story (E, S). | US05: Upload documents; US06: View documents; US07: Replace rejected documents. |
| As a policyholder, I want to receive claim decisions, view settlement amounts and get payment updates, so that I know my claim result. | Combines different activities and makes testing difficult (E, S, T). | US11: Decision notification; US12: View settlement amount; US13: Payment confirmation. |

Each split story provides a separate feature that the customer can use and test. The stories are divided based on functionality, not into frontend, backend and database tasks.

## Review of Final Stories

Y = Meets the criterion; D = Has a dependency to manage.

| Story | I | N | V | E | S | T | Review Note |
|---|---|---|---|---|---|---|---|
| US01 | Y | Y | Y | Y | Y | Y | Select policy and check eligibility. |
| US02 | D | Y | Y | Y | Y | Y | Depends on US01. Enter and save incident details. |
| US03 | D | Y | Y | Y | Y | Y | Depends on US01 and US02. Review and submit the claim. |
| US04 | D | Y | Y | Y | Y | Y | Depends on US03. Generate and display claim reference number. |
| US05 | D | Y | Y | Y | Y | Y | Depends on US03. Upload and validate documents. |
| US06 | D | Y | Y | Y | Y | Y | Depends on US05. Display uploaded documents. |
| US07 | D | Y | Y | Y | Y | Y | Depends on US05. Replace rejected documents. |
| US08 | D | Y | Y | Y | Y | Y | Depends on US03. Display submitted claims. |
| US09 | D | Y | Y | Y | Y | Y | Depends on US08. Show the current claim status. |
| US10 | D | Y | Y | Y | Y | Y | Depends on US08. Display additional information requests. |
| US11 | D | Y | Y | Y | Y | Y | Depends on US03. Send claim decision notifications. |
| US12 | D | Y | Y | Y | Y | Y | Depends on US03. Display approved settlement amount. |
| US13 | D | Y | Y | Y | Y | Y | Depends on US03. Send payment confirmation notifications. |

## Final Review

Some stories depend on the completion of earlier stories. These dependencies should be considered while planning and estimating the work.

US05 (Upload Supporting Documents) may require more effort than the other stories. For the first version, the team can allow one file per upload in PDF, JPG or PNG format, with a proposed maximum size of 10 MB. The Product Owner should confirm these limits before development.
