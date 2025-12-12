import advent
import arrays
import bitfield
import x.json2

struct Day {
mut:
	data Data
}

struct Data {
	shapes  []string
	regions []struct {
		dimensions []int
		qtys       []int
	}
mut:
	// I ended up not using this at all
	gifts []bitfield.BitField
}

fn (mut d Day) parse(lines []string) ! {
	if lines.len != 1 {
		return error('Expected 1 line, got ${lines.len}')
	}

	d.data = json2.decode[Data](lines[0])!
	d.data.gifts = d.data.shapes.map(bitfield.from_str(it.str()))
}

fn (mut d Day) solve() !(?int, ?int) {
	mut count := 0

	for region in d.data.regions {
		w, h := region.dimensions[0], region.dimensions[1]
		tree_area := (w / 3) * (h / 3)

		// if all of the gifts fit under the tree without worrying about overlapping, count it
		total_gifts := arrays.sum(region.qtys)!
		if total_gifts <= tree_area {
			count++
			continue
		}

		// otherwise skip it
		// don't worry about packing or rotating, it's all bullshit
		// > Nobody exists on purpose, nobody belongs anywhere, were all going to die. Come watch TV.
		// 🧌
	}

	return count, none
}

// USAGE: `nu days/12.nu --json data/12.ex | v run days/12.v`
fn main() {
	mut day := Day{}
	lines := advent.load_stdin()
	day.parse(lines)!
	part1, part2 := day.solve()!

	if part1 != none {
		println('part1: ${part1}')
	}
	if part2 != none {
		println('part2: ${part2}')
	}
}
