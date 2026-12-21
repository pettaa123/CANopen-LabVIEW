# CANopen CiA 301 Master Library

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
  - Route-table-first precedence to ensure absolute truth on the wire.

- **Decoupled SYNC Production**
  - Independent SYNC producer with microsecond-precision period configuration.
  - Configurable payload: supports either empty frames (DLC 0) or sequence
    counters (DLC 1) with customizable wrap-around values.

- **Health & Monitoring**
  - Integrated inactivity monitoring (SDO Timeouts).
  - Support for both **Heartbeat** and **Guarding** monitoring modes.
  - Unified fault detection for nodes failing to answer or entering wrong states.
  
## Events

All events fire synchronously inside `Tick`. As always make sure your created events don't go out of scope so choose wisely where to call `Init Events.vi`
- `Node Seen`
- `NMT State Changed`
- `NMT Confirmed`
- `NMT Not Reached`
- `Monitoring.FaultChanged`
- `EMCY Raised`
- `EMCY Cleared`
- `PDO Received`
- `SDO Completed`
- `SDO Failed`

## Prerequisites

- LabVIEW 2020
- **(Optional) LUnit Test Framework** – [GitHub Repository](https://github.com/Astemes/astemes-lunit)

## Install

Use vipm installer

## Palette

![palette](doc/palette.png)
  
## Sample Usage
![simple_sample](samples/simple_sample_usage.png)
![simple_sample_sync](samples/simple_sample_usage_sync.png)