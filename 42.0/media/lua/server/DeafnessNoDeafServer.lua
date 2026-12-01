local ticks = 0

local function removeDeafness()
    ticks = ticks + 1
    if ticks < 30 then return end
    ticks = 0

    local players = getOnlinePlayers()
    if not players then return end
    for i = 0, players:size() - 1 do
        local player = players:get(i)
        if player then
            local traits = player:getCharacterTraits()
            if traits and traits:get(CharacterTrait.DEAF) then
                traits:remove(CharacterTrait.DEAF)
                print("[DeafnessNoDeaf] Removed Deaf trait from server player")
            end
        end
    end
end

Events.OnTick.Add(removeDeafness)
