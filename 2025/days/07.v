import os
import datatypes { Queue }

fn solve(board []string) int {
	mut result := 0
	mut queue := Queue[int]{}

	for r, row in board {
		for s, space in row {
			str := space.ascii_str()

			// no laser
			if s != queue.peek() {
				continue
			}

		  // laser
			match str {
				'S' {
					queue.push(s)
				}
				'.' {
					queue.push(s)
				}
				'^' {
					queue.push(s - 1)
					queue.push(s + 1)
				}
				else {}
			}
		}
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
	result := solve(lines)

	println(result)
}
