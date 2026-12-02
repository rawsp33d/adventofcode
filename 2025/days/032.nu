def main [file] {
    open $file
    | lines
    | each {|line|
        let digits = ($line | split chars | each {|d| $d | into int})
        
        0..(($digits | length) - 2)
        | each {|i|
            ($i + 1)..(($digits | length) - 1)
            | each {|j|
                ($digits | get $i) * 10 + ($digits | get $j)
            }
            | math max
        }
        | math max
    }
    | math sum
}
