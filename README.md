# Project Pulse + KaaryaVidhan Work Log

Two apps that share one Firestore document per user (Firebase project `work-log-ledger`):

- **Project Pulse** (`pulse/`): Windows desktop widget (Electron). Shows what to work on NOW, quick progress logging with minutes and ★ key achievements, a Daily log with edit and delete, weekly commitments, and an hours-today meter against 8 h.
- **KaaryaVidhan Work Log** (`worklog-web/index.html`): single-page web app for the Daily Log, This Week planning, Projects & Activities, Weekly Wrap-up, the official 12-section weekly report and a dashboard. Hosted on Netlify.

Changes made in either app appear in the other within seconds.

**Start with [HANDOVER.md](HANDOVER.md).** It covers architecture, sync rules, build and release, tests, standing decisions, feature history and open items.

```
cd pulse && npm install && npm start                     # run Pulse
npx electron-builder --win dir --x64                     # build (from pulse/)
tests\run-test.cmd runner3 dlog                          # run a test (see tests/README.md)
```
