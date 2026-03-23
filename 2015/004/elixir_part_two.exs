defmodule Year2015Day4Part2 do
  def run do
    ["example_input.txt", "real_input.txt"]
    |> Enum.map(&Path.join("inputs", &1))
    |> Enum.each(&do_code_stuff/1)
  end

  defp do_code_stuff(file) do
    IO.inspect(file)

    file
    |> File.stream!()
    |> Stream.map(&String.trim/1)
    |> Enum.each(&hash_stuff/1)
  end

  defp hash_stuff(prefix) do
    Stream.iterate(0, &(&1 + 1))
    |> Stream.map(fn n -> {n, hash(prefix, n)} end)
    |> Enum.find(fn {_n, digest} -> String.starts_with?(digest, "000000") end)
    |> print_result(prefix)
  end

  defp hash(prefix, n) do
    :crypto.hash(:md5, "#{prefix}#{n}")
    |> Base.encode16(case: :lower)
  end

  defp print_result({n, digest}, prefix) do
    IO.inspect("#{prefix} #{n} #{digest}")
  end
end

Year2015Day4Part2.run()