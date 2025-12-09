import advent { Day }

struct Day09 {}

fn (d Day09) parse(lines []string) {
}

fn (d Day09) solve() (int, int) {
	return -1, -1
}

fn main() {
	day := Day09{}
	lines := advent.load()
	day.parse(lines)
	part1, part2 := day.solve()

	println('part1: ${part1}')
	println('part2: ${part2}')
}
