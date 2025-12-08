import os

fn solve(board []string) !(int, i64) {
	return -1, -1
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
