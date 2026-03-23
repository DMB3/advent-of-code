defmodule Year2015Day3Part1 do
  def run do
    ["example_input.txt", "real_input.txt"]
    |> Enum.map(&Path.join("inputs", &1))
    |> Enum.each(&run_santa_run/1)
  end

  defp run_santa_run(file) do
    IO.inspect(file)

    file
    |> File.stream!()
    |> Stream.map(&String.trim/1)
    |> Enum.each(&santa_line/1)
  end

  defp santa_line(line) do
    line
    |> String.graphemes()
    |> Enum.reduce({{0, 0}, MapSet.new([{0, 0}])}, &step/2)
    |> elem(1)
    |> MapSet.size()
    |> IO.inspect()
  end

  defp step(instruction, {{x, y}, seen}) do
    {nx, ny} =
      case instruction do
        "^" -> {x, y + 1}
        "v" -> {x, y - 1}
        "<" -> {x - 1, y}
        ">" -> {x + 1, y}
        _ -> {x, y}
      end

    {{nx, ny}, MapSet.put(seen, {nx, ny})}
  end
end

Year2015Day3Part1.run()