package aoc2026

import "core:fmt"
import "core:os"
import "core:strings"

d2 :: proc() {
	input := strings.trim_space(
		string(os.read_entire_file("d2.txt", context.allocator) or_else {}),
	)

	colormap := make(map[rune]int)
	for c, i in "roygbv" {colormap[c] = i}

	length := len(input)
	available: [6]int
	program := make([]int, length)
	for color, index in input {
		instruction := colormap[color]
		program[index] = instruction
		available[instruction] += 1
	}

	state1, state2, result1, result2 := 0, 0, 0, 0
	for i in 0 ..< length {
		// Part 1
		target1 := program[i]
		result1 += (target1 - state1 + 6) % 6 if state1 != target1 else 6
		state1 = target1

		// Part 2
		target2 := state2
		d: int
		for d = 6; available[target2] == 0; d -= 1 {
			target2 = (target2 + 5) % 6
		}
		result2 += d
		available[target2] -= 1
		state2 = target2
	}
	fmt.println(result1, result2)
}
