# Elixir Language

Highlights Elixir source (`.ex`, `.exs`, `mix.lock`), Embedded Elixir templates (`.eex`, `.leex`)
and Phoenix HTML templates (`.heex`, `.html.eex`, `.html.leex`): modules, functions, atoms,
sigils (including `~H` HEEx sigils inside `.ex` files), module attributes, documentation
heredocs and `<%= %>` / `{...}` interpolation.

Orca colours `.ex` and `.exs` with a basic built-in Elixir grammar and shows `.heex` and `.eex`
files without colours. From Orca 1.4.246, an enabled plugin syntax takes precedence, so while
this plugin is on these files use the full TextMate grammar.

It also adds four entries to the tab bar **+** menu and the command palette:

| Entry | Creates |
| --- | --- |
| New Elixir module | A module with `@moduledoc`, a doctest-friendly `@doc` and a `@spec` |
| New Elixir GenServer | A supervised counter GenServer with client API and `@impl` callbacks |
| New ExUnit test | An `async: true` ExUnit case with `doctest` and a `describe` block |
| New HEEx template | A Phoenix template with `:if`, `:for`, `{...}` interpolation and `<.link>` |

The TextMate grammars are from
[elixir-lsp/vscode-elixir-ls](https://github.com/elixir-lsp/vscode-elixir-ls) at commit
`72c89d1cc38e9e4a4c54d6715e4372338df976e7` (`syntaxes/elixir.json`, `eex.json` and
`html-eex.json`), unchanged. Their MIT license is included as `syntaxes/elixir-ls-LICENSE.txt`.
The HTML grammar they embed (`text.html.basic`) is not part of this plugin, so plain HTML tags in
`.heex` files stay uncoloured while the Elixir inside them is highlighted.
