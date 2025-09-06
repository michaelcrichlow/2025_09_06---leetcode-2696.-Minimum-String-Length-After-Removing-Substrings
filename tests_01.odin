package test

import "core:fmt"
import "core:strings"
import p_str "python_string_functions"
print :: fmt.println

main :: proc() {
    print(min_length_01("ABFCACDB")) 
    print(min_length_01("ACBBD")) 

    free_all(context.temp_allocator)
}

// simple, 'first way I thought of' solution
// Average Time in Debug Build:      1449 ns
// Average Time in Optimized Build:   241 ns
min_length :: proc(s: string) -> int {
    _s := s
    ok := false

    for (strings.contains(_s, "AB") || strings.contains(_s, "CD")) {
        if strings.contains(_s, "AB") {
            _s, ok = p_str.replace(_s, "AB", "", -1, context.temp_allocator)
        } else if strings.contains(_s, "CD") {
            _s, ok = p_str.replace(_s, "CD", "", -1, context.temp_allocator)
        }
    }

    return len(_s)
}


// better, more efficient solution
// Average Time in Debug Build:      658 ns
// Average Time in Optimized Build:  157 ns
min_length_01 :: proc(s: string) -> int {
    stack := make([dynamic]rune)
    defer delete(stack)

    top := ' '

    for val in s {
        if len(stack) > 0 {
            top = stack[len(stack) - 1]
            if (top == 'A' && val == 'B') || (top == 'C' && val == 'D') {
                pop(&stack)
                continue
            }
        }
        append(&stack, val)
    }
    res := len(stack)
    return res
}

/*
PYTHON:

def min_length(s: str) -> int:
    stack = []
    for char in s:
        if stack:
            top = stack[-1]
            if (top == 'A' and char == 'B') or (top == 'C' and char == 'D'):
                stack.pop()  # Remove the pair
                continue
        stack.append(char)
    return len(stack)

*/
