import advent
import bitfield
import datatypes { Queue }
import regex

struct Day10 {
mut:
	machines []Machine
}

struct Machine {
	lights  bitfield.BitField
	buttons [][]int
	joltage []int
mut:
	state bitfield.BitField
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
		state:   bitfield.new(lights.len)
	}
}

// Check light configuration.
fn (mut m Machine) check() bool {
	return m.state == m.lights
}

// Press button at index.
fn (mut m Machine) press_button(idx int) {
	for light_idx in m.buttons[idx] {
		m.state.toggle_bit(light_idx)
	}
}

// Get fewest presses to solve (BFS).
fn (mut m Machine) solve() !int {
	m.state.clear_all()

	// already solved
	if m.check() {
		return 0
	}

	mut queue := Queue[bitfield.BitField]{}
	queue.push(m.state)

	mut visited := map[string]int{}
	visited[m.state.str()] = 0

	for queue.len() > 0 {
		current := queue.pop() or { panic(err) }

		presses := visited[current.str()]

		for btn_idx in 0 .. m.buttons.len {
			m.state = current.clone()
			m.press_button(btn_idx)

			if m.check() {
				return presses + 1
			}

			state_key := m.state.str()
			if state_key !in visited {
				visited[state_key] = presses + 1
				queue.push(m.state.clone())
			}
		}
	}

	return error('No solution found')
}

// Build from input string.
fn input_to_ints(s string) []int {
	return s.trim('()').split(',').map(it.int())
}

fn (mut d Day10) parse(lines []string) {
	for line in lines {
		d.machines << Machine.from_input(line) or { panic(err) }
	}
}

fn (mut d Day10) solve() (?int, ?int) {
	mut total := 0
	for mut machine in d.machines {
		total += machine.solve() or { panic(err) }
	}
	return total, none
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
