def main [file] {
	open $file
	| lines
	| split chars
	# | select 3
	| each {|item|
		into int
		| enumerate
		| reduce -f [] {|it, acc|
			mut acc = $acc
			if ($acc | length) == 0 {
				$acc.0 = $it
				return $acc
			}
			if ($acc | length) == 1 {
				$acc.1 = $it
				return $acc
			}
			if $it.item > $acc.0.item and $it.index < ($item | length) - 1 {
				$acc.0 = $it
			} else if $it.item > $acc.1.item and $it.index > $acc.0.index or $acc.1.index < $acc.0.index {
				$acc.1 = $it
			}
			return $acc
		}
		| $"($in.item.0)($in.item.1)"
		| into int
	}
	| math sum 
}
