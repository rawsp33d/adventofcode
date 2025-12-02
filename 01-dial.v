module main

import os

type Rotation = int

const range = 99 + 1

fn Rotation.from_string(s string) Rotation {
	dir := s[0..1]
	distance := s[1..].int()

	return match dir {
		'L' { -distance }
		else { distance }
	}
}

fn (r Rotation) adjust(distance Rotation) Rotation {
	mut value := (r + distance) % range
	if value < 0 {
		value += range
	}
	return value
}

fn main() {
	mut dial := Rotation(50)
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

		// apply
		dial = dial.adjust(rotation)

		// check
		if dial == 0 {
			password += 1
		}
		println('rotation: ${rotation}, dial: ${dial}')
	}

	println('dial: ${dial}')
	println('pass: ${password}')
}
