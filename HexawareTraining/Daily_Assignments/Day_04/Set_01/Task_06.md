# Definition of Done - Build Pipeline

The Definition of Done is the checklist that the team uses before calling a story complete. For the wallet app, a story should work as expected, pass the required tests, be reviewed and be part of the shared codebase.

| Pipeline stage | Definition of Done check |
|---|---|
| Build | The application compiles successfully, dependencies are installed and there are no build errors. |
| Test | Unit and integration tests pass. Wallet balance, failed payments, insufficient balance and duplicate refunds are tested as applicable. Acceptance criteria are checked in the test environment. |
| Review | Another developer checks the code, including validation, access control and money-handling logic. Review comments and critical defects are resolved. |
| Merge | The approved changes are merged into the shared branch and the pipeline passes again. The change is available in the test environment and the ticket contains the relevant test result or documentation. |

A story is marked Done only when all applicable checks have passed. If a test fails or review comments are open, the story stays in progress. This is how Scrum and DevOps work together: the team can deliver a tested increment at the end of the sprint rather than leaving testing until later.
