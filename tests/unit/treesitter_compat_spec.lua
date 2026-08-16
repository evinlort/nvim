local subject = require("core.treesitter_compat")

describe("core.treesitter_compat", function()
  it("extracts the first node from Neovim 0.11 capture lists", function()
    local node = {}

    assert.are.equal(node, subject._first_node({ [1] = { node } }, 1))
  end)

  it("leaves legacy single-node captures unchanged", function()
    local node = "node"

    assert.are.equal(node, subject._first_node({ [1] = node }, 1))
  end)
end)
