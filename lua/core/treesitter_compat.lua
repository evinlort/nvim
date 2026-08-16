local M = {}

local html_script_type_languages = {
  ["application/ecmascript"] = "javascript",
  ["importmap"] = "json",
  ["module"] = "javascript",
  ["text/ecmascript"] = "javascript",
}

local non_filetype_match_injection_language_aliases = {
  ex = "elixir",
  pl = "perl",
  sh = "bash",
  ts = "typescript",
  uxn = "uxntal",
}

local function first_node(match, capture_id)
  local capture = match[capture_id]
  if type(capture) == "table" then
    return capture[1]
  end
  return capture
end

local function parser_from_markdown_info_string(injection_alias)
  local match = vim.filetype.match({ filename = "a." .. injection_alias })
  return match or non_filetype_match_injection_language_aliases[injection_alias] or injection_alias
end

function M.register_nvim_011_directives()
  if vim.fn.has("nvim-0.11") ~= 1 then
    return
  end

  local query = vim.treesitter.query
  local opts = { force = true }

  query.add_directive("set-lang-from-info-string!", function(match, _, bufnr, pred, metadata)
    local node = first_node(match, pred[2])
    if not node then
      return
    end

    local injection_alias = vim.treesitter.get_node_text(node, bufnr):lower()
    metadata["injection.language"] = parser_from_markdown_info_string(injection_alias)
  end, opts)

  query.add_directive("set-lang-from-mimetype!", function(match, _, bufnr, pred, metadata)
    local node = first_node(match, pred[2])
    if not node then
      return
    end

    local type_attr_value = vim.treesitter.get_node_text(node, bufnr)
    local configured = html_script_type_languages[type_attr_value]
    if configured then
      metadata["injection.language"] = configured
    else
      local parts = vim.split(type_attr_value, "/", {})
      metadata["injection.language"] = parts[#parts]
    end
  end, opts)

  query.add_directive("downcase!", function(match, _, bufnr, pred, metadata)
    local capture_id = pred[2]
    local node = first_node(match, capture_id)
    if not node then
      return
    end

    metadata[capture_id] = metadata[capture_id] or {}
    local text = vim.treesitter.get_node_text(node, bufnr, { metadata = metadata[capture_id] }) or ""
    metadata[capture_id].text = string.lower(text)
  end, opts)
end

M._first_node = first_node

return M
