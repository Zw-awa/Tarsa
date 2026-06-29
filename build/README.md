# build

This directory contains the top-level build logic for Tarsa.

Expected future responsibilities:

- build orchestration
- toolchain bootstrap entrypoints
- source fetch rules
- reproducible build settings
- output directory conventions

This layer should answer one question clearly:

How does Tarsa get from source inputs to a bootable system artifact?
