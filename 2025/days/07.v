import os
import datatypes { Set }

fn solve(board []string) !int {
	mut result := 0
	mut active := Set[int]{}

	start := board[0].index('S') or { panic('No S found.') }
	active.add(start)

	for row in board[1..] {
		mut next := Set[int]{}

		for s, space in row {
			str := space.ascii_str()

			// no laser
			if !active.exists(s) {
				continue
			}

			// laser
			match str {
				'S', '.' {
					// relay
					next.add(s)
				}
				'^' {
					// split
					result++
					next.add(s - 1)
					next.add(s + 1)
				}
				else {}
			}
		}
		active = next
	}

	return result
}

fn main() {
	args := arguments()
	if args.len < 2 {
		eprintln('Usage: v run ${@FILE} <file>')
		return
	}

	lines := os.read_lines(args[1]) or { panic(err) }
	result := solve(lines) or { panic(err) }

	println(result)
}
