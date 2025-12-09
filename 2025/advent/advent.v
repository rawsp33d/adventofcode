module advent

import os

pub interface Day[O, T] {
	solve() (O, T)
	parse()
}

pub fn (d Day[O, T]) load() []string {
	args := os.args
	if args.len < 2 {
		eprintln('Usage: v run ${@FILE} <file>')
		return []
	}

	file := args[1]

	return os.read_lines(file) or { panic(err) }
}
