# Changelog

All notable changes to this project will be documented in this file.
This project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [2.2.0] - 2024-10-15

### Changed

- prepared module for dynamic PDO configuration (SYD-591)

## [2.1.8] - 2024-10-15

This version is part of 'M100-IO MBase 4.80R'.

### Fixed

- intial value for diagnostics enablement (EDX-260)
- remove physical unit for DO value (EDX-306)

## [2.1.7] - 2024-08-22

### Changed

- corrected technical / datapoint documentation (AIO-250)
- use conan 2 package build

## [2.1.6] - 2024-05-17

### Changed

- include changelog in package (INFRA-178)

## [2.1.5] - 2024-04-25

This version is part of 'M100-IO MBase 4.75R'.

### Fixed

- timed output ch1 diagnostics wrong signal assigned

## [2.1.4] - 2024-04-24

### Fixed

- removed tooltips and updated hwdesc tooling

## [2.1.3] - 2024-04-18

### Fixed

- remove function description (empty string)
- translation differences to other modules

### Added

- add timer for output overload detection

## [2.1.2] - 2024-04-11

- rebuild package 2.1.1 because of signature change

## [2.1.1] - 2024-03-14

### Changed

- de translations
- pwm not working at higher frequencies in sync mode
- false timed output behaviour when digital_output and digital_output_ts set in the same cycle

## [2.1.0] - 2024-03-07

### Changed

- revert diamond version from 3.13 to 3.11

## [2.0.1] - 2024-03-06

### Fixed

use substitude value OffState instead of LastValue (ENG-2603)

## [2.0.0] - 2024-03-06

This version cannot be installed on NEC-devel < 1.2.0

### Changed

- follow-up to piSend timestamp (EDX-188)
- update logic build tooling (VHDL-33)
- use production module package signing key (NOD-290)
- add shortDescription to Datapoints

## [1.1.5] - 2024-03-01

### Added

- minimal Oversampling time
- offstate provider

### Changed

- update diamond build version from 3.11 to 3.13

## [1.1.4] - 2024-02-23

### Added

- piSend timestamp

### Fixed

- cable break detection on high frequencies

## [1.1.3] - 2024-02-15

### Refactor

- rename pwmEnableDiagnostics... to pwmDiagnostics

## [1.1.2] - 2024-02-12

### Fixed

- finish last period when pwm_start = '0'

## [1.1.0] - 2023-12-18

### Changed

Update cores to 1.0.0

### Fixed

- disable main process value when do coupled
- add sync setting on do time and remove sync setting synchronized at do coupled
- rename dutycylce to dutycycle

## [1.0.0] - 2023-11-28

_First release._