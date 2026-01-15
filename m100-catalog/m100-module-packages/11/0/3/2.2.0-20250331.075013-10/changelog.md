# Changelog

All notable changes to this project will be documented in this file.
This project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [2.2.0] - 2025-03-28

### Changed

- prepared module for dynamic PDO configuration (SYD-591)

## [2.1.10] - 2024-11-08

This version is part of 'M100-IO MBase 4.80R'.

### Fixed

- correct diagnostic names which caused invalid PLC error handling code (CRID#69155)

## [2.1.9] - 2024-10-15

### Fixed

- intial value for diagnostics enablement (EDX-260)
- corrected technical / datapoint documentation (EDX-279, EDX-281)

## [2.1.8] - 2024-08-21

### Changed

- corrected technical / datapoint documentation (AIO-250)
- use conan 2 package build

## [2.1.7] - 2024-05-17

### Changed

- include changelog in package (INFRA-178)

## [2.1.6] - 2024-04-24

This version is part of 'M100-IO MBase 4.75R'.

### Added

- removed tooltips and updated hwdesc tooling

## [2.1.5] - 2024-04-22

### Added

- wiring scheme

## [2.1.4] - 2024-04-18

### Fixed

- translation differences to other modules
- remove function description

## [2.1.3] - 2024-04-03

### Fixed

- change order of "Control" and "State" processDatapoint from "CNT"-function in configurator
- remove signalSubtype "high Resistance" from all functions
- change order of "signal filter" and "signal edge" of LATCH input for "INC"-function in the configurator

## [2.1.2] - 2024-03-14

### Fixed

- update generic module description package (replace "&amp;" with "&")

## [2.1.1] - 2024-03-14

### Fixed

- de translations

## [2.1.0] - 2024-03-11

revert diamond version from 3.13 to 3.11

## [2.0.0] - 2024-03-06

This version cannot be installed on NEC-devel < 1.2.0

### Changed

- follow-up to piSend timestamp (EDX-188)
- update logic build tooling (VHDL-33)
- use production module package signing key (NOD-290)
- add shortDescription to Datapoints

## [1.1.3] - 2024-03-01

### Fixed

- hide hysteresis datapoint when compare mode configured as incremental

### Changed

- update diamond build version from 3.11 to 3.13

## [1.1.2] - 2024-02-23

### Added

- piSend timestamp

## [1.1.1] - 2024-02-19

### Fixed

- hide hysteresis datapoint when compare mode configured as incremental
- update package build process

## [1.1.0] - 2024-101-25

### Fixed

- error message of phase difference after reboot
- add digital values if digital inputs
- change homing enable pulse behaviour according to specification
- change latch enable pulse to behave like homing enable pulse

## [1.0.1] - 2023-12-05

### Fixed

- incremental function can't be configured with 5V input Voltage

## [1.0.0] - 2023-11-28

_First release._