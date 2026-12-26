defmodule PhoenixLiveviewExampleWeb.BuildLiveTest do
  use PhoenixLiveviewExampleWeb.ConnCase, async: true

  test "renders builds list, filters by status, and opens detail drawer", %{conn: conn} do
    {:ok, view, html} = live(conn, "/builds")
    assert html =~ "Recent Builds"

    snap(html,
      name: "Builds - All",
      dimensions: [%{width: 1280, height: 720}]
    )

    filtered_html = view |> element("button", "Pending") |> render_click()
    assert filtered_html =~ "b-103"
    refute filtered_html =~ "b-104"

    snap(filtered_html,
      name: "Builds - Filtered Pending",
      dimensions: [%{width: 1280, height: 720}]
    )

    drawer_html = view |> element("button", "Inspect") |> render_click()
    assert drawer_html =~ "Build b-103"

    snap(drawer_html,
      name: "Builds - Detail Drawer",
      dimensions: [%{width: 1280, height: 720}]
    )
  end
end
