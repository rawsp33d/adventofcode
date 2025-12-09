import advent
import math

struct Day09 {
mut:
	// grid size
	size Vector2
	// input points
	points []Vector2
}

// NOTE: I have found during this AoC that math.vec.Vec2 doesn't work with i64s.
// Now, granted, I'm using i32s here, but not importing math.vec is saving 20ms
// and I'm not using any of the methods anymore anyway.
struct Vector2 {
	x int
	y int
}

// Rectangle between two points.
struct Rect {
	a    Vector2
	b    Vector2
	area i64
}

fn (mut d Day09) parse(lines []string) {
	for line in lines {
		xs, ys := line.split_once(',') or { panic('Invalid point.') }
		d.points << Vector2{xs.int(), ys.int()}
	}
}

// Calculate the area of the rectangle defined by two points.
fn get_area(a Vector2, b Vector2) i64 {
	// NOTE: the +1 is to include the edges
	return (math.abs(i64(a.x) - i64(b.x)) + 1) * (math.abs(i64(a.y) - i64(b.y)) + 1)
}

fn (mut d Day09) solve() (i64, i64) {
	// build sorted list of all rectangles
	mut rectangles := []Rect{}
	for i, point in d.points#[..-1] {
		for qoint in d.points[(i + 1)..] {
			rectangles << Rect{
				a:    point
				b:    qoint
				area: get_area(point, qoint)
			}
		}
		// println('${point.string()}\t\t${qoint.string()}\t\t${area}')
	}
	rectangles.sort(a.area > b.area)

	// part one
	max_area := rectangles[0].area

	// part two
	// find first rectangle that doesn't intersect polygon edges
	n := d.points.len
	for rect in rectangles {
		min_x := math.min(rect.a.x, rect.b.x)
		max_x := math.max(rect.a.x, rect.b.x)
		min_y := math.min(rect.a.y, rect.b.y)
		max_y := math.max(rect.a.y, rect.b.y)

		mut valid := true
		for i in 0 .. n {
			point := d.points[i]
			qoint := d.points[(i + 1) % n]

			if math.min(point.x, qoint.x) < max_x && math.min(point.y, qoint.y) < max_y
				&& math.max(point.x, qoint.x) > min_x && math.max(point.y, qoint.y) > min_y {
				valid = false
				break
			}
		}

		if valid {
			return max_area, rect.area
		}
	}

	return max_area, 0
}

fn main() {
	mut day := Day09{}
	lines := advent.load()
	day.parse(lines)
	part1, part2 := day.solve()

	println('part1: ${part1}')
	println('part2: ${part2}')
}
