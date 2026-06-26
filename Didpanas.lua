-- Тест: что находит ESP прямо сейчас
local Players = game:GetService("Players")
local found = 0

for _, obj in ipairs(workspace:GetDescendants()) do
    local skip = false
    for _, p in ipairs(Players:GetPlayers()) do
        if p.Character and obj:IsDescendantOf(p.Character) then skip=true break end
    end
    if skip then continue end

    local hasRarity = obj:GetAttribute("Rarity") or obj:GetAttribute("ItemRarity")
    local hasSV = false
    for _, c in ipairs(obj:GetChildren()) do
        if c:IsA("StringValue") and (c.Name:lower()=="rarity" or c.Name:lower()=="itemname") then
            hasSV = true break
        end
    end

    if hasRarity or hasSV then
        found = found + 1
        print("✅ " .. obj.Name .. " | " .. obj.ClassName)
    end
end

print("Итого найдено: " .. found)
