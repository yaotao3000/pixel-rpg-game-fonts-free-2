# Import the four RPG fonts

Use TTF for local installation. For Alder and Wayfarer, start at 16, 32, 48 or 64 px and use pixel-aligned positions. The PNG/FNT path gives hard-edged pixels at integer scales. Browser zoom and fractional viewport scaling can resample outlines.

## Godot 4.6

Copy a TTF into your project and use it in a Label's Theme Overrides → Fonts. In the Import dock select Antialiasing: None, Hinting: None, Subpixel Positioning: Disabled and Oversampling: 1, then reimport. For the bitmap route, keep the PNG and FNT together and use nearest texture filtering with integer viewport scaling.

## Unity / TextMesh Pro

Add a TTF to Assets. Create a TMP font asset with a character set that includes the required Latin letters and RPG symbols. Use a raster atlas and point filtering for pixel text. SDF or smooth raster modes suit mixed-size UI.

## GameMaker

Install one outline font per family, create a Font asset and include the Unicode ranges your text needs. Use an unfiltered atlas path for strict pixel art. The PNG atlas and FNT offsets can be read directly in a custom renderer.

## Web

Add a CSS `@font-face` referencing the WOFF2. The offline tester works from `file://` by embedding just the four free WOFF2 files. Keep a fallback for other languages. On a Canvas bitmap renderer, set `imageSmoothingEnabled = false` and use integer draw coordinates and scale. The FNT uses the original glyph plus x/y offsets and x advance.
