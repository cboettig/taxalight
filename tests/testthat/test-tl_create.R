context("tl_create")

test_that("tl_provenance()",{
  skip_if_offline()
  skip_on_cran()
  prov <- tl_provenance()
  expect_is(prov, "data.frame")
  expect_gt(nrow(prov), 2)
})

test_that("offline tl_provenance()",{
  expect_warning({
    prov <- tl_provenance("not_a_url")
  })
  expect_is(prov, "data.frame")
  expect_gt(nrow(prov), 2)
  
})


test_that("tl_import()", {
  
  path <- tl_import("itis_test")
  expect_true(file.exists(path))
  
})

test_that("tl_create()", {
  
  db <- tl_create("itis_test")
  expect_is(db, "mdb_env")
})


test_that("Online tl_import()", {
  
  skip_if_offline()
  skip_on_cran()
  path <- tl_import("itis")
  expect_true(all(file.exists(path)))
  
})

test_that("all available data have a download location", {
  prov <- jsonlite::read_json(
    system.file("extdata", "prov.json", package = "taxalight"))[["@graph"]]
  output <- Filter(function(x) identical(x$description, "output data"), prov)
  registry <- utils::read.delim(
    system.file("extdata", "registry.tsv", package = "taxalight"))
  expect_true(all(vapply(output, `[[`, "", "id") %in% registry$identifier))
})

test_that("a failed download is an error and leaves no database", {
  skip_if_offline()
  skip_on_cran()
  dir <- tempfile()
  expect_error(tl("Homo sapiens", "not_a_provider", version = "2022", dir = dir),
               "no data available")
  expect_false(file.exists(lmdb_path("not_a_provider", "2022", dir)))
})

test_that("an empty database is replaced", {
  skip_on_cran()
  dir <- tempfile()
  path <- lmdb_path("itis_test", "2022", dir)
  lmdb_init(path)$close()
  expect_false(lmdb_has_data(path))
  x <- tl("Dendrocygna autumnalis", "itis_test", version = "2022", dir = dir)
  expect_gt(nrow(x), 0)
  expect_true(lmdb_has_data(path))
})

test_that("columns stay aligned if a provider lacks some of them", {
  skip_on_cran()
  db <- lmdb_init(tempfile())
  ## as for NCBI, without infraspecificEpithet
  df <- data.frame(taxonID = "NCBI:9031", scientificName = "Gallus gallus",
                   acceptedNameUsageID = "NCBI:9031", genus = "Gallus",
                   specificEpithet = "gallus", vernacularName = "chickens")
  lmdb_importer(df, db)
  x <- lmdb_read(db, "Gallus gallus", dwc_columns(), colClasses = "character")
  expect_identical(x$vernacularName, "chickens")
  expect_true(is.na(x$infraspecificEpithet))
  expect_true(is.na(x$taxonomicStatus))
})

test_that("unusable tables are not listed", {
  prov <- suppressWarnings(tl_provenance("not_a_url"))
  expect_false("2022_dwc_col" %in% prov$key)
  expect_true("2021_dwc_col" %in% prov$key)
})
