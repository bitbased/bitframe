# bitframe

3D-printable modifications and accessories for the [Framework Desktop](https://frame.work/desktop), designed in OpenSCAD.

## framebox

A snap-together storage box for Framework tiles and expansion cards. Its faces carry real Framework tile sockets, so your spare tiles clip onto the outside exactly as they do on the computer. Plates snap on without glue, any plate fits any face, and boxes stack.

![printed framebox boxes holding expansion cards](docs/photos/framebox-printed.jpg)

- Each triple box is 99 × 44 × 44 mm, so boxes sit side by side on a 100 mm grid.
- Expansion cards stand on their sides, 8 to a box.
- Stack halves join boxes into a 3 × 3, held together by 3 × 2 mm magnets.
- Print-ready STLs are attached to each [framebox release](https://github.com/bitbased/bitframe/releases).

**[framebox details →](framebox/)**

## framedisplay

A more involved build: a replacement front cover with a Waveshare 6.25" HDMI touch display built in, held on by screws through the front fan mount, plus a fan blank for inside the case. It needs the display and flat ribbon cables ([BOM](framedisplay/BOM.md)).

<img src="docs/photos/framedisplay-installed.jpg" alt="framedisplay cover on a Framework Desktop" width="360">

**[framedisplay details →](framedisplay/)**

## Layout

```
framebox/       storage box: framebox.scad, stl/, view/
framedisplay/   display cover: framedisplay.scad, stl/, view/, BOM.md
docs/images/    renders used in the READMEs
docs/photos/    photos of the printed parts
```

## License

[CC0 1.0](LICENSE): public domain. Use, change, print and sell these with no need to credit anyone.

The tile sockets and the cover's back are measured from [Framework's Framework Desktop CAD](https://github.com/FrameworkComputer/Framework-Desktop), which Framework publishes under CC BY 4.0. If you redistribute those parts of the geometry, credit Framework.

## AI disclosure

These designs were made with AI assistance. The OpenSCAD models, fit checks, renders and documentation were written with Claude Opus 5.5 (Anthropic) through Claude Code, working from my direction, measurements and test prints. The printed parts were checked by hand on real hardware.
