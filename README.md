# ZeroDay downloads

## Desktop 4.4.0-rc.2

[Download the ZIP](https://raw.githubusercontent.com/Vitaintelligence/zeroday-download/328af920cfca377bbd25b95471f65e39e75bc242/ZeroDay-Client.zip) · [GitHub release](https://github.com/Vitaintelligence/zeroday-download/releases/tag/v4.4.0-rc.2)

No GitHub account is needed. Extract into a new folder and quit the previous ZeroDay session before starting. Existing files, accounts, device bindings, and paid access are not changed by installation.

- **Windows:** Install Python 3.10+ and AutoHotkey **v1.1**, then run `client_package/START.bat`.
- **macOS:** Install Python 3.10+ with Tk, then run `bash client_package/START.sh`.
- The dashboard opens at http://127.0.0.1:8765. Sign in or register, then choose **Start ZeroDay**.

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
  curl -fL 'https://raw.githubusercontent.com/Vitaintelligence/zeroday-download/328af920cfca377bbd25b95471f65e39e75bc242/ZeroDay-Client.zip' -o ZeroDay-Client.zip &&
  printf '%s\n' '485fa7c2f1ce490653b662c6b218a06afcf48743ee49cad2de61f7a47094d44a  ZeroDay-Client.zip' | shasum -a 256 -c - &&
  unzip -q ZeroDay-Client.zip && bash client_package/START.sh
```

This is a public preview. Desktop hotkeys and authenticated live model inference are not verified. The older [v4.3 release](https://github.com/Vitaintelligence/zeroday-download/releases/tag/v4.3) remains available.
