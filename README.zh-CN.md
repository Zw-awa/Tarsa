# Tarsa

[English](./README.md) | [简体中文](./README.zh-CN.md)

[![License: Apache-2.0](https://img.shields.io/badge/License-Apache_2.0-blue.svg)](LICENSE)
![Status: Early Stage](https://img.shields.io/badge/Status-Early%20Stage-orange)
![Target: ARM64](https://img.shields.io/badge/Target-ARM64-0f766e)
![Runtime: QEMU virt](https://img.shields.io/badge/Runtime-QEMU%20virt-2563eb)
![Approach: Linux From Scratch](https://img.shields.io/badge/Approach-Linux%20From%20Scratch-111827)

Tarsa 是一个从源码构建的 Linux 平台项目，面向那些对低延迟行为、系统结构清晰度，以及启动与故障路径可见性有要求的嵌入式场景。

它采用 Linux From Scratch 式的思路：从源码构建核心系统，尽量让关键层次保持可理解、可解释、可测量，而不是把系统做成一个难以推理的黑盒。

<a id="table-of-contents"></a>
## 目录

- [快速开始](#quick-start)
- [为什么做这个项目](#why-tarsa-exists)
- [设计哲学](#design-philosophy)
- [架构](#architecture)
- [功能支持](#feature-support)
- [使用方法](#usage)
- [系统要求](#system-requirements)
- [FAQ](#faq)
- [许可证](#license)

<a id="quick-start"></a>
## 快速开始

```bash
git clone https://github.com/Zw-awa/Tarsa.git
cd Tarsa
```

1. 先阅读本 README，了解项目的公开定位与边界。
2. 如果你需要更深入的内部设计和架构背景，再继续查看 [`docs/`](docs/)。
3. 当前可以把这个仓库理解为一个处于早期公开定义阶段的项目。

目前 Tarsa 还没有发布可直接启动的公开镜像，也还没有提供一键式构建入口。

<a id="why-tarsa-exists"></a>
## 为什么做这个项目

Tarsa 存在的原因主要有三个：

- 深入理解 Linux 平台是如何被构建出来的，而不是只使用现成发行版
- 在嵌入式 Linux 方向上建立一个系统工程定位清晰的公开项目
- 为未来的机器人、边缘计算和底层平台类项目沉淀一个可复用的系统基础

<a id="design-philosophy"></a>
## 设计哲学

Tarsa 围绕几条明确的原则展开：

- 采用 Linux From Scratch 式的思路，从源码构建核心系统
- 优先关注低延迟行为、系统可解释性，以及启动与故障可观测性
- 把第一阶段范围收窄到足以端到端吃透的程度
- 聚焦 `ARM64`、`QEMU virt` 和无图形界面的嵌入式 Linux
- 优先追求明确结构和可测量行为，而不是黑盒式便利性

Tarsa 也明确不打算成为：

- 桌面 Linux 发行版
- 大而全的软件包生态
- 一开始就支持很多板子的项目
- OTA 设备集群管理平台
- `remoteproc` / `rpmsg` bring-up 实验仓库
- 通用机器人中间件平台

<a id="architecture"></a>
## 架构

Tarsa 目前按分层平台项目来组织：

- `build/`：顶层构建编排，以及从源码到产物的主路径
- `kernel/`：内核策略、配置、调优与平台行为
- `image/`：根文件系统装配与启动产物布局
- `observe/`：启动、崩溃和故障路径可见性
- `bench/`：验证、延迟、抖动与测量工作
- `board/`：为后续硬件目标预留的板级目录
- `scripts/`：辅助工具，但不承载系统核心模型

<a id="feature-support"></a>
## 功能支持

下表描述的是当前仓库里用户真正能获得的具体能力状态。

| 项目 | 状态 | 说明 |
| --- | --- | --- |
| 可启动的发布镜像 | 暂未提供 | 当前没有可下载的启动产物 |
| 自动化源码获取流程 | 暂未提供 | 还没有公开的源码获取流水线 |
| 自动化内核构建流程 | 暂未提供 | 还没有公开的构建入口 |
| 根文件系统装配流程 | 暂未提供 | 还没有发布 rootfs 装配实现 |
| 一键式 `QEMU` 启动流程 | 暂未提供 | 还没有公开的启动脚本或封装入口 |
| 启动日志采集流程 | 暂未提供 | 还没有公开的日志收集闭环 |
| panic / 崩溃捕获流程 | 暂未提供 | 故障路径捕获能力尚未公开实现 |
| 延迟 / 抖动基准测试套件 | 暂未提供 | 还没有发布 benchmark 工具 |
| 真实硬件板级支持 | 暂不支持 | 当前阶段仍然是 `QEMU` 优先 |
| 桌面或 GUI 支持 | 不支持 | 不属于项目范围 |

<a id="usage"></a>
## 使用方法

Tarsa 适合用于：

- 公开地学习和理解一个从源码构建的嵌入式 Linux 平台
- 研究启动链路和故障路径，而不是把系统当成黑盒来使用
- 在受控环境中观察低延迟和低抖动相关的平台行为
- 关注一个先在 `QEMU` 中收敛、再考虑走向真实硬件的系统项目

<a id="system-requirements"></a>
## 系统要求

- 如果只是获取和阅读仓库内容：任何可以克隆 Git 仓库的环境都可以
- 如果后续要参与真正的平台运行与实验：推荐使用 Linux 主机环境
- 如果你在 Windows 上工作：等构建和运行内容落地后，`WSL2` 会是更实际的选择
- 主要运行方向是带有 `ARM64` 系统模拟能力的 `QEMU`
- 默认假设是串口控制台、无图形界面的使用方式

<a id="faq"></a>
## FAQ

### Tarsa 是一个 Linux 发行版吗？

不是。Tarsa 是一个从源码构建的嵌入式 Linux 平台项目，不是通用发行版。

### 现在可以直接启动 Tarsa 吗？

暂时不行，至少还不能通过公开发布产物直接启动。当前仓库还处于早期公开定义阶段，尚未提供发布镜像。

### 为什么第一目标是 QEMU？

因为它能减少硬件变量，让启动路径和故障路径更容易观察，也更适合建立第一条干净、可复现的 bring-up 闭环。

### Tarsa 会支持真实硬件吗？

真实硬件不是第一公开阶段的重点。当前首先聚焦的是 `ARM64` 上受控的 `QEMU virt` 环境。

<a id="license"></a>
## 许可证

本仓库默认采用 `Apache-2.0` 许可证，除非某个子目录或文件单独声明了其他许可证。
如果未来出现带有 Linux 内核派生属性的内容，需要与其上游兼容时，应在对应位置单独明确标注。
