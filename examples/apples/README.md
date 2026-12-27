# Apples: a first game

Apples fall, and a basket catches them. The arrow keys move the basket. The game ends when three apples were missed.

It needs the [compiler](https://github.com/tsootr/bootstrap) and the C library [SDL3](https://libsdl.org).

```console
$ tsootr run      # plays the game
$ tsootr test     # plays it without a screen
```

## How it was made

1. `tsootr new apples` creates the package.
2. `[dependencies]` in `tsootr.toml` names the package `sdl`.
3. `src/main.tsr` has three parts:
   - `Game` holds what the game knows, and `step` says what happens until the next picture. It is plain computation.
   - `play` connects the game with a window, the keys and the time. Its signature says so: `with Clock, Screen`.
   - `main` chooses the real screen.
4. `src/main_test.tsr` tests the rules with `Game` alone, and the whole game with a fake screen and a fake clock.

## What you could add

- Apples that fall faster after each catch: a field in `Game`, and one line in `step`.
- A sound for each catch: `Speaker` from the same package. `main` then needs `Speaker = Sdl`, too.
- Two apples at once: a `List` of them.
