# Maintainer Guide

## Before changing the device

1. Complete `DEVICE_INVENTORY.md`.
2. Verify the selected instructions and packages against the exact model and
   firmware.
3. Create and inspect an initial USB backup.
4. Confirm that Kindle OS, restart, USB storage, and KOReader already work.
5. Record what changed and how to remove it.

## First release scope

The first release should contain only:

- One obvious entry point named `Read books`.
- A verified way to open KOReader.
- A manually configured OPDS catalog named `Home Library`.
- At least three books downloaded for offline reading.
- A backup procedure.

Do not add automatic OTA changes, automatic restore, remote administration, or
a custom launcher until the basic workflow passes `TEST_PLAN.md`.

## OPDS rollout

Start with an OPDS endpoint reachable only on the trusted home network. Verify
the full browse-and-download flow on the actual Kindle before considering
Internet exposure.

If remote access is later enabled, require HTTPS and dedicated read-only
credentials compatible with the tested KOReader version. Do not expose the
administration interface through the OPDS hostname.

## Change log

| Date | Change | Files/device paths | Rollback |
| --- | --- | --- | --- |
| TODO | TODO | TODO | TODO |
