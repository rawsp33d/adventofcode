import advent
import arrays

struct Day {
mut:
	devices map[string]Device
}

// Get the number of outputs from id to target.
// Caches results in cache.
fn (d Day) get_outputs(id string, target string, mut cache map[string]i64) i64 {
	key := '${id},${target}'
	if key in cache {
		return cache[key]
	}
	if id == target {
		return 1
	}
	result := arrays.sum(d.devices[id].outputs.map(d.get_outputs(it, target, mut cache))) or { 0 }
	cache[key] = result
	return result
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

fn (mut d Day) solve() (?i64, ?i64) {
	// memoize this shit
	mut cache := map[string]i64{}
	// get paths from me to out
	paths := d.get_outputs('you', 'out', mut cache)
	// get svr paths that visit both dac and fft
	part2 :=
		d.get_outputs('svr', 'dac', mut cache) * d.get_outputs('dac', 'fft', mut cache) * d.get_outputs('fft', 'out', mut cache) +
		d.get_outputs('svr', 'fft', mut cache) * d.get_outputs('fft', 'dac', mut cache) * d.get_outputs('dac', 'out', mut cache)
	return paths, part2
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
