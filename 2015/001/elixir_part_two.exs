defmodule Year2015Day1Part2 do
  def run do
    ["example_input.txt", "real_input.txt"]
    |> Enum.map(&Path.join("inputs", &1))
    |> Enum.each(&count_floors/1)
  end

  defp count_floors(file) do
    IO.inspect(file)

    file
    |> File.stream!()
    |> Stream.map(&String.trim/1)
    |> Enum.each(fn line ->
      line
      |> String.graphemes()
      |> Enum.reduce_while({0, 1}, &check_floor/2)
    end)
  end

  defp check_floor(char, {floor, pos}) do
    updated_floor =
      case char do
        "(" -> floor + 1
        ")" -> floor - 1
        _ -> raise("Unknown instruction #{char}")
      end

    if updated_floor == -1 do
      IO.inspect(pos)
      {:halt, {updated_floor, pos}}
    else
      {:cont, {updated_floor, pos + 1}}
    end
  end
end

Year2015Day1Part2.run()