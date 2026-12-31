# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

An interactive bunch of lilies: a native desktop program written in Blood, using Blood's `ui` toolkit. Blood is not a mainstream language: read `blood guide` (syntax, laws), `blood guide std`, `blood guide ui` and `blood guide traps` rather than guessing syntax or APIs. `blood guide list` shows all topics.

## Commands

```sh
./run.sh                          # build and open on NixOS
blood check                       # typecheck and ownership (--all-errors for the full list)
blood lint                        # style, soundness, dead code (--fix to apply)
blood test                        # all tests, about 30 s
blood test src/play/play_tests.blood   # one file
blood test -k 'part of the name'  # by test name; --list to only list
```

On NixOS a plain `blood run` or `blood build` succeeds in building but the program can't open a window (`built without Wayland/XCB/xkbcommon headers`, exit code 2). `ui` accepts system headers only if they really live in `/usr/include`, so `dev.nix` provides a sandbox with copies there, and `run.sh` runs `blood run --release` inside it. Elsewhere, use `blood run --release`. The picture is drawn on the CPU and stutters in a dev build.

Write comments in lowercase, and only where they say something the code can't: a reason, a unit or a trap. Put tests in a sibling `foo_tests.blood`. Look up symbols with `blood show SYM --sig` or `--callers`, and outline modules with `blood map --sig 'ui.*'`. After changing the compiler version, run `blood pkg update`: the `.Blood` dependencies lock to the matching release tag.

## Architecture

The picture began as a port of an HTML/WebGL page and has since grown its own way. All files in `src/` share the namespace `lily`:

- `scene/` grows the geometry once at startup, in `f64` and from one seeded random sequence, so the order of random draws decides the picture. There are two bouquets back to back, so it can be seen from every side. Each grain knows its flower (an index into `Cloud.flowers`, 0 for none, at most `FLOWERS`), which way its surface faces, and its `Finish`. Surfaces are covered with `even_point`, which needs far fewer grains than random points. `variety.blood` has the lily varieties: to add one, add it to `VARIETIES` and `NAMES`, and raise `MIXED` and the array lengths.
- `play/` is everything that changes over time. `garden.blood` holds it all and says what clicks and keys do; `camera`, `breeze`, `pollen` and `spring` are its parts, and `hand.blood` tells clicks from drags. `Garden.view()` sums it up in a `View`.
- `render/` draws a `View`. `view.blood` is the vertex stage (eight points at a time with SIMD; folding, gusts, ripples and light happen here), `raster.blood` the pixel stage (depth test, two samples per pixel), `fireflies.blood` the drifting lights, which follow from the time alone, and `renderer.blood` spreads the work over all cores in bands of rows. A petal grain's `ink` isn't a color but its place on the petal; `paint.blood` has a table with every variety's color for each place, inside and outside.
- `main.blood` is the window: a state/message loop on `ui.app.Runner` under `provide { ui.WindowHost, .. }`. The loop must return when the window is missing, or it spins forever if it can't open.

It renders on the CPU because `v.canvas` stops at 256 strokes and `Window.upload_external` does nothing on Linux. Each frame goes to the window through `Window.replace_image`. A frame has a budget of about 16 ms at 1200x900, so anything added per grain (there are some 475,000) must stay cheap, and should cost nothing while at rest.

`editors/zed/` is Blood's upstream Zed extension plus a small Rust shim that starts `blood lsp`; the program doesn't use it. The built copy lives in `~/.local/share/zed/extensions/installed/blood`, and editing the source here does not update it.
