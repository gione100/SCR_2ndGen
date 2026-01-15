# Changelog

All notable changes to this project will be documented in this file.
This project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [2.2.0] - 2025-03-14

Requires NEC-devel >= 1.2.0 or NEC-secure >= 1.3.3

### Changed

- prepared module for dynamic PDO configuration (SYD-591)

## [2.1.6] - 2024-08-23

Requires NEC-devel >= 1.2.0 or NEC-secure >= 1.3.3. This version is part of 'M100-IO MBase 4.80R'.

### Changed

- corrected technical / datapoint documentation (AIO-250)

## [2.1.5] - 2024-07-17

Requires NEC-devel >= 1.2.0 or NEC-secure >= 1.3.3

### Changed

- use conan 2 package build

## [2.1.4] - 2024-06-25

Requires NEC-devel >= 1.2.0 or NEC-secure >= 1.3.3

### Fixed

- New hwdesc tooling, channels 32-36 not working in process image (M100HD-44)

## [2.1.3] - 2024-06-19

Requires NEC-devel >= 1.2.0 or NEC-secure >= 1.3.3

### Added

- Package for HD-Variant (DIS136)

## [2.1.2] - 2024-04-18

Requires NEC-devel >= 1.2.0 or NEC-secure >= 1.3.3. This version is part of 'M100-IO MBase 4.75R'.

### Changed

- Fix: remove short/long descriptions and tooltips (EDX-231, EDX-238)

## [2.1.1] - 2024-04-17

Requires NEC-devel >= 1.2.0 or NEC-secure >= 1.3.3

### Changed

- Fix logic constraint files for module-to-module readback (EDX-274, EDX-277)

## [2.1.0] - 2024-04-15

Requires NEC-devel >= 1.2.0 or NEC-secure >= 1.3.3

### Added

- Readback of physical values from module-to-module communication interface (EDX-274)
- Wiring scheme (EDX-248)

### Changed

- Adjusted overtemperature threshold (EDX-158)
- Updated logic side power consumption values (EDX-275)

## [2.0.1] - 2024-03-07

This version cannot be installed on NEC-devel < 1.2.0.

### Changed

- revert logic build tooling update (VHDL-33)

## [2.0.0] - 2024-03-06

This version cannot be installed on NEC-devel < 1.2.0.

### Changed

- follow-up to piSend timestamp (EDX-188)
- update logic build tooling (VHDL-33)
- use production module package signing key (NOD-290)

## [1.1.4] - 2024-02-29

### Added

- package compatibility check
- follow-up to piSend timestamp (EDX-188)

## [1.1.3] - 2024-02-23

### Added

- piSend timestamp (EDX-188)

## [1.1.2] - 2024-01-25

### Changed

- changed internal signal configuration for counter-core input (EDX-162)

## [1.1.1] - 2024-01-19

### Changed

- include changelog in package

## [1.1.0] - 2023-12-20

### Changed

- update internally used logic cores

## [1.0.0] - 2023-11-29

_First release._
