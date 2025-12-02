module main

import os
import regex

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

	lines := os.read_lines('data/01-rotations.txt') or { panic(err) }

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
