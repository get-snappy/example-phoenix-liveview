defmodule PhoenixLiveviewExampleWeb.Endpoint do
  use Phoenix.Endpoint, otp_app: :phoenix_liveview_example

  @session_options [
    store: :cookie,
    key: "_phoenix_liveview_example_key",
    signing_salt: "snappy_example"
  ]

  socket "/live", Phoenix.LiveView.Socket, websocket: [connect_info: [session: @session_options]]

  plug Plug.Static,
    at: "/",
    from: :phoenix_liveview_example,
    gzip: false,
    only: PhoenixLiveviewExampleWeb.static_paths()

  plug Plug.Parsers,
    parsers: [:urlencoded, :multipart, :json],
    pass: ["*/*"],
    json_decoder: Phoenix.json_library()

  plug Plug.Session, @session_options
  plug PhoenixLiveviewExampleWeb.Router
end
