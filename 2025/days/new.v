import advent

struct DayXX {}

fn (mut d DayXX) parse(lines []string) {
}

fn (mut d DayXX) solve() (?int, ?int) {
	return none, none
}

fn main() {
	mut day := DayXX{}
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
