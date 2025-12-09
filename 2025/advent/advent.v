module advent

import os

pub interface Day[O, T] {
mut:
	solve() (?O, ?T)
	parse([]string)
}

pub fn load() []string {
	args := os.args
	if args.len < 2 {
		eprintln('Usage: v run ${@FILE} <file>')
		exit(1)
	}

	file := args[1]
	return os.read_lines(file) or { panic(err) }
}
