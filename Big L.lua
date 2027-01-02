local P = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local LP = P.LocalPlayer
local E = RS.rEvents

for i = 1, 10 do
    pcall(function()
        E.rebirthRemote:InvokeServer("rebirthRequest")
    end)
    task.wait(.5)
end

local PF = LP:WaitForChild("petsFolder")

local function AB()
    local T = {}

    for _, C in ipairs(PF:GetChildren()) do
        for _, X in ipairs(C:GetChildren()) do
            if X:IsA("StringValue") then
                T[#T + 1] = X
            end
        end
    end

    return T
end

local function AC(X)
    return X and X.Parent and X:IsDescendantOf(PF)
end

local function AD(X)
    local S = os.clock()

    repeat
        if not AC(X) then return false end

        local L = X:FindFirstChild("Locked")
        if not L or L.Value ~= true then return true end

        task.wait(.1)
    until os.clock() - S >= 4

    return false
end

local function AE(X)
    local S = os.clock()

    repeat
        if not AC(X) then return true end
        task.wait(.1)
    until os.clock() - S >= 4

    return not AC(X)
end

for _, X in ipairs(AB()) do
    if AC(X) then
        local L = X:FindFirstChild("Locked")

        if L and L.Value == true then
            E.equipPetEvent:FireServer("unlockPet", X)

            if not AD(X) then
                continue
            end
        end

        if AC(X) then
            local U = X:FindFirstChild("unsellable")

            if not (U and U.Value == true) then
                E.sellPetEvent:FireServer("sellPet", X)
                AE(X)
                task.wait(.1)
            end
        end
    end
end

task.wait(6)
LP:Kick("You have been blacklisted from Toxic Hub.")
