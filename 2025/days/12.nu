def main [
	# file to read
	file: string
	# output as json
	--json (-j)
] {
	let input = open $file
	| split row (char nl)(char nl)

	let shapes = $input | drop
	| each { lines | skip | str join }
	| str replace --all `.` 0
	| str replace --all `#` 1

	let regions = $input | last | lines | split column `: ` dimensions qtys
	| update dimensions { split row `x` | into int }
	| update qtys { split words | into int }

	{
		"shapes": $shapes
		"regions": $regions
	}
	| if $json {
		to json --raw
	} else {}
}
