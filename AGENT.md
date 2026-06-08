# AGENT.md

## Project: LeraKindle

### Purpose

This project exists to make a jailbroken Kindle simple, safe, and pleasant to use for a non-technical reader.

The Kindle is intended as a gift for Lera. The goal is not to create a real alternative operating system. The goal is to create a clean, controlled, low-risk reading experience on top of the existing Kindle OS, using jailbreak tools such as KUAL, MRPI, KOReader, and safe helper scripts.

The final user should not need to understand jailbreaking, KUAL internals, MRPI, OTA blocking, shell scripts, or Kindle filesystem structure.

The Kindle should feel like a simple reading device with a private shared library.

---

## Core idea

Build a “Kindle appliance”, not a new operating system.

The intended stack is:

```text
Kindle OS
  ↓
Jailbreak + Hotfix
  ↓
KUAL + MRPI
  ↓
KOReader
  ↓
LeraKindle launcher / scripts / configuration
  ↓
Calibre-Web / Calibre OPDS library hosted on a home Mac server
```

The Kindle should be configured so that Lera can:

```text
1. Open the reader.
2. Browse the shared library.
3. Download books.
4. Read books.
5. Avoid touching dangerous settings.
```

---

## Non-goals

Do NOT attempt to:

- Replace Kindle OS.
- Modify the bootloader.
- Modify the kernel.
- Modify low-level partitions.
- Flash custom firmware.
- Change the root filesystem unless explicitly required by a known safe jailbreak tool.
- Create a full Linux distro for Kindle.
- Disable recovery paths.
- Rely on undocumented destructive commands.
- Make changes that increase the chance of bricking the device.
- Expose jailbreak/dev tools to the final user.
- Require Lera to run terminal commands.

This project must stay boring, safe, and maintainable. Heroic embedded Linux adventures are not wanted here.

---

## Target user experience

The ideal user experience is:

```text
Turn on Kindle
→ Open “Read Books” / KOReader
→ Open “Online Library”
→ Download a book
→ Read
```

The user should not see or need to understand:

- KUAL internals
- MRPI packages
- OTA binaries
- USB networking
- SSH
- Shell scripts
- System folders
- Kindle jailbreak terminology

If something is technical, hide it behind a simple menu item or leave it only for the maintainer.

---

## Hardware assumptions

Assume:

- Device: Amazon Kindle, jailbroken.
- Firmware/model may vary.
- Kindle OS is still present.
- KOReader is available or will be installed.
- KUAL and MRPI are available or will be installed.
- The device uses an e-ink screen, so UI updates should be conservative.
- The Kindle may have limited CPU, RAM, storage, and filesystem permissions.

Before making any model-specific assumption, inspect the environment or require a clearly documented config variable.

---

## Safety principles

Safety is more important than elegance.

Follow these rules:

1. Never touch boot-critical files.
2. Never overwrite system files without backup.
3. Never assume the Kindle model or firmware version.
4. Never run destructive commands automatically.
5. Always make scripts idempotent where possible.
6. Always log actions.
7. Always provide a rollback path.
8. Always keep the original Kindle OS usable.
9. Always prefer user-space scripts and KUAL extensions.
10. Never expose dangerous maintenance actions in the normal user menu.

Dangerous commands must not be used unless explicitly approved by the maintainer:

```sh
rm -rf /
dd
mkfs
mount -o remount,rw /
flash_*
reboot into unknown mode
partition writes
firmware writes
```

---

## OTA update policy

Amazon OTA updates are considered a threat to the jailbreak.

The project should include helper checks and documentation for OTA status, but it must not invent unsafe OTA-blocking logic.

Use only established jailbreak-community tools and procedures for OTA blocking, such as Rename OTA Binaries / OTArenamer, when appropriate for the specific Kindle firmware and jailbreak method.

The project may include:

- A status check script.
- A reminder in the user guide.
- A maintainer-only menu item to inspect OTA status.
- Documentation telling the user not to update or factory reset the Kindle.

The project must NOT:

- Download firmware updates.
- Install firmware updates.
- Modify OTA internals using unverified commands.
- Pretend OTA protection is guaranteed.

---

## Home server / library architecture

The shared library is hosted on a home Mac server, not on the daily-use Mac.

Preferred architecture:

```text
Home Mac server
├── Calibre library
├── Calibre-Web or Calibre-Web Automated
├── OPDS endpoint
├── Cloudflare Tunnel
└── Access/authentication layer

Kindle
├── KOReader
└── Preconfigured OPDS catalog
```

The Kindle should access the library through KOReader’s OPDS support.

The expected flow:

```text
User uploads books to Calibre-Web
↓
Calibre/Calibre-Web organizes them
↓
KOReader opens OPDS catalog
↓
User downloads selected books
↓
User reads offline
```

The project does not need to implement full automatic Kindle Store-style sync.

Manual download through KOReader is acceptable and preferred for reliability.

---

## Cloudflare / security notes

The library is exposed over the Internet through Cloudflare Tunnel.

Do not assume the service is safe just because it uses Cloudflare.

Recommended model:

```text
library.example.com
→ Cloudflare Access
→ Web UI for humans

opds.example.com
→ simple authentication compatible with KOReader
→ OPDS endpoint
```

Reason:

- Cloudflare Access is good for browser-based human login.
- KOReader may not handle complex Cloudflare Access redirects/token flows well.
- A separate OPDS endpoint with simple authentication may be more reliable.

Security requirements:

- No public unauthenticated Calibre-Web admin panel.
- Use HTTPS.
- Use strong credentials.
- Use separate users where possible.
- Avoid exposing admin features to the OPDS endpoint.
- Do not hardcode real passwords in scripts.
- Store secrets in config files that are excluded from Git.

---

## Repository structure

Suggested structure:

```text
LeraKindle/
├── AGENT.md
├── README.md
├── config/
│   ├── example.env
│   ├── koreader/
│   └── kual/
├── scripts/
│   ├── install.sh
│   ├── backup.sh
│   ├── restore.sh
│   ├── check_environment.sh
│   ├── check_ota_status.sh
│   └── sync_config.sh
├── kual-extensions/
│   └── lerakindle/
│       ├── menu.json
│       ├── start.sh
│       ├── open_koreader.sh
│       ├── open_library.sh
│       ├── help.sh
│       └── maintainer/
│           ├── backup.sh
│           ├── diagnostics.sh
│           └── ota_status.sh
├── docs/
│   ├── USER_GUIDE_LERA.md
│   ├── MAINTAINER_GUIDE.md
│   ├── RECOVERY.md
│   └── SERVER_SETUP.md
└── tests/
    └── shellcheck/
```

---

## KUAL extension behavior

Create a simple KUAL extension called `LeraKindle`.

The normal user menu should expose only safe actions:

```text
LeraKindle
├── Read books
├── Download books from library
├── Help
└── Device info
```

Maintainer-only actions should be clearly separated:

```text
LeraKindle Maintenance
├── Backup config
├── Restore config
├── Check OTA status
├── Diagnostics
└── Restart KOReader
```

Do not put destructive actions in the normal user menu.

Do not include actions like “factory reset”, “update firmware”, “delete library”, or “disable jailbreak”.

---

## KOReader configuration goals

KOReader should be the main reading environment.

Configure KOReader to:

- Show a clean file browser.
- Include the OPDS catalog for the home library.
- Use sensible default fonts.
- Support EPUB/PDF well.
- Store downloads in a predictable folder.
- Avoid unnecessary menus for the user where possible.
- Keep reading offline after books are downloaded.
- Prefer stable defaults over experimental options.

Suggested folders:

```text
/documents/Books/
/documents/PDF/
/documents/Manga/
/documents/Downloaded/
```

The OPDS catalog should be named something friendly, for example:

```text
Home Library
```

Avoid names like “Calibre OPDS endpoint”, because apparently we do not need to punish the user for wanting to read.

---

## Scripts

All shell scripts must:

- Use POSIX sh where possible.
- Use bash only if necessary.
- Start with strict-ish safety where compatible:

```sh
#!/bin/sh
set -eu
```

- Print clear messages.
- Log to a project-specific log file when possible.
- Check that expected directories exist before writing.
- Avoid absolute destructive paths.
- Create backups before overwriting files.
- Be idempotent.
- Fail safely.

Example style:

```sh
#!/bin/sh
set -eu

APP_NAME="LeraKindle"
LOG_FILE="/mnt/us/extensions/lerakindle/lerakindle.log"

log() {
  printf '%s %s\n' "$(date '+%Y-%m-%d %H:%M:%S')" "$*" >> "$LOG_FILE"
}

info() {
  printf '%s\n' "$*"
  log "$*"
}
```

---

## Backup requirements

The project should provide backup scripts for:

- KOReader settings.
- KUAL extension files.
- LeraKindle config.
- OPDS catalog settings if stored locally.
- Any custom user-facing guide files.

Backup output should go to a visible USB-accessible folder, for example:

```text
/mnt/us/LeraKindle_Backup/
```

Backups should be timestamped:

```text
LeraKindle_Backup_YYYY-MM-DD_HH-MM-SS/
```

Never overwrite an existing backup silently.

---

## Recovery requirements

Create a `RECOVERY.md` document for the maintainer.

It should explain:

- How to reboot the Kindle.
- How to connect by USB.
- How to restore the LeraKindle config.
- How to reinstall the KUAL extension.
- How to reinstall or reconfigure KOReader.
- What not to touch.
- What information to collect before asking for help.

The recovery process should assume that Lera should not need to fix the device herself.

---

## User guide requirements

Create a short `USER_GUIDE_LERA.md`.

Tone: simple, warm, direct.

It should explain only:

- How to open the reader.
- How to download a book.
- How to add books through the web library.
- How to read offline.
- What not to press.
- What to do if something freezes.

Avoid technical language.

Example warnings:

```text
Please do not update the Kindle.
Please do not factory reset it.
Please do not connect it to an Amazon account unless Dario says it is okay.
If something looks strange, restart the Kindle first.
```

Do not mention scary internal details unless necessary.

---

## Server guide requirements

Create `SERVER_SETUP.md` for the home Mac server.

It should document:

- Calibre library location.
- Calibre-Web / Calibre-Web Automated setup.
- Cloudflare Tunnel setup.
- Domain/subdomain layout.
- Authentication model.
- OPDS endpoint URL.
- Backup strategy.
- How to restart services.
- How to add users.
- How to rotate passwords.
- What to check if KOReader cannot connect.

Do not include real secrets.

Use placeholders:

```text
LIBRARY_DOMAIN=library.example.com
OPDS_DOMAIN=opds.example.com
CALIBRE_LIBRARY_PATH=/path/to/calibre-library
```

---

## Configuration and secrets

Never commit secrets.

Use example files:

```text
config/example.env
```

Real config files should be ignored by Git:

```text
.env
config/local.env
config/secrets.env
```

Example config:

```sh
LIBRARY_NAME="Home Library"
OPDS_URL="https://opds.example.com/opds"
DOWNLOAD_DIR="/mnt/us/documents/Downloaded"
KOREADER_DIR="/mnt/us/koreader"
KUAL_EXT_DIR="/mnt/us/extensions/lerakindle"
```

---

## Testing

Before suggesting changes, check:

- Shell syntax.
- Paths.
- Idempotency.
- Whether commands are safe on Kindle.
- Whether scripts fail gracefully.
- Whether changes are reversible.

Use `shellcheck` for shell scripts where possible.

Avoid relying on tools that may not exist on Kindle unless checking for them first.

Kindle environments can be minimal. Assume missing utilities.

---

## Development approach

Work in small increments.

Preferred order:

1. Complete Milestone 0 and record the exact device environment.
2. Create repo structure.
3. Write docs and test checklists.
4. Create safe config files.
5. Create KUAL extension skeleton.
6. Add launcher scripts.
7. Configure and manually verify KOReader OPDS access.
8. Add backup/restore scripts.
9. Add diagnostics.
10. Add server setup docs.
11. Only then add convenience features.

Do not jump directly into complex automation.

---

## Expected milestone 0

Milestone 0 is mandatory before installing or changing anything on the Kindle.

Record:

```text
- Exact Kindle model and serial-number prefix
- Current firmware version
- Jailbreak method and current status
- Hotfix, KUAL, MRPI, and KOReader versions
- KOReader package variant required by the device
- Available storage
- Current OTA-protection status
- Whether USB file access, restart, Kindle OS, and KOReader work
```

Create an initial USB-accessible backup before making changes.

Do not infer compatibility from a similar Kindle model. Use the exact model and
firmware when choosing installation packages or community procedures.

Milestone 0 is complete only when the maintainer can:

```text
1. Restart the Kindle normally.
2. Open the original Kindle interface.
3. Open KOReader.
4. Connect the Kindle over USB.
5. Identify how to remove only LeraKindle files.
```

---

## Expected first milestone

Milestone 1 should produce:

```text
- KUAL extension skeleton
- One obvious user entry point: "Read books"
- Script to open KOReader
- Manually verified OPDS catalog configuration
- At least three books already downloaded
- Basic user guide
- Basic maintainer guide
- Backup script
- Reliability and usability test results
```

The Kindle should remain fully usable even if LeraKindle is removed.

Milestone 1 should not include a custom launcher screen, automatic restore,
automatic OTA changes, or complex remote-access authentication.

The preferred initial OPDS deployment is local-network-only. Remote OPDS access
may be added later after the local workflow is stable and its authentication
has been verified with the actual Kindle and KOReader version.

---

## Expected second milestone

Milestone 2 should produce:

```text
- Better KOReader configuration helper
- OPDS catalog preconfiguration
- Diagnostics script
- OTA status check helper
- Improved backup/restore
- Server setup documentation
```

---

## Expected third milestone

Milestone 3 may add:

```text
- Friendly launcher screen
- Optional custom screensaver
- Better “Download books” flow
- Local help page
- Cleaner library folders
```

Do not add features that increase fragility without a clear benefit.

---

## Style rules for generated code

Code should be:

- Conservative.
- Readable.
- Documented.
- Minimal.
- Reversible.
- Safe by default.

Avoid clever hacks.

Avoid one-liners that modify important files.

Avoid unexplained magic paths.

Every script should include comments explaining why it exists.

---

## Style rules for documentation

Documentation should be split by audience:

- Lera: simple usage only.
- Maintainer: technical setup and recovery.
- Developer/Codex: architecture and constraints.

Do not mix all details into one giant README.

The final user should never need to read developer documentation.

---

## Testing strategy

The maintainer knows how the system works and therefore cannot be the only
usability tester.

Separate testing into:

### Reliability testing

The maintainer must verify:

- Normal startup and repeated restart.
- Opening a previously downloaded book.
- Reading while offline.
- OPDS behavior when Wi-Fi is unavailable.
- OPDS behavior when the library server is unavailable.
- Recovery after KOReader freezes or exits unexpectedly.
- Behavior when storage is low.
- Backup creation and inspection.
- Removal of LeraKindle without affecting Kindle OS or KOReader.

### Usability testing

Give the Kindle and `USER_GUIDE_LERA.md` to a person who has not seen the
project. Do not explain the interface or provide hints during the test.

Ask the tester to:

```text
1. Open a book already on the Kindle.
2. Download a new book from the shared library.
3. Return to the book they were reading.
4. Recover from one simulated failure using the user guide.
```

Record every hesitation, wrong turn, and question. Treat each one as a possible
UI or documentation defect.

If an in-person tester is unavailable, run the same test remotely with Lera on
a video call. Ask her to think aloud, but do not guide her through the steps.

### Milestone 1 acceptance criteria

Milestone 1 is accepted only when:

```text
- A new tester can open an existing book without assistance.
- A new tester can download a book using only the user guide.
- The tester cannot accidentally access destructive actions.
- Reading continues normally without network access.
- Server or network failure does not damage local books or configuration.
- The maintainer can restore the configuration from documented steps.
```

---

## Important reminders

This is a gift project.

The point is not to show off technical complexity.

The point is to make the Kindle feel calm, reliable, and personal.

When choosing between:

```text
more powerful but fragile
```

and

```text
less powerful but stable
```

choose stable.

When choosing between:

```text
technically elegant
```

and

```text
easy for Lera
```

choose easy for Lera.

When choosing between:

```text
real alternative OS
```

and

```text
safe controlled launcher over Kindle OS
```

choose the safe controlled launcher.
