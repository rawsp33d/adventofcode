module main

import os

type Rotation = int

fn Rotation.from_string(s string) Rotation {
	dir := s[0..1]
	distance := s[1..].int()

	if dir == 'L' {
		return -distance
	}
	return distance
}

fn main() {
	mut dial := 50
	mut password := 0

	args := arguments()
	if args.len < 2 {
		println('Usage: v run 01-dial.v <input_file>')
		return
	}

	lines := os.read_lines(args[1]) or { panic(err) }

	for line in lines {
		// parse
		if line == '' {
			continue
		}
		rotation := Rotation.from_string(line)
		println('rotation: ${rotation}')

		// apply
		dial += rotation

		// check
		if dial == 0 {
			password += 1
		}
	}

	println('dial: ${dial}')
	println('pass: ${password}')
}
