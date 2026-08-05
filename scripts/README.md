# scripts

This directory contains helper scripts that do not define the core build model by themselves.

Expected future responsibilities:

- environment checks
- developer convenience wrappers
- validation helpers
- log collection helpers

Core build behavior should remain understandable even without excessive helper sprawl.

## Environment check

From the repository root, run:

```sh
sh scripts/check-env.sh
```

The check reports the commands required for the first `QEMU ARM64` build.
