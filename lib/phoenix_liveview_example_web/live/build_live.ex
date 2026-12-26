defmodule PhoenixLiveviewExampleWeb.BuildLive do
  use PhoenixLiveviewExampleWeb, :live_view

  @builds [
    %{id: "b-104", branch: "main", commit: "a1b2c3d", snapshots: 36, status: "approved"},
    %{id: "b-103", branch: "feat/live-nav", commit: "e4f5a6b", snapshots: 14, status: "pending"},
    %{id: "b-102", branch: "fix/card-padding", commit: "c7d8e9f", snapshots: 9, status: "failed"}
  ]

  @impl true
  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(:status_filter, "all")
     |> assign(:selected_build, nil)
     |> assign(:builds, @builds)}
  end

  @impl true
  def handle_event("filter", %{"status" => status}, socket) do
    builds =
      case status do
        "all" -> @builds
        other -> Enum.filter(@builds, &(&1.status == other))
      end

    {:noreply, assign(socket, status_filter: status, builds: builds, selected_build: nil)}
  end

  def handle_event("inspect", %{"id" => id}, socket) do
    build = Enum.find(@builds, &(&1.id == id))
    {:noreply, assign(socket, :selected_build, build)}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <div class="header-row">
      <div>
        <h1>Recent Builds</h1>
        <p class="subtitle">Interactive LiveView states captured with <code>ExSnappy.snap/2</code>.</p>
      </div>
      <div class="filter-group" role="group" aria-label="Filter by status">
        <button
          :for={status <- ["all", "approved", "pending", "failed"]}
          type="button"
          phx-click="filter"
          phx-value-status={status}
          class={["filter-btn", @status_filter == status && "filter-btn--active"]}
        >
          {String.capitalize(status)}
        </button>
      </div>
    </div>

    <div class="card">
      <table>
        <thead>
          <tr>
            <th>Build</th>
            <th>Branch</th>
            <th>Commit</th>
            <th>Snapshots</th>
            <th>Status</th>
            <th></th>
          </tr>
        </thead>
        <tbody>
          <tr :for={build <- @builds}>
            <td><strong>{build.id}</strong></td>
            <td><code>{build.branch}</code></td>
            <td><code>{build.commit}</code></td>
            <td>{build.snapshots}</td>
            <td><span class={"badge badge--#{build.status}"}>{String.capitalize(build.status)}</span></td>
            <td>
              <button type="button" class="link-btn" phx-click="inspect" phx-value-id={build.id}>
                Inspect
              </button>
            </td>
          </tr>
        </tbody>
      </table>
    </div>

    <div :if={@selected_build} class="drawer" role="region" aria-label="Build details">
      <h2>Build {@selected_build.id}</h2>
      <p>
        Branch <code>{@selected_build.branch}</code> at commit <code>{@selected_build.commit}</code>
        captured <strong>{@selected_build.snapshots} snapshots</strong>.
      </p>
    </div>
    """
  end
end
