defmodule Year2015Day2Part2 do
  def run do
    ["example_input.txt", "real_input.txt"]
    |> Enum.map(&Path.join("inputs", &1))
    |> Enum.each(&calculate_area/1)
  end

  defp calculate_area(file) do
    file
    |> File.stream!()
    |> Stream.map(&String.trim/1)
    |> Stream.map(&parse_dimensions/1)
    |> Stream.map(&volume_calc/1)
    |> Enum.sum()
    |> IO.inspect()
  end

  defp parse_dimensions(line) do
    line
    |> String.split("x")
    |> Enum.map(&String.to_integer/1)
    |> List.to_tuple()
  end

  defp volume_calc({l, w, h}) do
    volume = l * w * h
    perimeters = [2 * w + 2 * l, 2 * w + 2 * h, 2 * l + 2 * h]

    volume + Enum.min(perimeters)
  end
end

Year2015Day2Part2.run()