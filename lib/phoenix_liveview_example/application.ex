defmodule PhoenixLiveviewExample.Application do
  use Application

  @impl true
  def start(_type, _args) do
    children = [
      {Phoenix.PubSub, name: PhoenixLiveviewExample.PubSub},
      PhoenixLiveviewExampleWeb.Endpoint
    ]

    Supervisor.start_link(children,
      strategy: :one_for_one,
      name: PhoenixLiveviewExample.Supervisor
    )
  end
end
