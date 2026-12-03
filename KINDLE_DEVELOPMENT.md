# Kindle reader development

This checkout follows `https://github.com/hdj35/koreader` on the
`codex/kindle-native-interaction` branch.

## Run the Paperwhite emulator

From this directory, run:

```sh
./dev-kindle.sh
```

To open the repository's sample EPUB directly:

```sh
./dev-kindle.sh test/juliet.epub
```

The launcher supplies Homebrew's build tools, enables the Kindle interaction
profile in the SDL emulator, and selects KOReader's `kindle-paperwhite` screen
preset. The first build compiles native dependencies; later launches reuse the
build output.

## Current reader controls

- Tap the left third to go back one page.
- Tap the center third to open the reader menu.
- Tap the right third to go forward one page.
- Horizontal swipes still turn pages; long-press still selects text.

The center menu occupies the middle three quarters of the screen height. The
existing top and bottom menu areas remain active. The file browser and bookshelf
are outside this interaction profile.

## Iterating on Lua code

Edit the files in `frontend/` or `plugins/`, close the running emulator, then
run `./dev-kindle.sh test/juliet.epub` again. The first run takes longer because
it builds the native libraries; subsequent runs are incremental. The launcher
prints KOReader logs in the terminal, including Lua errors and gesture events.

To keep the old reader gestures instead of the Kindle profile, set
`DKINDLE_READER_INTERACTION = false` in `defaults.lua` and restart the emulator.
