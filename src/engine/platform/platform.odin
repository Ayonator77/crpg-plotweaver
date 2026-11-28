package platform

import "core:fmt"
import sdl "vendor:sdl3"

window: ^sdl.Window

init :: proc(title: cstring, width, height : i32) -> bool {
    if !sdl.Init(sdl.INIT_VIDEO){
        fmt.eprintln("SDL_Init failed: ", sdl.GetError())
        return false
    }

    window = sdl.CreateWindow(title, width, height, {.RESIZABLE})
    if window == nil {
        fmt.eprintln("SDL_CreateWindow failed: ", sdl.GetError())
        return false
    }

    return true
}

shutdown :: proc() {
    sdl.DestroyWindow(window)
    window = nil
    sdl.Quit()
}

pump_events :: proc() -> (quit: bool) {
    event: sdl.Event

    for sdl.PollEvent(&event) {
        fmt.println(event.type)
        #partial switch event.type {
            case .QUIT :
                quit = true
            
        }
    }
    return quit
}
