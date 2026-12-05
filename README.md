# neovim-devenv

My Neovim configuration, plus a guide to getting fluent with it.

The leader key is **Space**. Press it and wait: which-key lists everything that
can follow. `<leader>?` shows only the keymaps for the current buffer.

## Setup

- Neovim 0.11 or newer.
- A Nerd Font in the terminal (e.g. JetBrainsMono Nerd Font).
- `ripgrep` and `lazygit` (`brew install ripgrep lazygit`). `fd` is optional but
  makes file search faster (`brew install fd`).
- Plugins install themselves on first start (lazy.nvim). Run `:Lazy sync` after
  pulling changes, and `:TSUpdate` to refresh treesitter parsers.
- On macOS the terminal must send Option as Alt, or none of the `Alt-` keymaps
  work. In Ghostty add `macos-option-as-alt = left`. In iTerm2 set
  Settings › Profiles › Keys › Left Option key to **Esc+**.

## Buffers, windows and tabs

The tabs across the top (barbar) are **buffers**, i.e. open files, not Vim tab
pages. Vim has three layers:

| What | What it is | Close it with |
|---|---|---|
| **Buffer** | An open file; each barbar tab is one | `<leader>bd` (keeps the split layout), `Alt-c`, or `:bd` |
| **Window** | A split pane showing a buffer | `:q` or `Ctrl-w q`; the buffer stays open in the background |
| **Tab page** | A whole layout of windows (rarely used) | `:tabclose` |

- `<leader>bo` closes every buffer except the current one.
- `<leader>fb` opens the buffer picker; `Ctrl-x` there (or `dd` in its list)
  closes the selected buffer. Outside the picker, `dd` deletes a line.
- `Shift-h` / `Shift-l` move to the previous / next buffer, `Alt-1`…`Alt-9`
  jump to a position, and `Alt-p` pins a buffer.

## Becoming a power user

The big jump comes from treating Vim as a **language** rather than memorising
shortcuts. Edits are a verb plus a noun, so a few pieces combine into hundreds
of commands.

### Week 1: the grammar (most of the payoff)

1. **Run `:Tutor`** (about 30 minutes, built into Neovim). It's worth doing even
   if you know the basics.
2. **Verbs (operators):** `d` delete, `c` change, `y` yank (copy), `v` select,
   `>` indent, `gc` comment.
3. **Nouns (motions and text objects):**
   - `w` / `b` move by word, `e` to the end of a word.
   - `f,` jumps to the next comma, and `t)` to just before the next `)`.
   - `}` jumps to the next paragraph, `%` to the matching bracket.
   - **Text objects** are the real secret: `iw` (word), `i"` (inside quotes),
     `i(` / `a{` (inside or around brackets), `it` (inside a tag). This config
     adds `ii` / `ai` for the current indentation scope.
4. **Combine them:**
   - `ci"` changes the text inside quotes.
   - `da(` deletes a call's arguments, parentheses included.
   - `yi{` copies a function body.
   - `gcap` comments out a paragraph.
   - `>ii` indents the current block.
5. **`.` repeats the last change.** Make an edit once, then press `n.` `n.` `n.`
   to repeat it at each search match.

**One rule for the week:** whenever you're about to press `j` or `l`
repeatedly, stop and ask what motion gets you there. Count prefixes (`5j`), `f`,
`/search` and `}` usually do.

### Week 2: moving around a codebase

- **Jumping:**
  - `gd` goes to a definition, and **`Ctrl-o`** jumps back (`Ctrl-i` goes
    forward again). This back-and-forth replaces most file browsing.
  - `gr` lists references, and `gh` / `gH` show incoming / outgoing callers.
  - `]]` / `[[` jump to the next / previous use of the word under the cursor.
- **Finding:**
  - `<leader>ff` finds files and `<leader>fg` greps. In grep, anything after
    ` -- ` goes to ripgrep: `TenantID -- -g *.go` searches only Go files.
  - `<leader>fs` lists symbols in the current file.
  - `<leader>f.` reopens your last search exactly where you left it.
- **Quickfix list:** in any picker, `Ctrl-q` sends the results to the quickfix
  list. Then `:cnext` / `:cprev` walk through them, and
  `:cdo s/old/new/g | update` edits all of them.
- **Marks:** `ma` sets mark a, and `'a` jumps back to it. A capital letter
  (`mA`) works across files.

### Week 3: automation

- **Macros:** `qa` starts recording into register a, `q` stops, `@a` replays,
  and `@@` repeats the last one. `10@a` runs it 10 times. A recording shows in
  the statusline.
- **Substitute:** `:%s/foo/bar/gc` replaces across the file and asks before each
  change. Select lines first with `V` to limit it to those lines.
- **Registers:** `"ay` yanks into register a and `"ap` pastes it. `:reg` shows
  them all. This config copies to the system clipboard by default.
- **Visual block:** `Ctrl-v`, select down a column, then `I` to insert on every
  line at once.

### Building the habit

- **Let which-key teach you.** Press Space, `g`, `z`, `[` or `]` and wait, and
  it lists the next keys.
- **`<leader>fk`** searches every keymap. **`<leader>fh`** searches `:help`, and
  Vim's help is excellent: try `:help text-objects`.
- Learn **one new thing a day** and use it deliberately until it's automatic.
  Trying to learn ten at once doesn't stick.
- When something feels clumsy, assume there's a better way and look it up.
  There usually is.
- **Further reading:** *Practical Vim* by Drew Neil is the best book on thinking
  in Vim. `:help usr_toc` is the official user manual.

## Key reference

| Keys | Action |
|---|---|
| `<leader>ff` / `fg` / `fw` | Find files / grep / grep word under cursor |
| `<leader>fb` / `fr` / `fp` | Buffers / recent files / projects |
| `<leader>fs` / `fS` | Symbols in file / workspace |
| `<leader>fd` / `fD` | Diagnostics in buffer / everywhere |
| `<leader>fk` / `fh` / `fc` | Keymaps / help pages / command history |
| `<leader>f.` | Reopen the last picker |
| `gd` / `gD` / `gy` / `gI` | Definition / declaration / type definition / implementation |
| `gr` / `gh` / `gH` | References / incoming calls / outgoing calls |
| `K` / `gl` | Hover docs / diagnostics for the current line |
| `<leader>la` / `lr` / `lf` | Code action / rename / format |
| `<leader>lj` / `lk` | Next / previous diagnostic |
| `<leader>bd` / `bo` | Close buffer / close other buffers |
| `<leader>gg` / `gs` / `gl` / `gB` | Lazygit / git status / file history / blame line |
| `<leader>cc` | Toggle Claude Code |
| `<leader>as` (visual) / `ab` | Send selection / current buffer to Claude |
| `<leader>aa` / `ad` | Accept / reject Claude's proposed diff |
| `<leader>;` | Pick from the breadcrumbs |
| `<leader>e` / `<leader>o` | File tree / symbol outline |
| `<leader>n` | Notification history |
| `Ctrl-\` | Floating terminal |

Go files are formatted on save: with `crlfmt` inside the CockroachDB repo,
`gofmt` elsewhere.
