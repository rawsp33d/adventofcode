import advent
import math
import math.vec

fn (v vec.Vec2[int]) string() string {
	return '(${v.x}, ${v.y})'
}

struct Day09 {
mut:
	points []vec.Vec2[int]
}

fn (mut d Day09) parse(lines []string) {
	for line in lines {
		x, y := line.split_once(',') or { panic('Invalid point.') }
		d.points << vec.Vec2[int]{x.int(), y.int()}
	}
}

fn (d Day09) solve() (i64, int) {
	mut max_area := i64(0)

	for p, point in d.points#[..-1] {
		for qoint in d.points[(p + 1)..] {
			area := get_area(point, qoint)
			max_area = math.max(max_area, area)
			// println('${point.string()}\t\t${qoint.string()}\t\t${area}')
		}
	}
	return max_area, -1
}

// Calculate the area of the rectangle defined by two points.
fn get_area(x vec.Vec2[int], y vec.Vec2[int]) i64 {
	// the +1 is to include the edges
	return (math.abs(i64(x.x) - i64(y.x)) + 1) * (math.abs(i64(x.y) - i64(y.y)) + 1)
}

fn main() {
	mut day := Day09{}
	lines := advent.load()
	day.parse(lines)
	part1, part2 := day.solve()

	println('part1: ${part1}')
	println('part2: ${part2}')
}
