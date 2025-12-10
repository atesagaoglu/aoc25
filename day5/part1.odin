package main

import "core:fmt"
import "core:os"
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

Range :: struct {
	start: i64,
	end:   i64,
}

main :: proc() {
	ranges: [dynamic]Range
	checklist: [dynamic]i64

	defer delete(ranges)
	defer delete(checklist)

	lines := read_lines("input")
	defer delete(lines)

	found_sep := false

	for l in lines {
		if (l == "") {
			found_sep = true
		}

		if l == "" {
			continue
		} else if found_sep {
			as_int, _ := strconv.parse_int(l)
			append(&checklist, i64(as_int))
		} else {
			split_line := strings.split(l, "-")
			start, _ := strconv.parse_i64(split_line[0])
			end, _ := strconv.parse_i64(split_line[1])
			temp_range := Range{i64(start), i64(end)}
			append(&ranges, temp_range)
		}

	}

	count := 0

	for item in checklist {
		for range in ranges {
			if item >= range.start && item <= range.end {
				count = count + 1
				break
			}
		}
	}

	fmt.println(count)
}
