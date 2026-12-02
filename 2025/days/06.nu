def main2 [
	file: string
] {
	let data = open $file | from ssv -m 1 | rotate | rename ops
	let ops = $data | get ops
	# let nums = $data | reject ops | each { values | reverse }
	let nums = $data | reject ops | each {
		values | where $it != '' | where $it !~ '^\s*$'
	}

	$nums
	| enumerate
	| each {|eqn|
		let vals = $eqn.item | where $it != '' and $it !~ '^\s*$'
		# print $"Column ($eqn.index): ($vals) op: ($ops | get $eqn.index)"
		$vals
		| into int
    | reduce {|it, acc|
      $ops | get $eqn.index | match $in {
      	"+" => { $it | $in + $acc }
      	"*" => { $it | $in * $acc }
      }
    }
	}
	| math sum
	#5561909979576
}
