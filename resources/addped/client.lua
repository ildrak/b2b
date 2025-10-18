RegisterCommand('addped', function()
    local model = GetHashKey("a_m_m_business_01") -- model name (ped type)
    RequestModel(model)
    while not HasModelLoaded(model) do
        Wait(10)
    end
    local playerCoords = GetEntityCoords(PlayerPedId())
    local ped = CreatePed(4, model, playerCoords.x + 2.0, playerCoords.y, playerCoords.z, 0.0, true, false)
    SetEntityInvincible(ped, true)
    SetBlockingOfNonTemporaryEvents(ped, true)
    print("Ped spawned!")
end)
