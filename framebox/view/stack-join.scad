// One stack join, exploded: the lower box, its stack half, the magnets/pins, the upper box's half (turned over),
// the upper box. Set explode = 0 to see it assembled; show_fronts = false hides the front plates to see inside.
include <../framebox.scad>
part = "none";
explode = 0;
show_fronts = false;

module box(k, top, bottom) {
    color("#d9d9d9") { side_wall(); translate([W, 0, 0]) mirror([1, 0, 0]) side_wall(); }
    if (show_fronts) at_front() { color("#cfd8dc") plate(); tiles_on(k * 3); }
    at_back() color("#cfd8dc") plate(false);
    if (bottom) at_bottom() color("#b0bec5") plate(false);
    if (top) at_top() { color("#cfd8dc") plate(); tiles_on(5); }
}
// lower box + its half
box(0, false, true);
translate([0, 0, explode]) at_top() color("#f26b21") stack_half();
// magnets, flush in both halves' sockets (3 × 2); they meet face to face at the joint
for (k = [0, 1]) translate([0, 0, (1.5 + k) * explode]) for (s = [0, 1], dy = [-stack_pin_off, stack_pin_off]) translate([s ? W : 0, 0, 0]) mirror([s, 0, 0])
    color("#888") translate([side_wall / 2, P / 2 + dy, P - edge_c / 2 - (k ? 0 : 2)]) cylinder(d = 3, h = 2, $fn = 32);
// upper box + its half (same part, turned over)
translate([0, 0, STACK_PITCH + 3 * explode]) { at_bottom_half() color("#1f6feb") stack_half(); }
translate([0, 0, STACK_PITCH + 4 * explode]) box(1, true, false);
