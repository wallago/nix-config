# Secrets

Do not open, print, summarize, or pass to any tool the contents of:

- `.env`, `.env.*`, `*.env`
- `secrets/`, `secrets.nix`, `secrets.yaml`, anything `sops`-encrypted
- `*.key`, `*.pem`, `*.p12`, `id_rsa*`, `*.crt`, credential / token files
- `~/.ssh/`, `~/.aws/`, `~/.cargo/credentials*`, credential files under `~/.config/`
- `.netrc`, `.npmrc` (auth lines), CI secret files

If a task seems to need a secret, say what's needed and let me handle it.
Never echo environment variables (`env`, `printenv`, `echo $VAR`): assume
they may contain credentials.
