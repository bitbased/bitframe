// USB-C expansion cards (Framework listing: 38 × 7 × 30 mm incl. the plug) in a triple plates-edition box.
// 8 cards on edge: 2 across × 4 rows (tile plates front and back take 1.7 mm each for their hooks).
include <../framebox.scad>
part = "none";
build = "sides";

module exp_card() {                                    // housing 32 long + USB-C plug 6 long = 38
    color("#8a8f94") hull() for (x = [1, 31], z = [1, 29]) translate([x, 0, z]) rotate([-90, 0, 0]) cylinder(r = 1, h = 7, $fn = 16);
    color("#c0c4c8") translate([32, 3.5 - 1.25, 15 - 4.2]) cube([6, 2.5, 8.4]);          // male USB-C plug
    color("#202020") translate([-0.01, 3.5 - 1.6, 15 - 4.6]) cube([1.2, 3.2, 9.2]);      // USB-C socket (outer end)
}
x0 = side_wall + 0.6;
for (col = [0, 1], row = [0 : 3])
    translate([x0 + col * 38.6, T + 1.7 + 0.4 + row * 7.6, T + 0.3]) exp_card();

// the box: both side walls (one with a tile), bottom, back and the lifted top; the front is left off to look in
color("#d9d9d9") { side_wall(true); translate([W, 0, 0]) mirror([1, 0, 0]) side_wall(); }
at_bottom() color("#b0bec5") plate(false);
at_back() { color("#cfd8dc") plate(); tiles_on(3); }
translate([0, 0, 30]) at_top() { color("#cfd8dc") plate(); tiles_on(1); }
