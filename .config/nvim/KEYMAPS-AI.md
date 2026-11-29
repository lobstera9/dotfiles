# AI and git review keymaps

New bindings for working with Claude Code. Existing maps are unchanged. All new maps are additions and carry a `desc`.

## Rules they follow
1. **Leader + group + verb.** `<leader>c` = Claude, `<leader>g` = git. The last key is the first letter of the action.
2. **No overlap with `<leader>a`.** That group stays yours: LSP actions and the terminal.
3. **Vim-native navigation keys:** hunks use `]h` / `[h`, like the built-in `]d` / `[d`.
4. **Selection-aware actions are mapped in visual mode too:** `<leader>cs`, `<leader>gs` and `<leader>gr`.
5. **Context-specific maps are buffer-local.** They exist only in Oil and in the Claude terminal.

## Claude Code (`<leader>c`), from `lua/lobster/ai-remap.lua`
| Mode | Keys | Action | Mnemonic |
|---|---|---|---|
| n | `<leader>cc` | Open/close the Claude terminal | **c**laude |
| n | `<leader>cf` | Focus the Claude terminal | **f**ocus |
| n | `<leader>cr` | Resume a past session (`--resume`) | **r**esume |
| n | `<leader>cb` | Add current buffer as context | **b**uffer |
| v | `<leader>cs` | Send selection | **s**end |
| n (Oil) | `<leader>cs` | Send file under cursor | **s**end |
| n | `<leader>ca` | Accept Claude's proposed diff | **a**ccept |
| n | `<leader>cd` | Deny Claude's proposed diff | **d**eny |

### Inside the Claude terminal
| Mode | Keys | Action |
|---|---|---|
| t | `<Esc>` | Goes to Claude: one press interrupts, two rewind. Your global `t <Esc>` still applies in toggleterm |
| t | `<C-q>` | Hide the Claude terminal (like `<leader>at` for toggleterm) |
| t | `<C-Space>` | Normal mode for scrolling, searching and copying (`<leader>` maps work here) |
| n | `<C-Space>` | Back to typing to Claude (same as `i`) |
| t | `<A-h>` `<A-j>` `<A-k>` `<A-l>` | Jump to the window left / down / up / right; Claude stays open (`<C-h/j/k/l>` are Claude's) |
| t | `<C-\><C-n>` | Built-in fallback for normal mode, if your terminal sends nothing for `<C-Space>` |
| n | `q` | snacks default: hide the terminal from terminal-normal mode |
| t | `<S-CR>` | Plugin default: new line in the prompt |
| t | `<C-z>` | Plugin default: suspend Neovim |

## File tree (neo-tree), from `lua/plugins/tree.lua`
| Mode | Keys | Action | Mnemonic |
|---|---|---|---|
| n | `<leader>e` | Open/close the tree sidebar (left), revealing the current file | **e**xplorer |
| n | `<leader>E` | File tree in a floating window | capital = variant |
| n (tree) | `<leader>cs` | Send the file under the cursor to Claude | same as in Oil |

- `-` still opens Oil; neo-tree doesn't take over directory buffers.
- The tree marks git status and refreshes when files change on disk, so Claude's edits show up live.
- In the tree, `<Space>` no longer folds folders, so `<leader>` maps work there. Use `<CR>` to open or fold.

## Window navigation
| Mode | Keys | Action |
|---|---|---|
| n | `<A-h>` `<A-j>` `<A-k>` `<A-l>` | Same as `<C-w>h/j/k/l`, which still works. In the Claude terminal the same keys jump out, so moving between Claude and your files is one key each way |

## Git review (`<leader>g`)
| Mode | Keys | Action | Mnemonic |
|---|---|---|---|
| n | `]h` / `[h` | Next / previous hunk | vim-native `]x` |
| n | `<leader>gp` | Preview hunk | **p**review |
| n / v | `<leader>gs` | Stage hunk / selected lines | **s**tage |
| n / v | `<leader>gr` | Reset hunk / selected lines | **r**eset |
| n | `<leader>gd` | Diff view of all uncommitted changes | **d**iff |
| n | `<leader>gh` | History of current file | **h**istory |
| n | `<leader>gq` | Close diff view | **q**uit |

## Behaviour
- **Auto-reload** (`lua/lobster/ai-autocmds.lua`): runs `:checktime` on FocusGained, BufEnter, TermLeave and CursorHold. Unmodified buffers reload with a "Reloaded <file>" notice. A buffer with unsaved edits prompts instead.
- **Diff flow:** when Claude proposes an edit, a diff opens. Use `<leader>ca` to accept or `<leader>cd` to deny, or answer in the Claude terminal.
- **Reviewing a whole Claude session:** `<leader>gd` lists every changed file. `]h` / `[h`, `<leader>gp` and `<leader>gs` let you stage what you keep, and `<leader>gr` drops what you don't.
- **Terminal layout:** the Claude terminal is a right split at 40% width, set in `lua/plugins/claude.lua`.

## Files
- `lua/plugins/claude.lua`: claudecode.nvim and snacks.nvim (terminal only)
- `lua/plugins/git.lua`: gitsigns.nvim (line blame off; git-blame.nvim keeps it) and diffview.nvim
- `lua/lobster/ai-remap.lua`: all maps above
- `lua/lobster/ai-autocmds.lua`: auto-reload
- `lua/plugins/whichkey.lua`: which-key with group labels (`<leader>a/c/g/p`), plus labels for the existing `<leader>at`, `<leader>ps` and `<leader>-`. The labels sit only in which-key; the maps themselves are unchanged
