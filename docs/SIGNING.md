# Signing and recovery

Application ID is dev.running.explorer.beta. The v0.141 signer has SHA-256 fingerprint 0f5185d85be0176b0fb69609e36d1d923b43a06564dd672a155206480a102d63. The legacy certificate label contains “Debug”. Its private key must remain permanent. It is distinct from the original beta 121 certificate.

## Owner setup

Keep the password-protected release.p12 outside Git and sync folders. Store the password separately in a password manager and the encrypted key on two private offline media in different locations. Verify a restored copy with keytool -list -keystore release.p12 and compare the fingerprint above. GitHub secrets cannot be downloaded as a backup. Never paste credentials into chat or issue trackers.

Create a GitHub Actions environment named signing. Restrict it to the main branch and v0.* tags. Restrict tag creation and main changes to trusted maintainers, review workflow edits and protect the GitHub account with MFA.

### GitHub web setup

Open Settings → Environments → signing. Under Environment secrets choose Add environment secret twice. The name RUNTASTIC_P12_BASE64 takes the full single-line base64 encoding of the encrypted PKCS12 file. RUNTASTIC_PASSWORD takes just the password for that copy. Avoid surrounding quotes and newlines. The password and base64 text must never go into the repository, issues, Actions variables or public logs. After saving, open the blocked Actions run and re-run failed jobs only. If its unsigned artifact expired, re-run the entire workflow.

### GitHub CLI alternative

Using a trusted computer and authenticated GitHub CLI, run the following from the private backup directory after creating the environment.

```bash
set -eo pipefail
repo=raysayantan07/runtastic
keytool -list -keystore release.p12
base64 < release.p12 | tr -d '\n' | gh secret set RUNTASTIC_P12_BASE64 --env signing --repo "$repo"
gh secret set RUNTASTIC_PASSWORD --env signing --repo "$repo"
gh secret list --env signing --repo "$repo"
```

Enter the PKCS12 password in the hidden prompt. Never supply it on a command line. The workflow builds without credentials, signs in a fresh job and publishes from a third job. No automatic signature replacement is allowed. On a missing key or fingerprint mismatch stop and contact the owner. On a failed tag run, inspect logs and retry the unchanged tag only for transient or configuration failures. Resolve an unpublished draft before retrying. Do not reuse published codes.

For local signing only when necessary, supply KEYSTORE and KEY_PASSWORD from a private environment and run bash tools/package.sh after compiling. Verify the signed APK with apksigner verify --print-certs. The normal workflow uses Actions. First install the updater through Android over the same-signed app. Never uninstall to work around an upgrade failure.
