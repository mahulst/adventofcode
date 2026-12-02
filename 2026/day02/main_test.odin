package main

import "core:testing"

// Waypoints repeat "roygbv" forever and the robot starts on a red one.
// Each letter moves it to the very next waypoint of that color
// (the same color again costs 6).

@(test)
part1_obbvb :: proc(t: ^testing.T) {
    // r->o 1, o->b 3, b->b 6, b->v 1, v->b 5
    testing.expect_value(t, part1("obbvb\n"), 16)
}

@(test)
part1_roygbv :: proc(t: ^testing.T) {
    testing.expect_value(t, part1("roygbv\n"), 11)
}

@(test)
part1_vbgyor :: proc(t: ^testing.T) {
    testing.expect_value(t, part1("vbgyor\n"), 30)
}

@(test)
part1_vvvvvv :: proc(t: ^testing.T) {
    testing.expect_value(t, part1("vvvvvv\n"), 35)
}

// Part 2: rearrange the program greedily, always picking the remaining
// instruction that moves the robot furthest from where it is now.

@(test)
part2_rybryb :: proc(t: ^testing.T) {
    // rrbbyy: 6 + 6 + 4 + 6 + 4 + 6
    testing.expect_value(t, part2("rybryb\n"), 32)
}

@(test)
part2_vrvbvg :: proc(t: ^testing.T) {
    // rvvvbg
    testing.expect_value(t, part2("vrvbvg\n"), 33)
}

@(test)
part2_groovyyoyo :: proc(t: ^testing.T) {
    testing.expect_value(t, part2("groovyyoyo\n"), 55)
}

@(test)
part2_roygbv_x3 :: proc(t: ^testing.T) {
    testing.expect_value(t, part2("roygbvroygbvroygbv\n"), 103)
}
