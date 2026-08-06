# Flutter/Dart keybindings

The Flutter/Dart integration uses `<leader>q`. The existing configuration uses
`<leader>m` (`<leader>mr`), so that prefix remains unchanged. All mappings below
are buffer-local to Dart buffers and have which-key descriptions.

## Flutter

| Mapping | Action |
| --- | --- |
| `<leader>qfr` | Run the current app |
| `<leader>qfd` | Debug the current app |
| `<leader>qfa` | Attach to an app |
| `<leader>qfq` | Stop the app |
| `<leader>qfh` | Hot reload |
| `<leader>qfH` | Hot restart |
| `<leader>qfR` | Restart the app |
| `<leader>qfD` | Select a device |
| `<leader>qfE` | Select/launch an emulator |
| `<leader>qfS` | Select an FVM SDK |
| `<leader>qfc` | Open the Flutter command menu |
| `<leader>qfl` | Toggle Flutter logs |
| `<leader>qfo` | Toggle the Flutter outline |
| `<leader>qfV` | Start DevTools |
| `<leader>qfv` | Open DevTools |
| `<leader>qfi` | Toggle the widget inspector |
| `<leader>qfP` | Run `flutter pub get` |
| `<leader>qfU` | Run `flutter pub upgrade` |

`FlutterRun` accepts normal Flutter arguments such as `--flavor`, `--target`,
and `--dart-define`. Project-local `.nvim.lua` configurations are also
supported by flutter-tools.

## Debugging

| Mapping | Action |
| --- | --- |
| `<leader>qdc` | Start/continue |
| `<leader>qdP` | Pause |
| `<leader>qdB` | Toggle breakpoint |
| `<leader>qdC` | Conditional breakpoint |
| `<leader>qdL` | Log point |
| `<leader>qdE` | Enable/disable all breakpoints |
| `<leader>qdS` | Exception breakpoint filters |
| `<leader>qdo` | Step over |
| `<leader>qdi` | Step into |
| `<leader>qdO` | Step out |
| `<leader>qdG` | Run to cursor |
| `<leader>qdR` | Restart session |
| `<leader>qdT` | Terminate session |
| `<leader>qdA` | Run last configuration |
| `<leader>qdu` | Toggle DAP UI |
| `<leader>qdw` | Watches |
| `<leader>qdv` | Variables/scopes |
| `<leader>qds` | Stack frames |
| `<leader>qdb` | Breakpoint list |
| `<leader>qdx` | Debug REPL |
| `<leader>qde` | Evaluate expression (normal/visual) |

## Tests

| Mapping | Action |
| --- | --- |
| `<leader>qtn` | Run nearest test |
| `<leader>qtf` | Run current test file |
| `<leader>qta` | Run all project tests |
| `<leader>qtl` | Run the last test again |
| `<leader>qtd` | Debug nearest test |
| `<leader>qtD` | Debug current test file |
| `<leader>qtx` | Stop a test |
| `<leader>qto` | Open test output |
| `<leader>qts` | Toggle test summary |
| `<leader>qtp` | Toggle test output panel |
| `<leader>qtj` | Next failed test |
| `<leader>qtk` | Previous failed test |

## LSP and Flutter refactors

| Mapping | Action |
| --- | --- |
| `<leader>qlh` | Hover documentation |
| `<leader>qls` | Signature help |
| `<leader>qld` / `<leader>qlD` | Definition / declaration |
| `<leader>qlt` | Type definition |
| `<leader>qli` | Implementation |
| `<leader>qlr` | References |
| `<leader>qln` | Rename |
| `<leader>qlf` | Format buffer |
| `<leader>qlF` | Toggle format on save |
| `<leader>qla` | Code actions/assists |
| `<leader>qlA` | Refactor/assist actions |
| `<leader>qlo` | Organize imports |
| `<leader>qlx` | Fix all supported issues |
| `<leader>qlww` | Wrap with widget |
| `<leader>qlwc` / `<leader>qlwp` | Wrap with Center / Padding |
| `<leader>qlwC` | Wrap with Container |
| `<leader>qlwr` / `<leader>qlwl` | Wrap with Row / Column |
| `<leader>qlws` | Wrap with selected widget |
| `<leader>qlex` | Extract widget |
| `<leader>qlem` | Extract method |
| `<leader>qlel` | Extract local variable |
| `<leader>qlxw` | Remove widget |
| `<leader>qlxc` | Convert Stateless/StatefulWidget |
| `<leader>qlmu` / `<leader>qlmd` | Move widget up / down |

## Diagnostics, search, and tasks

| Mapping | Action |
| --- | --- |
| `<leader>qel` | Line diagnostics |
| `<leader>qen` / `<leader>qep` | Next / previous diagnostic |
| `<leader>qeb` / `<leader>qew` | Buffer / workspace diagnostics |
| `<leader>qet` | Toggle the diagnostics list |
| `<leader>qsf` | Find files |
| `<leader>qsg` | Search project text |
| `<leader>qsw` | Search word under cursor |
| `<leader>qsd` / `<leader>qss` | Document / workspace symbols |
| `<leader>qsr` / `<leader>qsi` | References / implementations |
| `<leader>qse` | File explorer (netrw) |
| `<leader>qsb` | Open buffers |
| `<leader>qrc` | `flutter clean` |
| `<leader>qrg` | Build runner/code generation |
| `<leader>qra` | `flutter analyze` |
| `<leader>qrt` | Floating project terminal |

Formatting on save is enabled by default and can be changed with
`vim.g.flutter_format_on_save = false` or `<leader>qlF`.
