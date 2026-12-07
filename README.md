# Adblock OneClick

A Windows batch installer that uses `winget` to install Firefox and configures Firefox policies to install uBlock Origin.

## Requirements

- Windows
- `winget` and an internet connection
- Administrator access for machine-wide policy changes

## Use

Run the provided batch file and review its prompts before continuing. The policy configuration applies to Firefox. The extension may need an internet connection to install or update, and this setup cannot guarantee that every website will avoid anti-adblock notices.

## Files

The repository includes the installer batch file and Firefox `policies.json` configuration.