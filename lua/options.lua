require "nvchad.options"

-- add yours here!

-- local o = vim.o
-- o.cursorlineopt ='both' -- to enable cursorline!
local o = vim.o
-- Function to configure tab/space behavior
-- @param use_tabs bool: Whether to use tabs (true) or spaces (false)
-- @param width number: The width of indentation/distance between tab stops
local function configure_indentation(use_tabs, width)
  if use_tabs then
    o.expandtab = false
    o.tabstop = width -- For visual appearance of tab characters
    o.softtabstop = width -- For max jump distance of manual tabs
    o.shiftwidth = 0 -- Use tabs indentation
  else
    o.expandtab = true
    o.tabstop = width -- For max jump distance of manual tabs
    o.shiftwidth = width -- For indentation
  end
end

configure_indentation(true, 4)
