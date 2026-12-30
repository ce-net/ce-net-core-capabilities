# CE-Net General Core Capabilities (`ce://core-caps`)

Host-agnostic, open-source (`MIT OR Apache-2.0`) Pure Blood `0.0.26` capability packages and universal installer (`ce-cap-install`) for every CE-Net user, organization, and autonomous agent.

## Included General Capabilities (7)

| Slug | Cell ID | Pure URI | Purpose |
|---|---|---|---|
| `compute-recovery` | `cell:ce.compute_recovery@1.0.0` | `ce://compute-recovery` | Fail-closed compute recovery, zero-Chromium reaper & multi-node placement router |
| `session-boot` | `cell:ce.session_boot@1.0.0` | `ce://session-boot` | Multi-provider agent session-boot & live fleet topology context |
| `triad-harness` | `cell:ce.triad_harness@1.0.0` | `ce://triad-harness` | Multi-provider warm-triad harness with provider-death & dead-host failover |
| `standing-grants` | `cell:ce.standing_grants@1.0.0` | `ce://standing-grants` | Mathematical capability attenuation, standing envelopes & passkey-lock engine (`ce-perm`) |
| `recursive` | `cell:ce.recursive_engine@1.0.0` | `ce://recursive` | Scheduled self-recursive improvement & depth-bounded child-agent spawner |
| `browser-blood-core` | `cell:browser.blood_core@1.0.0` | `ce://browser-blood-core` | Pure Blood headless browser, static verifier, rasterizer & cached `.blood` script runner (`ce-blood-browse`, `ce-blood-run`) |
| `bot-auditor` | `cell:ce.bot_auditor@1.0.0` | `ce://bot-auditor` | Scheduled autonomous agent usefulness auditor (`ce-bot-auditor`) |

## Quickstart

```sh
# List all installable capabilities
ce-cap-install list

# Inspect security posture, BLAKE3-256 digest, arch support & passkey locks
ce-cap-install inspect compute-recovery

# Generate an admission-checked, SacredWorkstation-aware installation plan
ce-cap-install plan compute-recovery

# Verify digest & dry-run install
ce-cap-install install compute-recovery --dry-run

# Verify any TRANA-CAP-CONTENT-1.0 descriptor fail-closed
ce-cap-install verify packages/compute-recovery/.well-known/ce-capability.json
```

## Security & Generality Guarantees

- **Zero Hardcoded Peers:** `dynamic_mesh_discovery: true` and `zero_personal_hosts: true` across all 7 packages; systemd templates use `%h` exclusively.
- **Single Shared Commerce Backend:** All 7 packages publish to `ce://market` (`PublicOpenSource`, `$0`, `MIT OR Apache-2.0`).
- **4 Hard-Denied Passkey Locks:** `Pay`, `SignLegal`, `PermanentDelete`, and `ExternalSend` are forbidden from auto-granting and route strictly to `ce://approve`.
- **SacredWorkstation Guard:** Refuses installing background daemons on macOS/workstations, automatically selecting `darwin/arm64-client` lightweight client mode while offloading daemons to admitted Linux workers.
- **Zero Chromium & Zero Loopback Leaks:** All verification uses `ce-blood-browse` and pure `ce://` URIs.

## Build & Verify (Linux Worker)

```sh
blood check
blood test --engine vm
blood lint
blood build --release --opt 3 --lto full -o dist/ce-cap-install
sh scripts/audit-generality.sh
```
