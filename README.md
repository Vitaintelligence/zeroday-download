# ZeroDay downloads

## Download for Windows or Mac

[Public download site](https://zeroday-download.awakecashew128.chatgpt.site)

**[Download ZeroDay Desktop v4.4.0-rc.4](https://github.com/Vitaintelligence/zeroday-download/releases/download/v4.4.0-rc.4/ZeroDay-Client.zip)** · [Release notes](https://github.com/Vitaintelligence/zeroday-download/releases/tag/v4.4.0-rc.4)

This is the current public desktop preview. The same ZIP contains both launchers.

No GitHub account is needed. Extract into a new folder and quit the previous ZeroDay session before starting. Existing files, accounts, device bindings, and paid access are not changed by installation.

- **Windows:** Install Python 3.10+ and AutoHotkey **v1.1**, then run `client_package/START.bat`.
- **macOS:** Install Python 3.10+ with Tk, then run `bash client_package/START.sh`.
- The dashboard opens at http://127.0.0.1:8765. Sign in or register. The workspace displays your account name. Choose **See payment options** to request cash or UPI approval; UPI requires a transfer reference and screenshot. Choose **Start ZeroDay** when access is active.

### Windows command-line download and verification

```powershell
git clone https://github.com/Vitaintelligence/zeroday-download.git
cd zeroday-download
.\install.ps1
.\ZeroDay-Client\client_package\START.bat
```

If PowerShell blocks the downloader script, use the ZIP link instead of bypassing script policy.

### macOS command-line download and verification

```bash
zd_dir=$(mktemp -d) && cd "$zd_dir" &&
  curl -fL 'https://github.com/Vitaintelligence/zeroday-download/releases/download/v4.4.0-rc.4/ZeroDay-Client.zip' -o ZeroDay-Client.zip &&
  printf '%s\n' '44ab5a5b9eac10361d129214065164fe195c963e6d87dba653f91932579fbc3f  ZeroDay-Client.zip' | shasum -a 256 -c - &&
  unzip -q ZeroDay-Client.zip && bash client_package/START.sh
```

This is a public preview. Desktop hotkeys and authenticated live model inference are not verified. The older [v4.3 release](https://github.com/Vitaintelligence/zeroday-download/releases/tag/v4.3) remains available.
