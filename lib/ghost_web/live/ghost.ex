defmodule GhostWeb.Ghost do
  use GenServer

  def init(_params) do
    {:ok, %{gx: 8, gy: 7}}
  end

  def handle_call(:tick, _from, %{gx: gx, gy: gy} = state) do
    {
      :reply,
      %{gx: gx, gy: gy},
      state
    }
  end
end
