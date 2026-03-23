defmodule Year2015Day5Part1 do
  def run do
    ["example_input.txt", "real_input.txt"]
    |> Enum.map(&Path.join("inputs", &1))
    |> Enum.each(&process_file/1)
  end

  defp process_file(file) do
    file
    |> File.stream!()
    |> Stream.map(&String.trim/1)
    |> Stream.filter(&nice?/1)
    |> Enum.count()
    |> IO.inspect()
  end

  defp nice?(str) do
    no_forbidden?(str) and
      enough_vowels?(str) and
      has_double_letter?(str)
  end

  defp no_forbidden?(str) do
    ["ab", "cd", "pq", "xy"]
    |> Enum.all?(fn forbidden -> not String.contains?(str, forbidden) end)
  end

  defp enough_vowels?(str) do
    str
    |> String.graphemes()
    |> Enum.count(&(&1 in ~w(a e i o u A E I O U)))
    |> Kernel.>=(3)
  end

  defp has_double_letter?(str) do
    str
    |> String.graphemes()
    |> Enum.chunk_every(2, 1, :discard)
    |> Enum.any?(fn [a, b] -> a == b end)
  end
end

Year2015Day5Part1.run()
