# Changelog

All notable changes to this project will be documented in this file.
This project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [3.2.0] - 2025-03-28

This version cannot be installed on NEC-devel < 1.2.0. This version cannot be installed on NEC-secure < 1.3.3.

### Changed

- prepared module for dynamic PDO configuration (SYD-591)
- updated documentation (SYD-435, M100HD-119, AUCF-14)

## [3.1.1] - 2024-10-23

This version cannot be installed on NEC-devel < 1.2.0. This version cannot be installed on NEC-secure < 1.3.3. This version is part of 'M100-IO MBase 4.80R'.

### Changed

- ui: power dissipation calculation updated (AIO-297)

## [3.1.0] - 2024-10-16

This version cannot be installed on NEC-devel < 1.2.0. This version cannot be installed on NEC-secure < 1.3.3.

### Changed

- ui: power dissipation calculation now available (AIO-195)

## [3.0.4] - 2024-09-02

This version cannot be installed on NEC-devel < 1.2.0. This version cannot be installed on NEC-secure < 1.3.3.

### Changed

- update internally used logic cores (AIO-286)

## [3.0.3] - 2024-08-21

This version cannot be installed on NEC-devel < 1.2.0. This version cannot be installed on NEC-secure < 1.3.3.

### Changed

- corrected technical / datapoint documentation (AIO-250)

## [3.0.2] - 2024-07-08

This version cannot be installed on NEC-devel < 1.2.0. This version cannot be installed on NEC-secure < 1.3.3.

### Changed

- use conan 2 package build
- internal spi flash reset (VHDL-63)

## [3.0.1] - 2024-05-16

This version cannot be installed on NEC-devel < 1.2.0. This version cannot be installed on NEC-secure < 1.3.3.

### Fixed

- ui: correct rounding of analog output substitute values / unitsystems (AIO-251)

## [3.0.0] - 2024-04-19

This version cannot be installed on NEC-devel < 1.2.0. This version cannot be installed on NEC-secure < 1.3.3. This version is part of 'M100-IO MBase 4.75R'.

### Fixed

- module-module communication pin state (AIO-230)

### Changed

- corrected datatypes names (AIO-243)
- corrected ui labels (AIO-236)
- corrected role for localModule function (ENG-2295)
- corrected techDoc links (AIO-241)

## [2.2.2] - 2024-03-26

This version cannot be installed on NEC-devel < 1.2.0. This version cannot be installed on NEC-secure < 1.3.3.

### Fixed

- UI: typos in labels (AIO-221)
- UI: update configuration coldjunction setting in case neighbour channel is also thermocouple (AIO-220)

### Known issues

- scaling configuration 'm200-16bit' does not work (AIO-223)

## [2.2.1] - 2024-03-11

This version cannot be installed on NEC-devel < 1.2.0.

### Changed

- revert update of logic build tooling (VHDL-34, EDX-241)

## [2.2.0] - 2024-03-06

This version cannot be installed on NEC-devel < 1.2.0.

### Added

- virtual sync timestamp datapoints (SYD-94, AIO-200)

### Changed

- use production module package signing key (NOD-290)

## [2.1.0] - 2024-02-23

### Changed

- updated / corrected sync timing, now faster in most configurations (AIO-202)
- corrected BPL power consumption value (AIO-199)

## [2.0.0] - 2024-02-21

### Changed

- remove datapoint 'currentTime_ts' (AIO-198)
- update diagnostics texts (AIO-193)
- update logic build tooling (VHDL-34)

## [1.2.5] - 2024-02-15

### Fixed

- UI: function 'Disabled'/'INCB' can no longer be added manually (AIO-9)

### Changed

- reduce package size for faster updates

## [1.2.4] - 2024-02-08

### Added

- new datapoint piSend_ts (SYD-238)

### Changed

- UI: optimize number of displayed digits for compare values config (AIO-12)
- update diagnostics texts (AIO-188, AIO-160)

## [1.2.3] - 2024-02-02

### Changed

- update internally used logic cores (AIO-173)

## [1.2.2] - 2024-01-29

### Changed

- specific channel diagnostics (ENG-2288)

### Known issues

- Thermocouple: inaccurate measurements caused by internal cold junction temperature (UIO-3801)

## [1.2.1] - 2024-01-26

### Changed

- UI: updated number labels for supply pins (ENG-2409)

### Known issues

- Thermocouple: inaccurate measurements caused by internal cold junction temperature (UIO-3801)

## [1.2.0] - 2024-01-12

### Changed

- Thermocouple: correct internal cold junction value (AIO-123)

### Known issues

- Thermocouple: inaccurate measurements caused by internal cold junction temperature (UIO-3801)

## [1.1.1] - 2024-01-10

### Changed

- UI: add wiring schemes to CI, TC, VI (AIO-44)

### Known issues

- Thermocouple: inaccurate measurements caused by internal cold junction temperature (UIO-3801)

## [1.1.0] - 2023-12-20

### Fixed

- internal calibration problem (AIO-99)

### Changed

- update internally used logic cores

### Known issues

- Thermocouple: inaccurate measurements caused by internal cold junction temperature (UIO-3801)

## [1.0.0] - 2023-11-28

_First release._

### Known issues

- Thermocouple: inaccurate measurements caused by internal cold junction temperature (UIO-3801)
