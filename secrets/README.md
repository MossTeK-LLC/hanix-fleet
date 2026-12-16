# Fleet secrets

Hydration creates SOPS-encrypted YAML files here. Keep decryption keys outside
Git and the Nix store; plaintext secret material must never be committed.
