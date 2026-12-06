defmodule MyApp.Counter do
  @moduledoc """
  A minimal GenServer that keeps a counter.

  Add it to your supervision tree:

      children = [
        {MyApp.Counter, 0}
      ]
  """
  use GenServer

  # Client API

  @spec start_link(integer()) :: GenServer.on_start()
  def start_link(initial \\ 0) when is_integer(initial) do
    GenServer.start_link(__MODULE__, initial, name: __MODULE__)
  end

  @spec increment() :: :ok
  def increment, do: GenServer.cast(__MODULE__, :increment)

  @spec value() :: integer()
  def value, do: GenServer.call(__MODULE__, :value)

  # Server callbacks

  @impl true
  def init(initial), do: {:ok, initial}

  @impl true
  def handle_cast(:increment, count), do: {:noreply, count + 1}

  @impl true
  def handle_call(:value, _from, count), do: {:reply, count, count}
end
