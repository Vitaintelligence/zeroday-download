# ZeroDay downloads

## Desktop 4.4.0-rc.1 (public test build)

[Download the test ZIP](https://raw.githubusercontent.com/Vitaintelligence/zeroday-download/26e31b7f37a3f42da4b7f19a4871a88ed02b8c9c/ZeroDay-Desktop-Test.zip) · [Test build notes](https://github.com/Vitaintelligence/zeroday-download/blob/26e31b7f37a3f42da4b7f19a4871a88ed02b8c9c/RC-NOTES.md)

This build adds the centered Hold-G answer card and cleaner setup. Extract it into a fresh folder and follow `TESTING.md`. The native Windows and macOS checks are still pending; the regular downloader below remains on v4.3.

Download the [public v4.3 ZIP](https://github.com/Vitaintelligence/zeroday-download/releases/download/v4.3/ZeroDay-Client.zip). No GitHub account or access to the private development repository is needed. The ZIP is the older client; it does not include the new cash/UPI checkout.

**Use v4.3 only for a fresh test installation, not a customer rollout.** The Windows client can clear saved sign-in files when the backend denies access. Do not test with an existing installation or license. The source downloader below does not run the client or modify existing folders.

## Windows: download and verify (PowerShell)

```powershell
git clone https://github.com/Vitaintelligence/zeroday-download.git
cd zeroday-download
.\install.ps1
```

If your environment blocks local PowerShell scripts, use the ZIP link instead of changing execution policy. To check the manually downloaded archive, run `Get-FileHash .\ZeroDay-Client.zip -Algorithm SHA256` and compare to `79ade1febd110c81e58cbc51e2db2501195eb43894879bab4ff948230984a154`.

## macOS: fresh test

Quit any running ZeroDay session first. With Python 3.10+ installed:

```bash
zd_dir=$(mktemp -d) && cd "$zd_dir" &&
  curl -fL https://github.com/Vitaintelligence/zeroday-download/releases/download/v4.3/ZeroDay-Client.zip -o ZeroDay-Client.zip &&
  printf '%s\n' '79ade1febd110c81e58cbc51e2db2501195eb43894879bab4ff948230984a154  ZeroDay-Client.zip' | shasum -a 256 -c -
```

Proceed only if the hash check says `OK`:

```bash
unzip -q ZeroDay-Client.zip && bash client_package/START.sh
```

Installing the client does not activate paid access.
