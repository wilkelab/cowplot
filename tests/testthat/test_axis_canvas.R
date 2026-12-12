test_that("axis canvases preserve asymmetric continuous scale expansion", {
  data <- data.frame(x = c(1, 10), y = c(10, 30))
  plot <- ggplot(data, aes(x, y)) +
    geom_point() +
    scale_x_continuous(expand = expansion(mult = c(0.03, 0.15))) +
    scale_y_continuous(expand = expansion(mult = c(0.1, 0.2), add = c(1, 4)))

  panel <- ggplot_build(plot)$layout$panel_params[[1]]
  canvas <- ggplot_build(axis_canvas(plot, axis = "xy"))$layout$panel_params[[1]]

  expect_equal(canvas$x.range, panel$x.range)
  expect_equal(canvas$y.range, panel$y.range)
})
