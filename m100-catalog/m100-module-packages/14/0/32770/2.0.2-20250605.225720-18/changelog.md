# Changelog

All notable changes to this project will be documented in this file.
This project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [2.0.2] - 2025-06-05

### Fixed

- Acyclic access to large datapoints
- Downgrade to version 1.9.0

## [2.0.1] - 2025-05-21

### Fixed

- Improve synchronization on rpmsg thread startup to make system more robust

### Changed

- Several modifications to reduce the package size
- Sign the roothash of the filesystem with HSM secrets
- Update entire bootloader to prepare smaller incremental updates in future

## [2.0.0] - 2025-04-29

### Fixed
- Consistency of PDOs with array types
- Restarting of m100 sync services
- Inhibit manually configuring module info functions in the configurator

### Changed
- Update to Buildroot LTS 2025.02
- Update to Linux kernel 6.12.16-rt9-m100u4

## [1.14.0] - 2025-04-14

### Fixed

- The freerun mode now correctly updates PDOs on every fieldbus cycle
- Reads and writes of oversized datapoints work on multiple repetitions

### Changed

- Successfully boot even if there is no backplane
- Create a valid misc partition for the production image
- Remove superfluous udev rules for faster startup

## [1.13.0] - 2025-04-01

### Fixed

- Handle arrays like strings on complete access

### Changed

- Introduce a signed root filesystem
- Update to Linux kernel 6.12.16-rt9-m100u3
- Support dynamic configuration of PDOs (dynamic modules)
- Support transfer of oversized datapointsq

## [1.12.0] - 2025-02-04

### Fixed
- Complete access on SDOs of type octet string

### Changed

## [1.11.0] - 2024-12-10

### Fixed
- Disable chronyd on default startup
- Defer preparation of modules for being updated

### Changed
- Enable update of multi-device modules

## [1.10.0] - 2024-11-12

### Fixed
- SCP access for user "diag"
- Conversion of time stamp of the TDO from EtherCAT to Unix time

### Changed
- Added the timesync-testing configuration option (for experts only!)
- Move all module information files in /run/m100-sio/N/ down one level to a separte folder /run/m100-sio/N/module_info/

## [1.9.0] - 2024-10-16

### Fixed
- Eliminated errors on updates of long-running stations

### Changed
- Support complete access to IO module datapoints
- Update industrial communications SDK to version 09_02_00_15
- Update kernel to version 6.6.52-rt43-m100u18

## [1.8.0] - 2024-10-04

### Fixed
- Transmission of m100 dictionary to remote processor is coherent without additional sleeps
- Eliminated the performance degradation of acyclic accesses to IO modules
- Setting up freerun mode can be done even if the node was configured to DC mode before

### Changed
- Provide the time distribution object at index 0x10F9/1 for time synchronization in freerun mode via chronyd
- Provide additional categories 'diag' and 'info' for datapoint offsets
- Provide the SOC's unique identifier via the file /run/m100-sio/remoteproc0/fb/sci/soc-uid
- Remove unnecessary packages from root filesystem
- Update kernel to version 6.6.52-m100u17-rt43
- Update linuxptp to version v4.0.0-m100.3
- Update Uboot to version 1.6.0

## [1.7.2] - 2024-08-21

### Fixed
- Eliminated a race-condition in the RxEOF IRQ handler that caused issues on the transition to SAFEOP
- Datapoints for substitute values comply with EtherCAT conformance test now
- Make system more resilient against sporadic errors by increasing timeouts (update and dictionary transfer)
- Eliminate errors on sync-service stop (and restart)
- Relax the module compatibility check during network startup
- Configuring multiple oversampling datapoints works as expected now
- Diagnosis history buffer full check for ACK mode

### Changed
- Introduce this Changelog in the module information
- Update kernel to version 6.6.40-rt36-m100u14
- Update Uboot to version 1.4.0
- Port EtherCAT stack from old MCU+ SDK to the new industrial communications SDK
- Introduce /run/m100-sio/N/pd_in_data_config, /run/m100-sio/N/pd_out_data_config, and /run/m100-sio/255/pd_out_dma_config. These files contain the DMA setup for each module.


## [1.6.0] - 2024-05-24

### Fixed

- Correct offset- and size-checks for process image data such that the real maximum sizes can be configured

### Changed

- Use an improved eMMC tuning algorithm
- Introduce on-die thermal sensors to the Linux sysfs
- Introduce the on-board thermal sensor to the Linux sysfs
- Migrate to 64-bit error codes
- Export several diagnostic data as SDOs
- Update to Linux kernel 6.6.30-rt30
- Signature verification of permanent module data on boot-up

## [1.5.0] - 2024-03-15

### Fixed

- Eliminate more race conditions on module initialization
- The default sync configuration on initial boot-up has to be "FreeRUN" (it became "DC" by accident).
- Use the HS200 eMMC capability in U-Boot R5 SPL for successful write-back of boot-slot information

### Changed

- Provide configurable substitution values for outputs
- Prepare for HSM-backed update package signatures
- No physical addresses are published to the userspace by using DMA heap buffers

## [1.3.6] - 2024-07-24

### Changed

- The eMMC tuning algorithm of U-Boot has been updated to the current state, ensuring stable boot processes at 60°C for all units

### Fixed

- Restarting the m100-siod service during operation now works reliably as well

## [1.3.5] - 2024-06-11

### Fixed

- Eliminated a race-condition in the RxEOF IRQ handler that caused issues on the transition to SAFEOP

## [1.3.4] - 2024-04-11

### Fixed

- Correct offset- and size-checks for process image data such that the real maximum sizes can be configured

### Changed

- Use an improved eMMC tuning algorithm
- Introduce on-die thermal sensors to the Linux sysfs

## [1.3.3] - 2024-03-15

### Fixed

- Use the HS200 eMMC capability in U-Boot R5 SPL for successful write-back of boot-slot information

### Changed

- Prepare for HSM-backed update package signatures

## [1.3.2] - 2024-03-06

### Fixed

- The default sync configuration on initial boot-up has to be "FreeRUN" (it became "DC" by accident).

### Changed

- Revert to the complete U-Boot update, as the partial update causes compatibility issues.

## [1.3.1] - 2024-02-23

### Fixed

- Eliminate more race conditions on module initialization

### Changed

- Provide configurable substitution values for outputs
- Only update the non-SPL part of U-Boot

## [1.3.0] - 2024-02-02

### Fixed

- Eliminate a race condition on module initialization (unfortunately there are still sporadic errors on soft-reboots of the node)

### Changed

- Implement A/B boot mechanism for U-Boot

## [1.2.0] - 2024-01-26

### Fixed

- Revise sync interaction between m100-node-ethercat and m100-sio
- 2nd NEC no longer comes into sync if the connection between the NECs is repeatedly interrupted
- Implement A/B boot mechanism for U-Boot (preparations, WIP)
- Update of IO modules with a Secure NEC fails (preparations, WIP)

## [1.1.0] - 2024-01-12

### Fixed

- M100 Device Protocol - Serial number of IO modules not present (ES-5798)
- Received configuration must be verified against plugged modules (including versions) (ES-5684)
- Segfault with helpers_diag_printframe (ES-5242)
- Data point for "locate" function (ES-5613)
- DMA table not optimal for large (oversampling) data points (ES-5786)
- Slave starts after master reboot; sync error occurs after 2 minutes. Cycle time: 2300us
- Access rights to data points (via shell) (MSA-985)
- Linux path for siod virtual file system must not be /data
- FoE accesses should not be able to "escape" from their top-level directory even with relative paths
- Configure sync engines with negative numbers for input-side
- Incorrect values in CoE timestamp object 0x10f8

### Changed

- Transition to buildroot version 2023.02.x
- Transition to buildroot version Linux Kernel 6.6.0 rt15

## [1.0.0] - 2023-11-29

### Fixed

- Error with multiple connection interruptions between DC Master and DC Slave (ES-5713)
