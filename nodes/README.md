# Fleet nodes

Create one directory per enrolled hostname. Its `configuration.nix` contains
hardware facts, the hostname, and explicit imports of common, role, and site
groups. Do not add a separate hardware file or flat node descriptor.
