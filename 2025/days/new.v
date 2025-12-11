import advent

struct Day {}

fn (mut d Day) parse(lines []string) {
}

fn (mut d Day) solve() (?int, ?int) {
	return none, none
}

fn main() {
	mut day := Day{}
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
