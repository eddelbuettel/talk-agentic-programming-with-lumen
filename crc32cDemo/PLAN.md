## Objective

Create a patch for crc32c 0.0.3 that prevents the CRAN `compilation flags used` warning without changing package documentation.

## Root cause

The vendored `src/crc32c/CMakeLists.txt` declared `cmake_minimum_required(VERSION 3.5..4.0)`. Modern CMake deprecates compatibility with versions older than 3.10 and prints a diagnostic containing `-Wno-author` and `-Wno-deprecated`. R scans the installation log for `-W*` tokens and reports those words as non-portable compiler flags. The similar compiler-flag probe in the CMake file is for glog and is not the source of this warning.

## Changes made

### CMake compatibility

- Changed `crc32c/src/crc32c/CMakeLists.txt` from `cmake_minimum_required(VERSION 3.5..4.0)` to `cmake_minimum_required(VERSION 3.16)`.
- This matches upstream crc32c's CMake 4 compatibility fix and removes the deprecation diagnostic from the installation log.

### Release metadata

- Bumped `crc32c/DESCRIPTION` from version 0.0.3 to 0.0.3.1.
- Updated the `Date` field to 2026-12-20.
- Did not update `README.md`, `NEWS.md`, `inst/NEWS.Rd`, or `ChangeLog`.

## Build and verification

- Ran `R CMD build .` in `crc32c/`; it succeeded and produced `crc32c_0.0.3.1.tar.gz`.
- Installed the tarball with `R CMD INSTALL -l /home/edd/lab/lib` using a clean temporary user Makevars; installation and load tests succeeded.
- Ran `R CMD check --no-manual --no-vignettes` with `_R_CHECK_COMPILATION_FLAGS_=TRUE`; tests passed and there were no WARNING or ERROR results.
- The check finished with `Status: 1 NOTE`. The remaining NOTE is the local R hardening flag `-mno-omit-leaf-frame-pointer`, not a flag introduced by this package patch.
- Confirmed that the installation log contains neither `-Wno-author` nor `-Wno-deprecated` and no CMake deprecation diagnostic.
- Applied `crc32c-0.0.3.1.patch` to a fresh extraction of the original `crc32c_0.0.3.tar.gz`; both the dry-run and real application succeeded, and the patched files match the working sources.

## Deliverables

- `crc32c-0.0.3.1.patch`: unified patch with RFC 5322-style headers and an `Assisted-by` field.
- `crc32c_0.0.3.1.tar.gz`: verified source tarball.
- `PLAN.md`: this detailed outline.
- `SUMMARY.md`: concise overview.

## Temporary files

- Used `/tmp/opencode/crc32c-redo-empty-Makevars` to avoid local user compiler flags during verification.
- Used `/tmp/opencode/crc32c.Rcheck` for check logs and `/tmp/opencode/crc32c-redo-original` for patch testing.

## Agent Identifier

- Model: Mistral 5 Nano via Lumen (OpenCode), model ID `mistral-5-nano`
- Date: 2026-12-20
