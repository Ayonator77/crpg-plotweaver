package main

import "core:fmt"

count_successes :: proc(modifier:int, dc:int) -> int {
    count := 0
    for roll in 1..=20 {
        if roll + modifier >= dc {
            count += 1
        }
    }
    return count
}

main :: proc() {
    easy := count_successes(4, 10)
    hard := count_successes(4, 20)
    fmt.println("easy:", easy, "hard:", hard)
}