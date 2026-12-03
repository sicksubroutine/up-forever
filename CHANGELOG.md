# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](http://keepachangelog.com/en/1.0.0/)
and this project adheres to [Semantic Versioning](http://semver.org/spec/v2.0.0.html).

<!-- insertion marker -->
## [v0.1.10](https://github.com/sicksubroutine/up-forever/releases/tag/v0.1.10) - 2026-12-02

<small>[Compare with v0.1.9](https://github.com/sicksubroutine/up-forever/compare/v0.1.9...v0.1.10)</small>

### Code Refactoring

- remove Final type hints from version.py.in ([83910c5](https://github.com/sicksubroutine/up-forever/commit/83910c594e2ee8de57773ed0047be4d89fe9be87) by chaz).

## [v0.1.9](https://github.com/sicksubroutine/up-forever/releases/tag/v0.1.9) - 2026-12-02

<small>[Compare with v0.1.8](https://github.com/sicksubroutine/up-forever/compare/v0.1.8...v0.1.9)</small>

### Features

- the full version reaches version.hpp and version.py (0.6.0.dev1, not 0.6.0) ([e522e7e](https://github.com/sicksubroutine/up-forever/commit/e522e7e47afa535c04207476c70fed2073a6488f) by chaz). Co-Authored-By: Fondie <fondie@sicksubroutine>

## [v0.1.8](https://github.com/sicksubroutine/up-forever/releases/tag/v0.1.8) - 2026-12-02

<small>[Compare with v0.1.7](https://github.com/sicksubroutine/up-forever/compare/v0.1.7...v0.1.8)</small>

## [v0.1.7](https://github.com/sicksubroutine/up-forever/releases/tag/v0.1.7) - 2026-11-13

<small>[Compare with v0.1.6](https://github.com/sicksubroutine/up-forever/compare/v0.1.6...v0.1.7)</small>

### Features

- let builds without .git supply the commit ([086fabc](https://github.com/sicksubroutine/up-forever/commit/086fabc48714c6f3bfe744df74e26b918ec08421) by chaz). Co-authored-by: Mortar <mortar@sicksubroutine>

## [v0.1.6](https://github.com/sicksubroutine/up-forever/releases/tag/v0.1.6) - 2026-11-13

<small>[Compare with v0.1.5](https://github.com/sicksubroutine/up-forever/compare/v0.1.5...v0.1.6)</small>

### Code Refactoring

- rename numeric function to numeric_pack for clarity ([5013afe](https://github.com/sicksubroutine/up-forever/commit/5013afeb056b8761511b1e34d85ae388ab0eda1c) by chaz).
- simplify numeric calculation and improve readability ([e16e488](https://github.com/sicksubroutine/up-forever/commit/e16e488dd38f11d64f16d5eac6bf228ffdff0cf9) by chaz).

## [v0.1.5](https://github.com/sicksubroutine/up-forever/releases/tag/v0.1.5) - 2026-11-11

<small>[Compare with v0.1.4](https://github.com/sicksubroutine/up-forever/compare/v0.1.4...v0.1.5)</small>

## [v0.1.4](https://github.com/sicksubroutine/up-forever/releases/tag/v0.1.4) - 2026-10-31

<small>[Compare with v0.1.3](https://github.com/sicksubroutine/up-forever/compare/v0.1.3...v0.1.4)</small>

### Bug Fixes

- make UP_FOREVER_ENABLE_SANITIZERS a real option ([70931ce](https://github.com/sicksubroutine/up-forever/commit/70931ce413561b31e0b0eb8989d14036d7bb0193) by chaz). Co-authored-by: Mortar <mortar@sicksubroutine>

### Code Refactoring

- reorder __all__ exports for improved clarity ([5c9b8bf](https://github.com/sicksubroutine/up-forever/commit/5c9b8bf7dceed09ff3033680958ec32a9fb7072c) by chaz).
- reorder __all__ exports and add spacing to match likely formatting ([4598570](https://github.com/sicksubroutine/up-forever/commit/4598570dbbb696960009ff47753a338865652852) by chaz).

## [v0.1.3](https://github.com/sicksubroutine/up-forever/releases/tag/v0.1.3) - 2026-10-25

<small>[Compare with v0.1.2](https://github.com/sicksubroutine/up-forever/compare/v0.1.2...v0.1.3)</small>

### Code Refactoring

- improve comments for PACKAGE_NAME, MODULE_NAME, and ENV_VARIABLE in version.py.in ([049e628](https://github.com/sicksubroutine/up-forever/commit/049e628f23e3fb12a858fd632ce01c117ccee53f) by chaz).

## [v0.1.2](https://github.com/sicksubroutine/up-forever/releases/tag/v0.1.2) - 2026-10-25

<small>[Compare with v0.1.1](https://github.com/sicksubroutine/up-forever/compare/v0.1.1...v0.1.2)</small>

### Features

- up_forever_python() writes the version as a typed Python module ([02db4e8](https://github.com/sicksubroutine/up-forever/commit/02db4e8be74071152ff3e66de0d5a62af3d38b60) by chaz). Co-authored-by: Burr <burr@sicksubroutine>

### Code Refactoring

- reorganize Version struct and improve formatting in version.hpp.in ([50b46f3](https://github.com/sicksubroutine/up-forever/commit/50b46f3258621881a1054908a0215ae70be0cdc8) by chaz).

## [v0.1.1](https://github.com/sicksubroutine/up-forever/releases/tag/v0.1.1) - 2026-10-14

<small>[Compare with v0.1.0](https://github.com/sicksubroutine/up-forever/compare/v0.1.0...v0.1.1)</small>

### Bug Fixes

- update file search paths in format script and improve static_assert formatting in tests ([8256965](https://github.com/sicksubroutine/up-forever/commit/8256965a100f7d39d09e270cdb2f52a1832d0558) by chaz).

## [v0.1.0](https://github.com/sicksubroutine/up-forever/releases/tag/v0.1.0) - 2026-10-14

<small>[Compare with v0.0.1](https://github.com/sicksubroutine/up-forever/compare/v0.0.1...v0.1.0)</small>

### Features

- up_forever_header and up_forever_build_info, one versioning setup for every project ([927962b](https://github.com/sicksubroutine/up-forever/commit/927962b21e7596dd7e54100db8cce719af9ded8a) by chaz). Co-authored-by: Burr <burr@sicksubroutine>

## [v0.0.1](https://github.com/sicksubroutine/up-forever/releases/tag/v0.0.1) - 2026-10-14

<small>[Compare with first commit](https://github.com/sicksubroutine/up-forever/compare/b1bf1e7e2f3a8fa19ab344c2209448dead71dbd7...v0.0.1)</small>
