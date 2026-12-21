## Summary

Repaired `lwplot` 0.0.2 for current R and dependency behavior with focused changes to margins, aesthetics, facets, guides, transformed scales, optional `Hmisc` integration, and map examples. Also corrected two inconsistent identity-scale test expectations. No dependencies, package metadata, or test frameworks were changed.

## Verification

- Standard `R CMD build` succeeded, including vignette creation.
- `R CMD check --no-manual --no-vignettes` passed all examples and tests.
- Testthat reported **0 failures, 711 passes, 29 warnings, and 1 skip**.
- The remaining check status is **2 warnings and 1 note** for pre-existing S3 consistency and Rd documentation diagnostics.
- `patch` was generated with `diff -u`, applies cleanly to the pristine source, and reproduces the verified working tree exactly.
