# taxalight 0.1.6

* Fix downloads of taxonomic data. The hash archive registries used to locate
  the data are no longer available. The package now includes a registry of the
  download locations, and still verifies the checksum of each file.
* A failed download is now an error that names the missing data, and no longer
  leaves an empty database. Previously, later calls to `tl()` and `get_ids()`
  used the empty database and returned no matches. Empty databases left by
  earlier versions are now detected and replaced.
* Fix values in the wrong columns for providers that lack some of the columns,
  such as NCBI. This also made `get_ids()` return `NA` for many NCBI species.
  Databases created with earlier versions need to be created again with
  `tl_create()`.
* If a provider has no data for the requested version, only its most recent
  version is imported. Previously all older versions were combined.
* The 2022 table for COL is truncated and no longer used. The 2021 table is
  imported instead.
* `get_ids()` now finds OTT names, which are in lower case. Previously it
  returned `NA` for species in OTT.
* An import that yields no names is now an error.
* The documentation now recommends the `taxadb` package for most uses.
* Update the provenance record included for offline use.

# taxalight 0.1.5

* `get_ids` example in docs now uses "itis_test" data, not full ITIS

# taxalight 0.1.4

* CRAN reports `thor` fails to access LMDB database on Mac's M1 (arm-based)
  architectures.  For now, skip testing on CRAN until issue is resolved in `thor`.

# taxalight 0.1.3

* patch for Solaris

# taxalight 0.1.2

* Added a `NEWS.md` file to track changes to the package.
* stricter matching criteria for get_ids():
  - if unique acceptedNameUsageID is found, go with that.
  - if multiples, drop subspecies, test for uniqueness
  - if one name is acceptedName, go with that.
  - otherwise, return NA

