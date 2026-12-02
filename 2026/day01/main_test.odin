package main

import "core:testing"

EXAMPLE :: #load("example.txt", string)

@(test)
part1_example :: proc(t: ^testing.T) {
    // Three most common IDs are 76, 57 and 43; 76 * 57 * 43 = 186276
    testing.expect_value(t, part1(EXAMPLE), 186276)
}

@(test)
part2_example :: proc(t: ^testing.T) {
    // Three least common IDs are 45, 78 and 55; 45 * 78 * 55 = 193050
    testing.expect_value(t, part2(EXAMPLE), 193050)
}
