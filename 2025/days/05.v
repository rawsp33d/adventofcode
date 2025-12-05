import os
import datatypes { Set }

struct State {
mut:
	db    Set[i64]
	fresh i64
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
				for i in start .. end + 1 {
					state.db.add(i)
				}
			}
			1 {
				if state.db.exists(line.i64()) {
					state.fresh += 1
				}
			}
			else {}
		}
	}
	return state
}

fn main() {
	args := arguments()
	if args.len < 2 {
		eprintln('Usage: v run ${@FILE} <file>')
		return
	}

	lines := os.read_lines(args[1]) or { panic(err) }
	result := parse(lines)

	print(result.fresh)
}
