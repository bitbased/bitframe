// framedisplay — custom front panels and display covers for the Framework Desktop. Part of bitframe.
// CC0 1.0 (public domain). Opens in desktop OpenSCAD (Window → Customizer).
//
// Geometry of the stock cover/tiles is measured from Framework's CC BY 4.0 CAD
// (github.com/FrameworkComputer/Framework-Desktop, Tiles/). Values marked "VERIFY" are measured
// from a 0.5 mm raster or guessed; confirm on the real machine / a test print.
//
// Units: mm. Front face of the panel is +Z, origin = cover's top-left corner
// seen from the front, X right, Y DOWN the cover is mapped to -Y in model space.

/* [Part] */
part = "fw625_cover"; // [fan_blank:Fan blanking panel — inside the case, where the front fan would sit (washer + air block), fw625_cover:Waveshare 6.25in printed cover — exact stock back (print), rack_panel:10in rack panel — one piece (print), rack_wood:10in rack panel — wood center (Z1), rack_ear:10in rack panel — ear plate (print L; mirror for R), rack_carrier:10in rack — snap build: bolted carrier, rack_face:10in rack — snap build: magnetic face, cover:Full-face cover — one piece (print), cover_face:Full-face cover — wood/veneer FACE (Z1), cover_back:Full-face cover — printed BACKER (clips/magnets/chin), module:Tile module — one piece, module_face:Tile module — wood/veneer FACE, module_back:Tile module — printed BACKER with hooks, tile_test:Single test tile (fit check), cover_test:Cover corner test (magnets + window)]

/* [Display] */
display = "ws55amoled"; // [ws55amoled:Waveshare 5.5in AMOLED HDMI 1080x1920, ws625:Waveshare 6.25in 720x1560 bonded HDMI, bar686:6.86in 480x1280 bar (HDMI driver on FPC), ws79:Waveshare 7.9in 400x1280 HDMI (hits power button!), ws7c:Waveshare 7in 1024x600 HDMI touch (rack), ws5h:5in 800x480 HDMI touch (rack), amoled55bare:Bare 5.5in AMOLED + HDMI-MIPI board, epd426:Waveshare 4.26in e-paper 800x480, epd579:Waveshare 5.79in e-paper 792x272, m5papers3:M5Stack PaperS3 4.7in e-paper (ESP32), epd42:Waveshare 4.2in e-paper 400x300, epd29:Waveshare 2.9in e-paper 296x128, epd29t:Good Display 2.9in touch e-paper GDEY029T94-T01, epd213:Waveshare 2.13in e-paper 250x122, lcd19:Waveshare 1.9in LCD 170x320, bar225:2.25in 76x284 bar LCD, turing35:Turing 3.5in USB screen, ws35hdmi:Waveshare 3.5in HDMI 480x320 resistive touch, ws4hdmi:Waveshare 4in HDMI 480x800 resistive touch, custom:Custom (use fields below)]
// Rotate the display 90° (landscape in a wide module)
display_rotate = false;
// Custom display: outline width (glass/module, mm)
custom_w = 70;
// Custom display: outline height
custom_h = 140;
// Custom display: thickness incl. anything bonded to the back that must sit in the pocket
custom_t = 5;
// Custom display: active (visible) width
custom_aw = 64;
// Custom display: active height
custom_ah = 120;
// Custom display: active-area center offset from outline center, +down (FPC end usually has the wider border)
custom_ay = -3;
// Clearance around the display outline in its pocket
fit_clear = 0.25;

/* [Face / frame] */
// Glass face position relative to the panel front: 0 = flush, + = glass sits below face
glass_recess = 0.0;
// Bezel lip THICKNESS. 0 = frameless (glass drops in from the front, edge visible).
// > 0 = an integrated lip, part of the same body, covers the glass border. Only the
// aperture (active area + 2 × aperture_margin) shows, and the glass loads from the back.
bezel_lip = 0.0;
// Aperture margin beyond the active area (with a lip)
aperture_margin = 0.6;
// Foam/adhesive gap behind a back-loaded display (with a lip, the chassis plate retains it)
back_foam = 0.3;
// Front-edge size (chamfer leg or fillet radius) on the outline and the aperture
front_chamfer = 0.8;

/* [Finish] */
// Front edge profile on frames and apertures
edge_style = "chamfer"; // [chamfer, round]
// Outline corner radius for modules and rack panels (the cover uses corner_r)
frame_corner_r = 0.8;
// Aperture / display-pocket corner radius
aperture_r = 0.3;
// Minimum material behind the display pocket
back_skin = 1.2;
// Display vertical position: offset of display center from the center of its region, +down
display_y = 0;
// Standard Framework tile rows kept on a full-face cover (stock 2.7 mm recess + clip windows)
tile_rows_top = 0;
tile_rows_bottom = 0;

/* [Two-material build: wood/veneer face + printed backer] */
// Face layer thickness: wood ≈ 2–4 mm, veneer ≈ 0.6 mm. The face is the top face_t of the same body.
face_t = 3.0;
// Wood region on the cover, measured from the top edge. The Z1's 3-axis envelope is 200 × 200 mm and the
// profile toolpath adds the cutter diameter, so keep (wood_y1 − wood_y0) ≤ ~196. The rest of the cover is printed backer.
wood_y0 = 0;
wood_y1 = 195;
// Alignment pins between face and backer (print pins or use Ø2 dowel/filament)
pins = true;
pin_d = 2.0;
pin_depth = 1.5;

/* [Cover] */
cover_w = 96.8;
cover_h = 218.25;
// Stock cover is 6.0. The cover grows if the display stack needs more.
cover_t_min = 6.0;
corner_r = 3.0;
// Magnet pocket. Stock magnets are 8.5 × 5.0 × 1.1, but that size isn't sold retail. Common N52 blocks:
// 8 × 4 × 1 (JC Magnetics) → magnet = [4, 8, 1.0], or 10 × 5 × 1 → [5, 10, 1.0]. Match the pocket to what you buy.
magnet = [5.0, 8.5, 1.1];
magnet_clear = 0.15;
// Back cavity like the stock cover: only a perimeter rim touches the chassis; the field is recessed
// (stock: ≈1.8 mm behind the tile field, ≈4.5 mm behind the power strip). FPCs and a small driver PCB live here.
back_cavity = 1.8;
chin_cavity = 4.5;
rim_w = 2.0;
// Side vent slots beside the display (air path for front intake)
vents = true;
vent_w = 2.0;
vent_len = 18;
vent_gap = 3.0;
// Hidden cable path: under-glass slot + back-face channel to the bottom edge
cable_slot = true;
cable_slot_w = 36;
// How far up under the display the through-slot reaches (hidden by the glass)
cable_fpc_depth = 8;
// Depth of the cable channel cut into the back face
cable_channel_d = 2.5;
// Power button opening (stock button is transplanted) — VERIFY position/size
// (x is measured from the LEFT edge seen from the front: the button is bottom-RIGHT)
power_btn = [71.8, 209.0, 10.0, 5.0]; // x, y(from top), w, h

/* [6.25in printed cover — exact stock back] */
// The Waveshare 6.25in 720×1560 HDMI panel (B0CW35VK1B), portrait, ports up, as a full replacement
// for the magnetic front cover. The back (skirt, chassis channel, magnet pockets, chin, locator,
// pegs, power button) is measured from Framework's fw_desktop_front_cover.stl at 0.1 mm.
// Glass top edge, measured down from the cover's top edge
c625_glass_top = 6.0;
// Flat back: the whole back is one flat plane (z 1.15; the chassis is ≤ 1.0 behind it everywhere, incl. the edge
// channel and the chin, apart from two small bumps beside the display opening, pocketed) so the cover prints
// BACK-DOWN. Only insets: the magnet pockets and the power button (opening + a pocket for the button's body);
// plus the through-holes (display opening, tile slots, screw holes) and the top ribbon channel.
c625_flat_back = false;
// Front outer edge: round (the design) or a 45° chamfer. With round, stop the slicer adding support specks along
// the edge: "Remove small overhangs" on, or paint supports only where needed.
c625_front_edge = "round"; // [round, chamfer]
// Glass pocket clearance per side
c625_clear = 0.2;
// Glass edge thickness where it rests on the ledge. Waveshare's drawing says 3.46, but the first print
// (ledge at 3.46 + 0.15 tape) sat the glass 1.0 mm below the face, so the seat is 2.46. Tune after a test fit:
// glass sits LOW → reduce this; glass stands PROUD → increase it.
c625_glass_seat = 2.46;
// Tape under the glass border (VHB / double-sided), added to the ledge depth
c625_tape = 0.15;
// Clearance around the LCD module behind the glass (this opening is open to the back)
c625_module_clear = 0.3;
// Glass stands proud of the face by this much (0 = flush; every mm makes the cover 1 mm thinner)
c625_glass_proud = 0.0;
// Display depth: glass front to the top of the HDMI socket (Waveshare drawing: 12.00)
c625_depth = 12.0;
// Gap between the deepest component and the cover's back plane
c625_back_gap = 0.4;
// Below the display, step down to the stock 6 mm (keeps the power button reachable)
c625_step = true;
// Margin below the glass before the step starts
c625_step_margin = 4.0;
// Vent slots in the lower 6 mm zone (off when the tile row is on)
c625_vents = true;
// Power-button screw boss (stock: Ø4.6, back face z 2.0, M2 × 2.5 screw through the button's tab):
// selftap = Ø1.7 pilot for the stock M2 screw · heatset = Ø3.2 for an M2 heat-set insert · stock = Ø3.0 for Framework's insert
c625_btn_screw = "selftap"; // [selftap:Self-tap M2 (pilot c625_btn_pilot), heatset:M2 heat-set insert (Ø3.2 × 3.2), stock:Framework's Ø3.6 insert (Ø3.0 bore)]
// Self-tap pilot for the power button's M2 screw (Ø1.7 was too tight on the print; 2.0 if still tight)
c625_btn_pilot = 1.9;
// Screw the cover on from INSIDE the case through the 4 unused front-fan holes (Ø5.5 on a 71.5 mm square, behind
// the display's left/right edges): M3 × 10 + washers, self-tapping into full-width posts. Magnets/pegs still locate it.
c625_fan_screws = false;
// Pilot for the fan-hole screws: 2.6 = M3 self-tapping in PETG, 2.1 = M2.5
c625_fan_pilot = 2.6;
// Captive M3 nuts instead of self-tapping: 3.5 mm of plastic (Ø3.4 clearance) between the chassis plate and a
// side-loaded hex slot. The nut snaps past a 5.4 mm lip at the slot's entrance (on the post's inner face, loaded
// before the display goes in). M3 × 8–10 + washer from inside the case.
c625_fan_nut = false;
c625_nut_af = 5.7;      // slot width / hex across flats (M3 nut 5.5 + clearance)
c625_nut_lip = 5.4;     // entrance lip the nut snaps past
c625_nut_t = 2.6;       // slot height (M3 nut 2.4 + clearance)
c625_nut_floor = 3.5;   // plastic between the chassis-side face of the post and the nut
// How far below the glass front the screw posts stop. The display is 1.5–3 mm deep at its edges, where the posts sit
// (clear of the driver board and the HDMI/USB adapters); 5 mm also clears the display's backing behind the edge.
c625_fan_post_below_glass = 5.0;
// A row of 3 standard Framework tiles at the bottom: stock recess, clip windows, hook slots and 1.5 mm web,
// traced from the stock cover's bottom row, so stock and custom tiles clip in exactly as before
c625_tiles = false;
// Ribbon slots through the cover's top edge (0.1–0.3 mm FPC ribbons usually pass without them)
c625_ribbon_slot = false;
// Ribbon channels: [center from the cover's left edge, width]. HDMI, USB-C (port centers measured)
c625_ribbons = [[48.4, 50.2]];   // one symmetric channel (u 23.3–73.5) covering both the USB-C (41.65) and HDMI (63.45) ribbons
// Ribbon channel / slot depth, from the back plane
c625_ribbon_z = 3.5;
// Magnets: rectangular blocks (10 × 5 × 2, or the stock 8.5 × 5 × 1.2 pocket)
c625_magnets = "block10x5x2"; // [block10x5x2:Block 10 × 5 × 2 (pocket 10.6 × 5.6 × 2.25), block:Stock block 8.5 × 5 × 1.2 (exact stock pocket)]
// The bottom magnet pair (behind the tile row). The pegs locate the bottom, so it can go — that also leaves the
// tile row's clip area plain.
c625_bottom_magnets = true;
// Round magnets per stock magnet position (2 fit the boss; 3 for more hold)
c625_round_n = 2;
c625_round_d = 3.25;

/* [Tile module] */
cols = 2; // [1:3]
rows = 3; // [1:7]
// Hooks in every covered cell (true) or only along the outer ring (false)
hooks_every_cell = false;

/* [Port cutouts] */
// How the display's connectors are cabled (default: minimal HDMI via FFC/right-angle; audio never; power soldered elsewhere):
// off = no cutouts · plug = straight plugs ·
// right = right-angle plugs (short, but taller: the cable turns back) · ffc = low-profile FFC adapter + flat ribbon channel
port_mode = "ffc"; // [ffc, right, plug, off]
// Ports to leave out (by name prefix), e.g. ["audio"] when you don't use the headphone jack
ports_off = ["audio", "power"];
// FFC mode: the ribbon channel runs from each adapter to this edge of the part
ffc_exit = "B"; // [B:bottom, T:top, L:left, R:right]
ffc_w = 18;     // ribbon width (20-pin 0.5 mm FFC ≈ 17 mm)

/* [Vents] */
// Slot vents in the spare frame area above/below the display (modules and rack panels)
frame_vents = false;
vent_slot_w = 2.0;
vent_slot_pitch = 4.0;
// Vented test tile: slots through the tile (keeps front airflow with solid neighbors)
tile_vents = false;

/* [Flush] */
// Minimum part thickness: set every module (or a thick printed tile) to the same depth so the faces meet flush. 0 = auto
min_t = 0;

/* [10-inch rack panel (DeskPi RackMate etc.)] */
// Height in U (0.5 steps)
rack_u = 2;
// Panel position, U from the top of the rack. Only used to align the hole pattern for half-U starts.
rack_start = 0;
// Displays side by side: 1 or 2 (the second uses display2)
rack_count = 1; // [1, 2]
display2 = "ws35hdmi";
display2_rotate = false;
// Horizontal offset of a single display
rack_x = 0;
// Panel thickness (wood/print, min 1 mm). Rack panels have depth behind them, so the display may protrude.
rack_t = 6;
// Build: wood center + ear plates (Z1-friendly), or one-piece print (needs a ≥ 256 mm bed)
rack_build = "wood"; // [wood, print, snap]
// Ear plates screw into a rabbet on the front or the back of the wood
rack_ears = "front"; // [front, back]
// Panel width: DeskPi's own panels are 250 mm (EIA nominal 254)
rack_panel_w = 250;
// Wood center width (Z1: ≤ ~196)
rack_wood_w = 196;
rack_rab = 10;
rack_ear_t = 2.0;
// Printed front ears get an integral spacer so they bear on the rail
rack_ear_spacer = true;
// Ear plates stop at the panel edge (250) or wrap out to the rack's outer edge (DeskPi frames are 281 wide)
rack_ear_to_edge = false;
rack_outer_w = 281;
// Hidden-bolt build (rack_build = "snap"): a carrier plate bolts to the rails and holds the display;
// the decorative face snaps on with magnets (same 8.5 × 5 × 1.1 as the Framework cover) and hides the bolts.
snap_carrier_t = 2.0;
snap_gap = 0.3;
// Rail slots: "corners" = top + bottom on each side (4 total, like DeskPi's panels) or "all" EIA holes
rack_holes_mode = "corners"; // [corners, all]

/* [Tile standard — VERIFY with tile_test] */
pitch = 28.6;
tile = 28.45;
tile_face_t = 2.6;
tile_recess = 2.7;
window = 20.5;
hook_wall = 0.6;
hook_len = 1.7;     // below the face plate (4.3 total − 2.6 face)
hook_lip = 0.4;
hook_catch = 1.2;
hook_w = 3.3;
hook_inset = 0.15;  // hook outer face inside the window edge

/* [Render] */
$fn = 32;

// ------------------------------------------------------------------ data
// [outline_w, outline_h, thickness, active_w, active_h, active_y_offset]  (portrait)
// Trailing "// meta:" comments are read by configurator.html for best-fit filtering:
//   tech = lcd | oled | epd    touch = yes | no
//   if = hdmi (plug into a Pi/PC) | usb (USB display or ESP32 all-in-one, USB to host)
//        | mcu (raw SPI panel, driven by a microcontroller) | bare (raw MIPI/eDP panel, needs an HDMI or USB controller board)
// [w, h, t, aw, ah, ay,  r, gt, bw, bh, bx, by]   (portrait; mm)
//   w × h   outline that the pocket must clear (glass, or PCB incl. mounting ears where they stick out)
//   t       total depth (glass + board + components; connectors pointing sideways not included)
//   aw × ah active area, ay = its center offset from the outline center (+down; FPC/cable end is "down")
//   r       outline corner radius · gt = glass/panel thickness (first pocket step)
//   bw × bh board footprint behind the glass (second, deeper pocket step); 0 = same as the outline
//   bx, by  board center offset from the outline center (+right, +down)
// Values from vendor dimension drawings (waveshare.com product pages, 2026-11-19) unless marked VERIFY.
function disp_raw(id) =
    id == "ws55amoled"   ? [74.76, 140.40, 4.8, 68.70, 121.76, 0.0,   4.0, 1.6, 70, 134] :        // meta: tech=oled touch=yes if=hdmi   (drawing: R4, active centered; 11 mm with HDMI holder)
    id == "ws625"        ? [74.70, 159.18, 12.0, 66.60, 144.18, 0.0,  5.85, 3.46, 55.7, 50, 0.0, -7.7] :   // meta: tech=lcd touch=yes if=hdmi   (drawing: R5.85, glass 3.46, total 12.00; board 55.7 wide from the rear photo, length under the strap ≈50 VERIFY; ports end = top)
    id == "bar686"       ? [66.70, 181.00, 6.6, 60.22, 160.59, -2.0,  0.5, 6.6, 0, 0] :        // meta: tech=lcd touch=yes if=hdmi   (bare panel; t VERIFY)
    id == "ws79"         ? [69.80, 207.78, 9.8, 60.40, 191.08, 0.0,   1.0, 7.8, 67, 125, 0, -11.4] :     // meta: tech=lcd touch=yes if=hdmi   (drawing: 207.78×69.80, active 191.08×60.40 centered; 7.8 panel, 9.8 with PCB)
    id == "ws7c"         ? [124.27, 164.90, 8.0, 85.92, 154.21, 0.0,  3.0, 8.0, 0, 0] :        // meta: tech=lcd touch=yes if=hdmi   (drawing: 164.90 × 124.27 incl. mounting ears, 106.96 body)
    id == "ws5h"         ? [89.48, 121.00, 9.0, 64.80, 108.00, 0.0,   3.0, 9.0, 0, 0] :        // meta: tech=lcd touch=yes if=hdmi   (drawing: 121.00 × 89.48 incl. ears, 115 × 84 body)
    id == "amoled55bare" ? [70.80, 128.00, 1.2, 68.00, 121.00, -2.0,  1.0, 1.2, 0, 0] :        // meta: tech=oled touch=no if=bare   (active VERIFY)
    id == "epd426"       ? [62.37, 105.33, 0.93, 55.68, 92.80, -2.65, 0.5, 0.93, 0, 0] :       // meta: tech=epd touch=no if=mcu   (drawing: 105.33 × 62.37 glass; the 24 mm FPC folds behind)
    id == "epd579"       ? [58.50, 152.50, 4.0, 47.74, 139.00, -3.65, 1.0, 1.0, 0, 0] :        // meta: tech=epd touch=no if=mcu   (drawing: module PCB 152.5 × 58.5 R1; t incl. PCB + connector VERIFY)
    id == "m5papers3"    ? [67.70, 121.50, 7.7, 58.30, 103.70, 0.0,   3.0, 7.7, 0, 0] :        // meta: tech=epd touch=yes if=usb
    id == "epd42"        ? [91.00, 77.00, 1.18, 84.80, 63.60, -3.4,   0.5, 1.18, 0, 0] :       // meta: tech=epd touch=no if=mcu   (drawing: 91 × 77, active offset from the FPC edge)
    id == "epd29"        ? [36.70, 79.00, 1.05, 29.05, 66.89, -3.0,   0.5, 1.05, 0, 0] :       // meta: tech=epd touch=no if=mcu   (drawing)
    id == "epd29t"       ? [36.70, 79.00, 1.575, 29.05, 66.89, -3.0,  0.5, 1.575, 0, 0] :      // meta: tech=epd touch=yes if=mcu
    id == "epd213"       ? [29.20, 59.20, 1.05, 23.71, 48.55, -2.4,   0.5, 1.05, 0, 0] :       // meta: tech=epd touch=no if=mcu   (drawing)
    id == "lcd19"        ? [27.30, 51.20, 3.5, 22.70, 42.70, 0.0,     0.5, 3.5, 0, 0] :        // meta: tech=lcd touch=no if=mcu
    id == "bar225"       ? [17.90, 62.50, 2.3, 14.80, 55.30, -2.0,    0.5, 2.3, 0, 0] :        // meta: tech=lcd touch=no if=mcu
    id == "turing35"     ? [55.00, 85.00, 8.0, 49.00, 74.00, 0.0,     1.0, 8.0, 0, 0] :        // meta: tech=lcd touch=no if=usb
    id == "ws35hdmi"     ? [56.41, 85.01, 10.0, 48.96, 73.44, 0.0,    1.0, 10.0, 0, 0] :       // meta: tech=lcd touch=resistive if=hdmi   (drawing: 85.01 × 56.41)
    id == "ws4hdmi"      ? [76.54, 98.58, 9.0, 51.84, 86.40, 0.0,     3.0, 9.0, 0, 0] :        // meta: tech=lcd touch=resistive if=hdmi   (drawing: 98.58 × 76.54 incl. ears)
    [custom_w, custom_h, custom_t, custom_aw, custom_ah, custom_ay, 0.5, custom_t, 0, 0];

TWO_PART = part == "cover_face" || part == "cover_back" || part == "module_face" || part == "module_back";
// With a lip, a ONE-piece part must load the glass from the back (open pocket, retained by foam
// against the chassis). A two-part build sandwiches the glass: pocket closed, backer retains it.
GLASS_FROM_BACK = bezel_lip > 0 && !TWO_PART;

function dget(d, i, def) = len(d) > i ? d[i] : def;
function rot(d) = display_rotate ? [d[1], d[0], d[2], d[4], d[3], 0, d[6], d[7], d[9], d[8], dget(d, 11, 0), dget(d, 10, 0)] : d;
D = rot(disp_raw(display));
DW = D[0]; DH = D[1]; DT = D[2]; AW = D[3]; AH = D[4]; AY = D[5];
DR = D[6]; GT = min(D[7], DT);                            // outline corner radius, glass thickness
BW = D[8] > 0 ? D[8] : DW; BH = D[9] > 0 ? D[9] : DH;  // board footprint (second pocket step)
BX = dget(D, 10, 0); BY = dget(D, 11, 0);              // board offset

// Ports on the back board: [side, at, width, height, plug, name]   (portrait table coords)
//   side L|R|T|B = board edge the connector faces; at = mm from the outline's top (L/R) or left (T/B) edge
//   width along that edge, height above the board, plug = clearance needed beyond the board edge for the
//   mating plug/cable (in-plane). Read from the vendors' rear photos; positions ±2 mm (VERIFY).
function disp_ports(id) =
    id == "ws55amoled" ? [["L", 58.4, 16, 6.5, 20, "HDMI"], ["L", 81.4, 7, 5, 14, "audio"], ["L", 38.4, 8, 3, 12, "power µUSB"], ["R", 115.4, 8, 3, 12, "touch µUSB"]] :
    id == "ws79"       ? [["R", 115, 16, 6.5, 20, "HDMI"], ["R", 83, 7, 5, 14, "audio"], ["R", 140, 8, 3, 12, "power µUSB"], ["L", 63, 8, 3, 12, "touch µUSB"]] :
    id == "ws7c"       ? [["B", 34, 16, 6.5, 20, "HDMI"], ["B", 66, 8, 3, 12, "touch µUSB"]] :
    id == "ws5h"       ? [["L", 66, 16, 6.5, 20, "HDMI"], ["L", 37, 8, 3, 12, "touch µUSB"], ["L", 22, 7, 5, 14, "audio"]] :
    id == "ws35hdmi"   ? [["L", 32, 16, 6.5, 20, "HDMI"], ["L", 48, 7, 5, 14, "audio"], ["L", 62, 8, 3, 12, "power µUSB"]] :
    id == "ws4hdmi"    ? [["T", 45, 16, 6.5, 20, "HDMI"], ["T", 24, 8, 3, 12, "power µUSB"]] :
    // ws625 from the rear photo (scaled to the 159.18 × 74.70 glass): USB-C 8.8 wide centered 30.6, HDMI-A 15.6 wide
    // centered 52.4 from the glass's left edge (portrait, ports up); openings 45.1 mm below the glass top
    id == "ws625"      ? [["T", 52.4, 15.6, 6.1, 20, "HDMI"], ["T", 30.6, 8.9, 3.3, 12, "touch USB-C"]] :
    [];
// effective [plug length, height] per connector type and port_mode
function port_kind(name) = search("HDMI", name) != [] ? "hdmi" : search("audio", name) != [] ? "audio" : "usb";
function plug_dims(name, plug, h) =
    let(k = port_kind(name))
    port_mode == "right" ? (k == "hdmi" ? [11, 12] : k == "audio" ? [9, 10] : [8, 9]) :
    port_mode == "ffc"   ? (k == "hdmi" ? [13, 5] : k == "audio" ? [9, 10] : [8, 4]) :
    [plug, h];
function port_used(name) = port_mode != "off" && len([for (o = ports_off) if (len(search(o, name)) > 0 && search(o, name)[0] == 0) 1]) == 0;
function rot_side(sd) = sd == "L" ? "T" : sd == "T" ? "L" : sd == "R" ? "B" : "R";
PORTS_RAW = [for (q = disp_ports(display)) display_rotate ? [rot_side(q[0]), q[1], q[2], q[3], q[4], q[5]] : q];
// apply the port plan: drop unused ports, swap plug length/height for the chosen cabling
PORTS = [for (q = PORTS_RAW) if (port_used(q[5])) let(pd = plug_dims(q[5], q[4], q[3])) [q[0], q[1], q[2], pd[1], pd[0], q[5]]];

// region the full-face display may use (between the kept tile rows / the power strip)
function region_y0() = tile_rows_top > 0 ? FIELD_Y0 + tile_rows_top * pitch + 1 : 2;
function region_y1() = tile_rows_bottom > 0 ? FIELD_Y0 + (7 - tile_rows_bottom) * pitch - 1 : power_btn[1] - 1;
function disp_cy() = (region_y0() + region_y1()) / 2 + display_y;
// tile field (measured)
FIELD_X0 = cover_w / 2 - 1.5 * pitch;
FIELD_Y0 = 19.75 - pitch / 2;
FIELD_H  = 7 * pitch;
// magnet pocket centers (x, y-from-top), measured from the stock cover STL at 0.1 mm (2026-11-30).
// The bottom pair is NOT level: left 201.45, right 198.70.
MAGNETS = [[5.2, 9.8], [91.75, 9.8], [5.2, 62.75], [91.75, 62.75],
           [5.2, 119.95], [91.75, 119.95], [5.2, 201.45], [91.75, 198.7]];

// ------------------------------------------------------------------ helpers
module rrect(w, h, t, r) {          // rounded rectangle slab, corner at origin
    r2 = min(r, w / 2 - 0.01, h / 2 - 0.01);
    if (r2 <= 0) cube([w, h, t]);
    else hull() for (x = [r2, w - r2], y = [r2, h - r2])
        translate([x, y, 0]) cylinder(r = r2, h = t);
}

// Edge cutter along a rectangle's top edge, height c: a 45° chamfer, or a quarter-round
// fillet (edge_style = "round"; built as stacked frustums so the cutter profile is concave).
EDGE_STEPS = 6;
function edge_off(c, k) = edge_style == "round" ? c * (1 - cos(90 * k / EDGE_STEPS)) : c * k / EDGE_STEPS;
function edge_z(c, k)   = edge_style == "round" ? c * sin(90 * k / EDGE_STEPS)      : c * k / EDGE_STEPS;
module chamfer_frame(w, h, c, r) {
    if (c > 0)
        for (k = [0 : EDGE_STEPS - 1]) hull() {
            o0 = edge_off(c, k); o1 = edge_off(c, k + 1);
            translate([-o0, -o0, edge_z(c, k) - (k == 0 ? 0.01 : 0)]) rrect(w + 2 * o0, h + 2 * o0, 0.01, r + o0);
            translate([-o1, -o1, edge_z(c, k + 1) + (k == EDGE_STEPS - 1 ? 0.01 : 0)]) rrect(w + 2 * o1, h + 2 * o1, 0.01, r + o1);
        }
}
// Slab w × h × T (corner at origin) whose top outer edge is chamfered or rounded by c.
module edged_slab(w, h, T, r, c) {
    cc = min(c, T * 0.9, w / 4, h / 4);
    if (cc <= 0.01) rrect(w, h, T, r);
    else hull() {
        rrect(w, h, T - cc, r);
        for (k = [1 : EDGE_STEPS]) {
            o = edge_off(cc, k);
            translate([o, o, 0]) rrect(w - 2 * o, h - 2 * o, T - cc + edge_z(cc, k), max(0.05, r - o));
        }
    }
}

// top-left based (y down) placement -> model coords (y up)
module at(x, y, z = 0) translate([x, -y, z]) children();

// ------------------------------------------------------------------ display pocket
// Stepped pocket, all cut from ONE body (the lip is integral, never a separate ring):
//   no lip : [ back skin | glass pocket (open to the front, chamfered edge) ]
//   lip    : [ glass pocket (open to the back) | lip with aperture (chamfered) ]
// Origin: center of the display outline, z = front face of the panel.
// rounded rectangle centered on the origin, from z0 up by h
module rbox(w, h, z0, hh, r) translate([-w / 2, -h / 2, z0]) rrect(w, h, hh, max(0.05, min(r, w / 2 - 0.01, h / 2 - 0.01)));
// keep-out for each port + its plug zone, behind the glass (z_top = underside of the glass), in display-centered coords
module port_keepouts(z_top) for (q = PORTS) {
    sd = q[0]; at = q[1]; w = q[2] + 1; h = q[3] + 0.5; plug = q[4];
    // board edge on that side
    ex = sd == "L" ? BX - BW / 2 : sd == "R" ? BX + BW / 2 : 0;
    ey = sd == "T" ? BY - BH / 2 : sd == "B" ? BY + BH / 2 : 0;
    if (sd == "L" || sd == "R") {
        y = -DH / 2 + at;                       // from the outline top
        x0 = sd == "L" ? ex - plug : ex - 6;    // connector body (6 mm deep) + plug zone outward
        translate([x0, -(y + w / 2), z_top - h]) cube([plug + 6, w, h + 0.01]);
    } else {
        x = -DW / 2 + at;
        y0 = sd == "T" ? ey - plug : ey - 6;
        translate([x - w / 2, -(y0 + plug + 6), z_top - h]) cube([w, plug + 6, h + 0.01]);
    }
}
// FFC mode: the flat ribbon runs BEHIND the board, so its channel is cut into the back skin, from the back face up
// (back_skin deep), from each HDMI adapter to the exit edge (cut far beyond; the part clips it).
module ffc_channels(face_t) if (port_mode == "ffc") for (q = PORTS) if (port_kind(q[5]) == "hdmi") {
    sd = q[0]; at = q[1];
    px = sd == "L" ? BX - BW / 2 - q[4] / 2 : sd == "R" ? BX + BW / 2 + q[4] / 2 : -DW / 2 + at;
    py = (sd == "L" || sd == "R") ? -DH / 2 + at : sd == "T" ? BY - BH / 2 - q[4] / 2 : BY + BH / 2 + q[4] / 2;
    hull() {
        translate([px - ffc_w / 2, -(py + ffc_w / 2), -face_t - 0.01]) cube([ffc_w, ffc_w, back_skin + 0.02]);
        tx = ffc_exit == "L" ? -400 : ffc_exit == "R" ? 400 : px;
        ty = ffc_exit == "T" ? -400 : ffc_exit == "B" ? 400 : py;
        translate([tx - ffc_w / 2, -(ty + ffc_w / 2), -face_t - 0.01]) cube([ffc_w, ffc_w, back_skin + 0.02]);
    }
}
module display_cutters(face_t) {
    pw = DW + 2 * fit_clear;
    ph = DH + 2 * fit_clear;
    bw = BW + 2 * fit_clear; bh = BH + 2 * fit_clear;
    r = DR + fit_clear;
    if (bezel_lip > 0) {
        // glass step + board step below the lip: open to the back (one piece) or closed (two-part sandwich)
        if (GLASS_FROM_BACK)
            rbox(pw, ph, -face_t - 0.01, face_t - bezel_lip + 0.01, r);
        else {
            rbox(pw, ph, -bezel_lip - GT - 0.1, GT + 0.1 + 0.01, r);
            if (DT > GT) translate([BX, -BY, 0]) rbox(bw, bh, -bezel_lip - DT - 0.1, DT - GT + 0.01, 0.5);
            port_keepouts(-bezel_lip - GT - 0.1);
            ffc_channels(face_t);
        }
        // aperture through the lip, chamfered on the front
        aw = min(AW + 2 * aperture_margin, pw); ah = min(AH + 2 * aperture_margin, ph);
        translate([-aw / 2, -ah / 2 - AY, -bezel_lip - 0.01]) cube([aw, ah, bezel_lip + 1]);
        c = min(front_chamfer, bezel_lip * 0.6);
        translate([-aw / 2, -ah / 2 - AY, -c]) chamfer_frame(aw, ah, c, aperture_r);
    } else {
        // glass step (vendor corner radius) from the face, then the smaller board step behind it
        gd = GT + glass_recess;
        rbox(pw, ph, -gd, gd + 1, r);
        if (DT > GT) translate([BX, -BY, 0]) rbox(bw, bh, -(DT + glass_recess), DT - GT + 0.01, 0.5);
        port_keepouts(-(GT + glass_recess));
        ffc_channels(face_t);
        c = min(front_chamfer * 0.5, max(0, gd * 0.4));
        translate([-pw / 2, -ph / 2, -c]) chamfer_frame(pw, ph, c, max(aperture_r, r));
    }
}

// thickness the display stack needs
function stack_t() = bezel_lip > 0 ? bezel_lip + DT + (GLASS_FROM_BACK ? back_foam : back_skin)
                                   : DT + glass_recess + back_skin;

// ------------------------------------------------------------------ full cover
function cover_T() = max(cover_t_min, stack_t());
module cover() {
    T = cover_T();
    cy = disp_cy();                                     // display center from top
    pocket_d = DT + glass_recess;
    difference() {
        // body with chamfered front edge
        at(0, cover_h) edged_slab(cover_w, cover_h, T, corner_r, front_chamfer);
        // display
        at(cover_w / 2, cy, T) display_cutters(T);
        // kept tile rows: stock recess + clip windows; the web under the recess stays at the stock 1.5 mm
        for (r = [for (i = [0 : 6]) if (i < tile_rows_top || i >= 7 - tile_rows_bottom) i]) {
            at(FIELD_X0, FIELD_Y0 + (r + 1) * pitch, T - tile_recess) cube([3 * pitch, pitch, tile_recess + 1]);
            for (c = [0 : 2]) at(FIELD_X0 + c * pitch + (pitch - window) / 2, FIELD_Y0 + r * pitch + (pitch + window) / 2, -1) cube([window, window, T + 2]);
            web = T - tile_recess - 1.5;
            if (web > back_cavity + 0.05) at(9.5, FIELD_Y0 + (r + 1) * pitch, -0.01) cube([cover_w - 19, pitch, web + 0.01]);
        }
        // hidden cable path: a through-slot under the display's lower (FPC) end,
        // then a channel on the BACK face down into the chin, exiting the bottom edge
        // (just above the front expansion-card slots).
        // (a back-loaded one-piece lip build has an open back already; everything else needs the slot)
        if (cable_slot && !GLASS_FROM_BACK) {
            fy = cy + DH / 2 - cable_fpc_depth;                 // slot top (under glass)
            floor_z = bezel_lip > 0 ? T - bezel_lip - DT - 0.1 : T - pocket_d;   // floor of the glass pocket
            at(cover_w / 2 - cable_slot_w / 2, fy + cable_fpc_depth - 1, -1)
                cube([cable_slot_w, cable_fpc_depth - 1, floor_z + 1.01]);
            at(cover_w / 2 - cable_slot_w / 2, cover_h + 1, -0.01)
                cube([cable_slot_w, cover_h + 1 - (fy + 1), cable_channel_d]);
        }
        // back cavity (keeps bosses under the magnets), deeper chin cavity left of the power button
        if (back_cavity > 0)
            difference() {
                at(rim_w, cover_h - rim_w, -0.01) rrect(cover_w - 2 * rim_w, cover_h - 2 * rim_w, back_cavity + 0.01, max(0.5, corner_r - rim_w));
                for (m = MAGNETS) at(m[0] - 4.5, m[1] + 6, -1) cube([9, 12, back_cavity + 2]);
                // solid boss under the display pocket (its back skin bears on the chassis plate)
                at(cover_w / 2 - DW / 2 - 2, cy + DH / 2 + 2, -1) cube([DW + 4, DH + 4, back_cavity + 2]);
            }
        if (chin_cavity > 0)
            at(rim_w, cover_h - rim_w, -0.01)
                cube([power_btn[0] - 2 - rim_w, cover_h - rim_w - (FIELD_Y0 + FIELD_H + 0.5), min(chin_cavity, T - 1.2) + 0.01]);
        // magnets (back face)
        for (m = MAGNETS)
            at(m[0], m[1], -0.01)
                translate([-(magnet[0] + magnet_clear) / 2, -(magnet[1] + magnet_clear) / 2, 0])
                    cube([magnet[0] + magnet_clear, magnet[1] + magnet_clear, magnet[2] + 0.1]);
        // power button
        at(power_btn[0] - 0.3, power_btn[1] + power_btn[3] + 0.3, -1)
            rrect(power_btn[2] + 0.6, power_btn[3] + 0.6, T + 2, 1);
        // side vents beside the display (only where there is room)
        side = (cover_w - DW) / 2;
        if (vents && side > vent_w + 4) {
            n = floor((FIELD_H - 10) / (vent_len + vent_gap));
            for (sx = [side / 2, cover_w - side / 2], i = [0 : n - 1]) {
                vy0 = FIELD_Y0 + 5 + i * (vent_len + vent_gap);
                if ((!TWO_PART || vy0 + vent_len < wood_y1 - 3 || vy0 > wood_y1 + 3) && vy0 > region_y0() && vy0 + vent_len < region_y1())
                    at(sx - vent_w / 2, vy0 + vent_len, -1) rrect(vent_w, vent_len, T + 2, vent_w / 2 - 0.01);
            }
        }
        // power-strip vent row
        if (vents)
            for (i = [0 : 4])
                at(12 + i * 10, FIELD_Y0 + FIELD_H + 4.5 + 3, -1) rrect(7, 3, T + 2, 1.49);
    }
}

// ------------------------------------------------------------------ 6.25in printed cover (exact stock back)
// Seen from the front: u from the left edge, v down from the top edge, z from the back plane (z = 0 is
// the rear-most point of the stock cover) to the front. Every back feature is taken from a 0.1 mm raster
// of Framework's fw_desktop_front_cover.stl and diffed against it (no material closer to the chassis
// than the stock cover, except the round-magnet pads, which sit where the stock magnet's face is).
C625_W = 96.8; C625_H = 216.3; C625_R = 1.0;        // body (pegs hang 2 mm below C625_H)
C625_SKIRT = 1.4; C625_SKIRT_Z = 1.0;               // outer skirt: reaches back to z 1.0
C625_GROOVE = [4.05, 4.05, 4.05];                   // channel inside the skirt (chassis edge): inner edge from left, right, top
                                                    // (measured 4.05 / 3.85 / 4.0: all set to the widest so both sides mirror exactly)
C625_GROOVE_Z = 4.5;
C625_FIELD_Z = 2.8;                                 // field relief: behind every stock web/relief (webs 1.8, clip notches ≤ 2.7)
C625_DISP_Z = 2.0;                                  // deepest display part may come back to here (stock webs 1.8 + 0.2)
// magnet pockets [u0, u1, v0, v1], floor at z 2.4 (stock). The bottom pair is not level.
// Left/right are exact mirrors about the cover center (measured left 2.4–7.8, right 89.0–94.3); only v differs.
C625_POCKETS = [[2.4, 7.8, 5.25, 14.25], [89.0, 94.4, 5.25, 14.25], [2.4, 7.8, 58.35, 67.05], [89.0, 94.4, 58.35, 67.05],
                [2.4, 7.8, 115.55, 124.25], [89.0, 94.4, 115.55, 124.25], [2.4, 7.8, 194.15, 203.15], [89.0, 94.4, 194.15, 203.15]];
// (stock bottom pair: left 196.95–205.85, right 194.15–203.15; both set to the right one so the sides match —
//  the chassis is flat steel at z ≤ 1.0 behind both heights, checked on the case CAD)
C625_ROUND_U = [6.0, 90.8];                         // round-magnet column (inboard of the channel so the hole has a floor)
C625_PEGS = [5.45, 48.4, 91.35];                    // tapered tabs below the bottom edge
// Front-fan mounting holes in the chassis plate (Framework case CAD): Ø5.5 in a Ø10 dished recess, plate face z 1.0
// The fan grille is centered 0.85 mm RIGHT of the cover center in Framework's CAD (holes u 13.5 / 85.0, center 49.25),
// so the pilots follow the real holes, but both posts are the same mirrored shape: from the channel to
// C625_FAN_POST_U from each side edge (left wall 3.5 mm round the pilot, right 5.2 mm).
// Pilots are mirrored at 12.65 from each side edge: ≤ 0.85 mm from each CAD hole (13.5 / 85.0), and an M3 passes the
// Ø5.5 hole with 1.25 mm to spare, so both posts are identical.
C625_FAN = [[12.65, 25.2], [96.8 - 12.65, 25.2], [12.65, 96.7], [96.8 - 12.65, 96.7]];
C625_FAN_POST_U = 17.0;
C625_TUBE = [34.15, 210.4];                         // locator tube OD 4.4 / ID 3.4, reaches z 0
C625_BTN = [71.05, 83.25, 207.6, 214.15];            // power button opening (stock 71.3–83.0 × 207.85–213.9, +0.25 all round: the print was tight)
C625_BTN_BOSS = [55.9, 211.0];                      // power-button screw boss (insert at 55.8/211.0 in Framework's CAD)
// Waveshare 6.25in, portrait, ports up: glass w, h, corner r, glass thickness (vendor drawing)
W625 = [74.70, 159.18, 5.85, 3.46];
// LCD module inset from the glass edge: left, right, top (port end), bottom. Waveshare's rear photo gives
// 1.1 / 2.0 / 4.7 / 1.9 and the user's own photo 2.7 / 1.0 / 5.2 / 2.1 (tilted); the opening uses the
// smaller value per side, so the module always clears and the glass always seats. VERIFY with calipers.
W625_INSET = [1.0, 1.0, 4.4, 1.6];

// Bottom tile row of the stock cover (v 177.05–205.65), traced from a 0.1 mm raster of fw_desktop_front_cover.stl.
// Points are [u, -v] (model XY). HOLES go through; RECESS is cut to the stock 2.7 mm below the front;
// CHAMFER to 3.0 (window edges); RELIEF is the back relief around windows/slots (to z 2.5).
C625_TILE_HOLES = [
  [[78.6,-205.13],[78.6,-205.23],[75.5,-205.23],[75.5,-203.53],[75.6,-203.42],[78.5,-203.42],[78.6,-203.53]],
  [[50.0,-205.13],[50.0,-205.23],[46.9,-205.23],[46.9,-203.53],[47.0,-203.53],[47.0,-203.42],[49.9,-203.42],[50.1,-203.63],[50.1,-205.13]],
  [[21.4,-205.13],[21.4,-205.23],[18.3,-205.23],[18.3,-203.53],[18.4,-203.42],[21.3,-203.42],[21.4,-203.53]],
  [[85.1,-201.82],[85.1,-201.92],[69.0,-201.92],[66.6,-199.53],[66.6,-183.32],[69.0,-181.03],[69.0,-180.92],[85.1,-180.92],[87.5,-183.32],[87.5,-199.53]],
  [[56.5,-201.82],[56.5,-201.92],[40.4,-201.92],[38.0,-199.53],[38.0,-183.32],[40.4,-181.03],[40.4,-180.92],[56.5,-180.92],[58.9,-183.32],[58.9,-199.53]],
  [[27.9,-201.82],[27.9,-201.92],[11.8,-201.92],[9.4,-199.53],[9.4,-183.32],[11.8,-181.03],[11.8,-180.92],[27.9,-180.92],[30.3,-183.32],[30.3,-199.53]],
  [[90.8,-192.92],[90.8,-193.03],[89.2,-193.03],[89.1,-192.92],[89.1,-189.92],[89.2,-189.92],[89.2,-189.82],[90.8,-189.82],[90.9,-189.92],[90.9,-192.92]],
  [[64.9,-192.92],[64.9,-193.03],[63.3,-193.03],[63.2,-192.92],[63.2,-189.92],[63.3,-189.92],[63.3,-189.82],[64.9,-189.82],[65.0,-189.92],[65.0,-192.92]],
  [[62.2,-192.92],[62.2,-193.03],[60.6,-193.03],[60.5,-192.92],[60.5,-189.92],[60.6,-189.92],[60.6,-189.82],[62.2,-189.82],[62.3,-189.92],[62.3,-192.92]],
  [[36.3,-192.92],[36.3,-193.03],[34.7,-193.03],[34.6,-192.92],[34.6,-189.92],[34.7,-189.92],[34.7,-189.82],[36.3,-189.82],[36.4,-189.92],[36.4,-192.92]],
  [[33.6,-192.92],[33.6,-193.03],[32.0,-193.03],[31.9,-192.92],[31.9,-189.92],[32.0,-189.92],[32.0,-189.82],[33.6,-189.82],[33.7,-189.92],[33.7,-192.92]],
  [[7.7,-192.92],[7.7,-193.03],[6.1,-193.03],[6.0,-192.92],[6.0,-189.92],[6.1,-189.92],[6.1,-189.82],[7.7,-189.82],[7.8,-189.92],[7.8,-192.92]],
  [[78.5,-179.32],[78.5,-179.42],[75.6,-179.42],[75.5,-179.32],[75.5,-177.63],[78.6,-177.63],[78.6,-179.32]],
  [[49.9,-179.32],[49.9,-179.42],[47.0,-179.42],[46.9,-179.32],[46.9,-177.63],[47.0,-177.63],[50.0,-177.63],[50.1,-177.73],[50.1,-179.13]],
  [[21.3,-179.32],[21.3,-179.42],[18.4,-179.42],[18.3,-179.32],[18.3,-177.63],[21.4,-177.63],[21.4,-179.32]]
];
C625_TILE_RECESS = [
  [[91.3,-205.63],[91.3,-205.73],[5.6,-205.73],[5.5,-205.63],[5.5,-177.13],[91.4,-177.13],[91.4,-205.63]]
];
C625_TILE_CHAMFER = [
  [[78.5,-205.32],[78.5,-205.42],[75.6,-205.42],[75.6,-205.32],[75.4,-205.32],[75.4,-205.13],[75.3,-205.13],[75.3,-203.63],[75.4,-203.63],[75.4,-203.42],[75.6,-203.42],[75.6,-203.32],[78.5,-203.32],[78.5,-203.42],[78.7,-203.42],[78.7,-203.63],[78.8,-203.63],[78.8,-205.13],[78.7,-205.13],[78.7,-205.32]],
  [[49.9,-205.32],[49.9,-205.42],[47.0,-205.42],[47.0,-205.32],[46.8,-205.32],[46.8,-205.13],[46.7,-205.13],[46.7,-203.63],[46.8,-203.63],[46.8,-203.42],[47.0,-203.42],[47.0,-203.32],[49.9,-203.32],[49.9,-203.42],[50.1,-203.42],[50.1,-203.63],[50.2,-203.63],[50.2,-205.13],[50.1,-205.13],[50.1,-205.32]],
  [[21.3,-205.32],[21.3,-205.42],[18.4,-205.42],[18.4,-205.32],[18.2,-205.32],[18.2,-205.13],[18.1,-205.13],[18.1,-203.63],[18.2,-203.63],[18.2,-203.42],[18.4,-203.42],[18.4,-203.32],[21.3,-203.32],[21.3,-203.42],[21.5,-203.42],[21.5,-203.63],[21.6,-203.63],[21.6,-205.13],[21.5,-205.13],[21.5,-205.32]],
  [[85.8,-201.82],[85.8,-201.92],[68.3,-201.92],[66.6,-200.23],[66.6,-182.63],[68.3,-181.03],[68.3,-180.92],[85.8,-180.92],[87.5,-182.63],[87.5,-200.23]],
  [[57.2,-201.82],[57.2,-201.92],[39.7,-201.92],[38.0,-200.23],[38.0,-182.63],[39.7,-181.03],[39.7,-180.92],[57.2,-180.92],[58.9,-182.63],[58.9,-200.23]],
  [[28.6,-201.82],[28.6,-201.92],[11.1,-201.92],[9.4,-200.23],[9.4,-182.63],[11.1,-181.03],[11.1,-180.92],[28.6,-180.92],[30.3,-182.63],[30.3,-200.23]],
  [[90.8,-193.03],[90.8,-193.13],[89.2,-193.13],[89.0,-192.92],[89.0,-189.92],[89.2,-189.82],[89.2,-189.73],[90.8,-189.73],[91.0,-189.92],[91.0,-192.92]],
  [[64.9,-193.03],[64.9,-193.13],[63.3,-193.13],[63.1,-192.92],[63.1,-189.92],[63.3,-189.82],[63.3,-189.73],[64.9,-189.73],[65.1,-189.92],[65.1,-192.92]],
  [[62.2,-193.03],[62.2,-193.13],[60.5,-193.13],[60.5,-192.92],[60.4,-192.92],[60.4,-189.92],[60.5,-189.92],[60.5,-189.73],[62.2,-189.73],[62.2,-189.82],[62.4,-189.82],[62.4,-193.03]],
  [[36.4,-193.03],[36.4,-193.13],[34.6,-193.13],[34.6,-192.92],[34.5,-192.92],[34.5,-189.92],[34.6,-189.82],[34.6,-189.73],[36.3,-189.73],[36.5,-189.92],[36.5,-192.92]],
  [[33.6,-193.03],[33.6,-193.13],[32.0,-193.13],[31.8,-192.92],[31.8,-189.92],[32.0,-189.82],[32.0,-189.73],[33.6,-189.73],[33.8,-189.92],[33.8,-192.92]],
  [[7.7,-193.03],[7.7,-193.13],[6.1,-193.13],[5.9,-192.92],[5.9,-189.92],[6.1,-189.82],[6.1,-189.73],[7.7,-189.73],[7.9,-189.92],[7.9,-192.92]],
  [[78.5,-179.42],[78.5,-179.53],[75.6,-179.53],[75.6,-179.42],[75.4,-179.42],[75.4,-179.23],[75.3,-179.23],[75.3,-177.73],[75.4,-177.73],[75.4,-177.53],[75.6,-177.53],[75.6,-177.42],[78.5,-177.42],[78.5,-177.53],[78.7,-177.53],[78.7,-177.73],[78.8,-177.73],[78.8,-179.23],[78.7,-179.23],[78.7,-179.42]],
  [[49.9,-179.42],[49.9,-179.53],[47.0,-179.53],[47.0,-179.42],[46.8,-179.42],[46.8,-179.23],[46.7,-179.23],[46.7,-177.73],[46.8,-177.73],[46.8,-177.53],[47.0,-177.53],[47.0,-177.42],[49.9,-177.42],[49.9,-177.53],[50.1,-177.53],[50.1,-177.73],[50.2,-177.73],[50.2,-179.23],[50.1,-179.23],[50.1,-179.42]],
  [[21.3,-179.42],[21.3,-179.53],[18.4,-179.53],[18.4,-179.42],[18.2,-179.42],[18.2,-179.23],[18.1,-179.23],[18.1,-177.73],[18.2,-177.73],[18.2,-177.53],[18.4,-177.53],[18.4,-177.42],[21.3,-177.42],[21.3,-177.53],[21.5,-177.53],[21.5,-177.73],[21.6,-177.73],[21.6,-179.23],[21.5,-179.23],[21.5,-179.42]]
];
C625_TILE_RELIEF = [
  [[7.2,-205.32],[7.2,-205.42],[4.5,-205.42],[4.5,-197.73],[4.5,-197.63],[7.2,-197.63]],
  [[78.6,-205.23],[78.6,-205.32],[75.5,-205.32],[75.4,-205.23],[75.4,-203.53],[75.5,-203.53],[75.5,-203.42],[78.6,-203.42],[78.7,-203.53],[78.7,-205.23]],
  [[50.0,-205.23],[50.0,-205.32],[46.9,-205.32],[46.8,-205.23],[46.8,-203.53],[46.9,-203.53],[46.9,-203.42],[50.0,-203.42],[50.1,-203.53],[50.1,-205.23]],
  [[21.4,-205.23],[21.4,-205.32],[18.3,-205.32],[18.2,-205.23],[18.2,-203.53],[18.3,-203.53],[18.3,-203.42],[21.4,-203.42],[21.5,-203.53],[21.5,-205.23]],
  [[92.5,-202.63],[92.5,-202.73],[89.7,-202.73],[89.7,-195.03],[89.7,-194.92],[92.5,-194.92]],
  [[86.5,-201.82],[86.5,-201.92],[67.6,-201.92],[67.6,-201.82],[67.3,-201.82],[67.3,-201.73],[66.8,-201.53],[66.8,-201.23],[66.6,-201.03],[66.6,-181.82],[66.7,-181.82],[66.9,-181.23],[67.1,-181.23],[67.3,-181.03],[67.6,-181.03],[67.6,-180.92],[86.5,-180.92],[86.5,-181.03],[87.0,-181.13],[87.0,-181.23],[87.3,-181.32],[87.3,-181.63],[87.5,-181.82],[87.5,-201.03],[87.4,-201.03],[87.2,-201.63]],
  [[57.9,-201.82],[57.9,-201.92],[39.0,-201.92],[39.0,-201.82],[38.5,-201.73],[38.5,-201.63],[38.2,-201.53],[38.2,-201.23],[38.0,-201.03],[38.0,-181.82],[38.1,-181.82],[38.3,-181.23],[39.0,-181.03],[39.0,-180.92],[57.9,-180.92],[57.9,-181.03],[58.4,-181.13],[58.4,-181.23],[58.7,-181.32],[58.7,-181.63],[58.9,-181.82],[58.9,-201.03],[58.8,-201.03],[58.6,-201.63]],
  [[29.3,-201.82],[29.3,-201.92],[10.4,-201.92],[10.4,-201.82],[10.1,-201.82],[10.1,-201.73],[9.6,-201.53],[9.6,-201.23],[9.4,-201.03],[9.4,-181.82],[9.5,-181.82],[9.6,-181.32],[9.8,-181.13],[10.4,-181.03],[10.4,-180.92],[29.3,-180.92],[29.3,-181.03],[29.8,-181.13],[29.8,-181.23],[30.1,-181.32],[30.1,-181.63],[30.3,-181.82],[30.3,-201.03],[30.2,-201.03],[30.0,-201.63]],
  [[90.7,-193.03],[90.7,-193.13],[89.3,-193.13],[89.3,-193.03],[89.0,-192.92],[89.0,-189.92],[89.3,-189.82],[89.3,-189.73],[90.7,-189.73],[91.0,-190.03],[91.0,-192.82],[90.9,-192.82],[90.9,-193.03]],
  [[64.8,-193.03],[64.8,-193.13],[63.4,-193.13],[63.1,-192.82],[63.1,-190.03],[63.2,-190.03],[63.2,-189.82],[63.4,-189.82],[63.4,-189.73],[64.8,-189.73],[65.1,-190.03],[65.1,-192.82],[65.0,-192.82],[65.0,-193.03]],
  [[62.1,-193.03],[62.1,-193.13],[60.7,-193.13],[60.4,-192.82],[60.4,-190.03],[60.5,-190.03],[60.5,-189.82],[60.7,-189.82],[60.7,-189.73],[62.1,-189.73],[62.4,-190.03],[62.4,-192.82],[62.3,-192.82],[62.3,-193.03]],
  [[36.2,-193.03],[36.2,-193.13],[34.8,-193.13],[34.5,-192.82],[34.5,-190.03],[34.6,-190.03],[34.6,-189.82],[34.8,-189.82],[34.8,-189.73],[36.2,-189.73],[36.5,-190.03],[36.5,-192.82],[36.4,-192.82],[36.4,-193.03]],
  [[33.5,-193.03],[33.5,-193.13],[32.0,-193.13],[31.9,-192.82],[31.8,-192.82],[31.8,-190.03],[31.9,-190.03],[32.0,-189.73],[33.5,-189.73],[33.8,-190.03],[33.8,-192.82],[33.7,-192.82],[33.7,-193.03]],
  [[7.6,-193.03],[7.6,-193.13],[6.2,-193.13],[5.9,-192.82],[5.9,-189.92],[6.2,-189.82],[6.2,-189.73],[7.6,-189.73],[7.9,-190.03],[7.9,-192.82],[7.8,-192.82],[7.8,-193.03]],
  [[78.6,-179.32],[78.6,-179.42],[75.5,-179.42],[75.4,-179.32],[75.4,-177.63],[75.5,-177.63],[75.5,-177.53],[78.6,-177.53],[78.7,-177.63],[78.7,-179.32]],
  [[50.0,-179.32],[50.0,-179.42],[46.9,-179.42],[46.8,-179.32],[46.8,-177.63],[46.9,-177.63],[46.9,-177.53],[50.0,-177.53],[50.1,-177.63],[50.1,-179.32]],
  [[21.4,-179.32],[21.4,-179.42],[18.3,-179.42],[18.2,-179.32],[18.2,-177.63],[18.3,-177.63],[18.3,-177.53],[21.4,-177.53],[21.5,-177.63],[21.5,-179.32]]
];
C625_TILE_V = [177.05, 205.65];                     // the stock bottom tile row (7th row of the field)

function c625_T() = C625_DISP_Z + c625_depth + c625_back_gap - c625_glass_proud;
module span(u0, u1, v0, v1, z0, z1, r = 0) at(u0, v1, z0) rrect(u1 - u0, v1 - v0, z1 - z0, r);
// slab with its corner at the origin and a quarter-round front edge of size c
module c625_slab(w, h, T, r, c)
    hull() {
        rrect(w, h, T - c, r);
        for (k = [1 : 6]) {
            o = c625_front_edge == "round" ? c * (1 - cos(90 * k / 6)) : c * k / 6;   // chamfer: 45°, prints face-down
            z = c625_front_edge == "round" ? c * sin(90 * k / 6) : c * k / 6;          //   without support
            translate([o, o, 0]) rrect(w - 2 * o, h - 2 * o, T - c + z, max(0.05, r - o));
        }
    }
function c625_left(p) = p[0] < C625_W / 2;
function c625_pockets() = [for (p = C625_POCKETS) if (c625_bottom_magnets || p[2] < 150) p];
// solid boss beside the channel: [u0, u1, v0, v1]. Defined on the left; the right one is its exact mirror.
function c625_mir(r) = [C625_W - r[1], C625_W - r[0], r[2], r[3]];
function c625_boss(p) = c625_left(p) ? [C625_GROOVE[0], p[1] + 0.7, p[2] - 0.7, p[3] + 0.7]
                                     : c625_mir([C625_GROOVE[0], C625_W - p[0] + 0.7, p[2] - 0.7, p[3] + 0.7]);
module fw625_cover_body() {
    T = c625_T();
    gx = (C625_W - W625[0]) / 2; gy0 = c625_glass_top; gy1 = gy0 + W625[1];
    // with the tile row, the step has to reach the 6 mm level before the row starts
    ys0 = c625_tiles ? min(gy1 + c625_step_margin, C625_TILE_V[0] - 1.0 - (T - 6.0)) : gy1 + c625_step_margin;
    ys1 = ys0 + (T - 6.0);
    if (c625_tiles && ys0 < gy1 + 1.5) echo("FIT WARNING: the glass is too low for the tile row; raise c625_glass_top or use glass_proud");
    if (c625_tiles && !c625_step) echo("FIT WARNING: c625_tiles needs c625_step (tiles sit at the stock 6 mm face)");
    zl = T + c625_glass_proud - c625_glass_seat - c625_tape;      // glass ledge (seat measured on the first print)
    mu0 = gx + W625_INSET[0] - c625_module_clear; mu1 = gx + W625[0] - W625_INSET[1] + c625_module_clear;
    mv0 = gy0 + W625_INSET[2] - c625_module_clear; mv1 = gy1 - W625_INSET[3] + c625_module_clear;
    round = c625_magnets == "round3x1" || c625_magnets == "round3x2";
    // 10 × 5 × 2 blocks: centered on the stock magnet, face at its face plane (z 1.3). The stock magnet already spans
    // the chassis channel here, so nothing of the chassis is above z 1.0 under it (checked on the case CAD).
    rect10 = c625_magnets == "block10x5x2";
    function c625_r10(p, m) = let(cu = (p[0] + p[1]) / 2, cv = (p[2] + p[3]) / 2) [cu - 2.8 - m, cu + 2.8 + m, cv - 5.3 - m, cv + 5.3 + m];
    mag_h = c625_magnets == "round3x2" ? 2.25 : 1.25;
    // Under the tile row the recess floor is at z 3.3: a 2.25-deep pocket (3 × 2 magnets) opens 0.25 mm into the
    // recess, hidden by the tile. Glue those two magnets with their back flush with the pad (a steel ruler across the
    // back pulls them flush); their front is then level with the recess floor and the tile seats flat.
    function c625_mag_h(p) = mag_h;
    if (c625_tiles && round && mag_h > 2.0 - 0.01) echo("NOTE: the bottom two magnet pockets open into the tile recess; glue those magnets flush with the back pad");
    G = C625_GROOVE; S = C625_SKIRT; M = C625_W / 2;
    echo(str("FIT 6.25in cover: ", T, " mm thick (stock 6.0, so ", T - 6, " mm prouder); glass top ", gy0, ", bottom ", gy1, " from the top edge"));
    difference() {
        union() {
            difference() {
                translate([0, 0, C625_SKIRT_Z]) {
                    if (c625_step && T > 6.05) {
                        at(0, C625_H) c625_slab(C625_W, C625_H, 6.0 - C625_SKIRT_Z, C625_R, 1.5);
                        hull() {
                            at(0, ys0) c625_slab(C625_W, ys0, T - C625_SKIRT_Z, C625_R, 1.5);
                            at(0, ys1) c625_slab(C625_W, ys1, 6.0 - C625_SKIRT_Z, C625_R, 1.5);
                        }
                    } else at(0, C625_H) c625_slab(C625_W, C625_H, T - C625_SKIRT_Z, C625_R, 1.5);
                }
                // back relief inside the skirt: the field sits at FIELD_Z like the stock webs
                span(S, C625_W - S, S, C625_H - S, -1, C625_FIELD_Z, 0.5);
                // chin hollow (starts lower on the left half) and the open lip along the bottom edge
                span(S, M + 0.5, 206.6, C625_H + 1, -1, C625_GROOVE_Z);
                span(M + 0.5, C625_W - S, 206.6, C625_H + 1, -1, C625_GROOVE_Z);
                span(-1, C625_W + 1, 215.8, C625_H + 1, -1, C625_GROOVE_Z);
            }
            // magnet bosses (stock face z 1.5), bridged across the channel by three ribs at the pocket floor
            for (p = c625_pockets()) {
                b = c625_boss(p); l = c625_left(p);
                span(b[0], b[1], b[2], b[3], 1.8, C625_FIELD_Z + 0.01);
                for (v = [p[2] + 0.5, (p[2] + p[3]) / 2, p[3] - 0.5])
                    span(l ? S - 0.01 : b[1] - 0.01, l ? b[0] + 0.01 : C625_W - S + 0.01, v - 0.25, v + 0.25, 2.4, C625_GROOVE_Z + 0.01);
                // 10 × 5 × 2: a 0.9 mm wall all round, joined to the skirt, face at z 1.3
                if (rect10) let(q = c625_r10(p, 0.9)) span(max(q[0], S - 0.01), min(q[1], C625_W - S + 0.01), q[2], q[3], 1.3, C625_FIELD_Z + 0.01);
                // round magnets: a pad at the stock magnet's face plane (z 1.3), inboard of the channel
                if (round) let(r = [C625_GROOVE[0], l ? p[1] : C625_W - p[0], p[2], p[3]]) let(q = l ? r : c625_mir(r))
                    span(q[0], q[1], q[2], q[3], 1.3, 1.81);
            }
            // tile row: the web behind the recess comes back to the stock 1.8 so the tile hooks catch as on the stock cover
            if (c625_tiles) span(C625_GROOVE[0], C625_W - C625_GROOVE[1], C625_TILE_V[0], C625_TILE_V[1], 1.85, C625_FIELD_Z + 0.01);
            // chin walls and ribs (stock z 1.1–1.5 here; at 1.15 they clear the chassis frame at z 1.0; the right half of the bottom wall is at z 2.5)
            // (mirrored: the stock's left-only ribs and wall are left out — the hollow is safe — and its right-hand
            //  band behind the power button is repeated on the left)
            for (w = [[8.2, 21.5], [27.5, 69.3]]) {
                span(w[0], w[1], 206.0, 206.45, 1.15, C625_FIELD_Z + 0.01);
                span(C625_W - w[1], C625_W - w[0], 206.0, 206.45, 1.15, C625_FIELD_Z + 0.01);
            }
            span(M + 0.8, 85.8, 215.45, 216.25, 2.6, C625_GROOVE_Z + 0.01);
            span(C625_W - 85.8, M - 0.8, 215.45, 216.25, 2.6, C625_GROOVE_Z + 0.01);
            // power-button screw boss (the button's tab bears on its back face, z 2.0)
            at(C625_BTN_BOSS[0], C625_BTN_BOSS[1], 2.0) cylinder(d = 4.6, h = C625_GROOVE_Z - 2.0 + 0.01, $fn = 40);
            // locator tube
            at(C625_TUBE[0], C625_TUBE[1]) difference() {
                cylinder(d = 4.4, h = C625_GROOVE_Z + 0.01, $fn = 40);
                translate([0, 0, -1]) cylinder(d = 3.4, h = C625_GROOVE_Z + 0.99, $fn = 32);
            }
            // pegs below the bottom edge (width 4.3 → 3.2 toward the tip for lead-in). They slide under the base's lip
            // (underside z 3.2) with the inner frame (z ≤ 1.0) behind the root: 1.8 mm thick, z 1.2–3.0 (stock 1.3–2.8,
            // the first print's 0.95 mm broke).
            for (u = C625_PEGS) {
                // root: a solid block back into the (free) chin, not a 0.85 mm fin. The middle peg's is 3 mm wide behind
                // v 215.1 to clear the power button's body (u >= 50.1, v <= 215.0); the chassis there is at z <= 1.0.
                span(u - 2.15, u + 2.15, 215.1, 216.35, 1.2, C625_GROOVE_Z + 0.01);
                if (abs(u - C625_W / 2) < 1) span(u - 1.5, u + 1.5, 212.5, 215.2, 1.2, C625_GROOVE_Z + 0.01);
                else span(u - 2.15, u + 2.15, 212.5, 215.2, 1.2, C625_GROOVE_Z + 0.01);
                hull() {
                    span(u - 2.15, u + 2.15, 216.3, 216.8, 1.2, 3.0);
                    span(u - 1.6, u + 1.6, 218.15, 218.25, 1.5, 2.7);
                }
            }
        }
        // chassis channel inside the skirt (top and sides); the bosses stay solid
        difference() {
            span(S, C625_W - S, S, C625_H - S, -1, C625_GROOVE_Z, 0.5);
            span(G[0], C625_W - G[1], G[2], C625_H + 5, -2, C625_GROOVE_Z + 1, 0.5);
            for (p = c625_pockets()) let(b = c625_boss(p)) span(b[0], b[1], b[2], b[3], -2, C625_GROOVE_Z + 1);
            if (rect10) for (p = c625_pockets()) let(q = c625_r10(p, 0.9)) span(q[0], q[1], q[2], q[3], -2, C625_GROOVE_Z + 1);
        }
        // magnet pockets
        for (p = c625_pockets()) {
            if (rect10) let(q = c625_r10(p, 0)) span(q[0], q[1], q[2], q[3], -1, 1.3 + 2.25);
            else if (!round) span(p[0], p[1], p[2], p[3], -1, 2.4);
            else {
                cu = C625_ROUND_U[c625_left(p) ? 0 : 1]; cv = (p[2] + p[3]) / 2;
                n = max(1, min(3, c625_round_n)); pitch = n == 3 ? 3.0 : 4.2;
                for (i = [0 : n - 1]) at(cu, cv + (i - (n - 1) / 2) * pitch, -1)
                    cylinder(d = c625_round_d, h = 1 + 1.3 + c625_mag_h(p), $fn = 32);
            }
        }
        // power-button screw hole (never through the 6 mm face: ≥ 0.8 mm skin)
        at(C625_BTN_BOSS[0], C625_BTN_BOSS[1], -1)
            cylinder(d = c625_btn_screw == "heatset" ? 3.2 : c625_btn_screw == "stock" ? 3.0 : c625_btn_pilot, h = 1 + 5.2, $fn = 24);
        // power button, with the stock rounded relief around it on the back (to z 5.6, 0.4 mm skin)
        span(C625_BTN[0], C625_BTN[1], C625_BTN[2], C625_BTN[3], -1, T + 2, 1);
        span(C625_BTN[0] - 0.8, C625_BTN[1] + 0.8, C625_BTN[2] - 0.8, C625_BTN[3] + 0.8, -1, 5.65, 1.8);
        // display: glass pocket + module opening (open to the back)
        span(gx - c625_clear, gx + W625[0] + c625_clear, gy0 - c625_clear, gy1 + c625_clear, zl, T + 2, W625[2] + c625_clear);
        span(mu0, mu1, mv0, mv1, -1, zl + 0.01, 1.0);
        // ribbon channels from the module opening to the chassis channel (or out of the top edge)
        for (rb = c625_ribbons)
            span(rb[0] - rb[1] / 2, rb[0] + rb[1] / 2, c625_ribbon_slot ? -1 : G[2] - 0.5, mv0 + 1, -1, c625_ribbon_z, 0.5);
        // tile row (traced from the stock cover): through windows + hook slots, 2.7 mm recess, window chamfers, back relief
        if (c625_tiles) {
            for (q = C625_TILE_HOLES) translate([0, 0, -1]) linear_extrude(T + 3) polygon(q);
            for (q = C625_TILE_RECESS) translate([0, 0, 6.0 - 2.7]) linear_extrude(T) polygon(q);
            for (q = C625_TILE_CHAMFER) translate([0, 0, 6.0 - 3.0]) linear_extrude(T) polygon(q);
            difference() {                                   // (the magnet bosses keep their own pockets)
                for (q = C625_TILE_RELIEF) translate([0, 0, -1]) linear_extrude(1 + 2.5) polygon(q);
                for (p = c625_pockets()) let(b = c625_boss(p)) span(b[0] - 0.3, b[1] + 0.3, b[2] - 0.3, b[3] + 0.3, -2, 4);
                if (rect10) for (p = c625_pockets()) let(q = c625_r10(p, 1.2)) span(q[0], q[1], q[2], q[3], -2, 4);
                // the traced relief also holds the STOCK bottom magnet pockets (left one 2.75 mm lower): drop both sides
                span(-1, 9.0, 193.0, 207.0, -2, 4); span(C625_W - 9.0, C625_W + 1, 193.0, 207.0, -2, 4);
            }
        }
        // vents in the lower 6 mm zone
        if (c625_vents && c625_step && !c625_tiles) {
            v0 = ys1 + 3; v1 = 203.5;
            if (v1 - v0 > 6) for (k = [-7 : 7]) let(u = C625_W / 2 + 5 * k) span(u - 1.25, u + 1.25, v0, v1, -1, T + 2, 1.24);   // centered
        }
    }
}

// The screw posts are added AFTER the body's cuts: the display's module opening is open to the back right where
// they stand, and cutting it after them removed most of each post (the left hole entirely).
C625_FLAT_Z = 1.15;
module fw625_cover() {
    T = c625_T();
    // (same derivations as in fw625_cover_body, for the flat-back re-cuts)
    gx = (C625_W - W625[0]) / 2; gy0 = c625_glass_top; gy1 = gy0 + W625[1];
    zl = T + c625_glass_proud - c625_glass_seat - c625_tape;
    mu0 = gx + W625_INSET[0] - c625_module_clear; mu1 = gx + W625[0] - W625_INSET[1] + c625_module_clear;
    mv0 = gy0 + W625_INSET[2] - c625_module_clear; mv1 = gy1 - W625_INSET[3] + c625_module_clear;
    ys0 = c625_tiles ? min(gy1 + c625_step_margin, C625_TILE_V[0] - 1.0 - (T - 6.0)) : gy1 + c625_step_margin;
    ys1 = ys0 + (T - 6.0);
    rnd = c625_magnets == "round3x1" || c625_magnets == "round3x2";
    r10 = c625_magnets == "block10x5x2";
    mh = c625_magnets == "round3x2" ? 2.25 : 1.25;
    difference() {
        union() {
            fw625_cover_body();
            if (c625_flat_back) {
                // fill the field (inside the edge channel, above the chin) down to the flat plane
                span(C625_GROOVE[0], C625_W - C625_GROOVE[1], C625_GROOVE[2], 206.0, C625_FLAT_Z, C625_FIELD_Z + 0.01);
                // the edge channel and the chin: filled too, up to the stock channel depth (under every front surface)
                intersection() {
                    span(0, C625_W, 0, C625_H, C625_FLAT_Z, C625_GROOVE_Z + 0.01, C625_R);
                    union() {
                        span(-1, C625_GROOVE[0] + 0.01, -1, C625_H + 1, -2, 20);
                        span(C625_W - C625_GROOVE[1] - 0.01, C625_W + 1, -1, C625_H + 1, -2, 20);
                        span(-1, C625_W + 1, -1, C625_GROOVE[2] + 0.01, -2, 20);
                        span(-1, C625_W + 1, 205.99, C625_H + 1, -2, 20);
                    }
                }
                // the pegs reach the plane too (they print from the bed)
                for (u = C625_PEGS) span(u - 2.15, u + 2.15, 212.5, 218.25, C625_FLAT_Z, 1.21);
            }
            // fan-hole screw posts: full-width blocks from the channel to the post face, back face z 1.1 (plate z 1.0)
            if (c625_fan_screws) for (f = C625_FAN) {
                r = [C625_GROOVE[0], C625_FAN_POST_U, f[1] - 4.5, f[1] + 4.5];
                q = f[0] < C625_W / 2 ? r : c625_mir(r);
                span(q[0], q[1], q[2], q[3], 1.1, T + c625_glass_proud - c625_fan_post_below_glass, 2);
            }
        }
        // fan-hole screw holes (blind: they stop 0.8 below the post top)
            if (c625_fan_screws) for (f = C625_FAN) {
                top = T + c625_glass_proud - c625_fan_post_below_glass;
                if (!c625_fan_nut) at(f[0], f[1], -1) cylinder(d = c625_fan_pilot, h = 1 + top - 0.8, $fn = 24);
                else {
                    l = f[0] < C625_W / 2;
                    face = l ? C625_FAN_POST_U : C625_W - C625_FAN_POST_U;          // the post's inner face (slot entrance)
                    z0 = 1.1 + c625_nut_floor;
                    at(f[0], f[1], -1) cylinder(d = 3.4, h = top + 2, $fn = 24);   // through the post top: push out support from the nut slot
                    at(f[0], f[1], z0) cylinder(d = c625_nut_af / cos(30), h = c625_nut_t, $fn = 6);   // hex seat, flats facing ±v
                    // slot from the seat to 0.6 mm short of the face at full width, then the narrower snap lip
                    span(l ? f[0] : face + 0.6, l ? face - 0.6 : f[0], f[1] - c625_nut_af / 2, f[1] + c625_nut_af / 2, z0, z0 + c625_nut_t);
                    span(l ? face - 0.61 : face - 1, l ? face + 1 : face + 0.61, f[1] - c625_nut_lip / 2, f[1] + c625_nut_lip / 2, z0, z0 + c625_nut_t);
                }
            }
        // flat back: nothing below the plane, then re-open what the fill covered
        if (c625_flat_back) {
            translate([-10, -235, -10]) cube([C625_W + 20, 245, 10 + C625_FLAT_Z]);
            difference() {                                                                  // display module opening —
                span(mu0, mu1, mv0, mv1, -1, zl + 0.01, 1.0);                                //   but never through the
                if (c625_fan_screws) for (f = C625_FAN)                                       //   screw posts
                    let(r = [C625_GROOVE[0], C625_FAN_POST_U, f[1] - 4.5, f[1] + 4.5]) let(q = f[0] < C625_W / 2 ? r : c625_mir(r))
                        span(q[0], q[1], q[2], q[3], -2, T + 3, 2);                          // (rounded like the posts)
            }
            // the power button: its opening, the stock relief round it, and a pocket for the button's body behind
            // the cover (Framework CAD: u 50.1–85.4, v 207–215, from z 0.3), keeping the screw boss
            span(C625_BTN[0], C625_BTN[1], C625_BTN[2], C625_BTN[3], -1, T + 2, 1);
            span(C625_BTN[0] - 0.8, C625_BTN[1] + 0.8, C625_BTN[2] - 0.8, C625_BTN[3] + 0.8, -1, 5.65, 1.8);
            difference() {
                span(49.6, 85.9, 206.5, 215.5, -1, C625_GROOVE_Z, 1.0);
                at(C625_BTN_BOSS[0], C625_BTN_BOSS[1], 2.0) cylinder(d = 4.6, h = C625_GROOVE_Z, $fn = 40);
            }
            at(C625_BTN_BOSS[0], C625_BTN_BOSS[1], -1)
                cylinder(d = c625_btn_screw == "heatset" ? 3.2 : c625_btn_screw == "stock" ? 3.0 : c625_btn_pilot, h = 1 + 5.2, $fn = 24);
            for (rb = c625_ribbons)                                                          // ribbon channels
                span(rb[0] - rb[1] / 2, rb[0] + rb[1] / 2, c625_ribbon_slot ? -1 : C625_GROOVE[2] - 0.5, mv0 + 1, -1, c625_ribbon_z, 0.5);
            for (p = c625_pockets()) {                                                       // magnet pockets (open to the bed)
                cu = (p[0] + p[1]) / 2; cv = (p[2] + p[3]) / 2;
                if (r10) span(cu - 2.8, cu + 2.8, cv - 5.3, cv + 5.3, -1, 1.3 + 2.25);
                else if (!rnd) span(p[0], p[1], p[2], p[3], -1, 2.4);
                else {
                    n = max(1, min(3, c625_round_n)); pitch = n == 3 ? 3.0 : 4.2;
                    for (i = [0 : n - 1]) at(C625_ROUND_U[c625_left(p) ? 0 : 1], cv + (i - (n - 1) / 2) * pitch, -1)
                        cylinder(d = c625_round_d, h = 1 + 1.3 + mh, $fn = 32);
                }
            }
            if (c625_tiles) {                                                                // tile holes + hook pockets to the web
                for (q = C625_TILE_HOLES) translate([0, 0, -1]) linear_extrude(T + 3) polygon(q);
                for (q = C625_TILE_HOLES) translate([0, 0, -1]) linear_extrude(1 + 1.85) offset(r = 1.0) polygon(q);
            }
            if (c625_vents && c625_step && !c625_tiles) {                                    // lower vents
                v0 = ys1 + 3; v1 = 203.5;
                if (v1 - v0 > 6) for (k = [-7 : 7]) let(u = C625_W / 2 + 5 * k) span(u - 1.25, u + 1.25, v0, v1, -1, T + 2, 1.24);
            }
            span(84.4, 87.8, 49.0, 72.5, -1, 1.45);                                          // over a small chassis bump (z 1.27)
            span(C625_W - 87.8, C625_W - 84.4, 49.0, 72.5, -1, 1.45);                       //   and its mirror (z 1.11; symmetric)
        }
    }
}

// ------------------------------------------------------------------ fan blanking panel
// Goes INSIDE the case where the optional 80 mm front fan would sit: blocks the front grille and acts as the washer
// for the four M3 × 10 screws (head → this panel → chassis fan hole Ø5.5 → the cover's screw post / captive nut).
// Hole pattern 71.5 mm (= the cover's pilots, 12.65 / 84.15 × 25.2 / 96.7). Print flat, rim up.
fan_blank_hole_pitch = 71.5;
fan_blank_hole_d = 3.4;
// Covers the front grille: its openings reach ±40 mm from the fan center (Framework case CAD), ~2.5 mm past the
// screw holes. 81 overlaps them by ~0.5 mm all round; 80 (a fan's size) if the bay is tight.
fan_blank_size = 81;
fan_blank_t = [0.6, 2.0];     // middle (3 × 0.2 mm layers), rim
fan_blank_r = 3.0;            // corner radius
// Solid middle (blocks the grille's air) or open (just the 2 mm frame: a washer ring that leaves the air path open)
fan_blank_solid = true;
// Counterbores for the screw heads (from the rim side): leaves fan_blank_under under each head, so 8 mm screws reach
// ~1 mm further into the captive nuts. 0 = no counterbore.
fan_blank_cbore_d = 6.5;
fan_blank_under = 1.0;
fan_blank_rim = (fan_blank_size - fan_blank_hole_pitch) / 2 + fan_blank_hole_d / 2 + 1.0;   // holes inside the rim, +1 mm
module fan_blank() {
    S = fan_blank_size; h = fan_blank_hole_pitch / 2; c = S / 2;
    difference() {
        union() {
            if (fan_blank_solid) rrect(S, S, fan_blank_t[0], fan_blank_r);           // thin middle (blocks the air)
            difference() {                                                            // 2 mm rim
                rrect(S, S, fan_blank_t[1], fan_blank_r);
                translate([fan_blank_rim, fan_blank_rim, -1]) rrect(S - 2 * fan_blank_rim, S - 2 * fan_blank_rim, fan_blank_t[1] + 2, 1.0);
            }
        }
        for (sx = [-1, 1], sy = [-1, 1]) translate([c + sx * h, c + sy * h, 0]) {
            translate([0, 0, -1]) cylinder(d = fan_blank_hole_d, h = fan_blank_t[1] + 2, $fn = 32);
            if (fan_blank_cbore_d > 0) translate([0, 0, fan_blank_under]) cylinder(d = fan_blank_cbore_d, h = fan_blank_t[1], $fn = 48);
        }
    }
}

// ------------------------------------------------------------------ face / backer split
// Region occupied by the face layer, in a part whose front is at z = T.
module face_region_cover(T)  at(-1, wood_y1, T - face_t) cube([cover_w + 2, wood_y1 - wood_y0, face_t + 1]);
module face_region_box(w, h, T) at(-1, h + 1, T - face_t) cube([w + 2, h + 2, face_t + 1]);

// pin holes straddling the split plane (half in each part)
module pin_holes(pts, T) if (pins && face_t > pin_depth + 0.4)
    for (p = pts) at(p[0], p[1], T - face_t - pin_depth) cylinder(d = pin_d + 0.15, h = 2 * pin_depth, $fn = 24);

function cover_pins() = [[cover_w / 2 - 30, wood_y0 + 4], [cover_w / 2 + 30, wood_y0 + 4],
                         [cover_w / 2 - 30, wood_y1 - 4], [cover_w / 2 + 30, wood_y1 - 4]];
function module_pins(mw, mh) = [[2.2, 2.2], [mw - 2.2, mh - 2.2]];

module cover_face() difference() { intersection() { cover(); face_region_cover(cover_T()); } pin_holes(cover_pins(), cover_T()); }
module cover_back() difference() { cover(); face_region_cover(cover_T()); pin_holes(cover_pins(), cover_T()); }

function module_T() = max(tile_face_t, stack_t(), min_t);
module module_face() {
    mw = cols * pitch - 0.15; mh = rows * pitch - 0.15;
    difference() { intersection() { tile_module(); face_region_box(mw, mh, module_T()); } pin_holes(module_pins(mw, mh), module_T()); }
}
module module_back() {
    mw = cols * pitch - 0.15; mh = rows * pitch - 0.15;
    difference() { tile_module(); face_region_box(mw, mh, module_T()); pin_holes(module_pins(mw, mh), module_T()); }
}

// ------------------------------------------------------------------ tile hooks
// One hook on the back of a face plate, at a window edge. dir: 0..3 (+x,+y,-x,-y)
module hook(dir) {
    rotate([0, 0, dir * 90])
        translate([window / 2 - hook_inset - hook_wall, -hook_w / 2, -hook_len])
            union() {
                cube([hook_wall, hook_w, hook_len + 0.01]);
                // barbed lip at the tip, pointing outward (+x before rotation)
                hull() {
                    translate([hook_wall - 0.01, 0, 0]) cube([hook_lip, hook_w, 0.01]);
                    translate([hook_wall - 0.01, 0, hook_catch * 0.6]) cube([0.01, hook_w, 0.01]);
                }
            }
}

module cell_hooks(c, r, nc, nr) {
    // c, r: cell index inside the module; outward hooks only on outer edges unless every cell
    cx = c * pitch + pitch / 2 - 0.075;
    cy = r * pitch + pitch / 2 - 0.075;
    at(cx, cy, 0) {
        if (hooks_every_cell || c == nc - 1) hook(0);
        if (hooks_every_cell || r == 0)      hook(1);
        if (hooks_every_cell || c == 0)      hook(2);
        if (hooks_every_cell || r == nr - 1) hook(3);
    }
}

// ------------------------------------------------------------------ tile module
module tile_module(nc = cols, nr = rows) {
    mw = nc * pitch - 0.15;
    mh = nr * pitch - 0.15;
    T = module_T();                           // face plate grows forward if the display needs it
    union() {
        difference() {
            at(0, mh) edged_slab(mw, mh, T, frame_corner_r, min(front_chamfer, T / 2));
            at(mw / 2, mh / 2, T) display_cutters(T);
            if (frame_vents) vents_around(mw / 2, mh / 2, DW + 2 * fit_clear, DH + 2 * fit_clear, 0, 0, mw, mh, T);
            // FPC exit: through the center window of the lowest covered cell
            at(mw / 2 - min(window - 2, DW) / 2, mh - pitch / 2 + (window - 2) / 2, -1)
                cube([min(window - 2, DW), window - 2, T + 1 - DT - glass_recess + 0.01]);
        }
        for (c = [0 : nc - 1], r = [0 : nr - 1])
            if (hooks_every_cell || c == 0 || r == 0 || c == nc - 1 || r == nr - 1)
                cell_hooks(c, r, nc, nr);
    }
}

// ------------------------------------------------------------------ vents
// Vertical slots filling the area (x, y = top-left, from the part's top-left; w, h), through thickness T.
module vent_area(x, y, w, h, T) {
    if (w >= 8 && h >= 5) {
        rows = max(1, floor((h - 3 + 3) / (14 + 3)));
        sl = min((h - 3 - (rows - 1) * 3) / rows, 14);
        n = floor((w - 4) / vent_slot_pitch);
        x0 = x + (w - (n - 1) * vent_slot_pitch) / 2;
        y0 = y + (h - (rows * sl + (rows - 1) * 3)) / 2;
        for (i = [0 : n - 1], j = [0 : rows - 1])
            at(x0 + i * vent_slot_pitch - vent_slot_w / 2, y0 + j * (sl + 3) + sl, -1)
                rrect(vent_slot_w, sl, T + 2, vent_slot_w / 2 - 0.01);
    }
}
// above + below a display of outline (dw, dh) centered at (cx, cy) inside a frame (fx, fy, fw, fh)
module vents_around(cx, cy, dw, dh, fx, fy, fw, fh, T) {
    vent_area(fx + 1.5, fy + 1.5, fw - 3, cy - dh / 2 - 1.5 - (fy + 1.5), T);
    vent_area(fx + 1.5, cy + dh / 2 + 1.5, fw - 3, fy + fh - 1.5 - (cy + dh / 2 + 1.5), T);
}

// ------------------------------------------------------------------ tests
module tile_test() {
    // blank 1×1 tile, stock face thickness — print and check snap fit first
    difference() {
        at(0, tile) edged_slab(tile, tile, max(tile_face_t, min_t), frame_corner_r, min(front_chamfer, 0.6));
        at(tile / 2 - 4, tile / 2 + 1, max(tile_face_t, min_t) - 0.4) cube([8, 2, 1]); // orientation mark
        if (tile_vents) vent_area(3, 3, tile - 6, tile - 6, max(tile_face_t, min_t));
    }
    cell_hooks(0, 0, 1, 1);
}

module cover_test() {
    // top-left 40 × 40 corner of the full cover: checks magnets, thickness, a window
    intersection() {
        cover();
        at(-1, 40, -1) cube([41, 41, 40]);
    }
}

// ------------------------------------------------------------------ 10-inch rack panel
// DeskPi panels are 250 mm wide (EIA 10" nominal is 254); hole centers 236.525
RACK_W = rack_panel_w; RACK_CC = 236.525; RACK_U = 44.45; RACK_GAP = 0.79;
RACK_HOLES = [6.35, 22.225, 38.1];      // EIA positions within each U
RACK_SLOT = [8.0, 5.5];                 // DeskPi rails are tapped #10-32: 5.5 mm wide slots
function rack_H() = rack_u * RACK_U - RACK_GAP;
function dims2(id, r) = let(d = disp_raw(id)) r ? [d[1], d[0], d[2], d[4], d[3], 0, d[6], d[7], d[9], d[8]] : d;
function rack_area_w() = rack_build != "wood" ? 208 : rack_wood_w - 2 * (rack_ears == "front" ? rack_rab : 0) - 6;
// display centers (x from the panel's left, y from its top) and their dims
function rack_displays() =
    let(W = rack_area_w(), x0 = (RACK_W - W) / 2, H = rack_H())
    rack_count == 2
      ? let(w = (W - 6) / 2) [[x0 + w / 2, H / 2, D], [x0 + w + 6 + w / 2, H / 2, dims2(display2, display2_rotate)]]
      : [[RACK_W / 2 + rack_x, H / 2, D]];

module rack_display_cut(cx, cy, d, T) {
    pw = d[0] + 2 * fit_clear;
    ph = d[1] + 2 * fit_clear;
    r = d[6] + fit_clear;
    at(cx, cy, 0) if (bezel_lip > 0) {
        // back-loaded: glass pocket from the back up to the lip, aperture through the lip
        rbox(pw, ph, -0.01, T - bezel_lip + 0.01, r);
        aw = min(d[3] + 2 * aperture_margin, pw);
        ah = min(d[4] + 2 * aperture_margin, ph);
        translate([-aw / 2, -ah / 2 - d[5], -1]) cube([aw, ah, T + 2]);
        c = min(front_chamfer, bezel_lip * 0.6);
        translate([-aw / 2, -ah / 2 - d[5], T - c]) chamfer_frame(aw, ah, c, aperture_r);
    } else {
        // front pocket with a 2 mm ledge; cables pass through the opening behind
        pd = min(d[7], T - 1.2);   // glass step; the board hangs out behind through the opening
        rbox(pw, ph, T - pd, pd + 1, r);
        translate([-pw / 2 + 2, -ph / 2 + 2, -1]) cube([pw - 4, ph - 4, T + 2]);
        translate([-pw / 2, -ph / 2, T - min(front_chamfer, 0.8)]) chamfer_frame(pw, ph, min(front_chamfer, 0.8), aperture_r);
    }
}
module rack_holes(T) {
    for (y = rack_hole_ys(), x = [(RACK_W - RACK_CC) / 2, RACK_W - (RACK_W - RACK_CC) / 2])
        at(x - RACK_SLOT[0] / 2, y + RACK_SLOT[1] / 2, -1)
            rrect(RACK_SLOT[0], RACK_SLOT[1], T + 2, RACK_SLOT[1] / 2 - 0.01);
}
// y positions (from the panel top) of the EIA holes this panel covers, filtered by rack_holes_mode
function rack_hole_ys() = let(top = rack_start * RACK_U + RACK_GAP / 2,
    all = [for (k = [floor(rack_start) - 1 : rack_start + rack_u + 1], hy = RACK_HOLES)
             let(y = k * RACK_U + hy - top) if (y > 3.5 && y < rack_H() - 3.5) y])
    rack_holes_mode == "all" ? all : [min(all), max(all)];
function ear_screw_ys() = let(n = max(2, round(rack_u * 2))) [for (i = [0 : n - 1]) rack_H() * (i + 0.5) / n];
module rack_body(T) {
    xo = rack_ear_to_edge && rack_build != "wood" ? (rack_outer_w - RACK_W) / 2 : 0;   // widen over the rack posts
    difference() {
        at(-xo, rack_H()) edged_slab(RACK_W + 2 * xo, rack_H(), T, frame_corner_r, min(front_chamfer, T / 2));
        for (r = rack_displays()) rack_display_cut(r[0], r[1], r[2], T);
        if (rack_build != "snap") rack_holes(T);
        if (frame_vents) {
            W = rack_area_w();
            x0 = (RACK_W - W) / 2;
            for (r = rack_displays()) {
                w = rack_count == 2 ? (W - 6) / 2 : W;
                fx = rack_count == 2 ? r[0] - w / 2 : x0;
                if (rack_count == 1) {
                    vents_around(r[0], r[1], r[2][0] + 1, r[2][1] + 1, r[0] - r[2][0] / 2 - 1, 0, r[2][0] + 2, rack_H(), T);
                    vent_area(x0, 2, r[0] - r[2][0] / 2 - 3 - x0, rack_H() - 4, T);
                    vent_area(r[0] + r[2][0] / 2 + 3, 2, x0 + W - (r[0] + r[2][0] / 2 + 3), rack_H() - 4, T);
                } else vents_around(r[0], r[1], r[2][0] + 1, r[2][1] + 1, fx, 0, w, rack_H(), T);
            }
        }
    }
}
module rack_panel() rack_body(rack_t);
module rack_wood() {
    T = rack_t;
    wx0 = (RACK_W - rack_wood_w) / 2;
    zr = rack_ears == "front" ? T - rack_ear_t : -1;     // rabbet z start
    difference() {
        intersection() { rack_body(T); at(wx0, rack_H() + 1, -1) cube([rack_wood_w, rack_H() + 2, T + 2]); }
        // rabbets for the ear plates
        for (x = [wx0 - 1, wx0 + rack_wood_w - rack_rab])
            at(x, rack_H() + 1, zr) cube([rack_rab + 1, rack_H() + 2, rack_ear_t + 1]);
        // pilot holes for M3 wood screws / heat-set inserts in the rabbet
        for (x = [wx0 + rack_rab / 2, wx0 + rack_wood_w - rack_rab / 2], y = ear_screw_ys())
            at(x, y, rack_ears == "front" ? T - rack_ear_t - 5 : -0.01) cylinder(d = 2.5, h = 5.01 + (rack_ears == "front" ? 0 : rack_ear_t), $fn = 16);
    }
}
module rack_ear() {   // LEFT ear; mirror for the right one
    wx0 = (RACK_W - rack_wood_w) / 2;
    xo = rack_ear_to_edge ? -(rack_outer_w - RACK_W) / 2 : 0;   // extend outward over the rack frame
    ew = wx0 + rack_rab - xo;
    T = rack_t;
    difference() {
        union() {
            at(xo, rack_H()) rrect(ew, rack_H(), rack_ear_t, 1);
            // front ears sit at the panel face: add a spacer down to the rail over the overhang
            if (rack_ears == "front" && rack_ear_spacer)
                at(xo, rack_H(), -(T - rack_ear_t)) rrect(wx0 - 0.3 - xo, rack_H(), T - rack_ear_t + 0.01, 1);
        }
        // rack slots (left only)
        for (y = rack_hole_ys())
            at((RACK_W - RACK_CC) / 2 - RACK_SLOT[0] / 2, y + RACK_SLOT[1] / 2, -T - 1)
                rrect(RACK_SLOT[0], RACK_SLOT[1], 2 * T + 4, RACK_SLOT[1] / 2 - 0.01);
        // M3 clearance into the wood's rabbet (countersunk on the visible side)
        for (y = ear_screw_ys()) at(wx0 + rack_rab / 2, y, -1) {
            cylinder(d = 3.4, h = rack_ear_t + 2, $fn = 20);
            if (rack_ears == "front") translate([0, 0, rack_ear_t + 1 - 1.7]) cylinder(d1 = 3.4, d2 = 6.4, h = 1.71, $fn = 24);
        }
    }
}

// snap build: carrier (bolted, holds the display) + face (magnets, hides the bolts)
SNAP_MAGNETS = [[20, 0], [RACK_W - 20, 0]];   // x positions; one top + one bottom at each
function snap_mag_pts() = [for (x = [20, RACK_W - 20], y = [5, rack_H() - 5]) [x, y]];
module rack_carrier() {
    difference() {
        at(0, rack_H()) rrect(RACK_W, rack_H(), snap_carrier_t, frame_corner_r);
        for (r = rack_displays()) let(d = r[2]) at(r[0] - d[0] / 2 - fit_clear + 2, r[1] + d[1] / 2 + fit_clear - 2, -1)
            cube([d[0] + 2 * fit_clear - 4, d[1] + 2 * fit_clear - 4, snap_carrier_t + 2]);   // display seats on a 2 mm ledge
        rack_holes(snap_carrier_t);
        for (m = snap_mag_pts()) at(m[0] - (magnet[0] + magnet_clear) / 2, m[1] + (magnet[1] + magnet_clear) / 2, snap_carrier_t - magnet[2] - 0.1)
            cube([magnet[0] + magnet_clear, magnet[1] + magnet_clear, magnet[2] + 0.2]);
    }
}
module rack_face() {
    T = rack_t;
    difference() {
        rack_body(T);
        // no rail slots in the face: the bolts are hidden behind it (re-add the body without holes)
        for (m = snap_mag_pts()) at(m[0] - (magnet[0] + magnet_clear) / 2, m[1] + (magnet[1] + magnet_clear) / 2, -0.01)
            cube([magnet[0] + magnet_clear, magnet[1] + magnet_clear, magnet[2] + 0.1]);
        // clearance pockets for the bolt heads (domed, ~11 mm, ~3 mm tall)
        for (y = rack_hole_ys(), x = [(RACK_W - RACK_CC) / 2, RACK_W - (RACK_W - RACK_CC) / 2])
            hull() for (dx = [-1, 1]) at(x + dx, y, -0.01) cylinder(d = 12.5, h = min(3.4, rack_t - 0.6), $fn = 32);
    }
}

// ------------------------------------------------------------------ fit report
module fit_report() {
    if (TWO_PART) {
        echo(str("FIT two-part: face ", face_t, " mm (wood/veneer) + backer ", (part == "cover_face" || part == "cover_back" ? cover_T() : module_T()) - face_t, " mm (print)"));
        if (part == "cover_face" || part == "cover_back") {
            echo(str("FIT Z1: wood face ", cover_w, " × ", wood_y1 - wood_y0, " mm; toolpath with a 3.175 mm cutter ≈ ",
                     cover_w + 3.2, " × ", wood_y1 - wood_y0 + 3.2, " mm (Z1 envelope 200 × 200)"));
            if (wood_y1 - wood_y0 + 3.2 > 200) echo("FIT WARNING: wood face too tall for one Z1 setup — reduce wood_y1 − wood_y0");
        }
        if (face_t >= cover_T() - 0.8 && (part == "cover_face" || part == "cover_back")) echo("FIT WARNING: face_t leaves < 0.8 mm of backer");
        if (part == "cover_face" || part == "cover_back") {
            dt = disp_cy() - DH / 2 - fit_clear; db = disp_cy() + DH / 2 + fit_clear;
            for (y = [wood_y0, wood_y1]) if (y > 0 && y < cover_h && y > dt - 2 && y < db + 2)
                echo(str("FIT WARNING: the wood/print split at ", y, " mm cuts through the display pocket (", dt, "–", db, "). Move wood_y0/wood_y1 outside it."));
            for (r = [for (i = [0 : 6]) if (i < tile_rows_top || i >= 7 - tile_rows_bottom) i])
                for (y = [wood_y0, wood_y1]) if (y > 0 && y < cover_h && y > FIELD_Y0 + r * pitch - 2 && y < FIELD_Y0 + (r + 1) * pitch + 2)
                    echo(str("FIT WARNING: the wood/print split at ", y, " mm cuts through tile row ", r, "."));
        }
    }
    if (part == "rack_panel" || part == "rack_wood" || part == "rack_ear" || part == "rack_carrier" || part == "rack_face") {
        echo(str("FIT rack: ", rack_u, "U panel ", RACK_W, " × ", rack_H(), " × ", rack_t, " mm; build ", rack_build,
                 rack_build == "wood" ? str(", wood ", rack_wood_w, " mm wide (Z1 toolpath ≈ ", rack_wood_w + 3.2, ")") : ", needs a ≥ 256 mm bed"));
        if (part != "rack_ear") for (r = rack_displays()) {
            d = r[2];
            aw = rack_count == 2 ? (rack_area_w() - 6) / 2 : rack_area_w();
            if (d[0] + 1 > aw || d[1] + 1 > rack_H() - 4) echo(str("FIT WARNING: display ", d[0], " × ", d[1], " does not fit its ", aw, " × ", rack_H() - 4, " area"));
        }
        if (rack_u * 2 != round(rack_u * 2)) echo("FIT WARNING: rack_u must be a multiple of 0.5");
    }
    if (part == "module" && bezel_lip > 0)
        echo("FIT WARNING: a lip on a ONE-piece module leaves hooks over the open glass pocket — use module_face + module_back");
    if (part == "cover" || part == "cover_face" || part == "cover_back") {
        cy = disp_cy();
        bottom = cy + DH / 2 + fit_clear;
        echo(str("FIT cover: display ", DW, "x", DH, "x", DT, " mm; cover thickness ",
                 max(cover_t_min, stack_t()), " mm (stock 6.0; +", max(0, stack_t() - cover_t_min), " proud)"));
        if (DW + 2 * fit_clear > cover_w - 4) echo("FIT WARNING: display wider than the cover allows");
        if (bottom > region_y1()) echo("FIT WARNING: display overlaps the power strip or the bottom tile rows");
        if (cy - DH / 2 - fit_clear < region_y0()) echo("FIT WARNING: display overlaps the top edge or the top tile rows");
        for (q = PORTS) {
            sd = q[0]; plug = q[4];
            edge = sd == "L" ? (cover_w / 2 + BX - BW / 2) - plug : sd == "R" ? cover_w - (cover_w / 2 + BX + BW / 2) - plug : 99;
            if (edge < 1) echo(str("FIT WARNING: ", q[5], " (", port_mode, ") on the ", sd == "L" ? "left" : "right", " edge needs ", plug, " mm beside the board; only ", plug + edge, " mm fits. ", port_mode == "ffc" ? "Use port_mode = \"right\" (11 mm), move/rotate the display, or turn the port off." : "Try port_mode = \"right\" or \"ffc\", or turn the port off."));
        }
        if (tile_rows_top + tile_rows_bottom > 0) echo(str("FIT tile rows: ", tile_rows_top, " top + ", tile_rows_bottom, " bottom (", 3 * (tile_rows_top + tile_rows_bottom), " standard tiles)"));
    } else if (part == "module" || part == "module_face" || part == "module_back") {
        mw = cols * pitch - 0.15; mh = rows * pitch - 0.15;
        echo(str("FIT module ", cols, "x", rows, " = ", mw, " x ", mh, " mm; thickness ",
                 max(tile_face_t, stack_t()), " mm (", max(0, stack_t() - tile_face_t), " proud of stock tile)"));
        if (DW + 2 * fit_clear > mw - 0.6 || DH + 2 * fit_clear > mh - 0.6)
            echo("FIT WARNING: display does not fit this module — pick a smaller display, rotate it, or add cells");
    }
}
fit_report();

// ------------------------------------------------------------------ main
if (part == "fan_blank") fan_blank();
else if (part == "fw625_cover") fw625_cover();
else if (part == "rack_panel") rack_panel();
else if (part == "rack_carrier") rack_carrier();
else if (part == "rack_face") rack_face();
else if (part == "rack_wood") rack_wood();
else if (part == "rack_ear") rack_ear();
else if (part == "cover") cover();
else if (part == "cover_face") cover_face();
else if (part == "cover_back") cover_back();
else if (part == "module") tile_module();
else if (part == "module_face") module_face();
else if (part == "module_back") module_back();
else if (part == "tile_test") tile_test();
else if (part == "cover_test") cover_test();
