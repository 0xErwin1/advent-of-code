defmodule Day2 do
  defp invalid?(n) do
    s = Integer.to_string(n)
    len = String.length(s)

    if rem(len, 2) == 1 do
      false
    else
      half = div(len, 2)
      {first, second} = String.split_at(s, half)
      first == second
    end
  end

  defp invalid_part2?(n) do
    s = Integer.to_string(n)
    len = String.length(s)

    if len < 2 do
      false
    else
      1..div(len, 2)
      |> Enum.any?(fn k ->
        if rem(len, k) == 0 do
          pattern = String.slice(s, 0, k)
          repeat_count = div(len, k)
          String.duplicate(pattern, repeat_count) == s
        else
          false
        end
      end)
    end
  end

  defp parse_ranges(line) do
    line
    |> String.split(",", trim: true)
    |> Enum.map(fn range ->
      [a, b] = String.split(range, "-", parts: 2)
      {String.to_integer(a), String.to_integer(b)}
    end)
  end

  def run_part1(input_file \\ "input.txt") do
    line =
      input_file
      |> File.read!()
      |> String.trim()

    ranges = parse_ranges(line)

    invalid_ids =
      for {start_id, end_id} <- ranges,
          id <- start_id..end_id,
          invalid?(id) do
        id
      end

    sum = Enum.sum(invalid_ids)

    IO.puts("Total sum of invalid IDs: #{sum}")
  end

  def run_part2(input_file \\ "input.txt") do
    line =
      input_file
      |> File.read!()
      |> String.trim()

    ranges = parse_ranges(line)

    invalid_ids =
      for {start_id, end_id} <- ranges,
          id <- start_id..end_id,
          invalid_part2?(id) do
        id
      end

    sum = Enum.sum(invalid_ids)

    IO.puts("Total sum of invalid IDs, Part 2: #{sum}")
  end
end

Day2.run_part1()
Day2.run_part2()
