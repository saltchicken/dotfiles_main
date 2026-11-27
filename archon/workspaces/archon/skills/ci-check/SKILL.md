+++
command = "ci"
description = "Run the full cargo workspace check (fmt, clippy, check); inherits an after_turn desktop notification from base-notify."
extends = "base-notify"
name = "ci-check"
tools = ["cargo"]
+++
# CI Check Workflow

Run the full verification pass over the workspace in this single turn:

1. `cargo` `action: "fmt_check"` — formatting.
2. `cargo` `action: "clippy"` — lints.
3. `cargo` `action: "check"` — full compilation of all targets.

Stop early and skip the remaining steps if one hard-fails (e.g. a type error), since later steps depend on it.

Then give a one-line-per-step summary in chat (pass ✅ / fail ❌ + short reason).

## Completion notification
You do **not** need to call `notify` yourself. This skill `extends` `base-notify`, whose `after_turn` hook fires automatically the moment your turn completes and pings the user (summary reads `ci-check finished`) — no prompt bookkeeping required.
