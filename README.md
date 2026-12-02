# Classtopia

Classtopia is a gamified education platform for teaching coding in classrooms. It reuses the game engine from **Codetopia** (kept frozen as a separate project, baseline `codetopia-baseline-2026-12-01.zip`) and adds accounts, classes, assignments and teacher tools.

| Folder | What it is |
|---|---|
| `client/` | The game, a copy of the Codetopia engine with a network layer added (`client/js/net/api.js`). |
| `server/` | Node + Express + SQLite server: accounts, sessions, save sync. |
| `docs/` | Design, decisions and report notes. |
| `tests/` | Browser end-to-end tests (Playwright). Server unit tests are in `server/tests/`. |

## Run it

```
cd server
npm install
npm start            # http://localhost:3000 serves the game and the API together
npm test             # 46 API tests (accounts, recovery, save sync, classes)
```

**Offline demo build:** `python3 tools/build_single.py classtopia/client classtopia-offline.html` makes one HTML file. Opened from disk it runs a demo server inside the browser (`client/js/net/demo.js`, data in localStorage), so every online feature (accounts, teacher role, sync, and later classes and assignments) can be tried without the real server. Each new server feature gets a matching demo implementation, so the offline file always shows the latest work. The demo is for demonstration only and is not secure.

The client also still works with no server at all (open `client/index.html` through any static host, or build the single file with `tools/build_single.py`). It then uses local accounts and guest play exactly as Codetopia does.

## Milestones

- **M0** Design and risk: `docs/DESIGN.md`. Done.
- **M1** Backend and accounts: done (this version). Sign up and log in as student or teacher, progress saved to the account and synced between devices, offline fallback, Account panel (change password, recovery codes, delete account, move a device-only account online), forgot password with recovery codes, deployment files (`docs/DEPLOY.md`).
- **M2** Classes: done. Teachers make classes and get join codes (like `PLUM-4829`); students join with a code and can leave; the teacher sees the roster, resets passwords (temporary password, student must choose their own), removes students, closes joining, archives or deletes classes. Teachers land on their classes after logging in. In the offline demo, **Add sample students (demo)** fills a roster instantly.
- **M3** Assigning existing levels: next.

See `docs/DESIGN.md` for the plan of the rest and `docs/REPORT_NOTES.md` for decisions and evidence to use in the report.
