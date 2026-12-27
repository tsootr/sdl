# sdl

A window that shows pictures and reports keys, and sound, for programs in [Tsootr](https://github.com/tsootr/bootstrap). It calls the C library [SDL3](https://libsdl.org), version 3.2 or newer, which must be installed.

```toml
[dependencies]
"github.com/tsootr/sdl" = { path = "../sdl" }
```

```tsootr
import github.com/tsootr/sdl.{Screen, Sdl, WindowOptions};

fn main() -> () fails Error {
    using Screen = Sdl { try run(); }
}

fn run() -> () fails Error with Clock, Screen {
    mut window = try Screen.open(WindowOptions {
        title: "red", width: 160, height: 144, scale: 4,
    });
    val red = b"\xFF\x00\x00\x00".repeat(160 * 144);
    loop {
        for e in window.events() {
            if e is .Quit { return; }
        }
        try window.show(red);
        sleep(16ms);
    }
}
```

- A picture has four bytes for each point: red, green, blue, and one that isn't used. The user can change the size of the window; the points stay square.
- `Screen` is a capability. In tests, `FakeScreen` from `github.com/tsootr/sdl/testing` plays the user and keeps the pictures.
- `Speaker` is the capability for sound: `Speaker.start(48000)` gives a `Sound`, whose `play` takes samples of 16 bits for the left and the right side in turn, and whose `waiting` says how many weren't played yet. Its fake is `FakeSpeaker`.
- Open the window in `main`, before the program starts other tasks. SDL wants the thread that started the program.
- `src/c.tsr` has all the C functions. There is no C code here.

[examples/apples](examples/apples) is a small game with tests, to begin with.

`tools/test.sh` runs the tests, without a visible window and without sound.

MIT or Apache-2.0, as you like.
