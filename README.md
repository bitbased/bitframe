# bitframe

3D-printable modifications and accessories for the [Framework Desktop](https://frame.work/desktop), designed in OpenSCAD.

| | |
|---|---|
| [**framebox**](framebox/): a snap-together storage box for Framework tiles and expansion cards. Its faces carry real tile sockets, and boxes stack. | [![framebox](docs/images/framebox-stack-3x3.png)](framebox/) |
| [**framedisplay**](framedisplay/): a replacement front cover with a 6.25" HDMI touch display built in, plus a fan blank that holds it on from inside the case. | [![framedisplay](docs/images/framedisplay-cover-angle.png)](framedisplay/) |

Each folder has the OpenSCAD source, ready-to-print STLs and a README. Open a `.scad` file in [OpenSCAD](https://openscad.org/) and use Window → Customizer to change sizes and options.

## Layout

```
framebox/       storage box: framebox.scad, stl/, view/
framedisplay/   display cover: framedisplay.scad, stl/, view/, BOM.md
docs/images/    renders used in the READMEs
docs/photos/    photos of printed parts
```

## License

[CC0 1.0](LICENSE): public domain. Use, change, print and sell these with no need to credit anyone.

The tile sockets and the cover's back are measured from [Framework's Framework Desktop CAD](https://github.com/FrameworkComputer/Framework-Desktop), which Framework publishes under CC BY 4.0. If you redistribute those parts of the geometry, credit Framework.

## AI disclosure

These designs were made with AI assistance. The OpenSCAD models, fit checks, renders and documentation were written with Claude Opus 5.5 (Anthropic) through Claude Code, working from my direction, measurements and test prints. The printed parts were checked by hand on real hardware.
