def main [file, --part2] {
    open $file
    | lines
    | each {|line|
        let digits = ($line | split chars | each {|d| $d | into int})
        let target = if $part2 { 12 } else { 2 }
        let skip_count = ($digits | length) - $target
        
        mut stack = []
        mut to_skip = $skip_count
        
        for i in 0..(($digits | length) - 1) {
            let digit = ($digits | get $i)
            
            # Pop smaller digits from stack if we can still skip more
            while ($stack | length) > 0 and $to_skip > 0 and (($stack | last) < $digit) {
                $stack = ($stack | drop)
                $to_skip = $to_skip - 1
            }
            
            $stack = ($stack | append $digit)
        }
        
        # Remove any remaining from the end
        $stack = ($stack | take $target)
        
        $stack | each {|d| $d | into string} | str join '' | into int
    }
    | math sum
}
