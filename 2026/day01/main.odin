package main
import "core:fmt"
import "core:slice"
import "core:strconv"
import "core:strings"

INPUT :: #load("input.txt", string)

main :: proc() {
    fmt.println("part 1", part1(INPUT))
    fmt.println("part 2", part2(INPUT))
}

part1 :: proc(input: string) -> i64 {
    result := make(map[i64]i64)
    lines := strings.split(input, "\n")
    for line in lines {
        n, ok := strconv.parse_i64(line)
        if !ok do continue
        result[n] += 1
    }
    entries, _ := slice.map_entries(result)
    slice.sort_by(entries, proc(a, b: slice.Map_Entry(i64, i64)) -> bool {
        return a.value > b.value
    })

    return entries[0].key * entries[1].key * entries[2].key
}

part2 :: proc(input: string) -> i64 {
    result := make(map[i64]i64)
    lines := strings.split(input, "\n")
    for line in lines {
        n, ok := strconv.parse_i64(line)
        if !ok do continue
        result[n] += 1
    }
    entries, _ := slice.map_entries(result)
    slice.sort_by(entries, proc(a, b: slice.Map_Entry(i64, i64)) -> bool {
        return a.value < b.value
    })
    return entries[0].key * entries[1].key * entries[2].key
}
