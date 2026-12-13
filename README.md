# Four free RPG fonts for games

[Type a line in the browser](https://small-hours-assets.vercel.app/pixel-rpg-game-fonts) · [Download the MIT starter](https://github.com/yaotao3000/pixel-rpg-game-fonts-free-2/releases/tag/v2.0.0) · [Explore all 16 fonts on itch.io](https://yaotao3000.itch.io/resource-meter-icons)

![Dialogue, menu, boss title and critical hit rendered with the four included fonts](specimen.png)

| Family | First use | Try this |
| --- | --- | --- |
| [Alder Pixel](fonts/alder-pixel/) | Dialogue | Set two lines at 32 px and check line breaks. |
| [Wayfarer Bold](fonts/wayfarer-bold/) | Buttons | Check the longest menu label at 32 px. |
| [Crownfall Display](fonts/crownfall-display/) | Chapter headings | Try a short boss name at 64 px. Lowercase input uses small caps. |
| [Critstrike Numbers](fonts/critstrike-numbers/) | Damage counters | Compare 111 and 888 over a bright background with the outlined atlas. |

## Run the sample

1. Extract the ZIP. Open [tester/index.html](tester/index.html) offline or import [godot/project.godot](godot/project.godot) in Godot 4.6 and press F5.
2. Choose a family, type your own string and switch sizes. All four cover printable ASCII, × and ·. See the [manifest](fonts-manifest.json) for exact glyphs and metrics.
3. Use TTF in your engine or WOFF2 and WOFF on the web. For bitmap text, copy a matching PNG and FNT from the same 1× or 2× folder. Each family has plain and outlined variants. Use nearest sampling at integer scale for pixel text.

[Engine quickstart](QUICKSTART.txt) · [GameMaker and import notes](IMPORT.md) · [Free UI and icon starter](https://github.com/yaotao3000/game-ui-rpg-icons-free-pack)

## Version and license

The repository keeps its original URL. Version 2.0 adds two families, 16 BMFont atlas pairs and a standalone Godot FontLab. For the earlier two-family layout and its OTF files, use [v1.0.0](https://github.com/yaotao3000/pixel-rpg-game-fonts-free-2/releases/tag/v1.0.0).

Small Hours distributes these four families, their bitmap sheets, the tester and demo under the [MIT License](LICENSE). Keep the license with redistributions. The font metadata refers to the license supplied with the pack. In this repository and its v2.0.0 release that license is MIT. The separate [16-family collection](https://yaotao3000.itch.io/resource-meter-icons) has its own terms.

Small Hours generated the type from original grids and outlines. AI assisted the designs, tooling, sample code and documentation.
