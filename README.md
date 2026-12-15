# HaNix fleet fixture

This private fixture consumes the application registry as a pinned flake input.
The registry module is enabled only in the declared eligible node configuration;
managed nodes do not keep a registry checkout or fetch it during runtime.
