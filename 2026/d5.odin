package aoc2026

import "core:fmt"
import "core:strconv"
import "core:strings"

d5 :: proc(input: string) {
	Operand :: enum {
		App,
		Mul,
		Div,
		Rep,
		Oct,
		Bak,
	}
	Op :: struct {
		op:   Operand,
		val1: int,
		val2: int,
	}
	u8_to_int :: proc(c: u8) -> (n: int) {
		return int(c - '0')
	}

	ops := make([dynamic]Op)

	input := strings.split(input, " ")

	for line in input {
		button := strings.trim(line, "[]\r\t\n")
		op := Op{}
		if int(button[0]) >= '0' && int(button[0]) <= '9' {
			op =
				len(button) == 1 ? {.App, u8_to_int(button[0]), 0} : {.Rep, u8_to_int(button[0]), u8_to_int(button[3])}
		} else {
			switch button[0] {
			case '*':
				op = {.Mul, int(button[1] - '0'), 0}
			case '/':
				op = {.Div, int(button[1] - '0'), 0}
			case 'o':
				op.op = .Oct
			case 'b':
				op.op = .Bak
			}
		}
		append(&ops, op)
	}

	apply_op :: proc(state: int, op: Op) -> (new_state: int) {
		switch op.op {
		case .App:
			new_state = state == 0 ? op.val1 : state * 10 + op.val1
		case .Mul:
			new_state = state * op.val1
		case .Div:
			new_state = state / op.val1
		case .Rep:
			replaced, _ := strings.replace_all(
				fmt.tprint(state),
				fmt.tprint(op.val1),
				fmt.tprint(op.val2),
			)
			new_state, _ = strconv.parse_int(replaced, 10)
		case .Oct:
			new_state, _ = strconv.parse_int(fmt.tprintf("%o", state), 10)
		case .Bak:
			new_state = state / 10
		}
		return new_state
	}

	N := len(input)
	r := 0
	seen: map[int]bool
	for i in 0 ..< N {
		state0 := apply_op(0, ops[i])
		for j in 0 ..< N {
			state1 := apply_op(state0, ops[j])
			for k in 0 ..< N {
				state2 := apply_op(state1, ops[k])
				if !(state2 in seen) {
					seen[state2] = true
					r += state2
				}
			}
		}
	}
	fmt.println(r)
}
