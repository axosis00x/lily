# lily 🌸

a bouquet that actually lets you touch grass (well, petals). hundreds of thousands of tiny points, all vibing together in one native desktop app, written in [Blood](https://github.com/anomalyco/blood). dewdrops on the petals, fireflies drifting around, the whole moonlit garden fantasy. no browser, no gpu shaders, just your cpu putting in the work 💅

![A bouquet of purple and blue lilies](images/lily.jpg)

## run it

you need Blood 0.0.25, that part is non-negotiable.

### the normal way

```sh
blood run --release
```

don't skip `--release`. without it the animation lags and it's not a vibe.

to open a window, Blood's `ui` package needs:

| system | needs |
|---|---|
| Linux | Clang 19 or newer, a Vulkan driver, `wgpu-native` v29, and the development packages for Wayland, XCB, xkbcommon, FreeType, HarfBuzz and Fontconfig |
| macOS | Xcode Command Line Tools 16.3 or newer |

heads up: only tested on NixOS so far, so if you run it somewhere else you're the main character.

### on NixOS (btw)

```sh
./run.sh
```

grabs everything except Blood itself. plain `blood run` builds fine here but can't open a window, kinda sus but that's NixOS for you.

## controls

| do this | what happens |
|---|---|
| move over the petals | they sway in the breeze, very demure |
| click a lily | it folds shut, or pops off with pollen |
| right-click a lily | new fit for that one lily |
| drag | spins the bouquet, the back slaps too |
| scroll | moves down the stems |
| `1`–`8` | picks a variety |
| `9` | mixed bouquet, aka all the drip at once |
| `C` | next variety |
| `T` | spins by itself, hands-free |
| `F` | folds or opens every lily |
| `R` | opens every lily and faces the front again |
| `Space` | pauses the swaying |
| `H` | shows or hides the help |

## varieties

pick your fighter: Moonlight (the default), Stargazer, Casa Blanca, Tiger, Gold Band, Coral Sunset, Night Rider and Violet Dusk.

![The eight varieties](images/varieties.jpg)

## hacking on it

```sh
blood check
blood test
```

if both are green, we're so back.
