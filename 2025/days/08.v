import datatypes { Set }
import os

struct Vector3 {
	x i64
	y i64
	z i64
}

struct Edge {
	a    int
	b    int
	dist i64
}

// Squared distance between two points.
fn distance_sq(a Vector3, b Vector3) i64 {
	dx := a.x - b.x
	dy := a.y - b.y
	dz := a.z - b.z
	return dx * dx + dy * dy + dz * dz
}

// Create from CSV.
fn Vector3.from_str(s string) Vector3 {
	parts := s.split(',')
	if parts.len != 3 {
		println(s)
		panic('Invalid Vector3 format.')
	}
	return Vector3{parts[0].int(), parts[1].int(), parts[2].int()}
}

fn parse_points(lines []string) []Vector3 {
	mut pts := []Vector3{}
	for line in lines {
		if line.trim_space().len == 0 {
			continue
		}
		pts << Vector3.from_str(line)
	}
	return pts
}

// Finds which circuit contains point.
// Returns index.
fn find_circuit(circuits []Set[int], idx int) int {
	for i, s in circuits {
		if s.exists(idx) {
			return i
		}
	}
	panic('point not found in any circuit')
}

fn solve(points []Vector3, runs int) !(int, i64) {
	n := points.len
	mut edges := []Edge{}

	edges_cap := (n * (n - 1)) / 2
	edges = []Edge{cap: edges_cap}

	for i in 0 .. n {
		for j in i + 1 .. n {
			edges << Edge{
				a:    i
				b:    j
				dist: distance_sq(points[i], points[j])
			}
		}
	}

	// sort by distance, ascending
	edges.sort_with_compare(fn (a &Edge, b &Edge) int {
		if a.dist < b.dist {
			return -1
		}
		if a.dist > b.dist {
			return 1
		}
		return 0
	})

	mut circuits := []Set[int]{cap: n}
	for i in 0 .. n {
		mut s := Set[int]{}
		s.add(i)
		circuits << s
	}

	for k in 0 .. runs {
		e := edges[k]

		ia := find_circuit(circuits, e.a)
		ib := find_circuit(circuits, e.b)

		if ia == ib {
			continue
		}

		new_set := circuits[ia].union(circuits[ib])

		if ia > ib {
			circuits.delete(ia)
			circuits.delete(ib)
		} else {
			circuits.delete(ib)
			circuits.delete(ia)
		}

		circuits << new_set
	}

	mut sizes := []int{}
	for s in circuits {
		sizes << s.size()
	}

	sizes.sort_with_compare(fn (a &int, b &int) int {
		if *a > *b { return -1 }
		if *a < *b { return 1 }
		return 0
	})

	println('circuits: ${sizes.len}')

	mut product := 1
	limit := if sizes.len < 3 { sizes.len } else { 3 }
	for i in 0 .. limit {
		product *= sizes[i]
	}

	// part two: keep going until one circuit
	mut final_product := i64(-1)

	for k in runs .. edges.len {
		e := edges[k]

		ia := find_circuit(circuits, e.a)
		ib := find_circuit(circuits, e.b)

		if ia == ib {
			continue
		}

		new_set := circuits[ia].union(circuits[ib])

		if ia > ib {
			circuits.delete(ia)
			circuits.delete(ib)
		} else {
			circuits.delete(ib)
			circuits.delete(ia)
		}
		circuits << new_set

		if circuits.len == 1 {
			final_product = points[e.a].x * points[e.b].x
			break
		}
	}

	return product, final_product
}

fn main() {
	args := os.args
	if args.len < 3 {
		eprintln('Usage: v run ${@FILE} <file> <runs>')
		return
	}

	file := args[1]
	runs := args[2].int()

	lines := os.read_lines(file) or { panic(err) }
	points := parse_points(lines)
	part1, part2 := solve(points, runs) or { panic(err) }

	println(part1)
	println(part2)
}
