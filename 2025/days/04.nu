def main [
	file
] {
	open $file
	| lines
	| split chars
	| enumerate
	| each {|line|
		get item
		| enumerate
		| each {|cell|
			mut near = (get-near )
		}
	}
}

def get-near [
] {
}
