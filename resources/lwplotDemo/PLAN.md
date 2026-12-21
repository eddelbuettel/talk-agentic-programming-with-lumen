## Plan

Agent Identifier: Mistral 5 Nano

## Objective

Apply minimal compatibility repairs to the archived `lwplot` 0.0.2 source so its examples and tests pass without replacing dependencies or changing the test framework.

## Work completed

1. Extracted the pristine source archive and established the failure baseline with installation, examples, and tests under R 4.6.2.
2. Updated `margin()` to preserve the unit classes returned by current `grid` implementations.
3. Allowed explicit `NULL` values in aesthetic expressions and made scale and guide conditions safe for vector-valued inputs.
4. Clamped transformed-scale limits to the transformation domain before calculating major and minor breaks.
5. Preserved factor levels and ordering when facet layers mix factor and character columns.
6. Restored `lwplot` S3 method registrations after optional `Hmisc` calls load `ggplot2`, preventing namespace method takeover.
7. Qualified map example calls as `maps::map()` in both the roxygen source and generated Rd file.
8. Corrected two identity-scale test expectations to use numeric `df$x`, matching the mapped aesthetics, instead of coercing character `df$z` to `NA`.
9. Left dependencies, `DESCRIPTION`, `README.md`, `NEWS.md`, `ChangeLog`, and the test framework unchanged.

## Verification

1. Installed the package with `R CMD INSTALL` into `~/lab/lib`.
2. Ran the standard `R CMD build` successfully, including vignette creation.
3. Ran `R CMD check --no-manual --no-vignettes` on the resulting source tarball: examples passed and tests passed.
4. Confirmed testthat results of 0 failures, 711 passes, 29 warnings, and 1 skip.
5. Generated `patch` with `diff -u` against the pristine extracted archive, validated that it applies cleanly, and confirmed that the patched source matches the working source exactly.

## Remaining diagnostics

The check retains two warnings for existing S3 generic/method consistency and Rd documentation issues, plus one note for an undocumented `ggplot_gtable.Rd` argument. These unrelated diagnostics were intentionally left unchanged.
