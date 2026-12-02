import os
import datatypes { Queue }

fn solve(board []string) int {
	mut result := 0
	mut queue := Queue[int]{}

	start_col := board[0].index('S') or { panic('No S found') }
	queue.push(start_col)

	for r, row in board {
		for s, space in row {
			str := space.ascii_str()

			if queue.is_empty() {
				break
			}

			col := queue.pop() or { break }

			// no laser
			if s != col {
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
					result++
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
	args := os.args
	if args.len < 2 {
		eprintln('Usage: v run ${@FILE} <file>')
		return
	}

	lines := os.read_lines(args[1]) or { panic(err) }
	result := solve(lines)

	println(result)
}
