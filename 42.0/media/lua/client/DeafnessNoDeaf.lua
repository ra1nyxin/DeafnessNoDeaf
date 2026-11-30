local function removeDeafness(player)
    if not player or not player:isLocalPlayer() then
        return
    end

    local traits = player:getCharacterTraits()
    if traits and traits:get(CharacterTrait.DEAF) then
        traits:remove(CharacterTrait.DEAF)
        print("[DeafnessNoDeaf] Removed Deaf trait from local player")
    end
end

local function onCreatePlayer(_, player)
    removeDeafness(player)
end

Events.OnCreatePlayer.Add(onCreatePlayer)
Events.OnPlayerUpdate.Add(removeDeafness)
