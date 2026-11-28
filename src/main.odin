package main

import "core:fmt"
import "pw:engine/platform"

main :: proc() {
    when ODIN_OS == .Windows {
        fmt.println("built for windows")
    }

    if ODIN_DEBUG {
        fmt.println("debug build")
    } else {
        fmt.println("release build")
    }

    if !platform.init("Plotweaver", 1920, 1080) {
        fmt.println("Failed to initialize platform")
        return
    }

    defer platform.shutdown()

    for {
        if platform.pump_events() {
            break
        }
    }
}