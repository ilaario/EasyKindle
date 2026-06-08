# LeraKindle

LeraKindle is a small, reversible layer over a jailbroken Kindle. Its purpose is
to give Lera a simple reading experience backed by a private shared library.

The project is currently in **Milestone 0**. No installation should be attempted
until the exact Kindle model, firmware, jailbreak status, and recovery options
are recorded in [`docs/DEVICE_INVENTORY.md`](docs/DEVICE_INVENTORY.md).

## Current workflow

1. Complete the device inventory.
2. Create and inspect an initial backup.
3. Verify the existing Kindle OS, KOReader, USB, and restart behavior.
4. Configure OPDS manually on the local network.
5. Run the reliability and usability tests.

When the Kindle is connected over USB, inspect its visible storage without
changing it:

```sh
./scripts/inspect_mounted_kindle.sh "/Volumes/Kindle"
```

## Documents

- [`AGENT.md`](AGENT.md): architecture, constraints, and development rules.
- [`docs/DEVICE_INVENTORY.md`](docs/DEVICE_INVENTORY.md): required device facts.
- [`docs/TEST_PLAN.md`](docs/TEST_PLAN.md): milestone acceptance tests.
- [`docs/USER_GUIDE_LERA.md`](docs/USER_GUIDE_LERA.md): short user-facing guide.
- [`docs/MAINTAINER_GUIDE.md`](docs/MAINTAINER_GUIDE.md): maintainer workflow.
- [`docs/RECOVERY.md`](docs/RECOVERY.md): recovery notes.

## Safety

This repository does not currently contain an installer, restore automation, or
OTA modification scripts. Those will only be added after the device inventory
is complete and the procedures have been verified for the exact device.
