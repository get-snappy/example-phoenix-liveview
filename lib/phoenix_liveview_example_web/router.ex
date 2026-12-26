defmodule PhoenixLiveviewExampleWeb.Router do
  use PhoenixLiveviewExampleWeb, :router

  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug :fetch_live_flash
    plug :put_root_layout, html: {PhoenixLiveviewExampleWeb.Layouts, :root}
    plug :protect_from_forgery
    plug :put_secure_browser_headers
  end

  scope "/", PhoenixLiveviewExampleWeb do
    pipe_through :browser

    get "/", PageController, :home
    live "/builds", BuildLive, :index
  end
end
