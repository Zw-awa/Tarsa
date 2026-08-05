# Tarsa

[English](./README.md) | [简体中文](./README.zh-CN.md)

[![License: Apache-2.0](https://img.shields.io/badge/License-Apache_2.0-blue.svg)](LICENSE)
![Status: Early Stage](https://img.shields.io/badge/Status-Early%20Stage-orange)
![Target: ARM64](https://img.shields.io/badge/Target-ARM64-0f766e)
![Runtime: QEMU virt](https://img.shields.io/badge/Runtime-QEMU%20virt-2563eb)
![Approach: Linux From Scratch](https://img.shields.io/badge/Approach-Linux%20From%20Scratch-111827)

Tarsa is a source-built Linux platform project for embedded systems that care about low-latency behavior, clear system structure, and visible boot and failure paths.

It follows a Linux From Scratch mindset: build the core system from source, keep every major layer understandable, and make system behavior measurable instead of opaque.

## Table of Contents

- [Tarsa](#tarsa)
  - [Table of Contents](#table-of-contents)
  - [Quick Start](#quick-start)
  - [Why Tarsa Exists](#why-tarsa-exists)
  - [Design Philosophy](#design-philosophy)
  - [Architecture](#architecture)
  - [Feature Support](#feature-support)
  - [Usage](#usage)
  - [System Requirements](#system-requirements)
  - [FAQ](#faq)
    - [Is Tarsa a Linux distribution?](#is-tarsa-a-linux-distribution)
    - [Can I boot Tarsa today?](#can-i-boot-tarsa-today)
    - [Why is QEMU the first target?](#why-is-qemu-the-first-target)
    - [Does Tarsa target real hardware?](#does-tarsa-target-real-hardware)
  - [License](#license)

## Quick Start

```bash
git clone https://github.com/Zw-awa/Tarsa.git
cd Tarsa
```

1. Read this README for the public overview of the project.
2. Open [`docs/`](docs/) if you want the internal architecture and design context.
3. Treat the repository as an early-stage public project definition for now.

Tarsa does not currently publish a released bootable image or a one-command build flow.

## Why Tarsa Exists

Tarsa exists to:

- understand Linux platform construction instead of only consuming existing distributions
- build a public embedded Linux project with a clear systems-engineering position
- create a reusable foundation for future robotics, edge, and low-level platform work

## Design Philosophy

Tarsa is built around a few deliberate choices:

- build from source with a Linux From Scratch mindset
- prioritize low-latency behavior, system explainability, and boot and failure observability
- keep the initial scope narrow enough to understand end to end
- stay focused on `ARM64`, `QEMU virt`, and headless embedded Linux
- prefer explicit structure and measurable behavior over black-box convenience

Tarsa also deliberately avoids becoming:

- a desktop Linux distribution
- a broad package ecosystem
- a many-board support project from day one
- an OTA fleet platform
- a `remoteproc` / `rpmsg` bring-up lab
- a generic robotics middleware stack

## Architecture

Tarsa is organized as a layered platform project:

- `build/`: top-level build orchestration and source-to-artifact flow
- `kernel/`: kernel policy, configuration, tuning, and platform behavior
- `image/`: root filesystem assembly and bootable artifact layout
- `observe/`: boot, crash, and failure-path visibility
- `bench/`: validation, latency, jitter, and measurement work
- `board/`: board-specific material reserved for later hardware targets
- `scripts/`: helper utilities that support, but do not define, the core model

## Feature Support

The table below reflects concrete user-visible capabilities in the repository today.

| Capability | Status | Notes |
| --- | --- | --- |
| Bootable release image | Not yet available | No downloadable bootable artifact is published |
| Automated source fetch flow | Not yet available | No public fetch pipeline is provided yet |
| Automated kernel build flow | Not yet available | No public build entrypoint is available |
| Root filesystem assembly flow | Not yet available | No published rootfs assembly implementation yet |
| One-command `QEMU` boot flow | Not yet available | No launch wrapper or run script is published |
| Boot log capture workflow | Not yet available | No public log collection flow is available yet |
| Panic or crash capture workflow | Not yet available | Failure-path capture is not implemented publicly yet |
| Latency or jitter benchmark suite | Not yet available | No benchmark tooling is published yet |
| Real hardware board support | Not supported yet | The project remains `QEMU`-first at this stage |
| Desktop or GUI support | Not supported | Outside the project scope |

## Usage

Tarsa is intended for users who want to:

- study a source-built embedded Linux platform in public
- reason about boot paths and failure paths instead of treating the system as a black box
- explore low-latency and low-jitter platform behavior in a controlled environment
- follow a project that starts in `QEMU` before moving to real hardware

## System Requirements

- For reading and following the repository: any environment that can clone a Git repository
- For future platform work: a Linux host is the recommended environment
- For Windows users: `WSL2` is the practical choice once build and runtime work land
- The primary runtime direction is `QEMU` with `ARM64` system emulation
- A serial-console-oriented, headless workflow is assumed

## FAQ

### Is Tarsa a Linux distribution?

No. Tarsa is a source-built embedded Linux platform project, not a general-purpose distribution.

### Can I boot Tarsa today?

Not from a released public artifact. The repository is currently in an early public definition stage and does not yet ship a bootable release.

### Why is QEMU the first target?

Because it reduces hardware variables, makes boot and failure behavior easier to observe, and is the most practical way to establish a clean first bring-up loop.

### Does Tarsa target real hardware?

Real hardware is not the first public scope. The initial focus is a controlled `QEMU virt` environment on `ARM64`.

## License

This repository is licensed under `Apache-2.0` unless a subdirectory or file states otherwise.
If future kernel-derived material requires a different upstream-compatible license, it should be labeled explicitly in that location.
