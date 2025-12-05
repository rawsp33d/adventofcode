import os

struct Pos {
	row int
	col int
}

fn parse(lines []string) []Pos {
	mut rolls := []Pos{}
	for row, line in lines {
		for col, ch in line {
			if ch == `@` {
				rolls << Pos{row, col}
			}
		}
	}
	return rolls
}

fn count_adjacent(pos Pos, rolls []Pos) int {
	mut count := 0
	for dr in [-1, 0, 1] {
		for dc in [-1, 0, 1] {
			if dr == 0 && dc == 0 {
				continue
			}
			adjacent := Pos{pos.row + dr, pos.col + dc}
			if rolls.contains(adjacent) {
				count++
			}
		}
	}
	return count
}

fn solve(rolls []Pos) int {
	mut accessible := 0
	for roll in rolls {
		if count_adjacent(roll, rolls) < 4 {
			accessible++
		}
	}
	return accessible
}

fn solve_part2(mut rolls []Pos) int {
	mut total_removed := 0

	for {
		mut to_remove := []Pos{}
		for roll in rolls {
			if count_adjacent(roll, rolls) < 4 {
				to_remove << roll
			}
		}

		if to_remove.len == 0 {
			break
		}

		total_removed += to_remove.len

		rolls = rolls.filter(fn [to_remove] (roll Pos) bool {
			return !to_remove.contains(roll)
		})
	}

	return total_removed
}

fn main() {
	args := arguments()
	if args.len < 2 {
		eprintln('Usage: v run ${@FILE} <file>')
		return
	}

	lines := os.read_lines(args[1]) or { panic(err) }
	mut rolls := parse(lines)

	println('Part 1: ${solve(rolls)}')
	println('Part 2: ${solve_part2(mut rolls)}')
}
