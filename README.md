# ZeroDay downloads

## Download for Windows or Mac

The visible **Live Lab** preview is included. Open it from the dashboard with **8** or the Live Lab button; a physical Windows rendering check is pending.

This preview connects directly, without OmniRoute. Windows startup failures stay visible in the launcher window. No desktop diagnostics are uploaded.

**[Download ZeroDay Desktop v4.4.0-rc.12](https://github.com/Vitaintelligence/zeroday-download/releases/download/v4.4.0-rc.12/ZeroDay-Client.zip)** · [Release notes](https://github.com/Vitaintelligence/zeroday-download/releases/tag/v4.4.0-rc.12)

Phantom Vault can save the latest ZeroDay practice answer locally. On Overview, select **Show latest answer → Save to Vault**. Quiz options retain their full text when available. This is the current preview hosted on GitHub. The same ZIP contains both launchers.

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

If PowerShell blocks the downloader script, use the ZIP link instead of bypassing script policy. If the launcher window closes, open the extracted `client_package` folder in File Explorer, type `cmd` in its address bar, then run `START.bat`. The latest local startup report is in `%LOCALAPPDATA%\ZeroDay\Diagnostics\last-start.txt`.

### macOS command-line download and verification

```bash
zd_dir=$(mktemp -d) && cd "$zd_dir" &&
  curl -fL 'https://github.com/Vitaintelligence/zeroday-download/releases/download/v4.4.0-rc.12/ZeroDay-Client.zip' -o ZeroDay-Client.zip &&
  printf '%s\n' '7218d5ac2a48ba26885547b817828ed555b025831b1b91546a4227efe6b94919  ZeroDay-Client.zip' | shasum -a 256 -c - &&
  unzip -q ZeroDay-Client.zip && bash client_package/START.sh
```

This is a public preview. Desktop hotkeys and authenticated live model inference are not verified. The older [v4.3 release](https://github.com/Vitaintelligence/zeroday-download/releases/tag/v4.3) remains available.
