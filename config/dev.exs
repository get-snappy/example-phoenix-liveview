import Config

config :phoenix_liveview_example, PhoenixLiveviewExampleWeb.Endpoint,
  http: [ip: {127, 0, 0, 1}, port: 4000],
  debug_errors: true
