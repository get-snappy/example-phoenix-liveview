import Config

config :phoenix_liveview_example, PhoenixLiveviewExampleWeb.Endpoint,
  http: [ip: {127, 0, 0, 1}, port: 4002],
  server: false

config :logger, level: :warning

config :ex_snappy,
  enabled: System.get_env("EX_SNAPPY_ENABLED") == "true",
  layout: {PhoenixLiveviewExampleWeb.Layouts, :root},
  on_error: :raise
