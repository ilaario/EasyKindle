# Test Plan

Run these tests before giving the Kindle to Lera. Record failures and fixes
instead of relying on memory.

## Reliability tests

| Test | Expected result | Result |
| --- | --- | --- |
| Restart Kindle three times | Kindle OS and KOReader remain usable | TODO |
| Open a downloaded book offline | Book opens and reading position works | TODO |
| Open library without Wi-Fi | Clear failure; local books remain usable | TODO |
| Open library while server is offline | Clear failure; no configuration damage | TODO |
| Exit KOReader unexpectedly and reopen it | KOReader reopens without manual repair | TODO |
| Inspect free storage | Enough space remains for normal operation | TODO |
| Create and inspect backup | Backup is readable and does not overwrite another | TODO |
| Remove only LeraKindle files | Kindle OS and KOReader remain usable | TODO |

## Clean-room usability test

Use a tester who has not seen the setup. Give them only the Kindle and
`USER_GUIDE_LERA.md`. Do not provide hints.

| Task | Success condition | Observations |
| --- | --- | --- |
| Open an existing book | Completed without assistance | TODO |
| Download a book | Completed using only the guide | TODO |
| Return to the previous book | Completed without assistance | TODO |
| Recover from simulated lost Wi-Fi | Local reading continues | TODO |

Record every question, hesitation, and wrong turn:

- TODO

## Milestone 1 decision

- [ ] A new tester can open an existing book without assistance.
- [ ] A new tester can download a book using only the guide.
- [ ] Destructive maintenance actions are not exposed.
- [ ] Reading works offline.
- [ ] Network/server failure does not damage local content.
- [ ] The maintainer can follow the documented recovery procedure.
