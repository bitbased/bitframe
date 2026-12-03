// framebox — a snap-together storage box for Framework Desktop tiles: a core (or two side walls) and identical
// snap-on plates. Part of bitframe. CC0 1.0 (public domain).
//
// VERSION 0.1.2 (semver). Parts with the same MINOR version fit together; a minor bump changes how they snap or
//         register, so reprint every part. A patch bump keeps them compatible.
//
// CORE    The bottom and two side walls, open at the front, top and back. Prints upright, no supports.
// SIDES   Or a 6-piece build (build = "sides"): two identical side walls + four plates (the bottom is a plate too).
//         Ribs on the plates' insides drop into grooves in the walls' edges, so loose walls can't lean out.
// PLATES  One plate design for the front, the top and the back: a row of Framework tiles flush at 28.6 mm pitch
//         (each a real tile socket, traced from Framework's front cover), or plain (plate_tiles = false). The long
//         edges are 45° miters, so the front, top and back plates (and the core's bottom) meet cleanly at the edges.
//         Box height = depth, so any plate fits any of the three faces. Plates print flat, separate from the core.
// SNAP    Each plate has four flexible tabs on its inside, two at each end. They sit in CHANNELS in the side walls,
//         flush with the walls' inner faces (the inside stays smooth), and their bumps snap into recesses below the
//         channel floor (tab 1.5 mm thick, 5 mm long, 0.25 mm interference). The channels run 3 mm past the tab tips
//         so a small tool can lever a tab off. A plate can also be glued.
// SIZE    units = how many tiles wide (1–6); core and plates always match.
//
// Units: mm. X = width (left → right), Y = depth (front face at y = 0), Z = up.

/* [Part] */
part = "demo"; // [demo:Preview (build below; top plate lifted), core:Core — bottom + side walls (print upright), side:Side wall — blank (6-piece build; outer face down), side_tile:Side wall with a Framework tile (outer face down), plate:Plate (print face down), stack:Stack half — the top of a lower box or (turned over) the bottom of an upper one; print panel down, magnet_test:Magnet press-fit test strip (print as exported), stack_demo:Preview — a 3 × 3 (three boxes, two pairs of stack halves; stack_gap explodes it)]
// core = core + 3 plates (front, top, back) · sides = 2 side walls + 4 plates (front, top, back, bottom)
build = "core"; // [core, sides]

/* [Box] */
// Tiles across (1–6); the core and the plates match
units = 3;
// Box height = depth (square cross-section, so any plate fits front, top or back)
P = 44;
// Tile sockets on the plate (false = a plain plate)
plate_tiles = true;
side_wall = 5.8;     // side walls: 2.7 tile recess + 1.5 web + 1.6 snap channel/recess (2.1 with the 1.5 tabs: cuts 0.5 into the web) (so a side can carry a tile;
                     // the same for every wall and the core, so every plate fits every wall)
end_margin = 0.8;    // plate beyond the side wall's inner face before the first tile (triple = 99.0 mm wide; the tabs sit
                     // in the wall channels and the tiles' side hook slots stay 1.3 mm clear of the wall)
// Outer edge chamfer: every outside edge of the box. Where two miterd plates meet, their halves form one chamfer.
edge_c = 2.0;    // plate beyond the side wall's inner face before the first tile (≥ 1.5: keeps the tabs clear of the hook slots)

/* [Registration] */
// A rib on each plate's inside near its ends drops into a groove in the side walls' edges: keeps loose side walls
// (and the core's) from leaning out. Broken round the snap channels.
rib = [0.8, 0.8];    // width, height
rib_x = 2.0;         // rib center, from the plate end (= the side wall's outer face)
rib_clear = 0.15;    // groove clearance per side (and below the rib)

/* [Stacking] */
// Snap (hooks on) or just rest (hooks off: the tabs only locate) — set per printed stack half
stack_snap = true;
// The stack half's panel (where two stacked boxes meet, back to back)
stack_web = 1.2;
// Alignment sockets on the joint face of each end block: a 3 × 2 round magnet (or a 3 mm pin) bridges two halves
// 3.25: a snug fit. Printed holes come out under size, so a 3 mm magnet pushes in by hand and grips; add a drop of
// superglue if one is loose. Smaller sizes press-fit harder (see magnet_test).
stack_pin_d = 3.25;
stack_pin_depth = 2.1;   // a 3 × 2 magnet sits flush (1.1 mm floor under it)
stack_pin_lead = 0.3;    // 45° chamfer at the socket mouth: clears elephant's foot and starts the magnet straight
// Sizes on the magnet_test strip (print it joint-face down, like the stack half)
magnet_test_d = [3.05, 3.1, 3.15, 3.2, 3.25, 3.3];
stack_pin_off = 8;   // from the center line, front and back
// Preview only: space between the stacked boxes (0 = assembled; their front plates touch)
stack_gap = 0;

/* [Snaps] */
snap_w = 6.0;
snap_t = 1.5;
snap_len = 5.0;
snap_tip = 1.0;      // the tab runs on this far past its bump (lead-in)
snap_i = 0.25;
tab_gap = 0.1;       // tab to the floor of its channel
pocket_d = 0.5;      // catch recess, below the channel floor
release = 3.0;       // the channel runs this far past the tab tip: room for a small tool to lever the tab off
snap_offset = 6;     // tabs at the plate's center line ± this: clear of the tiles' side hook slots at the center, and
                     // close enough in that neighbouring plates' channels don't cross at the box corners

/* [Hidden] */
$fn = 32;
PITCH = 28.6;
TILE = 28.45;
RECESS = 2.7;
WEB = 1.5;
T = RECESS + WEB;    // plate thickness 4.2 (= the bottom's)

// One tile cell traced from the stock cover: [x, -z] from the cell's top-left corner (front view).
CELL_HOLES = [
  [[15.9,-28.08],[15.9,-28.18],[12.8,-28.18],[12.8,-26.48],[12.9,-26.48],[12.9,-26.37],[15.8,-26.37],[16.0,-26.58],[16.0,-28.08]],
  [[22.4,-24.77],[22.4,-24.87],[6.3,-24.87],[3.9,-22.48],[3.9,-6.27],[6.3,-3.98],[6.3,-3.87],[22.4,-3.87],[24.8,-6.27],[24.8,-22.48]],
  [[28.1,-15.87],[28.1,-15.98],[26.5,-15.98],[26.4,-15.87],[26.4,-12.87],[26.5,-12.87],[26.5,-12.77],[28.1,-12.77],[28.2,-12.87],[28.2,-15.87]],
  [[2.2,-15.87],[2.2,-15.98],[0.6,-15.98],[0.5,-15.87],[0.5,-12.87],[0.6,-12.87],[0.6,-12.77],[2.2,-12.77],[2.3,-12.87],[2.3,-15.87]],
  [[15.8,-2.27],[15.8,-2.37],[12.9,-2.37],[12.8,-2.27],[12.8,-0.58],[12.9,-0.58],[15.9,-0.58],[16.0,-0.68],[16.0,-2.08]]
];
CELL_CHAMFER = [
  [[15.8,-28.27],[15.8,-28.37],[12.9,-28.37],[12.9,-28.27],[12.7,-28.27],[12.7,-28.08],[12.6,-28.08],[12.6,-26.58],[12.7,-26.58],[12.7,-26.37],[12.9,-26.37],[12.9,-26.27],[15.8,-26.27],[15.8,-26.37],[16.0,-26.37],[16.0,-26.58],[16.1,-26.58],[16.1,-28.08],[16.0,-28.08],[16.0,-28.27]],
  [[23.1,-24.77],[23.1,-24.87],[5.6,-24.87],[3.9,-23.18],[3.9,-5.58],[5.6,-3.98],[5.6,-3.87],[23.1,-3.87],[24.8,-5.58],[24.8,-23.18]],
  [[28.1,-15.98],[28.1,-16.08],[26.4,-16.08],[26.4,-15.87],[26.3,-15.87],[26.3,-12.87],[26.4,-12.87],[26.4,-12.68],[28.1,-12.68],[28.1,-12.77],[28.3,-12.77],[28.3,-15.98]],
  [[2.3,-15.98],[2.3,-16.08],[0.5,-16.08],[0.5,-15.87],[0.4,-15.87],[0.4,-12.87],[0.5,-12.77],[0.5,-12.68],[2.2,-12.68],[2.4,-12.87],[2.4,-15.87]],
  [[15.8,-2.37],[15.8,-2.48],[12.9,-2.48],[12.9,-2.37],[12.7,-2.37],[12.7,-2.18],[12.6,-2.18],[12.6,-0.68],[12.7,-0.68],[12.7,-0.48],[12.9,-0.48],[12.9,-0.37],[15.8,-0.37],[15.8,-0.48],[16.0,-0.48],[16.0,-0.68],[16.1,-0.68],[16.1,-2.18],[16.0,-2.18],[16.0,-2.37]]
];
CELL_RELIEF = [
  [[15.9,-28.18],[15.9,-28.27],[12.8,-28.27],[12.7,-28.18],[12.7,-26.48],[12.8,-26.48],[12.8,-26.37],[15.9,-26.37],[16.0,-26.48],[16.0,-28.18]],
  [[23.8,-24.77],[23.8,-24.87],[4.9,-24.87],[4.9,-24.77],[4.4,-24.68],[4.4,-24.58],[4.1,-24.48],[4.1,-24.18],[3.9,-23.98],[3.9,-4.77],[4.0,-4.77],[4.2,-4.18],[4.9,-3.98],[4.9,-3.87],[23.8,-3.87],[23.8,-3.98],[24.3,-4.08],[24.3,-4.18],[24.6,-4.27],[24.6,-4.58],[24.8,-4.77],[24.8,-23.98],[24.7,-23.98],[24.5,-24.58]],
  [[28.0,-15.98],[28.0,-16.08],[26.6,-16.08],[26.3,-15.77],[26.3,-12.98],[26.4,-12.98],[26.4,-12.77],[26.6,-12.77],[26.6,-12.68],[28.0,-12.68],[28.3,-12.98],[28.3,-15.77],[28.2,-15.77],[28.2,-15.98]],
  [[2.1,-15.98],[2.1,-16.08],[0.7,-16.08],[0.4,-15.77],[0.4,-12.98],[0.5,-12.98],[0.5,-12.77],[0.7,-12.77],[0.7,-12.68],[2.1,-12.68],[2.4,-12.98],[2.4,-15.77],[2.3,-15.77],[2.3,-15.98]],
  [[15.9,-2.27],[15.9,-2.37],[12.8,-2.37],[12.7,-2.27],[12.7,-0.58],[12.8,-0.58],[12.8,-0.48],[15.9,-0.48],[16.0,-0.58],[16.0,-2.27]]
];

// ------------------------------------------------------------------ sizes
M  = side_wall + end_margin;                 // plate end to the first tile
W  = units * PITCH + 2 * M;                  // box width (triple: 94.8)
LEDGE_Z = snap_len - 1.0 - snap_tip;         // recess catch edge, from the plate's inner face
TAB_Y = [P / 2 - snap_offset, P / 2 + snap_offset];   // tab positions across the plate

// ------------------------------------------------------------------ plate (local: x 0..W, y 0..P, z 0..T, outer face up)
// plate cross-section: outer face, then a half-chamfer, then the 45° miter (meets the neighbor's half-chamfer)
module miter_bar(len, P, t) rotate([90, 0, 90]) linear_extrude(len)
    polygon([[edge_c, t], [P - edge_c, t], [P - edge_c / 2, t - edge_c / 2], [P - t, 0], [t, 0], [edge_c / 2, t - edge_c / 2]]);
// a 45° chamfer prism along y at the left end's outer edge (z = zt), outer face up (+1) or down (−1)
module end_chamfer(zt, up, len) translate([0, -0.01, 0]) rotate([-90, 0, 0]) linear_extrude(len + 0.02)
    polygon(up > 0 ? [[-0.01, -(zt + 0.01)], [edge_c, -(zt + 0.01)], [-0.01, -(zt - edge_c)]]
                   : [[-0.01, -(zt - 0.01)], [edge_c, -(zt - 0.01)], [-0.01, -(zt + edge_c)]]);
module cell_polys(Pl, x, ytop) translate([x, ytop]) for (q = Pl) polygon(q);
module plate(tiles = plate_tiles, hooks = true) {
    ytop = (P + PITCH) / 2;                  // tile row centered across the plate
    difference() {
        miter_bar(W, P, T);
        for (s = [0, 1]) translate([s ? W : 0, 0, 0]) mirror([s, 0, 0]) end_chamfer(T, 1, P);   // ends
        if (tiles) {
            translate([M, ytop - PITCH, T - RECESS]) cube([units * PITCH, PITCH, RECESS + 1]);
            for (i = [0 : units - 1]) let(x = M + i * PITCH) {
                translate([0, 0, T - 3.0]) linear_extrude(4) cell_polys(CELL_CHAMFER, x, ytop);
                translate([0, 0, -1]) linear_extrude(T + 2) cell_polys(CELL_HOLES, x, ytop);
                translate([0, 0, -1]) linear_extrude(1 + 0.7) cell_polys(CELL_RELIEF, x, ytop);
            }
        }
    }
    // snap tabs on the inside (z < 0), at both ends; their bumps face outward (toward the side walls)
    plate_snaps(hooks);
}
// the snap tabs and registration ribs on a plate's inner face (z = 0, pointing to −z)
module plate_snaps(hooks = true) {
    for (s = [0, 1], y = TAB_Y) translate([s ? W : 0, 0, 0]) mirror([s, 0, 0]) snap_tab(y, hooks);
    for (s = [0, 1], g = RIB_SEGS) translate([s ? W : 0, 0, 0]) mirror([s, 0, 0])
        translate([rib_x - rib[0] / 2, g[0], -rib[1]]) cube([rib[0], g[1] - g[0], rib[1] + 0.01]);
}
// a tab at the left end, sitting IN a channel in the side wall: its inner face is flush with the wall's inner face,
// its bump (at the tip) snaps into the recess below the channel floor
module snap_tab(y, hooks = true) {
    x0 = side_wall - snap_t;
    translate([x0, y - snap_w / 2, -snap_len]) cube([snap_t, snap_w, snap_len + 0.01]);
    if (hooks) translate([x0 + 0.01, y - snap_w / 2, -snap_len]) rotate([90, 0, 0]) mirror([0, 0, 1]) linear_extrude(snap_w)
        polygon([[0, snap_tip], [0, snap_len - LEDGE_Z - 0.05], [-(tab_gap + snap_i), snap_len - LEDGE_Z - 0.05], [-(tab_gap + snap_i), snap_tip + 0.6]]);
}

// ------------------------------------------------------------------ the three plate positions on the box
module at_front() translate([0, T, 0]) rotate([90, 0, 0]) children();               // local z → −y, local y → z
module at_top()   translate([0, 0, P - T]) children();                               // local z → z
module at_back()  translate([W, P - T, 0]) rotate([90, 0, 180]) children();         // local z → +y
module at_bottom() translate([0, P, T]) rotate([180, 0, 0]) children();             // local z → −z (outer face down)

// ------------------------------------------------------------------ core: bottom + side walls, snap recesses inside
// channel + catch recess in the left wall's inner face (x = side_wall), in plate-local coords. The channel holds the
// tab flush with the wall; the recess below its floor has its upper edge (z = −LEDGE_Z) as the catch. Both run
// `release` past the tab tip.
module recess(y) {
    cf = side_wall - snap_t - tab_gap;                  // channel floor
    cw = snap_w + 0.6;                                  // channel width
    // a slot along −z (away from the plate) with a rounded far end, x from x0 to x1, from z = z0 down to z1
    // a rectangle along −z with slightly rounded far corners (r 1); the near edge (z0) stays straight — for the
    // recess that edge is the catch
    module slot(x0, x1, z0, z1, rr = 1.0) hull() {
        translate([x0, y - cw / 2, z1 + rr]) cube([x1 - x0, cw, z0 - z1 - rr]);
        for (sy = [-1, 1]) translate([x0, y + sy * (cw / 2 - rr), z1 + rr]) rotate([0, 90, 0]) cylinder(r = rr, h = x1 - x0, $fn = 24);
    }
    slot(cf, side_wall + 0.01, 0.01, -(snap_len + release));                      // the channel the tab sits in
    slot(cf - pocket_d, cf + 0.01, -LEDGE_Z, -(snap_len + release));               // the catch recess below its floor
}
module recesses_local() for (s = [0, 1], y = TAB_Y) translate([s ? W : 0, 0, 0]) mirror([s, 0, 0]) recess(y);
// rib segments along a plate's width: over the side wall's edge, broken round the snap channels
RIB_SEGS = let(a = T + 1.8, b = P - T - 1.8, z = snap_w / 2 + 0.3 + 1.0)
    [[a, TAB_Y[0] - z], [TAB_Y[0] + z, TAB_Y[1] - z], [TAB_Y[1] + z, b]];
// the matching grooves in the side walls' edges (plate-local: the edge face is the plate's inner face, z = 0)
module grooves_local() for (s = [0, 1], g = RIB_SEGS) translate([s ? W : 0, 0, 0]) mirror([s, 0, 0])
    translate([rib_x - rib[0] / 2 - rib_clear, g[0] - rib_clear, -(rib[1] + rib_clear)]) cube([rib[0] + 2 * rib_clear, g[1] - g[0] + 2 * rib_clear, rib[1] + rib_clear + 0.01]);
module core() {
    difference() {
        union() {
            // bottom: miterd like a plate (front and back edges meet the front and back plates' miters)
            miter_floor();
            // side walls inside the plates' miters: y T..P−T, z 0..P−T
            for (x = [0, W - side_wall]) translate([x, T, 0]) cube([side_wall, P - 2 * T, P - T]);
        }
        // the bottom's side edges
        for (s = [0, 1]) translate([s ? W : 0, 0, 0]) mirror([s, 0, 0]) end_chamfer(0, -1, P);
        // recesses for the front, top and back plates' snaps (the walls' inner faces stay flush)
        at_front() { recesses_local(); grooves_local(); }
        at_top() { recesses_local(); grooves_local(); }
        at_back() { recesses_local(); grooves_local(); }
    }
}
// side wall for the 6-piece build: a square panel inside the four plates, channels + grooves on all four edges.
// Modeled as the LEFT wall in place; the right wall is the same part turned around. tile = a Framework tile socket
// centered on its outer face (recess, window, hook slots, 1.5 mm web, and pockets behind the web for the hooks).
module into_side(x0, x1) translate([x0, 0, 0]) rotate([90, 0, 90]) linear_extrude(x1 - x0) children();   // 2D (y, z)
module side_wall(tile = false) difference() {
    translate([0, T, T]) cube([side_wall, P - 2 * T, P - 2 * T]);
    if (tile) let(y0 = (P - PITCH) / 2, ztop = (P + PITCH) / 2) {
        into_side(-1, RECESS) translate([y0, ztop - PITCH]) square(PITCH);
        into_side(-1, 3.0) translate([y0, ztop]) for (q = CELL_CHAMFER) polygon(q);
        into_side(-1, side_wall + 1) translate([y0, ztop]) for (q = CELL_HOLES) polygon(q);
        into_side(T - 0.7, side_wall + 1) translate([y0, ztop]) for (q = CELL_RELIEF) polygon(q);
        into_side(T, side_wall + 1) translate([y0, ztop]) for (q = CELL_HOLES) offset(r = 1.0) polygon(q);   // hook room
    }
    at_front() { recesses_local(); grooves_local(); }
    at_top() { recesses_local(); grooves_local(); }
    at_back() { recesses_local(); grooves_local(); }
    at_bottom() { recesses_local(); grooves_local(); }
}
module miter_floor() rotate([0, 0, 90]) rotate([90, 0, 0]) linear_extrude(W)
    polygon([[edge_c, 0], [P - edge_c, 0], [P - edge_c / 2, edge_c / 2], [P - T, T], [T, T], [edge_c / 2, edge_c / 2]]);

// rounded rectangle slab, corner at the origin
module rrect(w, h, t, r) hull() for (x = [r, w - r], y = [r, h - r]) translate([x, y, 0]) cylinder(r = r, h = t, $fn = 24);

// ------------------------------------------------------------------ stacking: two thin halves
// Stacked boxes sit 2 mm closer than their height (STACK_PITCH = P − edge_c): the tips of the two boxes' front (and
// back) plate miters meet, leaving the same small V as every other box edge. Each box gets a STACK HALF where its top
// (or bottom) plate would be, 1 mm thinner than a plate (STACK_T) and flat at the joint: a thin panel, an end block at
// each end that carries that end's snap tabs and ribs, and a miter strip along the front and back that backs the
// front/back plate's miter up to its tip. Its inner face is where a plate's is, so the snaps are unchanged.
// Modeled as the LOWER box's half (at_top() local: tabs at z = 0 pointing down, the joint at z = STACK_T); the upper
// box's is the same part turned over (rotate 180° about x), so the pins/sockets on the joint face line up.
// (built from plain extrusions, no intersection(), so OpenSCAD's F5 preview draws it cleanly next to other parts)
STACK_T = T - edge_c / 2;                     // 3.2: the plate's miter tip
STACK_PITCH = P - edge_c;                     // 42: box-to-box in a stack
STACK_PROFILE = [[edge_c / 2, STACK_T], [P - edge_c / 2, STACK_T], [P - T, 0], [T, 0]];
STACK_STRIP = [[edge_c / 2, STACK_T], [T, 0], [T, STACK_T]];     // front strip; back = mirrored
module along_x(x0, len) translate([x0, 0, 0]) rotate([90, 0, 90]) linear_extrude(len) children();
module stack_half(hooks = stack_snap) difference() {
    union() {
        for (x = [0, W - side_wall]) along_x(x, side_wall) polygon(STACK_PROFILE);          // end blocks
        translate([0, T - 0.01, STACK_T - stack_web]) cube([W, P - 2 * T + 0.02, stack_web]);   // panel
        along_x(0, W) { polygon(STACK_STRIP); translate([P, 0]) mirror([1, 0]) polygon(STACK_STRIP); }   // miter strips
        plate_snaps(hooks);
    }
    // the box's vertical corner chamfers continue across the strips (material there only above STACK_T − edge_c)
    for (s = [0, 1], f = [0, 1]) translate([s ? W : 0, f ? P : 0, 0]) mirror([s, 0, 0]) mirror([0, f, 0])
        translate([0, 0, STACK_T - edge_c]) linear_extrude(edge_c + 0.01) polygon([[-0.01, -0.01], [edge_c, -0.01], [-0.01, edge_c]]);
    // alignment sockets on the joint face (a 3 × 2 magnet or a 3 mm pin bridges the two halves)
    for (s = [0, 1], dy = [-stack_pin_off, stack_pin_off]) translate([s ? W : 0, 0, 0]) mirror([s, 0, 0])
        translate([side_wall / 2, P / 2 + dy, STACK_T]) magnet_socket(stack_pin_d);
}
// a magnet socket opening upward at z = 0 (going down stack_pin_depth), with a lead-in chamfer at the mouth.
// Circumscribed polygon, so its flats are the true diameter.
module magnet_socket(d) {
    fn = 48; k = 1 / cos(180 / fn);
    translate([0, 0, -stack_pin_depth]) cylinder(d = d * k, h = stack_pin_depth + 0.01, $fn = fn);
    translate([0, 0, -stack_pin_lead]) cylinder(d1 = d * k, d2 = (d + 2 * stack_pin_lead + 0.02) * k, h = stack_pin_lead + 0.01, $fn = fn);
}
// test strip: one socket per size in magnet_test_d, the size engraved beside it (top = the bed face when printed)
module magnet_test() {
    n = len(magnet_test_d); pitch = 8;
    difference() {
        translate([0, 0, -STACK_T]) cube([n * pitch, 14, STACK_T]);
        for (i = [0 : n - 1]) {
            translate([pitch / 2 + i * pitch, 4.5, 0]) magnet_socket(magnet_test_d[i]);
            translate([pitch / 2 + i * pitch, 10.5, -0.6]) linear_extrude(1)
                text(str(magnet_test_d[i]), size = 2.2, halign = "center", valign = "center");
        }
    }
}
// the upper box's half, placed for a box whose bottom is at z = 0 (tabs up into the box, the joint at z = edge_c / 2)
module at_bottom_half() translate([0, P, T]) rotate([180, 0, 0]) children();
// a 3 × 3: three boxes stacked (exploded by `gap`)
module stack_demo(gap = stack_gap) {
    for (k = [0 : 2]) translate([0, 0, k * (STACK_PITCH + gap)]) {
        color("#d9d9d9") { side_wall(); translate([W, 0, 0]) mirror([1, 0, 0]) side_wall(); }
        at_front() { color("#cfd8dc") plate(); tiles_on(k * 2); }
        at_back() { color("#cfd8dc") plate(); tiles_on(k * 2 + 1); }
        if (k == 0) at_bottom() color("#b0bec5") plate(false); else at_bottom_half() color("#f26b21") stack_half();
        if (k == 2) at_top() { color("#cfd8dc") plate(); tiles_on(5); } else at_top() color("#f26b21") stack_half();
    }
}

// ------------------------------------------------------------------ demo
TILE_COLS = ["#f26b21", "#4a4a4a", "#9aa0a6", "#2da44e", "#1f6feb", "#d1242f"];
module tiles_on(n0) for (i = [0 : units - 1]) color(TILE_COLS[(i + n0) % 6])
    translate([M + i * PITCH + 0.075, (P - PITCH) / 2 + 0.075, T - RECESS + 0.1]) cube([TILE, TILE, 2.6]);
module demo() {
    if (build == "sides") {
        color("#d9d9d9") { side_wall(true); translate([W, 0, 0]) mirror([1, 0, 0]) side_wall(); }
        color(TILE_COLS[5]) translate([-0.2, (P - PITCH) / 2 + 0.075, (P - PITCH) / 2 + 0.075]) cube([2.6, TILE, TILE]);
        at_bottom() color("#b0bec5") plate(false);
    } else color("#d9d9d9") core();
    at_front() { color("#cfd8dc") plate(); tiles_on(0); }
    at_back()  { color("#cfd8dc") plate(); tiles_on(3); }
    translate([0, 0, 18]) at_top() { color("#cfd8dc") plate(); tiles_on(1); }
}

FRAMEBOX_VERSION = "0.1.2";
echo(str("framebox ", FRAMEBOX_VERSION));
echo(str("SIZE ", units, "-wide: ", W, " x ", P, " x ", P, " mm; inside ", W - 2 * side_wall, " x ", P - 2 * T, " x ", P - 2 * T));
if (part == "core") core();
else if (part == "side") rotate([0, -90, 0]) translate([0, -T, -T]) side_wall();   // outer face down
else if (part == "magnet_test") rotate([180, 0, 0]) magnet_test();   // sockets open on the bed, like the stack half
else if (part == "stack") translate([0, P, STACK_T]) rotate([180, 0, 0]) stack_half();   // panel down, tabs up: no supports
else if (part == "stack_demo") stack_demo();
else if (part == "side_tile") rotate([0, -90, 0]) translate([0, -T, -T]) side_wall(true);
else if (part == "plate") translate([0, 0, T]) rotate([180, 0, 0]) translate([0, -P, 0]) plate();   // face down
else if (part != "none") demo();
