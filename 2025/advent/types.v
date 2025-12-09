module advent

import math

// NOTE: I have found during this AoC that math.vec.Vec2 doesn't work with i64s.
// Now, granted, I'm using i32s here, but not importing math.vec is saving 20ms
// and I'm not using any of the methods anymore anyway.
pub struct Vector2 {
pub:
	x int
	y int
}

// Rectangle between two points.
pub struct Rect2 {
pub:
	position Vector2
	end      Vector2
}

// Calculate the area.
pub fn (r Rect2) get_area() i64 {
	// NOTE: the +1 is to include the edges
	return (math.abs(i64(r.position.x) - i64(r.end.x)) + 1) * (
		math.abs(i64(r.position.y) - i64(r.end.y)) + 1)
}
