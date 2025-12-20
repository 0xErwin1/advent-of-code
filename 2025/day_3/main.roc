app [main!] {
    pf: platform "https://github.com/roc-lang/basic-cli/releases/download/0.20.0/X73hGh05nNTkDHU06FHC0YfFaQB1pimX7gncRcao5mU.tar.br",
}

import pf.Stdout
import pf.File

main! = |_args|
    when File.read_utf8!("input.txt") is
        Ok(content) ->
            lines = Str.split_on(content, "\n")

            total1 = List.walk(
                lines,
                0u64,
                |acc, line|
                    trimmed = Str.trim(line)
                    if Str.is_empty(trimmed) then
                        acc
                    else
                        acc + Num.to_u64(max_joltage(trimmed)),
            )

            total2 = List.walk(
                lines,
                0u128,
                |acc, line|
                    trimmed = Str.trim(line)
                    if Str.is_empty(trimmed) then
                        acc
                    else
                        acc + max_joltage_12(trimmed),
            )

            Stdout.line!("Part 1: ${Num.to_str(total1)}")?
            Stdout.line!("Part 2: ${Num.to_str(total2)}")

        Err(_) ->
            Stdout.line!("Error leyendo input.txt")

max_joltage : Str -> U8
max_joltage = |line|
    bytes = Str.to_utf8(line)
    rev = List.reverse(bytes)

    state0 = { started: Bool.false, maxRight: 0u8, best: 0u8 }

    state =
        List.walk(
            rev,
            state0,
            |st, b|
                d = b - '0'

                if st.started == Bool.false then
                    { st & started: Bool.true, maxRight: d }
                else
                    candidate = (d * 10u8) + st.maxRight

                    newBest = if candidate > st.best then candidate else st.best

                    newMaxRight = if d > st.maxRight then d else st.maxRight

                    { st & best: newBest, maxRight: newMaxRight },
        )

    state.best

max_joltage_12 : Str -> U128
max_joltage_12 = |line|
    bytes = Str.to_utf8(line)
    n = List.len(bytes)
    k = 12u64

    selected = select_k_digits(bytes, 0, k, n)

    List.walk(
        selected,
        0u128,
        |acc, d|
            acc * 10 + Num.to_u128(d),
    )

select_k_digits : List U8, U64, U64, U64 -> List U8
select_k_digits = |bytes, start, remaining, n|
    if remaining == 0 then
        []
    else
        end = n - remaining # last valid index to pick from

        best = find_best_in_range(bytes, start, end)

        next_digit =
            when List.get(bytes, best.idx) is
                Ok(b) -> b - '0'
                Err(_) -> 0

        rest = select_k_digits(bytes, best.idx + 1, remaining - 1, n)

        List.prepend(rest, next_digit)

find_best_in_range : List U8, U64, U64 -> { idx : U64, val : U8 }
find_best_in_range = |bytes, start, end|
    List.walk_with_index(
        bytes,
        { idx: start, val: 0u8 },
        |best, b, i|
            if i >= start and i <= end then
                d = b - '0'
                if d > best.val then
                    { idx: i, val: d }
                else
                    best
            else
                best,
    )
