# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [9.1.5] - 2027-01-02

### Security

- Base image updated to `bfren/alpine-s6` [7.1.4](https://github.com/bfren/docker-alpine-s6/blob/v7.1.4/CHANGELOG.md),
  which fixes three vulnerabilities in BusyBox: CVE-2025-60876 and CVE-2026-124747 in `wget`, and CVE-2026-38755 in
  `ash`. `wget` now refuses URLs containing unencoded spaces or control characters, and `ash` stops with an error when
  function calls are nested 1,000 deep.

## [9.1.4] - 2026-12-23

### Changed

- Base image updated to `bfren/alpine-s6` [7.1.3](https://github.com/bfren/docker-alpine-s6/blob/v7.1.3/CHANGELOG.md),
  which includes `tzdata`, so setting `BF_TZ` no longer needs network access when the container starts.

## [9.1.3] - 2026-12-21

### Changed

- Base image updated to `bfren/alpine-s6` [7.1.2](https://github.com/bfren/docker-alpine-s6/blob/v7.1.2/CHANGELOG.md),
  which moves to Nushell 0.118.0 - your own Nushell scripts may need changes.

### Security

- The `www` user can no longer change what the nginx master process, which runs as root, loads
  ([#229](https://github.com/bfren/docker-nginx/issues/229)). Before, anything that could run code as `www` - e.g.
  through a vulnerable PHP application - could use this to become root in the container.
  - `/etc/nginx` belongs to `root:www` instead of `www:www`, including files you mount there. `www` can still read it,
    but anything of yours that changes these files as `www` must now do it as root.
  - `/var/lib/nginx` belongs to root, except the temporary folders nginx creates for `www`.

## [9.1.2] - 2026-12-16

### Changed

- The pinned nginx builds are updated to `1.26.3-r6` on Alpine 3.21, `1.28.3-r12` on Alpine 3.22 and 3.23, and
  `1.30.9-r0` on Alpine 3.24 and 3.25. If you install nginx modules, they need the same nginx build.

### Security

- nginx is updated to [1.30.9](https://nginx.org/en/CHANGES-1.30) on Alpine 3.24 and 3.25, which fixes six
  vulnerabilities (CVE-2026-137663, CVE-2026-141128, CVE-2026-141132, CVE-2026-141133, CVE-2026-141135 and
  CVE-2026-141138). When this version was released, Alpine had not added these fixes to its nginx packages for Alpine
  3.20 to 3.23 - use an Alpine 3.24 or 3.25 image to get them.
- The new builds on Alpine 3.21, 3.22 and 3.23 fix excessive CPU use with `ssl_early_data` (CVE-2026-132779).
- Base image updated to `bfren/alpine-s6` [7.1.1](https://github.com/bfren/docker-alpine-s6/blob/v7.1.1/CHANGELOG.md),
  which moves Alpine 3.25 to 3.25.1 and fixes a use-after-free in BusyBox `awk` (CVE-2026-38753).

## [9.1.1] - 2026-12-09

### Changed

- The Quickstart and `docker-compose.yml` use the Alpine 3.25 image (`nginx1.30-alpine3.25-9.1`).

### Fixed

- Alpine 3.25 images install nginx build `1.30.8-r4`. Alpine 3.25 has dropped `1.30.8-r3`, so nginx modules could no
  longer be installed on 9.1.0 images - each module needs the same nginx build.

## [9.1.0] - 2026-12-05

### Added

- Alpine 3.25 images, with nginx 1.30.8 (build `1.30.8-r3`). `latest`, `9`, `9.1`, `9.1.0`, `nginx1.30` and
  `nginx1.30.8` now point to Alpine 3.25 instead of 3.24.

### Changed

- Base image updated to `bfren/alpine-s6` [7.1.0](https://github.com/bfren/docker-alpine-s6/blob/v7.1.0/CHANGELOG.md).

## [9.0.5] - 2026-12-03

### Changed

- nginx is updated to 1.30.8 (build `1.30.8-r1`) on Alpine 3.24. The other Alpine versions are unchanged.
- Base image updated to `bfren/alpine-s6` [7.0.4](https://github.com/bfren/docker-alpine-s6/blob/v7.0.4/CHANGELOG.md),
  which adds `bf pkg install --fallback-revision` and `bf pkg installed` from the Alpine image. This image's own copy
  of `bf pkg`, which added them in 9.0.4, is removed - installing nginx works the same way.

## [9.0.4] - 2026-11-25

### Added

- `docker-compose.yml` - the Quickstart example as a file you can copy.

### Changed

- Base image updated to `bfren/alpine-s6` 7.0.3, which rebuilds BusyBox, figlet and Nushell without changing
  their versions - see the [Alpine + S6 changelog](https://github.com/bfren/docker-alpine-s6/blob/main/CHANGELOG.md).
- If Alpine has not yet published the pinned nginx build for an architecture, that image installs the newest build of
  the same nginx version instead of failing to build, and says so in the build output. For example, Alpine 3.22's
  arm/v7 image has `1.28.3-r7` until Alpine publishes `1.28.3-r9` for it. `bf build` shows the build installed.

### Fixed

- README: the "Building on this image" Dockerfile was missing the `BF_IMAGE` and `BF_VERSION` build arguments,
  so `bf-install` failed when you followed it. The list of what to put where is now easier to follow.
- README: the `docker run` example now uses the Quay.io image, like the rest of the examples.
- The Alpine 3.21, 3.22 and 3.23 images build again - they now install Alpine's nginx packages `1.26.3-r4` and
  `1.28.3-r9`, which replaced `1.26.3-r3` and `1.28.3-r7`.

## [9.0.3] - 2026-11-18

### Changed

- nginx updated to 1.30.7 (Alpine package `1.30.7-r0`).

## [9.0.2] - 2026-11-10

### Changed

- Base image updated to `bfren/alpine-s6` 7.0.2, which updates Nushell to 0.117.0 (your own Nushell scripts may
  need changes), keeps the container starting when `BF_TZ` cannot be set, and no longer hides `CURRENT_FILE` and
  `FILE_PWD` from services - see the
  [Alpine + S6 changelog](https://github.com/bfren/docker-alpine-s6/blob/main/CHANGELOG.md).

## [9.0.1] - 2026-11-06

### Changed

- Base image updated to `bfren/alpine-s6` 7.0.1, which moves to Alpine 3.21.10, 3.22.8, 3.23.8 and 3.24.4 (with
  security fixes) and rebuilds BusyBox, figlet and Nushell - see the
  [Alpine + S6 changelog](https://github.com/bfren/docker-alpine-s6/blob/main/CHANGELOG.md).

## [9.0.0] - 2026-11-05

### Changed

- **Breaking:** base image updated to `bfren/alpine-s6` 7.0.0 - see the
  [Alpine + S6 changelog](https://github.com/bfren/docker-alpine-s6/blob/main/CHANGELOG.md).
  `bf env set` must now run as root.
- Images are built and published by the shared `bfren/docker` build workflow (`build.yml`), replacing the separate
  `dev.yml` and `publish.yml` workflows.

[9.1.5]: https://github.com/bfren/docker-nginx/compare/v9.1.4...v9.1.5
[9.1.4]: https://github.com/bfren/docker-nginx/compare/v9.1.3...v9.1.4
[9.1.3]: https://github.com/bfren/docker-nginx/compare/v9.1.2...v9.1.3
[9.1.2]: https://github.com/bfren/docker-nginx/compare/v9.1.1...v9.1.2
[9.1.1]: https://github.com/bfren/docker-nginx/compare/v9.1.0...v9.1.1
[9.1.0]: https://github.com/bfren/docker-nginx/compare/v9.0.5...v9.1.0
[9.0.5]: https://github.com/bfren/docker-nginx/compare/v9.0.4...v9.0.5
[9.0.4]: https://github.com/bfren/docker-nginx/compare/v9.0.3...v9.0.4
[9.0.3]: https://github.com/bfren/docker-nginx/compare/v9.0.2...v9.0.3
[9.0.2]: https://github.com/bfren/docker-nginx/compare/v9.0.1...v9.0.2
[9.0.1]: https://github.com/bfren/docker-nginx/compare/v9.0.0...v9.0.1
[9.0.0]: https://github.com/bfren/docker-nginx/compare/v8.0.0...v9.0.0
