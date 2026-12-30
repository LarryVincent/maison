## Submission

This is a resubmission of a new package. In reply to the review of 0.3.0:

* `maison_colors.Rd` now has a `\value` section. It states the class (a named
  character vector of length 18) and what the names and elements mean. Every
  other help page for an exported object already had one.

Also changed since 0.3.0:

* The version is 0.3.1. No R function changed.
* The author, maintainer and copyright holder is now listed under the legal
  name, Laurence Vincent (was Larry Vincent). Same person, same email address.
* The gallery vignette is rewritten and there is a new introductory vignette.

## R CMD check results

0 errors | 0 warnings | 1 note

* checking CRAN incoming feasibility ... NOTE: New submission.

## Test environments

* Local: Ubuntu 24.04, R 4.3.3, `R CMD check --as-cran` with the PDF manual:
  0 errors, 0 warnings. The only other notes came from the check machine's
  restricted network: "unable to verify current time" and two links it could
  not reach.
* win-builder (R-devel): 0 errors, 0 warnings, 1 note. The note also listed one
  redirected URL in a vignette, which has since been corrected.
* GitHub Actions (R-CMD-check): macOS (release), Windows (release), Ubuntu
  (devel, release, oldrel-1).

## Notes for the reviewer

* Visual snapshot tests (vdiffr) are skipped on CRAN.
* The examples and tests don't depend on fonts installed on the check
  machine. The vignettes use the package's default font and fall back to
  "sans" where it is not installed.
* No example or test leaves session state changed. `set_maison()`
  returns the previous theme and options, and its example restores them.

## Reverse dependencies

None: this is a new package.
