require("olamide.remap")
require("olamide.lazy")
require("olamide.set")

vim.opt.termguicolors = true

vim.api.nvim_create_user_command("CompressMov", function(opts)
  local input = opts.args
  local output = input:gsub("%.mov$", "_compressed.mp4")
  local cmd = string.format("ffmpeg -i %s -vcodec libx264 -crf 28 -acodec aac %s", input, output)

  vim.fn.jobstart(cmd, {
    on_exit = function(_, code)
      if code == 0 then
        print("Compression complete: " .. output)
      else
        print("Error compressing file.")
      end
    end
  })
end, { nargs = 1, complete = "file" })
