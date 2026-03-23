defmodule Year2015Day3Part2 do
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
    |> Enum.reduce({{0, 0}, {0, 0}, MapSet.new([{0, 0}]), true}, &step/2)
    |> elem(1)
    |> MapSet.size()
    |> IO.inspect()
  end

  defp step(instruction, {{santa_x, santa_y}, {robot_x, robot_y}, seen, santa_turn}) do
    {nx, ny} =
      case santa_turn do
        true ->
          case instruction do
            "^" -> {santa_x, santa_y + 1}
            "v" -> {santa_x, santa_y - 1}
            "<" -> {santa_x - 1, santa_y}
            ">" -> {santa_x + 1, santa_y}
            _ -> {santa_x, santa_y}
          end
        false ->
          case instruction do
            "^" -> {robot_x, robot_y + 1}
            "v" -> {robot_x, robot_y - 1}
            "<" -> {robot_x - 1, robot_y}
            ">" -> {robot_x + 1, robot_y}
            _ -> {robot_x, robot_y}
          end
      end

    {{nx, ny}, MapSet.put(seen, {nx, ny})}
  end
end

Year2015Day3Part2.run()