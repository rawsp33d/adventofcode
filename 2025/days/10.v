import advent
import bitfield
import regex

struct Day10 {
mut:
	machines []Machine
}

struct Machine {
	buttons [][]int
	joltage []int
mut:
	lights bitfield.BitField
}

// Build from input string.
fn Machine.from_input(s string) !Machine {
	mut re := regex.regex_opt(r'\[(?P<lights>[\.#]+)\] (?P<buttons>.+) \{(?P<joltage>[0-9,]+)\}')!
	// HACK: if I don't run some sort of match first, get_group_by_name fails...
	if !re.matches_string(s) {
		return error('invalid machine string: ${s}')
	}

	lights := re.get_group_by_name(s, 'lights')
	buttons := re.get_group_by_name(s, 'buttons')
	joltage := re.get_group_by_name(s, 'joltage')

	return Machine{
		lights:  bitfield.from_str(lights.replace_each(['.', '0', '#', '1']))
		buttons: buttons.split(' ').map(input_to_ints(it))
		joltage: input_to_ints(joltage)
	}
}

// Build from input string.
fn input_to_ints(s string) []int {
	return s.trim('()').split(',').map(it.int())
}

fn (mut d Day10) parse(lines []string) {
	sample := [
		'[.##.] (3) (1,3) (2) (2,3) (0,2) (0,1) {3,5,4,7}',
		'[...#.] (0,2,3,4) (2,3) (0,4) (0,1,2) (1,2,3,4) {7,5,12,7,2}',
		'[.###.#] (0,1,2,3,4) (0,3,4) (0,1,2,4,5) (1,2) {10,11,11,5,10,5}',
	]
	for line in lines {
		d.machines << Machine.from_input(line) or { panic(err) }
	}
}

fn (mut d Day10) solve() (?int, ?int) {
	println(d.machines)
	return none, none
}

fn main() {
	mut day := Day10{}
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
