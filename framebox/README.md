# framebox

A snap-together storage box for Framework Desktop tiles and expansion cards. The faces are plates carrying rows of real Framework tile sockets, so stock tiles clip into the outside of the box exactly as they do on the computer.

![printed framebox boxes](../docs/photos/framebox-printed.jpg)

![framebox, core build](../docs/images/framebox-core.png)

Each triple box is **99 × 44 × 44 mm**, so boxes sit side by side on a 100 mm grid.

**Version 0.1.2.** framebox uses [semantic versioning](https://semver.org/):
- **Minor** (0.**2**.0): how the parts snap or register together changed. Parts from different minor versions may not fit, so reprint them all.
- **Patch** (0.1.**2**): fixes and additions that still fit parts from the same minor version.

The version is at the top of `framebox.scad` (`FRAMEBOX_VERSION`), and OpenSCAD prints it in the console.

Each version is tagged `framebox-vX.Y.Z`, and its STLs are attached to the matching [GitHub release](https://github.com/bitbased/bitframe/releases). To make one, bump the version in `framebox.scad` and here, re-export the STLs into `stl/`, commit, then:

```sh
v=0.1.2
git tag -a framebox-v$v -m "framebox $v" && git push origin framebox-v$v
mkdir -p /tmp/framebox-$v && for f in framebox/stl/*.stl; do cp "$f" /tmp/framebox-$v/$(basename "$f" .stl | sed "s/^framebox-/framebox-$v-/").stl; done
gh release create framebox-v$v --title "framebox $v" --notes "..." /tmp/framebox-$v/*.stl
```

## Files

- `framebox.scad`: the whole design. Open it in OpenSCAD and use Window → Customizer.
- `stl/`:
  - `framebox-core-triple`: the bottom and both side walls in one piece;
  - `framebox-side` and `framebox-side-tile`: loose side walls for the 6-piece build (print two per box, blank or with a tile, as you like);
  - `framebox-plate-triple-tiles` and `framebox-plate-triple-plain`: the faces;
  - `framebox-stack-half`: the top or bottom of a box in a stack;
  - `framebox-magnet-test`: a strip for trying tighter magnet sockets (optional).
- `view/`: preview scenes (open them in OpenSCAD).

## Two builds

- **Core build:** a **core** (the bottom and two side walls) plus **three identical snap-on plates** for the front, top and back.
- **6-piece build** (`build = "sides"`): **two identical side walls** plus **four plates**, with the bottom as a plate too. A side wall can carry a Framework tile of its own (`side_tile`), so all six faces can have tiles.

![framebox, 6-piece build](../docs/images/framebox-six-piece.png)

## How it fits together

- **Plates:** each one carries a row of Framework tiles flush at a 28.6 mm pitch. The tile sockets are traced from Framework's front cover. `plate_tiles = false` gives a plain plate instead.
- **Miters:** a plate's long edges are **45° miters with a 2 mm outer half-chamfer**, and so are the core bottom's front and back edges. Where two pieces meet, the halves form one soft chamfer along the box edge. Plate ends and the bottom's side edges have a plain 2 mm chamfer (`edge_c`).
- **Interchangeable:** the box's height equals its depth (`P = 44`), so any plate fits the front, the top, the back or the bottom. Tile plates and plain plates mix freely.
- **Snaps:** each plate has four flexible tabs on its inside, two at each end. The tabs sit in channels in the side walls, flush with the walls' inner faces, so the inside stays smooth. Their bumps snap into recesses below the channel floor. Each tab is 1.5 mm thick and 5 mm long, runs 1 mm past its bump as a lead-in, and has 0.25 mm of interference. The channels run 3 mm past the tab tips, so a small tool can lever a tab off. Any plate can be glued instead.
- **Registration:** a rib on each plate's inside near its ends (centered 2 mm in from the outer face) drops into a groove in the walls' edges with 0.15 mm clearance, so loose walls can't lean out.
- **Side walls:** 5.8 mm thick, the same on the core and on loose walls, so every plate fits every wall.
- **Sizes:** `units = 1–6` tiles wide; the walls and plates always match. The triple's inside is 87.4 × 35.6 × 35.6 mm. Spare tiles lie flat 3 across. Framework expansion cards stand on their sides, 8 to a box.

![expansion cards in a box](../docs/images/framebox-expansion-cards.png)

## Stacking

Boxes stack into a **3 × 3** (three boxes, a 9-tile front) with **stack halves**. Each joint takes two identical halves, one snapped into each box where its top or bottom plate would be. The boxes sit at a 42 mm pitch, so the tips of the front and back plates' miters meet. Three boxes stacked measure **128 mm** tall, on a 99 × 44 mm footprint.

![a 3 × 3 stack](../docs/images/framebox-stack-3x3.png)
![one stack join, pulled apart](../docs/images/framebox-stack-join.png)

- **Shape:** 3.2 mm thick (a plate minus 1 mm) and flat at the joint. A 1.2 mm panel (`stack_web`) spans the box. A 5.8 mm block at each end carries that end's snap tabs and ribs. A strip along the front and back backs the plates' miters up to their tips.
- **Magnets:** four Ø3.25 × 2.1 mm sockets on each half's joint face take **3 × 2 mm round magnets**, pushed in flush. When one half is turned over to meet another, the sockets line up and the magnets meet face to face. Set every magnet with the same pole facing out, and the turned-over half will meet opposite poles. Push them in with your thumb or a flat block; they chip if hammered.
- **Magnet fit:** printed holes come out undersize, so the Ø3.25 sockets are a snug fit: the magnets push in by hand and grip. If one is loose, add a drop of superglue. For a tighter press fit, print `framebox-magnet-test` (sockets 3.05–3.30, labeled) and set `stack_pin_d` to the size you want. Tighter sizes may need a lot of force.
- **Snap or rest:** `stack_snap = false` drops the hooks, so the tabs only locate and a box lifts off freely.
- **As a face:** a stack half also works in place of any plate on a single box. It sits 1 mm back, framed by the neighbouring plates' miters, and its magnets can hold the box to steel.

![a stack half used as the front](../docs/images/framebox-half-as-face.png)
![magnet test strip](../docs/images/framebox-magnet-test.png)

## Printing

PETG is a good fit: it flexes enough for the snaps. Carbon-fiber PETG is stiffer and can snap the tabs, so keep it for parts without tabs, such as the core and side walls. PLA works but its tabs are more brittle.

- **Core:** upright, no supports.
- **Side walls:** outer face down. The tile version's recess is on the bed side, like the plates.
- **Plates:** face down. On tile plates the 2.7 mm tile recess is on the bed side, so the web above it prints as a bridge. If it sags, add support for the recess only.
- **Stack halves:** joint face down, tabs up, no supports.
- **Magnet test strip:** as exported, sockets on the bed, the same way as the halves.
