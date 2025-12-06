import os

struct State {
mut:
	ranges []Range
	fresh  i64
	all    i64
}

struct Range {
	start i64
	end   i64
}

fn (r Range) contains(val i64) bool {
	return val >= r.start && val <= r.end
}

fn (r Range) len() i64 {
	return 1 + r.end - r.start
}

fn parse(lines []string) State {
	mut state := State{}
	mut segment := 0
	for line in lines {
		if line == '' {
			segment += 1
			continue
		}

		match segment {
			0 {
				parts := line.split('-')
				start := parts[0].i64()
				end := parts[1].i64()
				state.ranges << Range{start, end}
			}
			1 {
				val := line.i64()
				for range in state.ranges {
					if range.contains(val) {
						state.fresh += 1
						break
					}
				}
			}
			else {}
		}
	}
	state.ranges = merge_ranges(state.ranges)
	for range in state.ranges {
		state.all += range.len()
	}
	return state
}

fn merge_ranges(ranges []Range) []Range {
	if ranges.len == 0 {
		return []
	}

	mut sorted := ranges.clone()
	sorted.sort(a.start < b.start)

	mut merged := [sorted[0]]
	for i in 1 .. sorted.len {
		mut last := merged[merged.len - 1]
		curr := sorted[i]

		if curr.start <= last.end + 1 {
			if curr.end > last.end {
				merged[merged.len - 1] = Range{last.start, curr.end}
			}
		} else {
			merged << curr
		}
	}
	return merged
}

fn main() {
	args := arguments()
	if args.len < 2 {
		eprintln('Usage: v run ${@FILE} <file>')
		return
	}

	lines := os.read_lines(args[1]) or { panic(err) }
	result := parse(lines)

	println(result.fresh)
	println(result.all)
}
