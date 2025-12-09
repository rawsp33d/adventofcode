import advent { Day }

struct DayXX {}

fn (d DayXX) parse(lines []string) {
}

fn (d DayXX) solve() (int, int) {
	return -1, -1
}

fn main() {
	day := DayXX{}
	lines := advent.load()
	day.parse(lines)
	part1, part2 := day.solve()

	println('part1: ${part1}')
	println('part2: ${part2}')
}
