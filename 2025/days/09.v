import advent
import math
import math.vec

struct Day09 {
mut:
	// grid size
	size vec.Vec2[int]
	// input points
	points []vec.Vec2[int]
}

// Rectangle between two points.
struct Rect {
	a    vec.Vec2[int]
	b    vec.Vec2[int]
	area i64
}

fn (mut d Day09) parse(lines []string) {
	for line in lines {
		xs, ys := line.split_once(',') or { panic('Invalid point.') }
		d.points << vec.Vec2[int]{xs.int(), ys.int()}
	}
}

// Calculate the area of the rectangle defined by two points.
fn get_area(a vec.Vec2[int], b vec.Vec2[int]) i64 {
	// NOTE: the +1 is to include the edges
	return (math.abs(i64(a.x) - i64(b.x)) + 1) * (math.abs(i64(a.y) - i64(b.y)) + 1)
}

fn (mut d Day09) solve() (i64, i64) {
	// build sorted list of all rectangles
	mut rectangles := []Rect{}
	for i, p in d.points#[..-1] {
		for q in d.points[(i + 1)..] {
			rectangles << Rect{
				a:    p
				b:    q
				area: get_area(p, q)
			}
		}
	}
	rectangles.sort(a.area > b.area)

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
			p := d.points[i]
			q := d.points[(i + 1) % n]

			if math.min(p.x, q.x) < max_x && math.min(p.y, q.y) < max_y
				&& math.max(p.x, q.x) > min_x && math.max(p.y, q.y) > min_y {
				valid = false
				break
			}
		}

		if valid {
			return rectangles[0].area, rect.area
		}
	}

	return rectangles[0].area, 0
}

fn main() {
	mut day := Day09{}
	lines := advent.load()
	day.parse(lines)
	part1, part2 := day.solve()

	println('part1: ${part1}')
	println('part2: ${part2}')
}
