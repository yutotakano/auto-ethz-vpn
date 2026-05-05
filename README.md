# ETHZ VPN Script

(Very insecure btw, this script stores credentials plaintext on the filesystem)

## Windows

Requires:
- OpenConnect
  - Download the most recent persisted CI artifact from https://gitlab.com/openconnect/openconnect/-/tags
  - It should install to `C:\Program Files\OpenConnect\` and copy a `openconnect.exe` binary there
- t2otp
  - Download from https://www.token2.com/site/page/t2otp-exe-command-line-totp-generator
  - Must be placed somewhere on `PATH`
  - t2otp v2 is not supported
- Credentials
  - A `.creds` file with three lines:
  - `TOTP=your-totp-token-here`
  - `PASSWORD=your-eth-vpn-password-here`
  - `USERNAME=nethz`
 
Run `connect.bat` when you want to connect. If you are not admin, a UAC popup will prompt for admin access. 

Stop the script when you want to disconnect.
