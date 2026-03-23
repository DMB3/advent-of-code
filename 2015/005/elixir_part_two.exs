defmodule Year2015Day5Part2 do
  def is_nice(str) do
    has_pair_twice?(str, %{}, 0) and has_repeat_with_gap?(str)
  end

  # Detects any pair that appears twice without overlapping
  defp has_pair_twice?(<<a, b, rest::binary>>, seen, index) do
    pair = <<a, b>>

    case Map.get(seen, pair) do
      nil ->
        has_pair_twice?(<<b, rest::binary>>, Map.put(seen, pair, index), index + 1)

      prev_index ->
        if index - prev_index > 1 do
          true
        else
          has_pair_twice?(<<b, rest::binary>>, seen, index + 1)
        end
    end
  end

  defp has_pair_twice?(_, _, _), do: false

  # Detects xyx pattern
  defp has_repeat_with_gap?(<<a, _, a, _::binary>>), do: true
  defp has_repeat_with_gap?(<<_, rest::binary>>), do: has_repeat_with_gap?(rest)
  defp has_repeat_with_gap?(_), do: false

  def run do
    ["inputs/example_input.txt", "inputs/real_input.txt"]
    |> Enum.each(fn path ->
      count =
        path
        |> File.stream!()
        |> Stream.map(&String.trim/1)
        |> Enum.count(&is_nice/1)

      IO.puts(count)
    end)
  end
end

Year2015Day5Part2.run()
