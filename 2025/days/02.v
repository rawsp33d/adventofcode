import datatypes { Set }
import os

// Determine whether the id is valid.
// I'm trying to avoid double negatives here but it's awkward.
fn is_valid(value int) bool {
	str := value.str()
	if str.len % 2 != 0 {
		// throw out if odd length
		return true
	}
	midpoint := str.len / 2
	return str[..midpoint] != str[midpoint..]
}

fn parse(input string) Set[int] {
	mut results := Set[int]{}
	ranges := input.split(',')

	for range in ranges {
		bounds := range.split('-')
		start := bounds[0].int()
		end := bounds[1].int()

		// populate results set
		for i := start; i <= end; i++ {
			if !is_valid(i) {
				results.add(i)
			}
		}
	}

	return results
}

fn solve(results Set[int]) int {
	mut sum := 0
	for value in results.elements.keys() {
		sum += value
	}
	return sum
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
