defmodule PhoenixLiveviewExampleWeb.Layouts do
  use PhoenixLiveviewExampleWeb, :html

  def root(assigns) do
    ~H"""
    <!DOCTYPE html>
    <html lang="en">
      <head>
        <meta charset="utf-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1" />
        <title>Phoenix LiveView + Get Snappy Example</title>
        <link rel="stylesheet" href="/assets/app.css" />
      </head>
      <body>
        {@inner_content}
      </body>
    </html>
    """
  end

  def app(assigns) do
    ~H"""
    <header class="topbar">
      <div class="topbar-inner">
        <a href="/" class="brand">Snappy LiveView</a>
        <nav class="nav">
          <a href="/">Overview</a>
          <a href="/builds">Builds</a>
        </nav>
      </div>
    </header>
    <main class="container">
      {@inner_content}
    </main>
    """
  end
end
