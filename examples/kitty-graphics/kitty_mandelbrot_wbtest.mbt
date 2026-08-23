///|
test "mandelbrot escape behavior" {
  assert_eq(mandelbrot_escape(0.0, 0.0, 30), 30)
  let out = mandelbrot_escape(2.0, 2.0, 30)
  assert_true(out < 5)
}

///|
test "mandelbrot state produces and advances a frame" {
  let state = MandelState::new(
    center_x=-0.5,
    center_y=0.0,
    scale=1.5,
    phase=0.0,
  )
  let frame = mandelbrot_frame(state, 2, 2, 10)
  assert_eq(frame.length(), 12)
  advance_mandel(state)
  assert_true(state.scale < 1.5)
  assert_true(state.phase > 0.0)
}
