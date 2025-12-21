app [main!] {
    pf: platform "https://github.com/roc-lang/basic-cli/releases/download/0.20.0/X73hGh05nNTkDHU06FHC0YfFaQB1pimX7gncRcao5mU.tar.br",
}

import pf.Stdout
import pf.File

main! = |_args|
    when File.read_utf8!("input.txt") is
        Ok(content) ->
            grid = parse_grid(content)
            count1 = count_accessible(grid)
            count2 = simulate_removal(grid, 0)
            Stdout.line!("Part 1: ${Num.to_str(count1)}")?
            Stdout.line!("Part 2: ${Num.to_str(count2)}")

        Err(_) ->
            Stdout.line!("Error leyendo input.txt")

parse_grid : Str -> List (List U8)
parse_grid = |content|
    lines = Str.split_on(content, "\n")
    List.keep_if(lines, |line| Bool.not(Str.is_empty(Str.trim(line))))
    |> List.map(|line| Str.to_utf8(line))

count_accessible : List (List U8) -> U64
count_accessible = |grid|
    height = List.len(grid)

    List.walk_with_index(
        grid,
        0u64,
        |acc, row, y|
            width = List.len(row)
            List.walk_with_index(
                row,
                acc,
                |inner_acc, cell, x|
                    if cell == '@' then
                        neighbors = count_neighbors(grid, x, y, width, height)
                        if neighbors < 4 then
                            inner_acc + 1
                        else
                            inner_acc
                    else
                        inner_acc,
            ),
    )

simulate_removal : List (List U8), U64 -> U64
simulate_removal = |grid, total_removed|
    height = List.len(grid)
    accessible = find_accessible(grid, height)

    if List.is_empty(accessible) then
        total_removed
    else
        new_grid = remove_rolls(grid, accessible)
        removed_count = List.len(accessible)
        simulate_removal(new_grid, total_removed + removed_count)

find_accessible : List (List U8), U64 -> List (U64, U64)
find_accessible = |grid, height|
    List.walk_with_index(
        grid,
        [],
        |acc, row, y|
            width = List.len(row)
            List.walk_with_index(
                row,
                acc,
                |inner_acc, cell, x|
                    if cell == '@' then
                        neighbors = count_neighbors(grid, x, y, width, height)
                        if neighbors < 4 then
                            List.append(inner_acc, (x, y))
                        else
                            inner_acc
                    else
                        inner_acc,
            ),
    )

remove_rolls : List (List U8), List (U64, U64) -> List (List U8)
remove_rolls = |grid, positions|
    List.walk(
        positions,
        grid,
        |g, (x, y)|
            when List.get(g, y) is
                Ok(row) ->
                    new_row = List.set(row, x, '.')
                    List.set(g, y, new_row)

                Err(_) -> g,
    )

count_neighbors : List (List U8), U64, U64, U64, U64 -> U64
count_neighbors = |grid, x, y, width, height|
    dirs = [
        (-1, -1),
        (0, -1),
        (1, -1),
        (-1, 0),
        (1, 0),
        (-1, 1),
        (0, 1),
        (1, 1),
    ]

    List.walk(
        dirs,
        0u64,
        |count, (dx, dy)|
            nx = Num.to_i64(x) + dx
            ny = Num.to_i64(y) + dy

            if nx >= 0 and ny >= 0 and Num.to_u64(nx) < width and Num.to_u64(ny) < height then
                when List.get(grid, Num.to_u64(ny)) is
                    Ok(row) ->
                        when List.get(row, Num.to_u64(nx)) is
                            Ok(cell) ->
                                if cell == '@' then
                                    count + 1
                                else
                                    count

                            Err(_) -> count

                    Err(_) -> count
            else
                count,
    )
