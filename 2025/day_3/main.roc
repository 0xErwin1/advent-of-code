app [main!] {
    pf: platform "https://github.com/roc-lang/basic-cli/releases/download/0.20.0/X73hGh05nNTkDHU06FHC0YfFaQB1pimX7gncRcao5mU.tar.br",
}

import pf.Stdout
import pf.File

main! = |_args|
    when File.read_utf8!("input.txt") is
        Ok(content) ->
            lines = Str.split_on(content, "\n")
            total = List.walk(
                lines,
                0u64,
                |acc, line|
                    trimmed = Str.trim(line)
                    if Str.is_empty(trimmed) then
                        acc
                    else
                        acc + Num.to_u64(max_joltage(trimmed)),
            )
            Stdout.line!("Part 1: ${Num.to_str(total)}")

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
