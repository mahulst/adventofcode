package main
import "core:fmt"
import "core:strings"

INPUT :: #load("input.txt", string)

main :: proc() {
    fmt.println("part 1", part1(INPUT))
    fmt.println("part 2", part2(INPUT))
}

Pos :: enum {
    r,
    o,
    y,
    g,
    b,
    v,
}
to_pos :: proc(c: rune) -> (Pos, bool) {
    switch c {
    case 'r':
        return .r, true
    case 'o':
        return .o, true
    case 'y':
        return .y, true
    case 'g':
        return .g, true
    case 'b':
        return .b, true
    case 'v':
        return .v, true
    }
    return .r, false
}

get_count :: proc(from: Pos, to: Pos) -> i64 {
    d := (i64(to) - i64(from) + 6) % 6
    return d == 0 ? 6 : d
}

part1 :: proc(input: string) -> i64 {
    from := Pos.r
    count: i64 = 0
    for pos in input {
        to, ok := to_pos(pos)
        if !ok do continue

        count += get_count(from, to)
        from = to

    }

    return count
}

part2 :: proc(input: string) -> i64 {
    instructions := make([dynamic]Pos)
    for c in input {
        p, ok := to_pos(c)
        if ok do append(&instructions, p)
    }
    used := make([]bool, len(instructions))

    from := Pos.r
    count: i64 = 0
    for _ in instructions {
        best := -1
        best_count: i64 = -1
        for to, j in instructions {
            if used[j] do continue

            to_count := get_count(from, to)
            if to_count > best_count {
                best = j
                best_count = to_count
            }
            if to_count == 6 do break 
        }
        used[best] = true
        count += best_count
        from = instructions[best]
    }

    return count
}
