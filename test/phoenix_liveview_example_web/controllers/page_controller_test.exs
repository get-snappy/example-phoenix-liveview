defmodule PhoenixLiveviewExampleWeb.PageControllerTest do
  use PhoenixLiveviewExampleWeb.ConnCase, async: true

  test "GET / renders overview hero across desktop and mobile", %{conn: conn} do
    conn = get(conn, "/")
    html = html_response(conn, 200)
    assert html =~ "Visual Regression for LiveView"

    snap(html,
      name: "Home - Responsive",
      dimensions: [
        %{width: 1280, height: 720},
        %{width: 375, height: 812}
      ]
    )

    snap(html,
      name: "Home - Dark Mode",
      dimensions: [%{width: 1280, height: 720}],
      playwright_options: %{dark_mode: true}
    )
  end
end
