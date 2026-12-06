defmodule MyApp.Example do
  @moduledoc """
  Documentation for `MyApp.Example`.
  """

  @doc """
  Says hello.

  ## Examples

      iex> MyApp.Example.hello(:world)
      "Hello, world!"

  """
  @spec hello(atom() | String.t()) :: String.t()
  def hello(name), do: "Hello, #{name}!"
end
