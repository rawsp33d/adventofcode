import os

// NOTE: I originally used `Set`s for part one.
// Switched to `Map`s for part two, using values of `1` for the part one section.

fn solve(board []string) !(int, i64) {
	mut splits := 0
	mut active := map[int]i64{}

	start := board[0].index('S') or { panic('No S found.') }
	active[start] = 1

	for row in board[1..] {
		if row.len == 0 {
			continue
		}

		mut next := map[int]i64{}

		for s, space in row {
			str := space.ascii_str()

			// no laser
			if s !in active {
				continue
			}

			count := active[s]

			// laser
			match str {
				'S', '.' {
					// relay
					next[s] = (next[s] or { 0 }) + count
				}
				'^' {
					// split
					splits++
					if s - 1 >= 0 {
						next[s - 1] = (next[s - 1] or { 0 }) + count
					}
					if s + 1 < row.len {
						next[s + 1] = (next[s + 1] or { 0 }) + count
					}
				}
				else {}
			}
		}
		active = next.clone()
	}

	// part two
	mut timelines := i64(0)
	for _, count in active {
		timelines += count
	}

	return splits, timelines
}

fn main() {
	args := arguments()
	if args.len < 2 {
		eprintln('Usage: v run ${@FILE} <file>')
		return
	}

	lines := os.read_lines(args[1]) or { panic(err) }
	part1, part2 := solve(lines) or { panic(err) }

	println(part1)
	println(part2)
}
