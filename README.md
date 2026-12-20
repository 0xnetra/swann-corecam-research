# Swann CoreCam (SWIFI-CORECAM) — Unauthenticated LAN Services

Investigation of a Swann CoreCam (SWIFI-CORECAM, firmware 1.1.75) on the author's
own LAN. Three unauthenticated services were observed: RTSP video/audio on TCP 554,
device-information disclosure via `GET /API10/getDeviceInfo` on TCP 85, and a
session-control endpoint `POST /API10/keepAlive` on TCP 85. LAN-only testing; WAN
exposure was not assessed.

## Findings

- **Unauthenticated RTSP (TCP 554)** — live H.264 1080p15 video and AAC 8 kHz mono
  audio accessible without credentials. Comparable to CISA CVE-2026-107607 on
  SWIFI-SE2KIC (CWE-306, CVSS 6.2 AV:L).
- **Unauthenticated device info (TCP 85)** — `GET /API10/getDeviceInfo` returns
  model, factory, serial, P2P ID, MACs, IP, SSID, firmware/agent versions, HW
  version, battery, and signal strength without authentication (CWE-200/306).
- **Unauthenticated keepAlive (TCP 85)** — `POST /API10/keepAlive` accepted without
  credentials; returns remaining session seconds (~300 s cap observed) (CWE-306).

## Key facts

- Model: SWIFI-CORECAM
- Firmware: 1.1.75 (production 1.1.39)
- Agent: 4.1.14 (production 4.1.8)
- Factory/ODM: Aoni (Ingenic-based)
- CWE: CWE-306, CWE-200
- CVSS reference: 6.2 (AV:L/AC:L/PR:N/UI:N/S:U/C:H/I:N/A:N)

## Full report

See [report/vulnerability-report.md](report/vulnerability-report.md).

## Repo layout

- `report/` — full writeup
- `evidence/` — redacted captures (serial, P2P ID, SSID, MACs redacted)
- `poc/` — reconnect script (edit `CAMERA` to your camera's LAN IP before running)

## Redaction

Serial, P2P ID, SSID, and MAC addresses are redacted in the public evidence.
Unredacted copies are kept private.

## Scope / disclaimer

- Tested on the author's own device and own LAN only.
- WAN exposure not tested.
- No destructive tests; no state-changing requests beyond `keepAlive`.
- P2P cloud service not tested.

## References

- CISA ICSA-26-286-02 / CVE-2026-107607
- Consumer Reports — Swann camera testing
- 2018 OzVision / Pen Test Partners finding

## Author / date / license

- Author: 0xnetra
- Date: 20/12/26
- License: [MIT](https://opensource.org/licenses/MIT)
