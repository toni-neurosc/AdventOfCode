package aoc2026

import "core:fmt"
import "core:os"
import "core:strings"

d3 :: proc() {
	input := strings.split_lines(
		strings.trim_space(string(os.read_entire_file("d3.txt", context.allocator) or_else {})),
	)
	N := len(input) // hardcoded input size
	m := make([]bool, N * N)
	for line, i in input {
		for char, j in line {m[i * N + j] = char == '#'}
	}

	r1, r2 := 0, 0
	for i in 0 ..< N - 1 {
		for j in 0 ..< N - 1 {
			if !m[i * N + j] do continue // Skip empty
			for s in 1 ..< N { 	// For this square size ...
				for r in 0 ..< s { 	// we have this many rotations
					// Check this rotation fits on the left, bottom and right
					if j - r < 0 || i + s >= N || j + s - r >= N do continue
					// Rest of corners in clockwise order
					c1 := m[N * (i + r) + j + s - r]
					c2 := m[N * (i + s) + j + s - 2 * r]
					c3 := m[N * (i + s - r) + j - r]
					if c1 && c2 && c3 {
						r1 += cast(int)(r == 0)
						r2 += 1
					}
				}
			}
		}
	}

	fmt.println(r1, r2)
}
