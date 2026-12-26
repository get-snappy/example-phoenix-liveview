# Phoenix + LiveView + Get Snappy Example

Demonstrates visual regression testing of a Phoenix + LiveView application using `ex_snappy` and `@get-snappy/cli` with zero browser-based Elixir tests.

## Highlights

- `ConnCase` controller HTML snapshots across desktop, mobile, and dark mode
- `Phoenix.LiveViewTest` interactive state snapshots (initial list, filtered status, detail drawer)
- Sub-second ExUnit execution with `EX_SNAPPY_ENABLED=true`

## Run Locally (No API Key Required)

```bash
mix deps.get
npm install
npx get-snappy install-browsers
npm run snappy:dry-run
```
