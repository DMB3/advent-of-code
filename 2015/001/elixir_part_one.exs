defmodule Year2015Day1Part1 do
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
      |> Enum.reduce(0, &check_floor/2)
      |> IO.inspect()
    end)
  end

  defp check_floor("(", acc), do: acc + 1
  defp check_floor(")", acc), do: acc - 1
  defp check_floor(char, _), do: raise("Unknown instruction #{char}")
end

Year2015Day1Part1.run()