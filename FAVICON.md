# Favicon

The site's favicon is a white lowercase "jn" on a blue (`#0969da`) rounded square. The blue is the link color from `index.html`. It reads on both light and dark browser tabs, so there is no separate dark-mode version.

## Files

| File (in `public/`) | Size | Used by |
|---|---|---|
| `icon.svg` | scalable | Modern browsers. This is the source drawing. |
| `favicon.ico` | 32×32 | Older browsers and tools that request `/favicon.ico` directly, whether or not the page links to it. It has transparent rounded corners. |
| `apple-touch-icon.png` | 180×180 | iPhone and iPad home screens. It is a full square with no transparency, because iOS rounds the corners itself. |

`public/index.html` links all three:

```html
<link rel="icon" href="/favicon.ico" sizes="32x32">
<link rel="icon" href="/icon.svg" type="image/svg+xml">
<link rel="apple-touch-icon" href="/apple-touch-icon.png">
```

`sizes="32x32"` stops Chrome from choosing the ICO over the SVG.

This three-file set follows "How to Favicon in 2024: Six files that fit most needs" by Andrey Sitnik (Evil Martians blog), minus the web app manifest, which only matters for installable apps.

## The design

The letters are drawn as rounded strokes, not typed as `<text>`. Text in an SVG renders in whatever fonts the visitor has installed, so drawn strokes are the only way to make the icon look the same everywhere.

`icon.svg` uses a 32×32 grid:

- The background is a 32×32 square with a corner radius of 7.
- The letters are white strokes, 3.5 units wide, with round ends and joins.
- The "j" is a stem with a hook at the bottom, plus a separate dot.
- The "n" is a stem with an arch.

## How the PNG and ICO were made

`favicon.ico` and `apple-touch-icon.png` were rendered from `icon.svg`. Neither ImageMagick nor rsvg was installed, so these tools were used instead:

- **`qlmanage`** (macOS Quick Look) renders the SVG to a PNG. It fills transparent areas with white, so it renders a copy of the SVG with square corners (`rx="0"`).
- **Pillow** (`python3 -c "import PIL"` should succeed) resizes the PNG, cuts the rounded corners for the ICO, and writes the ICO file.

Run these from the repo root:

```shell
mkdir -p tmp-favicon && cd tmp-favicon

# 1. Render a square-cornered copy of the SVG at 1024px
sed 's/rx="7"/rx="0"/' ../public/icon.svg > square.svg
qlmanage -t -s 1024 -o . square.svg

# 2. Build apple-touch-icon.png and favicon.ico from that render
python3 - <<'EOF'
from PIL import Image, ImageDraw

src = Image.open('square.svg.png').convert('RGB')

# 180x180, square, no transparency
src.resize((180, 180), Image.LANCZOS).save('../public/apple-touch-icon.png', optimize=True)

# 32x32 with transparent rounded corners (radius 7 on the 32 grid = 224 at 1024px)
big = src.convert('RGBA')
mask = Image.new('L', big.size, 0)
ImageDraw.Draw(mask).rounded_rectangle((0, 0, 1023, 1023), radius=7 * 32, fill=255)
big.putalpha(mask)
big.resize((32, 32), Image.LANCZOS).save('../public/favicon.ico', sizes=[(32, 32)])
EOF

cd .. && rm -rf tmp-favicon
```

If you change the corner radius in `icon.svg`, change the `sed` pattern and `radius=7 * 32` to match.

## Checking the result

- Open the generated images and check that the letters are still readable when scaled down to 16×16, the size of a browser tab icon.
- Run `just preview` and confirm that `/favicon.ico`, `/icon.svg` and `/apple-touch-icon.png` all load.

An alternative to the steps above is to upload `icon.svg` to RealFaviconGenerator (realfavicongenerator.net).

## Deploying

All three files must be uploaded to the site root along with `index.html`.
