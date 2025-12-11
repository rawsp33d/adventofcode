import advent
import arrays

struct Day {
mut:
	devices map[string]Device
}

// Get the number of outputs from id to target.
fn (d Day) get_outputs(id string, target string) int {
	if id == target {
		return 1
	}
	return arrays.sum(d.devices[id].outputs.map(d.get_outputs(it, target))) or { 0 }
}

struct Device {
	id      string
	outputs []string
}

fn (d Device) str() string {
	return '${d.id}: ${d.outputs.join(' ')}'
}

fn (mut d Day) parse(lines []string) {
	for line in lines {
		id, outs := line.split_once(': ') or { continue }
		outputs := outs.split(' ')
		d.devices[id] = Device{
			id:      id
			outputs: outputs
		}
	}
	d.devices['out'] = Device{
		id: 'out'
	}
}

fn (mut d Day) solve() (?int, ?int) {
	// get paths from me to out
	paths := d.get_outputs('you', 'out')
	return paths, none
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
