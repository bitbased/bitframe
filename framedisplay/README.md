# framedisplay

A replacement front cover for the Framework Desktop that holds a **Waveshare 6.25" 720 × 1560 HDMI touch display**, flush and in portrait, with the ports at the top. Its back is a copy of the stock cover's, so it fits the case the same way. The display is 12 mm thick, so the cover is deeper than the stock one.

<img src="../docs/photos/framedisplay-installed.jpg" alt="the cover on a Framework Desktop" width="400">

![the cover, front](../docs/images/framedisplay-cover-angle.png)

What you need to buy is in [BOM.md](BOM.md).

## Files

- `framedisplay.scad`: the design. Open it in OpenSCAD and use Window → Customizer. It opens on the 6.25" cover (`part = "fw625_cover"`). The file also has experimental parts (other displays, tile modules, rack panels) that haven't been built.
- `stl/`: ready-to-print covers and the fan blank (below).
- `view/fan-blank.scad`: a preview of the fan blank.

| Front | Back |
|---|---|
| ![front](../docs/images/framedisplay-cover-front.png) | ![back](../docs/images/framedisplay-cover-back.png) |

## The cover

- **Display:** the glass sits flush in a pocket at the top, with the HDMI and touch USB-C ribbons leaving through the top.
- **Tiles** (`c625_tiles`): a row of three stock Framework tiles below the display.
- **Holding it on: screws.** Four posts on the cover's back line up with the four screw holes of the case's front fan mount (unused without a front fan). M3 × 8 mm screws go in from inside the case.
  - `nuts` versions (`c625_fan_nut`): each post has a snap-in slot for a captive M3 nut. This is the version that's been printed and tested.
  - `screws` versions (`c625_fan_screws` only): the screws self-tap into a 2.6 mm pilot instead.
- **Magnets (optional):** pockets for **10 × 5 × 2 mm block magnets** where the stock cover has its magnets (`c625_magnets`). Retail magnets this size are weaker than Framework's, so they help locate the cover but don't hold it on alone. Glue them flush with the back. `c625_bottom_magnets = false` leaves out the bottom pair.
- **Power button:** a boss on the back holds the power button with the screw from the stock cover. Drive it into the 1.9 mm pilot with a bit of force and it cuts its own thread (`c625_btn_screw`).
- **Flat back** (`c625_flat_back`): fills the back flat, apart from the magnet pockets, the button and the ribbon channel, for printing back-down.

### STLs

All use the 10 × 5 × 2 block magnet pockets.

| File | Tiles | Fixing | Bottom magnets |
|---|---|---|---|
| `fw625_cover-tiles-block10x5x2-nuts-nobottommag-printed` | yes | captive nuts | no |
| `fw625_cover-tiles-block10x5x2-nuts-nobottommag` | yes | captive nuts | no |
| `fw625_cover-tiles-block10x5x2-nuts-nobottommag-flatback` | yes | captive nuts, flat back | no |
| `fw625_cover-tiles-block10x5x2-nuts` | yes | captive nuts | yes |
| `fw625_cover-tiles-block10x5x2-screws` | yes | self-tap screws | yes |
| `fw625_cover-tiles-block10x5x2` | yes | magnets only | yes |
| `fw625_cover-block10x5x2-screws` | no | self-tap screws | yes |
| `fw625_cover-block10x5x2` | no | magnets only | yes |

`-printed` is the exact version that was printed and fitted. Its `.scad` is a snapshot of the design at that point, so it rebuilds the same part even as `framedisplay.scad` changes.

## Fan blank

![fan blank](../docs/images/framedisplay-fan-blank.png)

An 81 mm square plate that sits inside the case where the front fan would go. The cover's screws pass through it, so it works as one big washer, and it blocks the open fan grille. It's 0.6 mm thick in the middle (three 0.2 mm layers) with a 2 mm rim. The screw holes have Ø6.5 counterbores leaving 1 mm under the head, sized for M3 × 8 mm screws with heads up to 5.6 mm.

- `fan_blank.stl`: solid.
- `fan_blank-frame.stl`: the rim only, leaving the grille open for airflow.

## Printing

- **Cover:** face down, with tree supports. All-PETG tree supports with **no support interface** came off cleanly and left a good finish. A soluble or PLA interface wasn't needed.
- **Fan blank:** flat, as exported.
- PETG or CF-PETG both work. PETG is heat resistant enough for the front of the case.

## Credits

The cover's back, the magnet positions and the tile sockets are measured from [Framework's Framework Desktop CAD](https://github.com/FrameworkComputer/Framework-Desktop), which Framework publishes under CC BY 4.0.
