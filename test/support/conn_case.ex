defmodule PhoenixLiveviewExampleWeb.ConnCase do
  use ExUnit.CaseTemplate

  using do
    quote do
      @endpoint PhoenixLiveviewExampleWeb.Endpoint

      import Plug.Conn
      import Phoenix.ConnTest
      import Phoenix.LiveViewTest
      import ExSnappy
    end
  end

  setup _tags do
    {:ok, conn: Phoenix.ConnTest.build_conn()}
  end
end
