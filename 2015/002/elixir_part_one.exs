defmodule Year2015Day2Part1 do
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
    |> Stream.map(&area_calc/1)
    |> Enum.sum()
    |> IO.inspect()
  end

  defp parse_dimensions(line) do
    line
    |> String.split("x")
    |> Enum.map(&String.to_integer/1)
    |> List.to_tuple()
  end

  defp area_calc({l, w, h}) do
    sides = [l * w, w * h, h * l]
    surface_area = 2 * Enum.sum(sides)

    surface_area + Enum.min(sides)
  end
end

Year2015Day2Part1.run()