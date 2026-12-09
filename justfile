# run a day on its input, ex: just run 01
run day ext="in" *args:
	oi run src/{{day}}.oi data/{{day}}.{{ext}} {{args}}

# build a day, for benchmarks
@build day:
	oi build -o .tmp/d{{day}} src/{{day}}.oi

# time a day's run phase, best of `runs`, without compile or process startup
time day ext="in" runs="5":
	#!/usr/bin/env nu
	1..{{runs}} | each {
		^oi run --timings src/{{day}}.oi data/{{day}}.{{ext}} | complete | get stderr
			| parse -r 'run\s+(?<took>\S+)' | get took.0
			| str replace -r '(\d)s$' '${1}sec' | into duration
	} | math min

# run a day's tests, ex: just test 01
test day:
	oi test src/{{day}}.oi

# rerun whichever day changes, ex: just watch ex
watch ext="in":
	#!/usr/bin/env nu
	for event in (watch src --glob=**/*.oi --quiet) {
		let day = $event.path | path parse | get stem
		if $day =~ '^\d+$' { try { just run $day {{ext}} } }
	}

# create the next day
next:
	#!/usr/bin/env nu
	let day = ls src/ | get name | parse -r `(\d+).oi` | get capture0 | last
		| inc | fill -w 2 -c '0' -a right
	open src/_.oi | str replace -a XX $day | save $"src/($day).oi"
