import Config

config :phoenix_liveview_example, PhoenixLiveviewExampleWeb.Endpoint,
  url: [host: "localhost"],
  adapter: Bandit.PhoenixAdapter,
  render_errors: [
    formats: [html: PhoenixLiveviewExampleWeb.ErrorHTML],
    layout: false
  ],
  pubsub_server: PhoenixLiveviewExample.PubSub,
  live_view: [signing_salt: "snappy_example_salt"],
  secret_key_base:
    "snappy-phoenix-liveview-example-secret-key-base-0123456789abcdefghijklmnopqrstuvwxyz"

config :phoenix, :json_library, Jason

import_config "#{config_env()}.exs"
