local JumpBarDB = { r = 0.2, g = 0.6, b = 1.0 }
local jumpBar = CreateFrame("StatusBar", "JumpBarFrame", UIParent)
jumpBar:SetWidth(200)
jumpBar:SetHeight(20)
jumpBar:SetPoint("CENTER", UIParent, "CENTER", 0, -100)
jumpBar:SetStatusBarTexture("Interface\\TargetingFrame\\UI-StatusBar")
jumpBar:SetStatusBarColor(JumpBarDB.r, JumpBarDB.g, JumpBarDB.b)
jumpBar:SetMinMaxValues(0, 1)
jumpBar:SetValue(0)
jumpBar:SetAlpha(1)
jumpBar:Show()

local spark = jumpBar:CreateTexture(nil, "OVERLAY")
spark:SetTexture("Interface\\CastingBar\\UI-CastingBar-Spark")
spark:SetWidth(20)
spark:SetHeight(20)
spark:SetBlendMode("ADD")
spark:SetPoint("CENTER", jumpBar, "LEFT", 0, 0)

local function ResetJumpBar()
    local startTime = GetTime()
    local duration = 1.0

    jumpBar:SetMinMaxValues(startTime, startTime + duration)
    jumpBar:SetValue(startTime)
    jumpBar:SetScript("OnUpdate", function()
        local now = GetTime()
        jumpBar:SetValue(now)
        spark:SetPoint("CENTER", jumpBar, "LEFT", (now - startTime) / duration * 200, 0)
        if now >= startTime + duration then
            jumpBar:SetScript("OnUpdate", nil)
        end
    end)
end

-- Slash command to manually trigger or toggle the bar
SLASH_JUMPBAR1 = "/jumpbar"
SlashCmdList["JUMPBAR"] = function(msg)
    msg = string.lower(msg or "")
    if msg == "toggle" then
        if jumpBar:IsShown() then
            jumpBar:Hide()
        else
            jumpBar:Show()
        end
    else
        ResetJumpBar()
    end
end

-- Expose ResetJumpBar for macro use
_G["JumpBar_Reset"] = ResetJumpBar
