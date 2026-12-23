## Summary

The CRAN warning was a false positive caused by CMake's own deprecation diagnostic, not by the package's compiler commands. The old `cmake_minimum_required(VERSION 3.5..4.0)` declaration caused CMake to print `-Wno-author` and `-Wno-deprecated`, which R then reported as non-portable flags.

## Changes

| File | Change |
| --- | --- |
| `crc32c/src/crc32c/CMakeLists.txt` | Raised the CMake minimum from `3.5..4.0` to `3.16`, matching upstream's CMake 4 compatibility fix. |
| `crc32c/DESCRIPTION` | Bumped the version from `0.0.3` to `0.0.3.1` and updated the date to `2026-12-20`. |

## Verification

- Source build and installation into `/home/edd/lab/lib` succeeded.
- `R CMD check --no-manual --no-vignettes` with compilation-flag checking enabled passed all tests and reported no WARNING or ERROR.
- The only remaining result is a local NOTE for R's `-mno-omit-leaf-frame-pointer` hardening flag.
- The patch applies cleanly to the original 0.0.3 source tarball.

## Deliverables

- `crc32c-0.0.3.1.patch`
- `crc32c_0.0.3.1.tar.gz`
- `PLAN.md`
- `SUMMARY.md`
