import advent { Rect2, Vector2 }
import math

struct Day09 {
mut:
	// grid size
	size Vector2
	// input points
	points []Vector2
}

fn (mut d Day09) parse(lines []string) {
	for line in lines {
		xs, ys := line.split_once(',') or { panic('Invalid point.') }
		d.points << Vector2{xs.int(), ys.int()}
	}
}

fn (mut d Day09) solve() (?i64, ?i64) {
	// build sorted list of all rectangles
	mut rectangles := []Rect2{}
	for p, point in d.points#[..-1] {
		for qoint in d.points[(p + 1)..] {
			rectangles << Rect2{point, qoint}
		}
		// println('${point.string()}\t\t${qoint.string()}\t\t${area}')
	}
	rectangles.sort(a.get_area() > b.get_area())

	// part one
	max_area := rectangles[0].get_area()

	// part two
	// find first rectangle that doesn't intersect polygon edges
	n := d.points.len
	for rect in rectangles {
		min_x := math.min(rect.position.x, rect.end.x)
		max_x := math.max(rect.position.x, rect.end.x)
		min_y := math.min(rect.position.y, rect.end.y)
		max_y := math.max(rect.position.y, rect.end.y)

		mut valid := true
		for p in 0 .. n {
			point := d.points[p]
			qoint := d.points[(p + 1) % n]

			if math.min(point.x, qoint.x) < max_x && math.min(point.y, qoint.y) < max_y
				&& math.max(point.x, qoint.x) > min_x && math.max(point.y, qoint.y) > min_y {
				valid = false
				break
			}
		}

		if valid {
			return max_area, rect.get_area()
		}
	}

	return max_area, 0
}

fn main() {
	mut day := Day09{}
	lines := advent.load()
	day.parse(lines)
	part1, part2 := day.solve()

	if part1 != none {
		println('part1: ${part1}')
	}
	if part2 != none {
		println('part2: ${part2}')
	}
}
