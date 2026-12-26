defmodule PhoenixLiveviewExampleWeb.PageController do
  use PhoenixLiveviewExampleWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
