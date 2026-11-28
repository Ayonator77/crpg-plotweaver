package main
import "core:fmt"

MAX_ROLL :: 20 

mod_dc :: proc(dc: int, modifier: int) -> (count:int) {
    count = 0
    for roll in 1..=MAX_ROLL {
        total := roll + modifier
        if total >= dc {
            count += 1
        }
    }
    return count
}

main :: proc() {
    dc := [3]int{10, 15, 20}
    for modifier in 0..=10 {
        for d in dc {
            count := mod_dc(d, modifier)
            fmt.printf("% 3d",count)
        }
        fmt.print("\n")
    }
} 