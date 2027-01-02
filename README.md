# CANopen CiA 301 Master Library
[![Image](https://www.vipm.io/package/peter_canopen_cia_301_master/badge.svg?metric=installs)](https://www.vipm.io/package/peter_canopen_cia_301_master/) [![Image](https://www.vipm.io/package/peter_canopen_cia_301_master/badge.svg?metric=stars)](https://www.vipm.io/package/peter_canopen_cia_301_master/)
A thin, high-performance implementation of a CANopen Master, designed for
deterministic, synchronous operation. The library follows a "pump" architecture —
completely devoid of internal timers or asynchronous threads — making it ideal for
integration into real-time loops.

## Core Features

- **Synchronous "Pump" Design**
  - Pure data-in/data-out architecture: the master updates its state only when
    `Tick` is called.
  - Decoupled hardware access via an `Outbox` pattern: the library produces
    arrays of CAN frames for an external writer to handle.

- **Complete SDO Engine**
  - Supports both **Classic (Segmented)** and **Block (Windowed)** transfers.
  - Bidirectional support: both SDO Uploads and Downloads.

- **NMT & Node Management**
  - Full support for NMT state transitions (Reset, Start, Pre-Operational, etc.).
  - Automatic node discovery via bus traffic and explicit node registration.
  - Broadcast and unicast NMT command support.

- **Flexible PDO Routing**
  - Native support for the four predefined TPDOs (1–4).
  - Extensible routing table allows for **Custom PDOs** (PDO ≥ 5) without
    altering core logic.

- **Decoupled SYNC Production**
  - Independent SYNC producer with microsecond-precision period configuration.
  - Configurable payload: supports either empty frames (DLC 0) or sequence
    counters (DLC 1) with customizable wrap-around values.

- **Health & Monitoring**
  - Integrated inactivity monitoring (SDO Timeouts).
  - Support for both **Heartbeat** and **Guarding** monitoring modes.
  - Unified fault detection for nodes failing to answer or entering wrong states.
  
## Events

All events fire synchronously inside `Tick`. As always make sure your created events don't go out of scope so choose wisely where you call `Init Events.vi`
- `Node Seen`
- `NMT State Changed`
- `NMT Confirmed`
- `NMT Not Reached`
- `Monitoring Failed`
- `EMCY Raised`
- `EMCY Cleared`
- `PDO Received`
- `SDO Completed`
- `SDO Failed`

## Prerequisites

- LabVIEW 2020
- (Optional) [LUnit Test Framework](https://github.com/Astemes/astemes-lunit)

## Install

Use vipm installer

## Palette

![palette](doc/301/palette.png)
  
## Sample Usage
![simple_sample](samples/301/simple_sample_usage.png)
![simple_sample_sync](samples/301/simple_sample_usage_sync.png)

##Profiles

#401

This thin library implements the CiA 401 profile, decoding analog and digital I/O from a CANopen master's PDO received event into raw, timestamped snapshots.

#402 tba