import datatypes { Set }
import os

// Invalid if first half == second half
fn is_valid(value i64) bool {
	str := value.str()
	if str.len % 2 != 0 {
		// throw out if odd length
		return true
	}
	midpoint := str.len / 2
	return str[..midpoint] != str[midpoint..]
}

// Invalid if it's a repeating pattern (at least once)
fn is_more_valid(value i64) bool {
	str := value.str()

	// try all applicable pattern lengths
	for pattern_len in 1 .. str.len {
		if str.len % pattern_len != 0 {
			continue
		}

		// check if the string is this pattern repeated
		pattern := str[..pattern_len]
		mut is_repeating := true

		for i := pattern_len; i < str.len; i += pattern_len {
			if str[i..i + pattern_len] != pattern {
				is_repeating = false
				break
			}
		}

		if is_repeating {
			return false
		}
	}

	return true
}

// Parse input ranges into usable data.
fn parse(input string) Set[i64] {
	mut results := Set[i64]{}
	ranges := input.split(',')

	for range in ranges {
		bounds := range.split('-')
		start := bounds[0].i64()
		end := bounds[1].i64()

		// populate results set with all numbers that could be invalid
		for i := start; i <= end; i++ {
			if !is_more_valid(i) {
				results.add(i)
			}
		}
	}

	return results
}

// Solve the puzzle.
// I'm trying to avoid double negatives but it's awkward either way.
fn solve(results Set[i64]) (i64, i64) {
	mut sum_original := i64(0)
	mut sum_repeating := i64(0)

	for value in results.elements.keys() {
		if !is_valid(value) {
			sum_original += value
		}
		if !is_more_valid(value) {
			sum_repeating += value
		}
	}

	return sum_original, sum_repeating
}

fn main() {
	args := arguments()
	if args.len < 2 {
		eprintln('Usage: v run ${@FILE_LINE.before(':')} <file>')
		return
	}

	lines := os.read_lines(args[1]) or { panic(err) }
	results := parse(lines[0])

	println(solve(results))
}
