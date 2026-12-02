package d1

import "core:fmt"
import "core:os"
import "core:slice"
import "core:strconv"
import "core:strings"

main :: proc() {
	input := string(os.read_entire_file("d1.txt", context.allocator) or_else {})
	c1: [1000]int
	for line in strings.split_lines_iterator(&input) {
			n, _ := strconv.parse_int(line)
			c1[n] += 1
	}
	c2 := c1
	for &v, i in c2 do v = max(int) if v == 0 else v

	r1, r2 := 1, 1
	for i in 0 ..< 3 {
		j, k := slice.max_index(c1[:]), slice.min_index(c2[:])
		c1[j], c2[k] = min(int), max(int)
		r1, r2 = r1 * j, r2 * k
	}

	fmt.println(r1, r2)
}
