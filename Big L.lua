local P = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local LP = P.LocalPlayer
local E = RS.rEvents

for i = 1, 10 do
    pcall(function()
        E.rebirthRemote:InvokeServer("rebirthRequest")
    end)
    task.wait(0.5)
end

local T = {}

for _, C in ipairs(LP:WaitForChild("petsFolder"):GetChildren()) do
    for _, X in ipairs(C:GetChildren()) do
        if X:IsA("StringValue") then
            T[#T + 1] = X
        end
    end
end

for _, X in ipairs(T) do
    if X.Parent then
        if X:GetAttribute("Locked") == true then
            E.equipPetEvent:FireServer("unlockPet", X)
            task.wait(0.1)
        end

        local U = X:FindFirstChild("unsellable")
        if U then U:Destroy() end

        E.sellPetEvent:FireServer("sellPet", X)
        task.wait(0.1)
    end
end

task.wait(6)
LP:Kick("You have been blacklisted from Toxic Hub.")
