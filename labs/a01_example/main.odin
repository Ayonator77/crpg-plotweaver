package main //every file belongs to a package

import "core:fmt"

MAX_ROLL :: 20 // :: declares a constant

roll_total :: proc(roll: int, modifier: int) -> int {
    return roll + modifier
}

main :: proc() {
    dc := 14
    modifier := 4
    for roll in 1..=MAX_ROLL {
        total := roll_total(roll, modifier)
        if total >= dc {
            fmt.println("roll", roll, "total", total, "success")
        }else {
            fmt.println("roll", roll, "total", total, "fail")
        }
    }
}