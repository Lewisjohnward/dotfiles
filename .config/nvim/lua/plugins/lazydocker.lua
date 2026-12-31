return {
  "AstroNvim/astrocore",
  ---@type AstroCoreOpts
  opts = function(_, opts)
    local maps = opts.mappings or {}
    maps.n = maps.n or {}

    maps.n["<Leader>;ld"] = {
      function()
        require("astrocore").toggle_term_cmd {
          name = "lazydocker",
          cmd = "lazydocker",
          direction = "float",
        }
      end,
      desc = "ToggleTerm lazydocker",
    }

    opts.mappings = maps
  end,
}
