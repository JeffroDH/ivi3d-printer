# ivibridge release builds

Built `ivibridge` releases for the printer's A33 (static ARM ELF), one file per version. Source and the change list: [a33_bridge/](../../a33_bridge/README.md) and [a33_bridge/CHANGELOG.md](../../a33_bridge/CHANGELOG.md). Install steps are in the a33_bridge README. `sha256sum -c SHA256SUMS` checks the files; each tarball also carries its own `SHA256SUMS`.

| File | Version | Contents |
|---|---|---|
| `ivibridge_boot_0.1.1.tar` … `ivibridge_boot_0.1.3.tar` | 0.1.1–0.1.3 | `ivibridge`, `ivibridge-ram.sh`, `boot.sh`, `install.sh`, `uninstall.sh` |
| `ivibridge_0.1.4`, `ivibridge_0.1.5` | 0.1.4, 0.1.5 | Bare ELF |
| `ivibridge_0.1.6.tar` … `ivibridge_0.1.9.tar` | 0.1.6–0.1.9 | `ivibridge`, `www/index.html` (0.1.9 adds `www/logo.svg`) |
| `ivibridge_0.1.10.tar`, `ivibridge_0.1.12.tar` … `ivibridge_0.1.14.tar` | 0.1.10, 0.1.12–0.1.14 | `ivibridge`, `ivibridge-ram.sh`, `www/` |
| `ivibridge_0.1.11.tar` | 0.1.11 | `ivibridge` only |
| `ivibridge_0.1.17`, `ivibridge_0.1.18` | 0.1.17, 0.1.18 | Bare ELF |
| `ivibridge_0.1.19.tar` | 0.1.19 | `ivibridge`, `www/index.html` |
| `ivibridge_0.1.20.tar`, `ivibridge_0.1.23.tar` | 0.1.20, 0.1.23 | `ivibridge` only |
| `ivibridge_0.1.21.tar`, `0.1.22`, `0.1.24`–`0.1.26` | 0.1.21–0.1.26 | `ivibridge`, `index.html` |
| `pc_0.1.19/` | PC bridge 0.1.19 | Linux, Windows and macOS packages of the computer-side USB bridge ([bridge/](../../bridge/README.md)) |

0.1.15 and 0.1.16 have no stored build. The current release is 0.1.26.

No per-printer API key, SSH key or Wi-Fi credential is in these files; the install script creates `/userapp/ivibridge/apikey` on the printer. The PC bridge packages contain only the stock IVI 3licer default token, which is already public.
