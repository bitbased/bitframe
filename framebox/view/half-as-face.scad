// A stack half used as one face of a single box, in place of a plate. `face` picks which: front, top, back or bottom.
// It snaps on like a plate, but it is 1 mm thinner, so it sits 1 mm below the box face, framed by the neighbouring
// plates' mitres.
include <../framebox.scad>
part = "none";
face = "front"; // [front, top, back, bottom]

color("#d9d9d9") { side_wall(); translate([W, 0, 0]) mirror([1, 0, 0]) side_wall(); }
if (face == "front") at_front() color("#f26b21") stack_half(); else at_front() { color("#cfd8dc") plate(); tiles_on(0); }
if (face == "top")   at_top() color("#f26b21") stack_half(); else at_top() { color("#cfd8dc") plate(); tiles_on(1); }
if (face == "back")  at_back() color("#f26b21") stack_half(); else at_back() color("#cfd8dc") plate(false);
if (face == "bottom") at_bottom() color("#f26b21") stack_half(); else at_bottom() color("#b0bec5") plate(false);
