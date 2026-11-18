-- extends NvChad's gitsigns defaults (signs/icons come from nvchad.configs.gitsigns)
return {
  current_line_blame_opts = { delay = 300 },

  -- floats for blame_line / preview_hunk
  preview_config = { border = "rounded" },

  on_attach = function(bufnr)
    local gs = require "gitsigns"

    local function map(mode, lhs, rhs, desc)
      vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = "Git " .. desc })
    end

    -- jump between hunks (falls back to native ]c / [c inside diff windows)
    map("n", "]c", function()
      if vim.wo.diff then
        vim.cmd.normal { "]c", bang = true }
      else
        gs.nav_hunk "next"
      end
    end, "next hunk")
    map("n", "[c", function()
      if vim.wo.diff then
        vim.cmd.normal { "[c", bang = true }
      else
        gs.nav_hunk "prev"
      end
    end, "prev hunk")

    -- see what changed
    map("n", "<leader>gp", gs.preview_hunk_inline, "preview hunk inline (shows deleted lines)")
    map("n", "<leader>gP", gs.preview_hunk, "preview hunk in float")
    map("n", "<leader>gl", function()
      gs.toggle_linehl()
      gs.toggle_word_diff()
    end, "toggle line + word diff highlight")
    map("n", "<leader>gd", gs.diffthis, "diff file against index")
    map("n", "<leader>gD", function()
      gs.diffthis "~"
    end, "diff file against last commit")

    -- blame
    map("n", "<leader>gb", function()
      gs.blame_line { full = true }
    end, "blame line")
    map("n", "<leader>gB", gs.toggle_current_line_blame, "toggle inline blame")

    -- stage / reset
    map("n", "<leader>gs", gs.stage_hunk, "stage/unstage hunk")
    map("n", "<leader>gr", gs.reset_hunk, "reset hunk")
    map("v", "<leader>gs", function()
      gs.stage_hunk { vim.fn.line ".", vim.fn.line "v" }
    end, "stage selection")
    map("v", "<leader>gr", function()
      gs.reset_hunk { vim.fn.line ".", vim.fn.line "v" }
    end, "reset selection")
    map("n", "<leader>gS", gs.stage_buffer, "stage buffer")
    map("n", "<leader>gR", gs.reset_buffer, "reset buffer")

    -- text object: e.g. vih / dih
    map({ "o", "x" }, "ih", gs.select_hunk, "select hunk")
  end,
}
