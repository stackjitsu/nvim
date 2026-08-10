# Neovim Motions and Keybinds

This document describes the motions and keybinds in this config.

Leader key: `<Space>`

Practice file:

```vim
:e ~/.config/nvim/VIM_MOTION_PRACTICE.md
```

Use that file to drill motions safely without editing real code.

---

## Essential modes

| Key | What it does | Example scenario |
|---|---|---|
| `i` | Insert before cursor | Start typing text where the cursor is. |
| `a` | Insert after cursor | Add text after the current character. |
| `o` | New line below and insert | Add a new line under the current line. |
| `O` | New line above and insert | Add an import above the current line. |
| `<Esc>` | Return to normal mode | Stop editing and go back to movement mode. |
| `v` | Visual select characters | Select part of a line to copy/delete. |
| `V` | Visual select whole lines | Select several full lines. |
| `<C-v>` | Visual block mode | Edit multiple columns/lines at once. |

---

## Basic movement motions

This config uses a **capital WASD movement layer**. Lowercase Vim keys still keep their normal behavior.

Keyboard shapes:

```text
Classic Vim hjkl:           Your capital WASD layer:

      k                           W
  h   j   l                   A   S   D
left down right             left down right
      up                          up
```

Hand-position note:

- `hjkl` is the classic right-hand home-row cluster. Your right index finger rests on `j`.
- `WASD` is the familiar left-hand gaming cluster.
- In your config, both clusters can move, but capital `W/A/S/D` are the preferred gaming-style layer.

| Key | What it does | Example scenario |
|---|---|---|
| `W` | Move up, like default `k` | Game-style upward movement. |
| `A` | Move left, like default `h` | Game-style left movement. |
| `S` | Move down, like default `j` | Game-style downward movement. |
| `D` | Move right, like default `l` | Game-style right movement. |
| `h` | Move left | Backup/default left movement. |
| `j` | Move down | Backup/default down movement. |
| `k` | Move up | Backup/default up movement. |
| `l` | Move right | Backup/default right movement. |
| `{number}W` | Move up multiple lines | `5W` moves up 5 lines. |
| `{number}S` | Move down multiple lines | `5S` moves down 5 lines. |
| `{number}A` | Move left multiple chars | `10A` moves left 10 characters. |
| `{number}D` | Move right multiple chars | `10D` moves right 10 characters. |
| `w` | Jump to next word start | Move through identifiers quickly. |
| `b` | Jump to previous word start | Go back to the previous variable. |
| `e` | Jump to word end | Move to the end of a word before changing it. |
| `0` | Start of line | Jump to column 1. |
| `^` | First non-blank character | Jump to code indentation. |
| `$` | End of line | Append or delete to line end. |
| `gg` | Top of file | Jump to the first line. |
| `G` | Bottom of file | Jump to the last line. |
| `{number}G` | Go to line number | `42G` jumps to line 42. |
| `%` | Jump matching bracket/paren | Move between `{` and `}`. |

### Preserved original capital commands

Because capital `W/A/S/D` are now movement keys, their original Vim actions are available under `<leader>m...`:

| Key | Original command preserved |
|---|---|
| `<leader>mW` | Original `W`: jump to next WORD |
| `<leader>mA` | Original `A`: append at end of line |
| `<leader>mS` | Original `S`: substitute whole line |
| `<leader>mD` | Original `D`: delete to end of line |

The capital WASD movement mappings work in normal, visual/select, and operator-pending modes. For example, `dW` now deletes upward because `W` acts like `k`; use `<leader>mW` when you specifically need the original WORD motion.

---

## Screen/page movement

These are customized to keep the cursor centered.

| Key | What it does | Example scenario |
|---|---|---|
| `<C-d>` | Half-page down, then center cursor | Scroll down while keeping context visible. |
| `<C-u>` | Half-page up, then center cursor | Scroll up while keeping context visible. |
| `zz` | Center current line | Recenter after a jump. |

---

## Search motions

| Key | What it does | Example scenario |
|---|---|---|
| `/text` | Search forward for `text` | `/main` finds the next `main`. |
| `?text` | Search backward for `text` | `?TODO` finds previous TODO. |
| `n` | Next search result, centered | Continue search and center match. |
| `N` | Previous search result, centered | Go back to previous search match. |
| `*` | Search word under cursor forward | Find next use of current variable. |
| `#` | Search word under cursor backward | Find previous use of current variable. |

Config notes:

- `ignorecase = true`
- `smartcase = true`
- `incsearch = true`
- `hlsearch = false`

So `/foo` is case-insensitive, but `/Foo` becomes case-sensitive.

---

## Character-find motions

| Key | What it does | Example scenario |
|---|---|---|
| `f<char>` | Move forward onto char | `f)` jumps to next `)`. |
| `F<char>` | Move backward onto char | `F.` jumps back to previous dot. |
| `t<char>` | Move forward before char | `t,` stops before next comma. |
| `T<char>` | Move backward after char | `T(` stops after previous `(`. |
| `;` | Repeat last `f/F/t/T` | Keep moving to next comma. |
| `,` | Repeat last `f/F/t/T` backward | Go to previous match. |

Example: change everything until next comma:

```vim
ct,
```

---

## Editing operators with motions

Vim combines operators with motions.

| Command | What it does | Example scenario |
|---|---|---|
| `dw` | Delete word | Delete current word. |
| `cw` | Change word | Replace current word. |
| `ciw` | Change inner word | Rename the word under cursor. |
| `diw` | Delete inner word | Remove current word. |
| `ci"` | Change inside quotes | Replace string contents. |
| `ci(` | Change inside parentheses | Replace function arguments. |
| `da{` | Delete around braces | Delete a whole block including braces. |
| `y$` | Yank to end of line | Copy the rest of the line. |
| `dG` | Delete to end of file | Remove everything below cursor. |
| `gg=G` | Format/indent whole file | Reindent the file. |

---

## Configured editing keybinds

| Key | Mode | What it does | Example scenario |
|---|---|---|---|
| `J` | Normal | Join line below, preserve cursor mark | Join wrapped code lines without losing place. |
| `J` | Visual | Move selected lines down | Move a function block lower. |
| `K` | Visual | Move selected lines up | Move selected imports upward. |
| `<leader>p` | Visual | Paste over selection without replacing clipboard | Replace selected text while keeping copied text. |
| `<leader>y` | Normal/Visual | Yank to system clipboard | Copy code to paste outside Neovim. |
| `<leader>Y` | Normal | Yank line to system clipboard | Copy whole current line externally. |
| `<leader>d` | Normal/Visual | Delete without yanking | Delete text without overwriting clipboard. |
| `<C-c>` | Insert | Escape insert mode | Alternative to `<Esc>`. |
| `Q` | Normal | Disabled | Prevent accidental Ex mode. |
| `<leader>s` | Normal | Substitute word under cursor globally in file | Rename a repeated word manually. |
| `<leader>x` | Normal | `chmod +x` current file | Make a script executable. |

---

## Files, explorer, and directories

| Key/Command | What it does | Example scenario |
|---|---|---|
| `<leader>pv` | Toggle NvimTree | Open/close file tree. |
| `<leader>o` | Open Oil file manager | Edit files/directories like a buffer. |
| `:Oil` | Open Oil manually | Browse current directory. |
| `:pwd` | Print current working directory | Check which project Neovim is in. |
| `:cd path` | Change global working directory | `:cd ~/projects/app` changes project dir. |
| `:lcd path` | Change window-local directory | Change dir only for current window. |
| `:tcd path` | Change tab-local directory | Change dir only for current tab. |
| `:e file` | Edit/open file | `:e README.md`. |
| `:ene` | New empty buffer | Create a scratch/new file buffer. |
| `:w` | Save current file | Write changes. |
| `:w filename` | Save as new file | `:w notes.md` creates/saves a new file. |
| `:saveas filename` | Save current buffer as another file | Duplicate current file under new name. |

### Example: change directory to a project

```vim
:cd ~/projects/my-app
:pwd
```

Then open files with:

```vim
:e src/main.go
```

### Example: create a new file

```vim
:e src/new_file.go
:w
```

Or use Oil:

1. Press `<leader>o`.
2. Navigate to the directory.
3. Use Oil's built-in create/rename/delete mappings.
4. Press `g?` inside Oil if you need the Oil help screen.

### Example: use NvimTree to create a file

1. Press `<leader>pv`.
2. Navigate with `j/k`.
3. In NvimTree, commonly used defaults include:
   - `a` create file/directory
   - `r` rename
   - `d` delete
   - `<CR>` open
   - `R` refresh
   - `?` help

---

## Window movement

| Key | What it does | Example scenario |
|---|---|---|
| `<C-h>` | Move to left split | Jump to file tree/left editor. |
| `<C-j>` | Move to lower split | Move to terminal split below. |
| `<C-k>` | Move to upper split | Move back from terminal to code. |
| `<C-l>` | Move to right split | Jump to right editor pane. |
| `:split` | Horizontal split | Open another view above/below. |
| `:vsplit` | Vertical split | Open side-by-side file. |

---

## Save, quit, reload

| Key/Command | What it does | Example scenario |
|---|---|---|
| `<leader>w` | Save | Quick save current file. |
| `<leader>q` | Quit | Close current window/buffer. |
| `<leader><leader>` | Source current file | Reload config file after editing it. |
| `:wq` | Save and quit | Finish editing file. |
| `:q!` | Quit without saving | Discard changes. |

---

## Quickfix, location list, diagnostics

| Key | What it does | Example scenario |
|---|---|---|
| `]q` | Next quickfix item, centered | Jump to next compiler/search result. |
| `[q` | Previous quickfix item, centered | Go back in quickfix results. |
| `]l` | Next location-list item, centered | Jump to next location result. |
| `[l` | Previous location-list item, centered | Go back in location list. |
| `]d` | Next diagnostic | Jump to next LSP error/warning. |
| `[d` | Previous diagnostic | Jump to previous LSP error/warning. |

---

## LSP/code navigation

These mappings exist after an LSP server attaches to the buffer.

| Key | What it does | Example scenario |
|---|---|---|
| `gd` | Go to definition | Jump from function call to function definition. |
| `gr` | Show references | Find where a symbol is used. |
| `K` | Hover docs | Read type/signature/documentation. |
| `<leader>rn` | Rename symbol | Rename a variable/function using LSP. |
| `<leader>ca` | Code action | Apply quick fixes/import fixes/refactors. |

Neovim built-in LSP defaults may also provide mappings like `grr`, `gri`, `grt`, `gra`, depending on version.

---

## Jumplist, marks, and returning after jumps

| Key | What it does | Example scenario |
|---|---|---|
| `<C-o>` | Jump back in jumplist | Return after `gd` or search jump. |
| `<C-i>` | Jump forward in jumplist | Go forward again after `<C-o>`. |
| `m{letter}` | Set mark | `ma` marks current spot as `a`. |
| `` `{letter}`` | Jump to exact mark position | `` `a`` returns exactly to mark `a`. |
| `'{letter}` | Jump to mark line | `'a` returns to the marked line. |
| `` `.`` | Jump to last edit position | Return to where you last changed text. |
| `gi` | Insert where you last inserted | Resume typing at last insert spot. |

Example workflow:

1. Put cursor on a function call.
2. Press `gd` to jump to definition.
3. Read/edit the definition.
4. Press `<C-o>` to return to the caller.

---

## Project/session/search helpers

| Key | What it does | Example scenario |
|---|---|---|
| `<leader>ff` | FFF file picker | Quickly find/open a file in the current project. |
| `<leader>fg` | FFF live grep | Search text/content across the project. |
| `<leader>fz` | FFF fuzzy grep | Fuzzy/plain content search when you only partly remember text. |
| `<leader>fw` | FFF grep word/selection | Search word under cursor or visual selection. |
| `<leader>fR` | FFF rescan files | Force FFF to rebuild/rescan its file index. |
| `<leader>sp` | Snacks project picker | Switch projects. |
| `<leader>qs` | Load saved session | Restore previous workspace. |
| `<leader>qd` | Stop session persistence | Stop saving/restoring current session. |

Dashboard shows these actions:

| Dashboard key | What it does |
|---|---|
| `SPC ff` | FFF file picker |
| `SPC f n` | New file action from dashboard |

Example: open a file with FFF:

1. Press `<leader>ff`.
2. Type part of the filename.
3. Select the file and press `<Enter>`.

Example: search project text with FFF:

1. Press `<leader>fg`.
2. Type the text you want to find, for example `handleRequest`.
3. Select a result and press `<Enter>` to jump there.

Example: search the word under your cursor:

1. Put the cursor on a variable/function name.
2. Press `<leader>fw`.
3. Pick a result to jump to another usage.

Example: search selected text:

1. Visual-select text with `v` or `V`.
2. Press `<leader>fw`.
3. FFF searches for that selection.

Example: force FFF to rescan files:

```vim
<Space>fR
```

Use this after creating/deleting lots of files if results look stale.

---

## Terminal/test/build keybinds

| Key | What it does | Example scenario |
|---|---|---|
| `<leader>jc` | Split terminal: `javac %` | Compile current Java file. |
| `<leader>jr` | Split terminal: `java %:r` | Run current Java file by basename. |
| `<leader>tt` | Split terminal: `go test ./...` | Run all Go tests. |
| `<leader>tf` | Split terminal: `go test -v .` | Run current Go package tests verbosely. |
| `<leader>rr` | Split terminal: `go run .` | Run current Go package. |
| `<leader>bb` | Split terminal: `go build .` | Build current Go package. |
| `<leader>tc` | Split terminal: `go test -cover .` | Run Go tests with coverage. |

---

## Java-specific keybinds

Available in Java buffers when JDTLS attaches.

| Key | What it does | Example scenario |
|---|---|---|
| `<leader>co` | Organize imports | Clean Java imports. |
| `<leader>cv` | Extract variable | Turn expression into local variable. |
| `<leader>cm` | Extract method from visual selection | Select code and extract a method. |
| `<leader>cc` | Extract constant | Convert expression to constant. |
| `<leader>cf` | Extract field from visual selection | Promote selected expression to field. |
| `<leader>gt` | Go to super implementation | Jump to parent/super method implementation. |
| `<leader>jv` | Compile Java workspace | Validate/build Java workspace. |
| `<leader>ju` | Update Java project config | Refresh Maven/Gradle project settings. |

---

## Rust-specific keybinds

Available in Rust buffers.

| Key | What it does | Example scenario |
|---|---|---|
| `<leader>ra` | Rust code action | Apply Rust analyzer quick fix. |
| `<leader>rr` | Rust runnables | Pick/run a test, binary, or example. |
| `<leader>rd` | Rust debuggables | Pick/debug a Rust target. |
| `<leader>re` | Expand macro | Inspect macro expansion. |
| `<leader>rh` | Rust hover actions | Extra Rust hover actions. |

Note: `<leader>rr` is also globally mapped for `go run .`; in Rust buffers, the Rust buffer-local mapping should take precedence.

---

## Opencode keybinds

| Key | Mode | What it does | Example scenario |
|---|---|---|---|
| `<leader>oa` | Normal/Visual | Ask opencode about current context/selection | Ask a question about selected code. |
| `<leader>os` | Normal/Visual | Send selected code to opencode | Select function and send it. |
| `<leader>ot` | Normal/Visual | Toggle opencode UI | Open/close AI assistant panel. |
| `<leader>oe` | Normal/Visual | Explain code | Explain selected function. |
| `<leader>of` | Normal/Visual | Fix code | Ask opencode to fix selected code. |
| `<leader>or` | Normal/Visual | Review code | Ask for code review. |
| `<leader>oi` | Normal/Visual | Implement code | Ask for implementation help. |
| `<leader>od` | Normal/Visual | Document code | Generate docs/comments. |

---

## Miscellaneous

| Key | What it does | Example scenario |
|---|---|---|
| `<F12>` | Toggle mouse on/off | Temporarily enable mouse selection/resizing. |

Mouse is disabled by default for a keyboard-first workflow.

---

## Formatting behavior

Formatting is automatic on save via `conform.nvim`.

| Filetype | Formatter |
|---|---|
| Go | `goimports`, `gofmt` |
| Lua | `stylua` |
| Rust | `rustfmt` |
| Java | `google-java-format` |

Example:

```vim
:w
```

Saving a Go file will format it with `goimports` and `gofmt`.

---

## Common workflows

### Rename a symbol safely

1. Put cursor on the symbol.
2. Press `<leader>rn`.
3. Type the new name.
4. Press `<Enter>`.

### Jump to a function and come back

1. Put cursor on function call.
2. Press `gd`.
3. Read/edit definition.
4. Press `<C-o>` to return.

### Find and replace word under cursor

1. Put cursor on word.
2. Press `<leader>s`.
3. Edit replacement text in the command line.
4. Press `<Enter>`.

### Create a new file in a project

```vim
:cd ~/projects/my-app
:e src/new_file.go
:w
```

### Open file tree and create file

1. Press `<leader>pv`.
2. Move to the target directory.
3. Press `a` in NvimTree.
4. Type the file name.
5. Press `<Enter>`.

### Browse/edit files with Oil

1. Press `<leader>o`.
2. Move with `j/k`.
3. Press `<Enter>` to open items.
4. Press `g?` if you need Oil's built-in help.

