# One snapshot per chart in vignettes/gallery.Rmd, drawn from the vignette's
# own code. The data is simulated there with a fixed seed.
test_that("gallery recipes match their snapshots", {
  skip_if_not_installed("vdiffr")

  plots <- gallery_plots()
  expect_named(plots, c(
    "boxplot", "likert", "likert-quiet", "heatmap", "time-series"
  ))

  for (recipe in names(plots)) {
    vdiffr::expect_doppelganger(paste("gallery", recipe), plots[[recipe]])
  }
})
