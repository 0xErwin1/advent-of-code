defmodule Day1 do
  @dial_size 100
  @start_pos 50

  def run(input_file \\ "input.txt") do
    input_file
    |> File.read!()
    |> String.split("\n", trim: true)
    |> Enum.reduce({@start_pos, 0}, fn line, {pos, total} ->
      case Regex.run(~r/^([RL])(\d+)$/, line) do
        [_, dir, moves_str] ->
          moves = String.to_integer(moves_str)
          new_pos = move(pos, dir, moves)

          new_total =
            if new_pos == 0 do
              total + 1
            else
              total
            end

          {new_pos, new_total}

        _ ->
          {pos, total}
      end
    end)
    |> then(fn {_pos, total} ->
      IO.puts("Part 1: #{total}")
      total
    end)
  end

  defp move(position, "L", moves), do: wrap(position - moves)
  defp move(position, "R", moves), do: wrap(position + moves)

  defp wrap(n) do
    rem(n, @dial_size)
    |> case do
      x when x < 0 -> x + @dial_size
      x -> x
    end
  end
end

Day1.run()
