Dear CRAN Maintainers,

This release fixes data downloads, which fail in the current version because the
services used to locate the files are no longer available. It also corrects the
BugReports URL noted in the CRAN checks. Other changes are described in NEWS.md.

## Test environments

* local: Ubuntu 26.04, R 4.6.2
* GitHub Actions: macOS (release), Windows (release), Ubuntu (devel, release,
  oldrel)

## R CMD check results

0 errors | 0 warnings | 0 notes

## Reverse dependencies

The one reverse dependency, RNeXML, was checked with this version. There were no
new problems.

Sincerely,

Carl
