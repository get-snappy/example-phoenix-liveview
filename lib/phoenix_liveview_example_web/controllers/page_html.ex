defmodule PhoenixLiveviewExampleWeb.PageHTML do
  use PhoenixLiveviewExampleWeb, :html

  def home(assigns) do
    ~H"""
    <section class="hero">
      <span class="pill">Phoenix + LiveView + ex_snappy</span>
      <h1>Visual Regression for LiveView without a Browser Test Suite</h1>
      <p class="subtitle">
        Capture server-rendered HTML from <code>ConnCase</code> and <code>Phoenix.LiveViewTest</code>
        and render pixel-accurate screenshots in Chromium via Get Snappy.
      </p>
      <div class="stats">
        <div class="stat-card">
          <div class="stat-label">Test Runtime</div>
          <div class="stat-value">0.4s</div>
        </div>
        <div class="stat-card">
          <div class="stat-label">Snapshots</div>
          <div class="stat-value">142</div>
        </div>
        <div class="stat-card">
          <div class="stat-label">Flake Rate</div>
          <div class="stat-value">0.0%</div>
        </div>
      </div>
    </section>
    """
  end
end
