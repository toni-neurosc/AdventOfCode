package aoc2026

import "core:fmt"
import "core:strconv"
import "core:strings"

d7 :: proc(input: string) {
	Relation :: enum {
		At,
		Delta,
		Between,
	}

	Rule_At :: struct {
		loc: [2]int,
	}

	Rule_Delta :: struct {
		delta:  [2]int,
		origin: string,
	}

	Rule_Between :: struct {
		a: string,
		b: string,
	}

	Rule :: union {
		Rule_At,
		Rule_Delta,
		Rule_Between,
	}

	rules: map[string]Rule
	locs: map[string][2]int

	find_coordinate :: proc(
		target: string,
		rules: ^map[string]Rule,
		locs: ^map[string][2]int,
	) -> (
		loc: [2]int,
	) {

		rule := rules[target]

		switch r in rule {
		case Rule_At:
			loc = r.loc
		case Rule_Delta:
			if !(r.origin in locs) {locs[r.origin] = find_coordinate(r.origin, rules, locs)}
			loc = locs[r.origin] + r.delta
		case Rule_Between:
			if !(r.b in locs) {locs[r.b] = find_coordinate(r.b, rules, locs)}
			if !(r.a in locs) {locs[r.a] = find_coordinate(r.a, rules, locs)}

			loc = (locs[r.a] + locs[r.b]) / 2
		}

		return loc
	}

	// Parse rules
	input := input
	for line in strings.split_lines_iterator(&input) {
		words := strings.split(line, " ")

		rule: Rule

		switch words[2] {
		case "at":
			loc := strings.split(words[3], ",")
			rule = Rule_At {
				{strconv.parse_int(loc[0], 10) or_else 0, strconv.parse_int(loc[1], 10) or_else 0},
			}
		case "between":
			rule = Rule_Between{words[3], words[5]}
		case:
			loc := strings.split(words[2], ",")
			rule = Rule_Delta {
				{strconv.parse_int(loc[0], 10) or_else 0, strconv.parse_int(loc[1], 10) or_else 0},
				words[4],
			}
		}

		rules[words[0]] = rule
	}

	r1 := find_coordinate("SHOVEL", &rules, &locs)
	r2 := find_coordinate("X", &rules, &locs)
	fmt.printfln("[%d,%d]", r1.x, r1.y)
	fmt.printfln("[%d,%d]", r2.x, r2.y) // Not working
	// Note for P2: I need to apply rules in both directions
}
