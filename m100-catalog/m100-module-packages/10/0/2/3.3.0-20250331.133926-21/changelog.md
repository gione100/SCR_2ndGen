# Changelog

All notable changes to this project will be documented in this file.
This project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [3.3.0] - 2025-03-28

This version cannot be installed on NEC-devel < 1.2.0. This version cannot be installed on NEC-secure < 1.3.3.

### Changed

- prepared module for dynamic PDO configuration (SYD-591)

## [3.2.5] - 2025-02-13

This version cannot be installed on NEC-devel < 1.2.0. This version cannot be installed on NEC-secure < 1.3.3.

### Fixed

- corrected offsets of measured values when using PT100/2 or PT1000/2 (AIO-313)

### Changed

- updated documentation (AUCF-14, AIO-304)

## [3.2.4] - 2024-12-17

This version cannot be installed on NEC-devel < 1.2.0. This version cannot be installed on NEC-secure < 1.3.3. This version is part of 'M100-IO MBase 4.80R'.

### Fixed

- power dissipation calculation did not work when DI/DO was configured on channel > 6 (AIO-302)

### Known issues

- measured pulse length is sligthly longer in '5V DC' mode (AIO-240)

## [3.2.3] - 2024-10-23

This version cannot be installed on NEC-devel < 1.2.0. This version cannot be installed on NEC-secure < 1.3.3.

### Changed

- ui: power dissipation calculation updated (AIO-297)

### Known issues

- measured pulse length is sligthly longer in '5V DC' mode (AIO-240)

## [3.2.2] - 2024-10-14

This version cannot be installed on NEC-devel < 1.2.0. This version cannot be installed on NEC-secure < 1.3.3.

### Fixed

- counter on channel 6 did not work, signal of channel 5 was counted (AIO-294)

### Known issues

- measured pulse length is sligthly longer in '5V DC' mode (AIO-240)

## [3.2.1] - 2024-10-11

This version cannot be installed on NEC-devel < 1.2.0. This version cannot be installed on NEC-secure < 1.3.3.

### Changed

- ui: power dissipation calculation updated (AIO-195)

### Known issues

- measured pulse length is sligthly longer in '5V DC' mode (AIO-240)
- counter on channel 6 does not work, signal of channel 5 is counted (AIO-294)

## [3.2.0] - 2024-10-08

This version cannot be installed on NEC-devel < 1.2.0. This version cannot be installed on NEC-secure < 1.3.3.

### Added

- counter period history (AIO-78)

### Known issues

- measured pulse length is sligthly longer in '5V DC' mode (AIO-240)
- counter on channel 6 does not work, signal of channel 5 is counted (AIO-294)

## [3.1.3] - 2024-09-30

This version cannot be installed on NEC-devel < 1.2.0. This version cannot be installed on NEC-secure < 1.3.3.

### Added

- ui: power dissipation calculation now available (AIO-195)

### Known issues

- measured pulse length is sligthly longer in '5V DC' mode (AIO-240)
- counter on channel 6 does not work, signal of channel 5 is counted (AIO-294)

## [3.1.2] - 2024-08-29

This version cannot be installed on NEC-devel < 1.2.0. This version cannot be installed on NEC-secure < 1.3.3.

### Changed

- limit process values in AOV 0…10V mode (AIO-286)

### Known issues

- measured pulse length is sligthly longer in '5V DC' mode (AIO-240)
- counter on channel 6 does not work, signal of channel 5 is counted (AIO-294)

## [3.1.1] - 2024-08-21

This version cannot be installed on NEC-devel < 1.2.0. This version cannot be installed on NEC-secure < 1.3.3.

### Changed

- corrected technical / datapoint documentation (AIO-250)

### Known issues

- measured pulse length is sligthly longer in '5V DC' mode (AIO-240)
- counter on channel 6 does not work, signal of channel 5 is counted (AIO-294)

## [3.1.0] - 2024-07-18

This version cannot be installed on NEC-devel < 1.2.0. This version cannot be installed on NEC-secure < 1.3.3.

### Changed

- PWM: allow restarting of pwm output by changing pulses to output (AIO-219)

### Known issues

- measured pulse length is sligthly longer in '5V DC' mode (AIO-240)
- counter on channel 6 does not work, signal of channel 5 is counted (AIO-294)

## [3.0.3] - 2024-07-10

This version cannot be installed on NEC-devel < 1.2.0. This version cannot be installed on NEC-secure < 1.3.3.

### Changed

- use conan 2 package build
- internal spi flash reset (VHDL-63)

### Known issues

- measured pulse length is sligthly longer in '5V DC' mode (AIO-240)
- counter on channel 6 does not work, signal of channel 5 is counted (AIO-294)

## [3.0.2] - 2024-05-15

This version cannot be installed on NEC-devel < 1.2.0. This version cannot be installed on NEC-secure < 1.3.3.

### Fixed

- ui: correct rounding of analog output / substitute values (AIO-251)

### Changed

- mapping of internal debug pins (SYD-378)

### Known issues

- scaling configuration 'm200-16bit' does not work (AIO-223)
- measured pulse length is sligthly longer in '5V DC' mode (AIO-240)
- counter on channel 6 does not work, signal of channel 5 is counted (AIO-294)

## [3.0.1] - 2024-04-24

This version cannot be installed on NEC-devel < 1.2.0. This version cannot be installed on NEC-secure < 1.3.3. This version is part of 'M100-IO MBase 4.75R'.

### Changed

- channel availability for INC and CNT functionality. INC available on channel 1,3. CNT available on channel 5,6 (AIO-245)

### Known issues

- scaling configuration 'm200-16bit' does not work (AIO-223)
- measured pulse length is sligthly longer in '5V DC' mode (AIO-240)
- counter on channel 6 does not work, signal of channel 5 is counted (AIO-294)

## [3.0.0] - 2024-04-19

This version cannot be installed on NEC-devel < 1.2.0. This version cannot be installed on NEC-secure < 1.3.3.

### Fixed

- UI: sync setting did not reset to free run if a channel was deleted or reconfigured (AIO-238)

### Changed

- corrected datatypes names (AIO-243)
- corrected ui labels (AIO-236)
- corrected role for localModule function (ENG-2295)
- corrected techDoc links (AIO-241)

### Known issues

- scaling configuration 'm200-16bit' does not work (AIO-223)

## [2.2.5] - 2024-03-26

This version cannot be installed on NEC-devel < 1.2.0. This version cannot be installed on NEC-secure < 1.3.3.

### Fixed

- UI: typos in labels (AIO-221)
- UI: update configuration coldjunction setting in case neighbour channel is also thermocouple (AIO-220)
- power fail bit was not cleared for (unconfigured) channels > 16 (AIO-225)

### Known issues

- scaling configuration 'm200-16bit' does not work (AIO-223)

## [2.2.4] - 2024-03-13

This version cannot be installed on NEC-devel < 1.2.0.

### Fixed

- UI: pin numbers in wiring scheme wrong in some configurations (ENG-2359)
- UI: minimum oversample interval time calculation failed for some configurations (AIO-218)

## [2.2.3] - 2024-03-11

This version cannot be installed on NEC-devel < 1.2.0.

### Changed

- revert update of logic build tooling (VHDL-34, EDX-241)

### Known issues

- UI: pin numbers in wiring scheme wrong in some configurations (ENG-2359)

## [2.2.2] - 2024-03-06

This version cannot be installed on NEC-devel < 1.2.0.

### Fixed

- range validation for 'intermediatesPerCycle' / 'Values Per Cycle' (AIO-204)

### Added

- virtual sync timestamp datapoints (SYD-94, AIO-200)

### Known issues

- UI: pin numbers in wiring scheme wrong in some configurations (ENG-2359)

## [2.2.1] - 2024-03-05

This version cannot be installed on NEC-devel < 1.2.0.

### Changed

- use production module package signing key (NOD-290)

### Known issues

- UI: pin numbers in wiring scheme wrong in some configurations (ENG-2359)

## [2.2.0] - 2024-03-01

### Changed

- prepare usage of production module package signing key (NOD-290)

### Known issues

- UI: pin numbers in wiring scheme wrong in some configurations (ENG-2359)

## [2.1.1] - 2024-02-28

### Fixed

- shortDescription datapoint of 'cdoSource' (AIO-205)

### Added

- prepare virtual sync timestamp datapoints (SYD-94, AIO-200)

### Changed

- updated off state value provider API (AIO-192)

### Known issues

- UI: pin numbers in wiring scheme wrong in some configurations (ENG-2359)

## [2.1.0] - 2024-02-23

### Fixed

- updated / corrected sync timing, now faster in most configurations (AIO-202)
- corrected BPL power consumption value (AIO-199)

### Changed

- ui: update labels for DI/DO functions (AIO-201)

### Known issues

- UI: pin numbers in wiring scheme wrong in some configurations (ENG-2359)

## [2.0.0] - 2024-02-21

### Changed

- remove datapoint 'currentTime_ts' (AIO-198)
- update diagnostics texts (AIO-193)
- update logic build tooling (VHDL-34)

### Added

- implement off state value provider (AIO-192)

### Fixed

- correct sync timing calculation if a secondary function was configured on channel 4-6 (AIO-197)

### Known issues

- UI: pin numbers in wiring scheme wrong in some configurations (ENG-2359)

## [1.2.7] - 2024-02-15

### Fixed

- UI: function 'Disabled'/'INCB' can no longer be added manually (AIO-9)

### Changed

- reduce package size for faster updates

### Known issues

- UI: pin numbers in wiring scheme wrong in some configurations (ENG-2359)

## [1.2.6] - 2024-02-08

### Added

- new datapoint piSend_ts (SYD-238)

### Changed

- UI: optimize number of displayed digits for compare values config (AIO-12)
- update diagnostics texts (AIO-188, AIO-160)

### Known issues

- UI: pin numbers in wiring scheme wrong in some configurations (ENG-2359)

## [1.2.5] - 2024-02-02

### Fixed

- allow DI/DO on secondary channels (AIO-119)
- add unitsystem for oversampling process values (AIO-177)

### Known issues

- Thermocouple: inaccurate measurements caused by internal cold junction temperature (UIO-3801)
- Analog output oversampling: wrong or missing updates (UIO-3879)
- UI: pin numbers in wiring scheme wrong in some configurations (ENG-2359)

## [1.2.4] - 2024-01-29

### Changed

- specific channel diagnostics (ENG-2288)

### Known issues

- Thermocouple: inaccurate measurements caused by internal cold junction temperature (UIO-3801)
- Analog output oversampling: wrong or missing updates (UIO-3879)
- UI: pin numbers in wiring scheme wrong in some configurations (ENG-2359)

## [1.2.3] - 2024-01-26

### Fixed

- UI: updated number labels for supply pins (ENG-2409)

### Known issues

- Thermocouple: inaccurate measurements caused by internal cold junction temperature (UIO-3801)
- Analog output oversampling: wrong or missing updates (UIO-3879)
- UI: pin numbers in wiring scheme wrong in some configurations (ENG-2359)

## [1.2.2] - 2024-01-23

### Fixed

- correct output oversampling hold time (AIO-7)

### Known issues

- Thermocouple: inaccurate measurements caused by internal cold junction temperature (UIO-3801)
- Analog output oversampling: wrong or missing updates (UIO-3879)
- UI: pin numbers in wiring scheme wrong in some configurations (ENG-2359)

## [1.2.1] - 2024-01-15

### Fixed

- secondary channel overwrites the primary channels sync settings (ENG-2218)

### Known issues

- Thermocouple: inaccurate measurements caused by internal cold junction temperature (UIO-3801)
- Analog output oversampling: wrong or missing updates (UIO-3879)
- UI: pin numbers in wiring scheme wrong in some configurations (ENG-2359)

## [1.2.0] - 2024-01-12

### Changed

- Thermocouple: correct internal cold junction value (AIO-123)

### Known issues

- Thermocouple: inaccurate measurements caused by internal cold junction temperature (UIO-3801)
- Analog output oversampling: wrong or missing updates (UIO-3879)
- UI: pin numbers in wiring scheme wrong in some configurations (ENG-2359)

## [1.1.1] - 2024-01-10

### Fixed

- UI: display correct error state in SC when oversampling is configured (AIO-132)

### Changed

- UI: add wiring schemes to CNT, CI, CO, INC, RTD, TC, VI, VO (AIO-44)
- add unitsystem for cold junction datapoint (AIO-94)

### Known issues

- Thermocouple: inaccurate measurements caused by internal cold junction temperature (UIO-3801)
- Analog output oversampling: wrong or missing updates (UIO-3879)
- UI: pin numbers in wiring scheme wrong in some configurations (ENG-2359)

## [1.1.0] - 2023-12-22

### Fixed

- UI: channel information monitor displays unknown error (ENG-1504)

### Changed

- update internally used logic cores

### Known issues

- Thermocouple: inaccurate measurements caused by internal cold junction temperature (UIO-3801)
- Analog output oversampling: wrong or missing updates (UIO-3879)

## [1.0.1] - 2023-12-12

### Fixed

- PWM: 'doReadBackDigitalOutput' shall not be selectable/visible in configurator

### Known issues

- Thermocouple: inaccurate measurements caused by internal cold junction temperature (UIO-3801)
- Analog output oversampling: wrong or missing updates (UIO-3879)

## [1.0.0] - 2023-11-28

_First release._

### Known issues

- Thermocouple: inaccurate measurements caused by internal cold junction temperature (UIO-3801)
- Analog output oversampling: wrong or missing updates (UIO-3879)
