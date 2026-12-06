# Orca plugins — Elixir edition

This is the **Elixir edition** of the [Orca](https://github.com/stablyai/orca) plugin catalog: a
fork of [stablyai/orca-plugins](https://github.com/stablyai/orca-plugins) that adds plugins for
Elixir, Phoenix and the BEAM, published under `hongsw`. Everything upstream ships is kept
unchanged, so upstream changes merge cleanly.

## Elixir plugins

| Plugin | Directory | What it adds |
| --- | --- | --- |
| Elixir Language (`hongsw.elixir`) | `plugins/elixir` | Highlighting for `.ex`, `.exs`, `mix.lock`, `.eex`, `.leex`, `.heex`, `.html.eex`; New module, GenServer, ExUnit test and HEEx template entries |

### Standalone repository

Elixir Language is also published on its own at
[hongsw/orca-elixir](https://github.com/hongsw/orca-elixir), which is listed in Orca's community
plugin directory. New releases are made there first. To install it from that repository:

```sh
orca plugin install hongsw/orca-elixir
```

Both sources ship the plugin as `hongsw.elixir`, so Orca keeps one of them installed at a time:
uninstall the copy from this catalog (`orca plugin uninstall hongsw.elixir`) before switching.

### Screenshots

Elixir Language 1.0.0 installed in Orca, with the default dark theme:

| `.ex` (GenServer) | `.exs` (ExUnit test) |
| --- | --- |
| ![counter.ex highlighted in Orca](assets/hongsw-elixir/counter-ex.png) | ![example_test.exs highlighted in Orca](assets/hongsw-elixir/example_test-exs.png) |
| `.ex` (`~H` sigil) | `.heex` (Phoenix template) |
| ![greeting.ex highlighted in Orca](assets/hongsw-elixir/greeting-ex.png) | ![greeting.html.heex highlighted in Orca](assets/hongsw-elixir/greeting-html-heex.png) |

Erlang (`plugins/erlang`) and Gleam (`plugins/gleam`), the other BEAM languages, come from
upstream's official catalog.

### Add this catalog to Orca

In the app:

1. Open **Settings → Plugins → ⋯ → Catalog sources…**.
2. Add the Git URL `https://github.com/hongsw/orca-plugins-elixir.git` with ref `main`.
3. Find **Elixir Language** in Settings → Plugins and install it. It is a `data` plugin (no code
   runs), so it installs in one click. It needs Orca 1.4.246 or later.

From a terminal, with the `orca` CLI:

```sh
orca plugin catalog add https://github.com/hongsw/orca-plugins-elixir.git
# Orca prints an approval fingerprint for this catalog; re-run with it:
orca plugin catalog add https://github.com/hongsw/orca-plugins-elixir.git --approve <fingerprint>
orca plugin install hongsw.elixir
```

Orca refuses to install bytes that differ from the release pinned in `orca-catalog.json`, so
every install matches a reviewed commit of this repository.

Orca accepts plugins under the reserved `stablyai` publisher only from its official catalog, and
refuses a whole catalog that lists them. So `orca-catalog.json` here lists only this fork's
plugins. Upstream's plugins, assets and scripts stay in the tree unchanged so upstream merges
stay simple; install them from Orca's official catalog. When merging upstream, keep this fork's
`orca-catalog.json`, `orca-marketplace.json` and `legacy-v1-only.json`.

### Releasing an Elixir plugin

The workflow is upstream's (see [CONTRIBUTING.md](CONTRIBUTING.md)), with this fork's URL:
plugins in `plugins/` whose catalog `source.url` is
`https://github.com/hongsw/orca-plugins-elixir.git` are released from this repository.
`scripts/release-entry.mjs` accepts both that URL and upstream's, and skips upstream's
`stablyai` plugin directories; `scripts/check-catalog.mjs` skips upstream's `assets/orca-*`
images.

---

## Upstream: Orca plugins

The official plugin catalog for [Orca](https://github.com/stablyai/orca), and the source of the
official plugins. Orca reads the catalog to show the plugins you can install from Settings →
Plugins.

| Path | What it is |
| --- | --- |
| `plugins/<name>/` | Official plugins, one directory each, with its own manifest and licence. |
| `orca-catalog.json` | Read by Orca builds that support catalog format 2. Each release is pinned to an exact commit and file hash. |
| `orca-marketplace.json` | Read by older Orca builds. Frozen: it keeps the original listings, which install from each plugin's old repository, including plugins later dropped from `orca-catalog.json` (such as Orca Navigation Shortcuts). |
| `legacy-v1-only.json` | The ids in `orca-marketplace.json` that the export does not produce. |
| `assets/` | Listing images referenced by releases. |
| `scripts/release-entry.mjs` | Prints and checks the catalog release of every plugin in `plugins/`. |
| `scripts/check-catalog.mjs` | Validates the catalog, every release, images and `orca-marketplace.json`. |
| `tools/import-vscode-theme/` | Converts a VS Code color theme into an Orca theme plugin. See its [README](tools/import-vscode-theme/README.md). |

## Official plugins

| Plugin | Directory | What it adds |
| --- | --- | --- |
| Orca Midnight | `plugins/midnight-theme` | A dark app theme |
| Nord for Orca | `plugins/nord-theme` | A cool, low-contrast app theme |
| Orca OLED | `plugins/oled-theme` | A true-black app theme and terminal theme |
| Dusk & Ember Themes | `plugins/dusk-ember` | A dark and a light app theme, with matching terminal themes |
| GitHub Light for Orca | `plugins/github-light-theme` | A light app theme with matching syntax and terminal colors |
| Solarized Light for Orca | `plugins/solarized-light-theme` | A light app theme with matching syntax and terminal colors |
| Dracula for Orca | `plugins/dracula-theme` | A dark app theme with matching syntax and terminal colors |
| Gruvbox for Orca | `plugins/gruvbox-theme` | Dark and light app themes with matching syntax and terminal colors |
| Orca Minimal Icons | `plugins/minimal-icons` | A monochrome file icon theme |
| Solarized Terminal | `plugins/solarized-terminal` | Solarized Dark terminal colors |
| Gleam Language | `plugins/gleam` | Highlighting for `.gleam` files |
| Prisma Syntax | `plugins/prisma` | Prisma-aware highlighting for `.prisma` files |
| VHDL Syntax | `plugins/vhdl` | Highlighting for `.vhd`, `.vhdl`, `.vho` and `.vht` files |
| VCL Syntax | `plugins/vcl` | Highlighting for Varnish and Fastly `.vcl` files |
| QML Syntax | `plugins/qml` | Highlighting for Qt `.qml` and `qmldir` files |
| Taxi Timesheets Syntax | `plugins/taxi` | Highlighting for Taxi `.tks` timesheets |
| HTTP Request Files | `plugins/http` | Highlighting for `.http` and `.rest` request files |
| systemd Unit Files | `plugins/systemd` | Highlighting for systemd units and Podman Quadlet files |
| Excalidraw | `plugins/excalidraw` | An editor for `.excalidraw` diagrams and `.excalidraw.svg` and `.excalidraw.png` images |
| Word Document Viewer | `plugins/docx` | Read-only `.docx` pages with headers, footers, images and zoom |
| Image Markup | `plugins/image-markup` | Pen, arrow, box and text markup on images, saved editably into the file |
| Multipass VM Recipes | `plugins/multipass-recipes` | Disposable Multipass VM workspaces |

Community plugins live in their authors' own repositories. The catalog can list them, but their
code is not copied here.

- To publish a community plugin or update an official one, see [CONTRIBUTING.md](CONTRIBUTING.md).
- To learn how plugins are reviewed and taken down, see [REVIEW_POLICY.md](REVIEW_POLICY.md).

Every pull request is checked by `.github/workflows/validate-catalog.yml`, which runs Orca's own
validator at a pinned Orca commit.

## Theme covers

The GitHub Light, Solarized Light, Dracula, and Gruvbox covers use the same editor-preview
layout. Their app, syntax, and terminal colors come directly from the plugin JSON files.
With `agent-browser` and Chromium installed, regenerate them with:

```sh
node scripts/render-theme-covers.mjs
```

These are illustrative theme previews, rather than captured Orca sessions.
