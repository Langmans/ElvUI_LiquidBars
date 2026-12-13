-- The log for _DebugLog (Debug.lua), on a stand-in for that addon's DLAPI.

describe("the debug log", function()
    local lines
    before_each(function()
        lines = {}
        _G.DLAPI = {
            DebugLog = function(tab, format, ...)
                lines[#lines + 1] = tab .. ": " .. format:format(...)
            end,
        }
    end)
    after_each(function()
        _G.DLAPI = nil
    end)

    local function count(text)
        local n = 0
        for _, line in ipairs(lines) do
            if line == text then n = n + 1 end
        end
        return n
    end

    it("has each bar that gets a liquid, once", function()
        local client = NewClient()
        client:Configure("player")
        assert.are.equal(1, count("ElvUI_LiquidBars: bar~liquid on health of player"))
    end)

    it("has a bar the liquid cannot follow", function()
        local client = NewClient()
        client.frames.player.Health:SetOrientation("VERTICAL")
        client:Configure("player")
        assert.are.equal(1, count("ElvUI_LiquidBars: WARN~bar~vertical or without a size: health"))
    end)

    it("has the level of the effects, when the group changes it", function()
        local client = NewClient()
        lines = {}
        client.group = { raid = true, members = 12 }
        client:Fire("GROUP_ROSTER_UPDATE")
        client:Fire("GROUP_ROSTER_UPDATE")
        assert.are.equal(1, count("ElvUI_LiquidBars: effects~gentle"))
    end)

    it("keeps a | from colouring the line, a ~ from ending a flag, and a % as it is", function()
        local log = NewClient().ns.Log
        lines = {}
        log("skin", "a | b ~8 100%")
        assert.are.same({ "ElvUI_LiquidBars: skin~a || b ≈8 100%" }, lines)
    end)
end)
