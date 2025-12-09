import advent { Day }

struct Day09 {}

fn (d Day09) parse() {
	println('parsing')
}

fn (d Day09) solve() (int, int) {
	println('Day 09')
	return 0, 0
}

fn main() {
	day := Day09{}
	d := Day(day)
	d.load()
	day.parse()
	day.solve()
}
