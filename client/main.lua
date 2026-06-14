local group
local dontreport = false
local showkurwaid = true
kick = 1800
kickostrzezenie = true
local PlayerJob = {}

ESX = exports['es_extended']:getSharedObject()

local opisy = {}

local isLogouted = false

local ped = PlayerPedId()
local pCoords = GetEntityCoords(ped)

CreateThread(function()
	while true do
		ped = PlayerPedId()
		pCoords = GetEntityCoords(ped)

		Wait(500)
	end
end)

RegisterNetEvent('esx:setJob')
AddEventHandler('esx:setJob', function(job)
	ESX.PlayerData.job = job
end)

RegisterNetEvent('esx:setGroup')
AddEventHandler('esx:setGroup', function(group)
	ESX.PlayerData.group = group
end)

--[[function TeleportToWaypoint()
	if ESX and ESX.PlayerData.group == 'admin' or ESX.PlayerData.group == 'dev' then
		local blip = GetFirstBlipInfoId(8)
		local playerPed = PlayerPedId()

		if blip ~= 0 then
			if IsPedInAnyVehicle(playerPed, false) then
				local vehicle = GetVehiclePedIsIn(playerPed, false)
				if GetPedInVehicleSeat(vehicle, -1) == playerPed then
					playerPed = vehicle
				else
					playerPed = nil
				end
			end

			local coord = GetBlipCoords(blip)
			local unused, ground = GetGroundZFor_3dCoord(coord.x, coord.y, 99999.0, 0)

			if ground == 0 then
				SetEntityCoords(playerPed, coord.x, coord.y, 0)

				local tries = 0
				while ground == 0 and tries < 2000 do
					Wait(100)
					unused, ground = GetGroundZFor_3dCoord(coord.x, coord.y, 99999.0, 0)
					tries = tries + 1
				end

				SetEntityCoordsNoOffset(playerPed, coord.x, coord.y, ground + 2.0, true, true, true)
				RemoveBlip(blip)
			else
				SetEntityCoordsNoOffset(playerPed, coord.x, coord.y, ground + 2.0, true, true, true)
				RemoveBlip(blip)
			end
		else
			ESX.ShowNotification('Nie zaznaczono znacznika na mapie')
		end
	else
		ESX.ShowNotification("Nie możesz tego zrobić")
	end
end]]


CreateThread(function()
	while true do
		Wait(1000)
		gracz = PlayerPedId()
		if gracz then
			pozycja = GetEntityCoords(gracz, true)
			if pozycja == starapozycja and not bw and not isJailed then
				if time > 0 then
					if kickostrzezenie and time == math.ceil(kick / 30) then
						TriggerEvent("chatMessage", "🔔 VICTORIOUS: ", {255, 0, 0}, "^*^9Zostaniesz wyrzucony za [" .. time .. "] sekund za nieaktywność!")
					end
					time = time - 1
				else
					TriggerServerEvent("ManyChat:AfkKick")
				end
			else
				time = kick
			end
			starapozycja = pozycja
		end
	end
end)

RegisterNetEvent('sendProximityMessage')
AddEventHandler('sendProximityMessage', function(name, id, group, message, prefix, color)
	local pid = GetPlayerFromServerId(id)

	if pid == -1 then
		return
	end

	if pid ~= PlayerId() then
		local ped = Citizen.InvokeNative(0x43A66C31C68491C0, pid)
		if #(pCoords - GetEntityCoords(ped, true)) > 19.99 then
			return
		end
	end

	if Config.prefix[group] ~= nil and prefix == "" then
		prefix = Config.prefix[group]
	end


	if Config.group[group] ~= nil then
		if color == {} then
			color = Config.group[group]
		end
		--TriggerEvent('chatMessage',"[" .. id .. "] "..prefix.. name .. ' ', Config.group[group], message)
		TriggerEvent('chat:addMessage', {
			template = '<div style="background: linear-gradient(90deg,rgba(13, 13, 13, 0.71)  0%, rgba(7, 8, 7, 0.71) 100%); padding: 15px; border-radius: 10px;"><i class="fa-solid fa-circle-user"></i> &nbsp; <span style="color: #fff; font-size: 15px">'.. ' [ {0} ] {1} <span style="font-size: 15px; color: #fff;">» {2}</div>',
			args = { id, name, message, time }
		})
	else
		--TriggerEvent('chatMessage',"[" .. id .. "] "..prefix.. name .. ' ', Config.group[group], message)
		TriggerEvent('chat:addMessage', {
			template = '<div style="background: linear-gradient(90deg,rgba(13, 13, 13, 0.71)  0%, rgba(7, 8, 7, 0.71) 100%); padding: 15px; border-radius: 10px;"><i class="fa-solid fa-circle-user"></i> &nbsp; <span style="color: #fff; font-size: 15px">'.. ' [ {0} ] {1} <span style="font-size: 15px; color: #fff;">» {2}</div>',
			args = { id, name, message, time }
		})
	end
end)

RegisterNetEvent("manypackChat:addOOC", function(id, name, color, message, icon)
	if (ESX.PlayerData.group == 'trialsupport' or ESX.PlayerData.group == 'support' or ESX.PlayerData.group == 'starszyadmin' or ESX.PlayerData.group == 'starszymod' or ESX.PlayerData.group == 'mod' or ESX.PlayerData.group == 'admin' or ESX.PlayerData.group == 'superadmin' or ESX.PlayerData.group == 'best') and showkurwaid then
		TriggerEvent('chat:addMessage', {
			template = '<div style="background: linear-gradient(90deg,rgba(13, 13, 13, 0.71)  0%, rgba(7, 8, 7, 0.71) 100%); padding: 15px; border-radius: 10px;"><i class="fa-solid fa-circle-user"></i> &nbsp; <span style="color: #fff; font-size: 15px">'.. ' [ {0} ] {1} <span style="font-size: 15px; color: #fff;">» {2}</div>',
			args = { id, name, message, time }
		})

	else
		--TriggerEvent('chatMessage', " ^*"..name, color, " "..message)
		TriggerEvent('chat:addMessage', {
			template = '<div style="background: linear-gradient(90deg,rgba(13, 13, 13, 0.71)  0%, rgba(7, 8, 7, 0.71) 100%); padding: 15px; border-radius: 10px;"><i class="fa-solid fa-circle-user"></i> &nbsp; <span style="color: #fff; font-size: 15px">'.. ' [ {0} ] {1} <span style="font-size: 15px; color: #fff;">» {2}</div>',
			args = { id, name, message, time }
		})
	end
end)

local font = 4
local time = 6000
local nbrDisplaying = 1

RegisterNetEvent('esx_rpchat:triggerDisplay')
AddEventHandler('esx_rpchat:triggerDisplay', function(text, source, color)
	local player = GetPlayerFromServerId(source)
    if player ~= -1 then
		local offset = 0 + (nbrDisplaying*0.14)
		Display(GetPlayerFromServerId(source), text, offset, color)
	end
end)

function Display(mePlayer, text, offset, color)
    local displaying = true
    CreateThread(function()
        Wait(time)
        displaying = false
    end)
    CreateThread(function()
        nbrDisplaying = nbrDisplaying + 1
        while displaying do
            Wait(0)
			local ped = Citizen.InvokeNative(0x43A66C31C68491C0, mePlayer)
            local coordsMe = GetEntityCoords(ped, false)
            local coords = GetEntityCoords(PlayerPedId(), false)

			if #(coordsMe - coords) < 19.99 then
				if IsEntityVisible(Citizen.InvokeNative(0x43A66C31C68491C0, mePlayer)) then
					DrawText3D(coordsMe['x'], coordsMe['y'], coordsMe['z'] + 0.75 + offset, text, color)
				end
			end
        end
        nbrDisplaying = nbrDisplaying - 1
    end)
end

function DrawText3D(x,y,z, text, color)
    local onScreen,_x,_y = World3dToScreen2d(x,y,z)
    local px,py,pz = table.unpack(GetGameplayCamCoord())
    local dist = #(vec3(px, py, pz) - vec3(x, y, z))

    local scale = (1/dist)*1.7
    local fov = (1/GetGameplayCamFov())*100
    local scale = scale*fov

    if onScreen then
        SetTextScale(0.0*scale, 0.55*scale)
        SetTextFont(font)
        SetTextProportional(1)
        SetTextColour(255, 255, 255, 255)
        SetTextDropshadow(0, 0, 0, 0, 255)
        SetTextEdge(2, 0, 0, 0, 150)
		SetTextDropshadow(2, 0, 0, 0, 255)
        SetTextCentre(true)


        BeginTextCommandWidth("STRING")
        AddTextComponentString(text)
        local height = GetTextScaleHeight(0.55*scale, font)
        local width = EndTextCommandGetWidth(font)

        -- Diplay the text
        SetTextEntry("STRING")
        AddTextComponentString(text)
        EndTextCommandDisplayText(_x, _y)
		DrawRect(_x+0.0011, _y+scale/50, width*1.1, height*1.2, color.r, color.g, color.b, 100)
    end
end

RegisterNetEvent('sendProximityMessageMe')
AddEventHandler('sendProximityMessageMe', function(id, name, message)
	local pid = GetPlayerFromServerId(id)

	if pid == -1 then
		return
	end

	if pid ~= PlayerId() then
		local ped = Citizen.InvokeNative(0x43A66C31C68491C0, pid)
		if #(pCoords - GetEntityCoords(ped, true)) > 19.99 then
			return
		end
	end

	local ped = Citizen.InvokeNative(0x43A66C31C68491C0, pid)
    if IsEntityVisible(ped) then
			TriggerEvent('chat:addMessage', {
				template = '<div style="background: linear-gradient(90deg,rgba(222, 44, 204, 0.71)  0%, rgba(153, 26, 199, 0.71) 100%); padding: 15px; border-radius: 10px;"><i class="fa-solid fa-person-digging"></i> &nbsp; <span style="color: #fff; font-size: 15px">'.. 'Obywatel [ {0} ] <span style="font-size: 15px; color: #fff;">- ME » {1}</div>',
				args = { name, message, time }
			})
		--TriggerEvent('chatMessage',"^* Obywatel ["  .. name .. "] ME : " .. message, {255, 239, 66})
	end
end)

RegisterNetEvent('sendProximityMessageDo')
AddEventHandler('sendProximityMessageDo', function(id, name, message)
	local pid = GetPlayerFromServerId(id)

	if pid == -1 then
		return
	end

	if pid ~= PlayerId() then
		local ped = Citizen.InvokeNative(0x43A66C31C68491C0, pid)
		if #(pCoords - GetEntityCoords(ped, true)) > 19.99 then
			return
		end
	end

	local ped = Citizen.InvokeNative(0x43A66C31C68491C0, pid)
	if IsEntityVisible(ped) then
		TriggerEvent('chat:addMessage', {
			template = '<div style="background: linear-gradient(90deg,rgba(38, 119, 240, 0.71)  0%, rgba(20, 26, 201, 0.71) 100%); padding: 15px; border-radius: 10px;"><i class="fa-solid fa-circle-info"></i> &nbsp; <span style="color: #fff; font-size: 15px">'.. 'Obywatel [ {0} ] <span style="font-size: 15px; color: #fff;">- DO » {1}</div>',
			args = { name, message, time }
		})
		--TriggerEvent('chatMessage',"^*Obywatel ["  .. name .. "] DO : " .. message, {238, 145, 4})
	end
end)

RegisterNetEvent('sendProximityMessageCzy')
AddEventHandler('sendProximityMessageCzy', function(id, name, message, czy)
	local pid = GetPlayerFromServerId(id)

	if pid == -1 then
		return
	end

	if pid ~= PlayerId() then
		local ped = Citizen.InvokeNative(0x43A66C31C68491C0, pid)
		if #(pCoords - GetEntityCoords(ped, true)) > 19.99 then
			return
		end
	end

	local ped = Citizen.InvokeNative(0x43A66C31C68491C0, pid)
	if IsEntityVisible(ped) then
		if czy == 1 then
			TriggerEvent('chat:addMessage', {
				template = '<div style="background: linear-gradient(90deg,rgba(34, 229, 67, 0.71)  0%, rgba(10, 138, 22, 0.71) 100%); padding: 15px; border-radius: 10px;"><i class="fa-regular fa-circle-check"></i> &nbsp; <span style="color: #fff; font-size: 15px">'.. 'Obywatel [ {0} ] <span style="font-size: 15px; color: #fff;">- TRY » CZYNNOŚĆ POWIODŁA SIĘ</div>',
				args = { name, message, time }
			})
		elseif czy == 2 then
			TriggerEvent('chat:addMessage', {
				template = '<div style="background: linear-gradient(90deg,rgba(240, 26, 41, 0.71)  0%, rgba(153, 12, 22, 0.71) 100%); padding: 15px; border-radius: 10px;"><i class="fa-regular fa-circle-xmark"></i> &nbsp; <span style="color: #fff; font-size: 15px">'.. 'Obywatel [ {0} ] <span style="font-size: 15px; color: #fff;">- TRY » CZYNNOŚĆ NIEPOWIODŁA SIĘ</div>',
				args = { name, message, time }
			})
		end
	end
end)

RegisterNetEvent('esx_bwchat:pokazOpisChat')
AddEventHandler('esx_bwchat:pokazOpisChat', function(id, name, text)
	local pid = GetPlayerFromServerId(id)

	if pid == -1 then
		return
	end

	if pid ~= PlayerId() then
		local ped = Citizen.InvokeNative(0x43A66C31C68491C0, pid)
		if #(pCoords - GetEntityCoords(ped, true)) > 19.99 then
			return
		end
	end

	local ped = Citizen.InvokeNative(0x43A66C31C68491C0, pid)
	if IsEntityVisible(ped) then
		--TriggerEvent('chatMessage',"^*[" .. id .. "] Obywatel: ".. name, {240, 240, 240})
		TriggerEvent('chat:addMessage', {
			template = '<div style="background: linear-gradient(90deg,rgba(240, 26, 41, 0.71)  0%, rgba(153, 12, 22, 0.71) 100%); padding: 15px; border-radius: 10px;"><i class="fa-regular fa-circle-xmark"></i> &nbsp; <span style="color: #fff; font-size: 15px">'.. 'Obywatel [ {0} ] <span style="font-size: 15px; color: #fff;">- OPIS » {1}</div>',
			args = { name, message, time }
		})
	end
end)

local displayOpisHeight = -0.1

RegisterNetEvent('ManyPack:opis')
AddEventHandler('ManyPack:opis', function(player, opis)
    local info = opis
    local ajdi = player
    opisy[ajdi] = info
end)


RegisterNetEvent('ManyPack:opisInnychGraczy')
AddEventHandler('ManyPack:opisInnychGraczy', function()
    local AjDi = GetPlayerServerId(PlayerId())
    local MojOpis = opisy[AjDi]
    TriggerServerEvent('ManyPack:opisInnychGraczyServer', AjDi, MojOpis)
end)

--[[CreateThread(function()
    while true do
        Wait(0)
		local found = false
        for _, player in ipairs(GetActivePlayers()) do
			local ajdi = GetPlayerServerId(player)
            if (opisy[ajdi] ~= nil and tostring(opisy[ajdi]) ~= '') then

				local ped = Citizen.InvokeNative(0x43A66C31C68491C0, player)
				local playerCoords = pCoords
				local targetCoords = GetEntityCoords(ped, true)
				local targetheading = GetEntityHeading(ped)
				local distance2 = #(playerCoords - targetCoords)

				if distance2 < 20 and IsEntityVisible(ped) then
					local veh = GetVehiclePedIsIn(ped, false)
					found = true
					local x, y, z = targetCoords.x, targetCoords.y, targetCoords.z
					if veh ~= 0 then
						for i = -1, 6 do
							PedInVeh = GetPedInVehicleSeat(veh, i)
							if PedInVeh == ped then
								if i == -1 then
									cord = GetObjectOffsetFromCoords(x, y, z, targetheading, -0.45, 0.5, 0.5)
								elseif i == 0 then
									cord = GetObjectOffsetFromCoords(x, y, z, targetheading, 0.45, 0.5, 0.5)
								elseif i == 1 then
									cord = GetObjectOffsetFromCoords(x, y, z, targetheading, -0.45, -0.3, 0.5)
								elseif i == 2 then
									cord = GetObjectOffsetFromCoords(x, y, z, targetheading, 0.45, -0.3, 0.5)
								elseif i == 3 then
									cord = GetObjectOffsetFromCoords(x, y, z, targetheading, -0.45, 0.5, 0.5)
								elseif i == 4 then
									cord = GetObjectOffsetFromCoords(x, y, z, targetheading, 0.45, 0.5, 0.5)
								elseif i == 5 then
									cord = GetObjectOffsetFromCoords(x, y, z, targetheading, -0.45, -0.3, 0.5)
								elseif i == 6 then
									cord = GetObjectOffsetFromCoords(x, y, z, targetheading, 0.45, -0.3, 0.5)
								end
								if cord then
									x, y, z = cord.x, cord.y, cord.z
								end
							end
						end
					end
					local tekst = tostring(opisy[ajdi])
					DrawText3DOpis(x, y, z + displayOpisHeight, tekst)
				end
            end
        end
		if not found then
			Wait(400)
		end
    end
end)]]

function DrawText3DOpis(x,y,z, text)
    local onScreen,_x,_y=World3dToScreen2d(x,y,z)

    if onScreen then
        SetTextScale(0.55, 0.55)
		SetTextFont(4)
		SetTextProportional(1)
		SetTextColour(255, 255, 255, 215)
		SetTextDropShadow(2, 0, 0, 0, 255)
		SetTextEntry("STRING")
		SetTextCentre(1)
		AddTextComponentString(text)
        DrawText(_x,_y)
    end
end

RegisterNetEvent("textsent")
AddEventHandler('textsent', function(tPID, names2)
    TriggerEvent('chatMessage',"^*^1 Odpowiedź wysłana do: [^*^3"  .. tPID .. "^*^1] ^*^3" .. names2)
end)

RegisterNetEvent("textmsg")
AddEventHandler('textmsg', function(source, textmsg, names2, names3 )
	TriggerEvent('chatMessage',"^*^1 ADMIN: [^*^3"..source.."^*^1] [^*^3"  .. names3.. "^*^1]: ^*^3" .. textmsg)
end)