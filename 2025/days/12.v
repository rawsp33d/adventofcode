import advent
import bitfield
import x.json2

struct Day {}

struct Data {
	shapes  []string
	regions []struct {
		dimensions []int
		qtys       []int
	}
mut:
	gifts []bitfield.BitField
}

fn (mut d Day) parse(lines []string) ! {
	if lines.len != 1 {
		return error('Expected 1 line, got ${lines.len}')
	}

	mut data := json2.decode[Data](lines[0])!

	data.gifts = data.shapes.map(bitfield.from_str(it.str()))

	println(data)
}

fn (mut d Day) solve() (?int, ?int) {
	return none, none
}

// USAGE: `nu days/12.nu --json data/12.ex | v run days/12.v`
fn main() {
	mut day := Day{}
	lines := advent.load_stdin()
	day.parse(lines)!
	part1, part2 := day.solve()

	if part1 != none {
		println('part1: ${part1}')
	}
	if part2 != none {
		println('part2: ${part2}')
	}
}
