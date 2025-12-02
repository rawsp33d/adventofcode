import datatypes { Set }
import os

fn is_valid(value int) bool {
	str := value.str()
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
			// throw out if odd length
			if i.str().len % 2 != 0 {
				continue
			}
			// throw out if valid
			if is_valid(i) {
				continue
			}
			results.add(i)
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

	println(results)
	println(solve(results))
}
