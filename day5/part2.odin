package main

import "core:fmt"
import "core:os"
import "core:slice"
import "core:strconv"
import "core:strings"

read_lines :: proc(path: string) -> []string {
	data, ok := os.read_entire_file(path)
	if !ok {
		return nil
	}


	file := string(data)

	lines, _ := strings.split_lines(file)
	return lines
}

reduce :: proc(ranges: ^[dynamic]Range) {
	for {
		merged := false
		for i := 0; i < len(ranges); i += 1 {
			for j := 0; j < len(ranges); j += 1 {
				if i == j {
					continue
				}

				if !(ranges[i].end < ranges[j].start || ranges[j].end < ranges[i].start) {
					temp := Range {
						start = min(ranges[i].start, ranges[j].start),
						end   = max(ranges[i].end, ranges[j].end),
					}
					first := max(i, j)
					last := min(i, j)
					unordered_remove(ranges, first)
					unordered_remove(ranges, last)
					append(ranges, temp)

					merged = true
					break
				}

			}

			if merged {
				break
			}
		}

		if !merged {
			return
		}
	}

}

Range :: struct {
	start: i64,
	end:   i64,
}

main :: proc() {
	ranges: [dynamic]Range
	checked: [dynamic]i64

	defer delete(ranges)
	defer delete(checked)

	lines := read_lines("input")
	defer delete(lines)

	found_sep := false

	for l in lines {
		if (l == "") {
			found_sep = true
		}

		if l == "" {
			break
		} else {
			split_line := strings.split(l, "-")
			start, _ := strconv.parse_i64(split_line[0])
			end, _ := strconv.parse_i64(split_line[1])
			temp_range := Range{i64(start), i64(end)}

			fs := false
			fe := false

			append(&ranges, temp_range)
		}

	}

	reduce(&ranges)
	result: i64 = 0

	for range in ranges {
		fmt.printfln("start: %d, end: %d", range.start, range.end)
		diff: i64 = range.end - range.start + 1
		result += diff
	}

	fmt.println(result)
}
