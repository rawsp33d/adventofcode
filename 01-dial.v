module main

import math
import os

const range = 99 + 1

fn parse(s string) (int, int) {
	rotation := s[1..].int()
	sign := if s[0..1] == 'L' { -1 } else { 1 }
	return rotation, sign
}

fn main() {
	mut dial := 50
	mut pass_1 := 0
	mut pass_2 := 0

	args := arguments()
	if args.len < 2 {
		println('Usage: v run 01-dial.v <input_file>')
		return
	}

	lines := os.read_lines(args[1]) or { panic(err) }

	for line in lines {
		if line == '' {
			continue
		}

		rotation, sign := parse(line)
		div := math.divide_euclid(rotation, range)
		offset := div.rem
		pass_2 += div.quot

		if dial != 0 {
			if (sign < 0 && offset >= dial) || (sign > 0 && offset >= (range - dial)) {
				pass_2 += 1
			}
		}

		dial = math.modulo_euclid(dial + offset * sign, range)

		if dial == 0 {
			pass_1 += 1
		}
	}

	println('dial: ${dial}')
	println('pass_1: ${pass_1}')
	println('pass_2: ${pass_2}')
}
