# HaNix fleet template

This repository is the canonical reusable fleet template. A private fleet is
hydrated from a pinned snapshot and owns its node declarations, encrypted
secrets, and site-specific values.

Each node lives at `nodes/<hostname>/configuration.nix` and explicitly imports
the common and role groups it needs. `templates/node/configuration.nix` is the
starting point for a new declaration.

Secrets belong only in SOPS-encrypted YAML under `secrets/`; never commit
plaintext credentials or private keys.
