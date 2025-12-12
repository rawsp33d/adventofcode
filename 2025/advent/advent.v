module advent

import os

pub interface Day[O, T] {
mut:
	solve() (?O, ?T)
	parse([]string)
}

// Load from file.
pub fn load() []string {
	args := os.args
	if args.len < 2 {
		eprintln('Usage: v run ${@FILE} <file>')
		exit(1)
	}

	file := args[1]
	return os.read_lines(file) or { panic(err) }
}

// Load from stdin.
pub fn load_stdin() []string {
	return os.get_lines()
}
