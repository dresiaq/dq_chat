ESX = exports['es_extended']:getSharedObject()

local cd = os.time()
local cdfirm = os.time()
local BlockTable = {}
local BlockTWT = {}
local BlockDW = {}
local opisy = {}

ESX.RegisterServerCallback("esx_marker:fetchUserRank", function(source, cb)
    local player = ESX.GetPlayerFromId(source)

    if player ~= nil then
        local playerGroup = player.getGroup()

        if playerGroup ~= nil then
            cb(playerGroup)
        else
            cb("user")
        end
    else
        cb("user")
    end
end)

local mode = "delete"
local kickmessage = "many_queue: Takie słowa to są zakazane!"
local blacklist = {
	"Hitler",
	"Hilter",
	"Himler",
	"Himmler",
	"Stalin",
	"Putin",
	"PixaRP",
	"NotRP",
	"213rp",
	'213RP',
	"sativa",
	"SativaRP",
	"HypeRP",
	"richrp.pl",
	"richrp",
	"213rp.pl",
	"213rp",
	"adrenalinarp.pl",
	"adrenalinarp",
	"asgard.",
	"asgard",
	"eulen.",
	"eulen",
	"skript.gg",
	"skript",
	"kosmici",
	"kosmici.space",
	"nigga",
	"nigga",
	"niga",
	"niger",
	"nigger",
	"pedal",
	"pedał",
	"pedała",
	"pedale",
	"simp",
	"down",
	"faggot",
	"upośledzony",
	"upośledzona",
	"retarded",
	"czarnuch",
	"cwel",
	"czarnuh",
	"żyd",
	"zyd",
	"hitler",
	"jebac disa",
	"nygus",
	"ciota",
	"cioty",
	"cioto",
	"cwelu",
	"cwele",
	"czarnuchu",
	"niggerze",
	"nigerze",
	"downie",
	"nygusie",
	"karzeł",
	"karzel",
	"simpie",
	"pedalskie",
	"zydzie",
	"żydzie",
	"geju",
	"administrator",
    "admin",
    "adm1n",
    "adm!n",
    "admln",
    "moderator",
    "owner",
    "nigger",
    "n1gger",
    "moderator",
    "eulencheats",
    "lynxmenu",
    "atgmenu",
    "hacker",
    "bastard",
    "hamhaxia",
    "333gang",
    "ukrp",
    "eguk",
    "n1gger",
    "n1ga",
    "nigga",
    "n1gga",
    "nigg3r",
    "nig3r",
    "shagged",
    "4dm1n",
    "4dmin",
    "m0d3r4t0r",
    "n199er",
    "n1993r",
    "rustchance.com",
    "rustchance",
    "hellcase.com",
    "hellcase",
    "youtube.com",
    "youtu.be",
    "youtube",
    "twitch.tv",
    "twitch",
	"☠️",
	"😀",
	"😃",
	"😄",
	"😁",
	"😆",
	"😅",
	"😂",
	"🤣",
	"🥲",
	"☺️",
	"😊",
	"😇",
	"🙂",
	"🙃",
	"😉",
	"😌",
	"😍",
	"🥰",
	"😘",
	"😗",
	"😙",
	"😚",
	"😋",
	"😛",
	"😝",
	"😜",
	"🤪",
	"🤨",
	"🧐",
	"🤓 ",
	"😎 ",
	"🥸 ",
	"🤩 ",
	"🥳 ",
	"😏 ",
	"😒 ",
	"😞 ",
	"😔 ",
	"😟 ",
	"😕 ",
	"🙁 ",
	"☹️ ",
	"😣 ",
	"😖 ",
	"😫 ",
	"😩 ",
	"🥺 ",
	"😢 ",
	"😭",
	"😤 ",
	"😠",
	"😡",
	"🤬",
	"🤯 ",
	"😳 ",
	"🥵 ",
	"🥶 ",
	"😱 ",
	"😨 ",
	"😰 ",
	"😥 ",
	"😓 ",
	"🤗 ",
	"🤔 ",
	"🤭 ",
	"🤫 ",
	"🤥 ",
	"😶 ",
	"😐 ",
	"😑 ",
	"😬 ",
	"🙄 ",
	"😯 ",
	"😦 ",
	"😧 ",
	"😮 ",
	"😲 ",
	"🥱 ",
	"😴 ",
	"🤤 ",
	"😪 ",
	"😵 ",
	"🤐 ",
	"🥴 ",
	"🤢 ",
	"🤮",
	"🤧 ",
	"😷 ",
	"🤒 ",
	"🤕 ",
	"🤑 ",
	"🤠 ",
	"😈 ",
	"👿 ",
	"👹 ",
	"👺 ",
	"🤡 ",
	"💩 ",
	"👻 ",
	"💀 ",
	"☠️ ",
	"👽 ",
	"👾 ",
	"🤖 ",
	"🎃 ",
	"😺 ",
	"😸 ",
	"😹 ",
	"😻 ",
	"😼 ",
	"😽 ",
	"🙀 ",
	"😿 ",
	"😾",
    "anticheat",
    "fucking",
    "ψ",
    "@",
    "&",
    "{",
    "}",
    ";",
    "ϟ",
    "♕",
    "Æ",
    "Œ",
    "‰",
    "™",
    "š",
    "œ",
    "Ÿ",
    "µ",
    "ß",
    "±",
    "¦",
    "»",
    "«",
    "¼",
    "½",
    "¾",
    "¬",
    "¿",
    "Ñ",
    "®",
    "©",
    "²",
    "·",
    "•",
    "°",
    "þ",
    "ベ",
    "ル",
    "ろ",
    "ぬ",
    "ふ",
    "う",
    "え",
    "お",
    "や",
    "ゆ",
    "よ",
    "わ",
    "ほ",
    "へ",
    "た",
    "て",
    "い",
    "す",
    "か",
    "ん",
    "な",
    "に",
    "ら",
    "ぜ",
    "む",
    "ち",
    "と",
    "し",
    "は",
    "き",
    "く",
    "ま",
    "の",
    "り",
    "れ",
    "け",
    "む",
    "つ",
    "さ",
    "そ",
    "ひ",
    "こ",
    "み",
    "も",
    "ね",
    "る",
    "め",
    "ロ",
    "ヌ",
    "フ",
    "ア",
    "ウ",
    "エ",
    "オ",
    "ヤ",
    "ユ",
    "ヨ",
    "ワ",
    "ホ",
    "ヘ",
    "タ",
    "テ",
    "イ",
    "ス",
    "カ",
    "ン",
    "ナ",
    "ニ",
    "ラ",
    "セ",
    "ム",
    "チ",
    "ト",
    "シ",
    "ハ",
    "キ",
    "ク",
    "マ",
    "ノ",
    "リ",
    "レ",
    "ケ",
    "ム",
    "ツ",
    "サ",
    "ソ",
    "ヒ",
    "コ",
    "ミ",
    "モ",
    "ネ",
    "ル",
    "メ",
    "✪",
    "Ä",
    "ƒ",
    "Ã",
    "¢",
    "?",
    "†",
    "€",
    "웃",
    "и",
    "】",
    "【",
    "j4p.pl",
    "ֆ",
    "ȶ",
    "你",
    "好",
    "爱",
    "幸",
    "福",
    "猫",
    "狗",
    "微",
    "笑",
    "中",
    "安",
    "東",
    "尼",
    "杰",
    "诶",
    "西",
    "开",
    "陈",
    "瑞",
    "华",
    "馬",
    "塞",
    "洛",
    "ダ",
    "仇",
    "觉",
    "感",
    "衣",
    "德",
    "曼",
    "L͙",
    "a͙",
    "l͙",
    "ľ̶̚͝",
    "Ḩ̷̤͚̤͑͂̎̎͆",
    "a̸̢͉̠͎͒͌͐̑̇",
    "♚",
    "я",
    "Ʒ",
    "Ӂ̴",
    "Ƹ̴",
    "≋",
    "civilgamers.com",
    "civilgamers",
    "csgoempire.com",
    "csgoempire",
    "g4skins.com",
    "g4skins",
    "gameodds.gg",
    "duckfuck.com",
    "crysishosting.com",
    "crysishosting",
    "key-drop.com",
    "key-drop.pl",
    "skinhub.com",
    "skinhub",
    "`",
    "¤",
    "¡",
    "casedrop.eu",
    "casedrop",
    "cs.money",
    "rustypot.com",
    "✈",
    "⛧",
    "☭",
    "☣",
    "✠",
    "dkb.xss.ht",
    "( . )( . )",
    "⚆",
    "╮",
    "╭",
    "rampage.lt",
    "?",
    "xcasecsgo.com",
    "xcasecsgo",
    "csgocases.com",
    "csgocases",
    "K9GrillzUK.co.uk",
    "moat.gg",
    "princevidz.com",
    "princevidz",
    "pvpro.com",
    "Pvpro",
    "ez.krimes.ro",
    "loot.farm",
    "arma3fisherslife.net",
    "arma3fisherslife",
    "egamers.io",
    "ifn.gg",
    "key-drop",
    "sups.gg",
    "tradeit.gg",
    "§",
    "csgotraders.net",
    "csgotraders",
    "Σ","Ξ",
    "hurtfun.com",
    "hurtfun",
    "gamekit.com",
    "¥",
    "t.tv",
    "yandex.ru",
    "yandex",
    "csgofly.com",
    "csgofly",
    "pornhub.com",
    "pornhub",
    "一",
    "",
    "Ｊ",
    "◢",
    "◤",
    "⋡",
    "℟",
    "ᴮ",
    "ᴼ",
    "ᴛᴇᴀᴍ",
    "cs.deals",
    "twat",
    "STRESS.PW",
    "<script",
	"skript.gg",
	"skript",
}

function getIdentity(source)
	local identifier = ESX.GetPlayerFromId(source)
	local result = MySQL.Sync.fetchAll("SELECT * FROM users WHERE identifier = @identifier", {['@identifier'] = identifier.identifier})
	if result[1] ~= nil then
		local identity = result[1]


		return {
			identifier = identity['identifier'],
			name = identity['name'],
			firstname = identity['firstname'],
			lastname = identity['lastname'],
			dateofbirth = identity['dateofbirth'],
			sex = identity['sex'],
			nationality = identity['nationality'],
			job = identity['job'],
			group = identity['group'],
			bankaccountnumber = identity['bankaccountnumber']
		}
	else
		return nil
	end
end

AddEventHandler("chatMessage", function(source, name, message)
	if(IsPlayerAceAllowed(source, "chatfilter:bypass")) then else
		CancelEvent()
		local finalmessage = message:lower()
		finalmessage = finalmessage:gsub(" ", "")
		finalmessage = finalmessage:gsub("%-", "")
		finalmessage = finalmessage:gsub("%.", "")
		finalmessage = finalmessage:gsub("$", "s")
		finalmessage = finalmessage:gsub("€", "e")
		finalmessage = finalmessage:gsub(",", "")
		finalmessage = finalmessage:gsub(";", "")
		finalmessage = finalmessage:gsub(":", "")
		finalmessage = finalmessage:gsub("*", "")
		finalmessage = finalmessage:gsub("_", "")
		finalmessage = finalmessage:gsub("|", "")
		finalmessage = finalmessage:gsub("/", "")
		finalmessage = finalmessage:gsub("<", "")
		finalmessage = finalmessage:gsub(">", "")
		finalmessage = finalmessage:gsub("ß", "ss")
		finalmessage = finalmessage:gsub("&", "")
		finalmessage = finalmessage:gsub("+", "")
		finalmessage = finalmessage:gsub("¦", "")
		finalmessage = finalmessage:gsub("§", "s")
		finalmessage = finalmessage:gsub("°", "")
		finalmessage = finalmessage:gsub("#", "")
		finalmessage = finalmessage:gsub("@", "a")
		finalmessage = finalmessage:gsub("\"", "")
		finalmessage = finalmessage:gsub("%(", "")
		finalmessage = finalmessage:gsub("%)", "")
		finalmessage = finalmessage:gsub("=", "")
		finalmessage = finalmessage:gsub("?", "")
		finalmessage = finalmessage:gsub("!", "")
		finalmessage = finalmessage:gsub("´", "")
		finalmessage = finalmessage:gsub("`", "")
		finalmessage = finalmessage:gsub("'", "")
		finalmessage = finalmessage:gsub("%^", "")
		finalmessage = finalmessage:gsub("~", "")
		finalmessage = finalmessage:gsub("%[", "")
		finalmessage = finalmessage:gsub("]", "")
		finalmessage = finalmessage:gsub("{", "")
		finalmessage = finalmessage:gsub("}", "")
		finalmessage = finalmessage:gsub("£", "e")
		finalmessage = finalmessage:gsub("¨", "")
		finalmessage = finalmessage:gsub("ç", "c")
		finalmessage = finalmessage:gsub("¬", "")
		finalmessage = finalmessage:gsub("\\", "")
		finalmessage = finalmessage:gsub("1", "i")
		finalmessage = finalmessage:gsub("3", "e")
		finalmessage = finalmessage:gsub("4", "a")
		finalmessage = finalmessage:gsub("5", "s")
		finalmessage = finalmessage:gsub("0", "o")

		local lastchar = ""
		local output = ""
		for char in finalmessage:gmatch(".") do
			if(char ~= lastchar) then
				output = output .. char
			end
			lastchar = char
		end

		local send = true
		for i in pairs(blacklist) do
			if(output:find(blacklist[i])) then
				if(mode == "delete") then

				elseif(mode == "kick") then
					DropPlayer(source, kickmessage)
				end
				send = false
				break
			end
		end
		if(send) then
			if string.sub(message, 1, string.len("/")) ~= "/" then
				local xPlayer = ESX.GetPlayerFromId(source)
				------exports['many-logs']:SendLog(source, "LOOC: " .. message, 'chat', '9807270')
				local ident = xPlayer.getIdentifier()
				local prefix = Config.privPrefix[ident] or ""
				local color = Config.privColor[ident] or {}
				local username = GetPlayerName(source)

				if xPlayer ~= nil then
					TriggerClientEvent("sendProximityMessage", -1, username, source, xPlayer.group, message, prefix, color)
				end
			end
			CancelEvent()
		end
	end
end)

RegisterCommand('me', function(source, args, message, rawCommand)
	if(IsPlayerAceAllowed(source, "chatfilter:bypass")) then else
		CancelEvent()
		local finalmessage = message:lower()
		finalmessage = finalmessage:gsub(" ", "")
		finalmessage = finalmessage:gsub("%-", "")
		finalmessage = finalmessage:gsub("%.", "")
		finalmessage = finalmessage:gsub("$", "s")
		finalmessage = finalmessage:gsub("€", "e")
		finalmessage = finalmessage:gsub(",", "")
		finalmessage = finalmessage:gsub(";", "")
		finalmessage = finalmessage:gsub(":", "")
		finalmessage = finalmessage:gsub("*", "")
		finalmessage = finalmessage:gsub("_", "")
		finalmessage = finalmessage:gsub("|", "")
		finalmessage = finalmessage:gsub("/", "")
		finalmessage = finalmessage:gsub("<", "")
		finalmessage = finalmessage:gsub(">", "")
		finalmessage = finalmessage:gsub("ß", "ss")
		finalmessage = finalmessage:gsub("&", "")
		finalmessage = finalmessage:gsub("+", "")
		finalmessage = finalmessage:gsub("¦", "")
		finalmessage = finalmessage:gsub("§", "s")
		finalmessage = finalmessage:gsub("°", "")
		finalmessage = finalmessage:gsub("#", "")
		finalmessage = finalmessage:gsub("@", "a")
		finalmessage = finalmessage:gsub("\"", "")
		finalmessage = finalmessage:gsub("%(", "")
		finalmessage = finalmessage:gsub("%)", "")
		finalmessage = finalmessage:gsub("=", "")
		finalmessage = finalmessage:gsub("?", "")
		finalmessage = finalmessage:gsub("!", "")
		finalmessage = finalmessage:gsub("´", "")
		finalmessage = finalmessage:gsub("`", "")
		finalmessage = finalmessage:gsub("'", "")
		finalmessage = finalmessage:gsub("%^", "")
		finalmessage = finalmessage:gsub("~", "")
		finalmessage = finalmessage:gsub("%[", "")
		finalmessage = finalmessage:gsub("]", "")
		finalmessage = finalmessage:gsub("{", "")
		finalmessage = finalmessage:gsub("}", "")
		finalmessage = finalmessage:gsub("£", "e")
		finalmessage = finalmessage:gsub("¨", "")
		finalmessage = finalmessage:gsub("ç", "c")
		finalmessage = finalmessage:gsub("¬", "")
		finalmessage = finalmessage:gsub("\\", "")
		finalmessage = finalmessage:gsub("1", "i")
		finalmessage = finalmessage:gsub("3", "e")
		finalmessage = finalmessage:gsub("4", "a")
		finalmessage = finalmessage:gsub("5", "s")
		finalmessage = finalmessage:gsub("0", "o")

		local lastchar = ""
		local output = ""
		for char in finalmessage:gmatch(".") do
			if(char ~= lastchar) then
				output = output .. char
			end
			lastchar = char
		end

		local send = true
		for i in pairs(blacklist) do
			if(output:find(blacklist[i])) then
				if(mode == "delete") then

				elseif(mode == "kick") then
					DropPlayer(source, kickmessage)
				end
				send = false
				break
			end
		end
		if(send) then
			local xPlayer = ESX.GetPlayerFromId(source)
			local czas = os.date("%Y/%m/%d %X")
			TriggerClientEvent("sendProximityMessageMe", -1, source, source, table.concat(args, " "))

			local text = ''
			for i = 1,#args do
				text = text .. ' ' .. args[i]
			end

			color = {r = 255, g = 0, b = 255, alpha = -1}
			----exports['many-logs']:SendLog(source, "ME: " .. text, 'chat', '15158332')
			TriggerClientEvent('esx_rpchat:triggerDisplay', -1, text, source, color)
		end
	end
end, false)

RegisterCommand('news', function(source, args, message, rawCommand)
	if(IsPlayerAceAllowed(source, "chatfilter:bypass")) then else
		CancelEvent()
		local finalmessage = message:lower()
		finalmessage = finalmessage:gsub(" ", "")
		finalmessage = finalmessage:gsub("%-", "")
		finalmessage = finalmessage:gsub("%.", "")
		finalmessage = finalmessage:gsub("$", "s")
		finalmessage = finalmessage:gsub("€", "e")
		finalmessage = finalmessage:gsub(",", "")
		finalmessage = finalmessage:gsub(";", "")
		finalmessage = finalmessage:gsub(":", "")
		finalmessage = finalmessage:gsub("*", "")
		finalmessage = finalmessage:gsub("_", "")
		finalmessage = finalmessage:gsub("|", "")
		finalmessage = finalmessage:gsub("/", "")
		finalmessage = finalmessage:gsub("<", "")
		finalmessage = finalmessage:gsub(">", "")
		finalmessage = finalmessage:gsub("ß", "ss")
		finalmessage = finalmessage:gsub("&", "")
		finalmessage = finalmessage:gsub("+", "")
		finalmessage = finalmessage:gsub("¦", "")
		finalmessage = finalmessage:gsub("§", "s")
		finalmessage = finalmessage:gsub("°", "")
		finalmessage = finalmessage:gsub("#", "")
		finalmessage = finalmessage:gsub("@", "a")
		finalmessage = finalmessage:gsub("\"", "")
		finalmessage = finalmessage:gsub("%(", "")
		finalmessage = finalmessage:gsub("%)", "")
		finalmessage = finalmessage:gsub("=", "")
		finalmessage = finalmessage:gsub("?", "")
		finalmessage = finalmessage:gsub("!", "")
		finalmessage = finalmessage:gsub("´", "")
		finalmessage = finalmessage:gsub("`", "")
		finalmessage = finalmessage:gsub("'", "")
		finalmessage = finalmessage:gsub("%^", "")
		finalmessage = finalmessage:gsub("~", "")
		finalmessage = finalmessage:gsub("%[", "")
		finalmessage = finalmessage:gsub("]", "")
		finalmessage = finalmessage:gsub("{", "")
		finalmessage = finalmessage:gsub("}", "")
		finalmessage = finalmessage:gsub("£", "e")
		finalmessage = finalmessage:gsub("¨", "")
		finalmessage = finalmessage:gsub("ç", "c")
		finalmessage = finalmessage:gsub("¬", "")
		finalmessage = finalmessage:gsub("\\", "")
		finalmessage = finalmessage:gsub("1", "i")
		finalmessage = finalmessage:gsub("3", "e")
		finalmessage = finalmessage:gsub("4", "a")
		finalmessage = finalmessage:gsub("5", "s")
		finalmessage = finalmessage:gsub("0", "o")

		local lastchar = ""
		local output = ""
		for char in finalmessage:gmatch(".") do
			if(char ~= lastchar) then
				output = output .. char
			end
			lastchar = char
		end

		local send = true
		for i in pairs(blacklist) do
			if(output:find(blacklist[i])) then
				if(mode == "delete") then

				elseif(mode == "kick") then
					DropPlayer(source, kickmessage)
				end
				send = false
				break
			end
		end
		if(send) then
			local xPlayer = ESX.GetPlayerFromId(source)
			if CheckPhone(xPlayer.source) <= 0 then
				xPlayer.showNotification('Nie posiadasz telefonu.')
				return
			end

			if os.time() < cd then
				xPlayer.showNotification('Poczekaj chwilę, aż wszyscy odczytają najnowszego newsa!')
				return
			end

			if xPlayer.job.name == 'police' or xPlayer.job.name == 'sheriff' or xPlayer.job.name == 'ambulance' then
				args = table.concat(args, ' ')
				cd = os.time() + 60
				TriggerClientEvent("manypackChat:sendNews", -1, xPlayer.source, xPlayer.job.label, {120, 255, 120}, args)
				----exports['many-logs']:SendLog(source, "NEWS: [" .. xPlayer.job.label .. "]: " .. args, 'chat', '8359053')
			elseif xPlayer.job.name == 'casino' or xPlayer.job.name == 'mechanik' or xPlayer.job.name == 'gheneraugarage' then
				if xPlayer.getAccount('bank').money <= 3000 then
					xPlayer.showNotification('Nie posiadasz wystarczająco gotówki w banku, aby wysłać wiadomość na wiadomościach')
					return
				end
				args = table.concat(args, ' ')
				local jobLabel = xPlayer.job.label
				if xPlayer.secondjob.name == 'casino' then
					jobLabel = xPlayer.secondjob.label
				end
				cd = os.time() + 60
				TriggerClientEvent("manypackChat:sendNews", -1, xPlayer.source, xPlayer.job.label, {120, 255, 120}, args)
				----exports['many-logs']:SendLog(source, "NEWS: [" .. jobLabel .. "]: " .. args, 'chat', '8359053')
				xPlayer.removeAccountMoney('bank', 3000)
			else
				TriggerClientEvent('chat:addMessage', source, "SYSTEM", {255, 0, 0}, "Nie posiadasz permisji do użycia tej komendy!")
			end
		end
	end
end, false)

RegisterCommand('newsfirma', function(source, args, message, rawCommand)
	if(IsPlayerAceAllowed(source, "chatfilter:bypass")) then else
		CancelEvent()
		local finalmessage = message:lower()
		finalmessage = finalmessage:gsub(" ", "")
		finalmessage = finalmessage:gsub("%-", "")
		finalmessage = finalmessage:gsub("%.", "")
		finalmessage = finalmessage:gsub("$", "s")
		finalmessage = finalmessage:gsub("€", "e")
		finalmessage = finalmessage:gsub(",", "")
		finalmessage = finalmessage:gsub(";", "")
		finalmessage = finalmessage:gsub(":", "")
		finalmessage = finalmessage:gsub("*", "")
		finalmessage = finalmessage:gsub("_", "")
		finalmessage = finalmessage:gsub("|", "")
		finalmessage = finalmessage:gsub("/", "")
		finalmessage = finalmessage:gsub("<", "")
		finalmessage = finalmessage:gsub(">", "")
		finalmessage = finalmessage:gsub("ß", "ss")
		finalmessage = finalmessage:gsub("&", "")
		finalmessage = finalmessage:gsub("+", "")
		finalmessage = finalmessage:gsub("¦", "")
		finalmessage = finalmessage:gsub("§", "s")
		finalmessage = finalmessage:gsub("°", "")
		finalmessage = finalmessage:gsub("#", "")
		finalmessage = finalmessage:gsub("@", "a")
		finalmessage = finalmessage:gsub("\"", "")
		finalmessage = finalmessage:gsub("%(", "")
		finalmessage = finalmessage:gsub("%)", "")
		finalmessage = finalmessage:gsub("=", "")
		finalmessage = finalmessage:gsub("?", "")
		finalmessage = finalmessage:gsub("!", "")
		finalmessage = finalmessage:gsub("´", "")
		finalmessage = finalmessage:gsub("`", "")
		finalmessage = finalmessage:gsub("'", "")
		finalmessage = finalmessage:gsub("%^", "")
		finalmessage = finalmessage:gsub("~", "")
		finalmessage = finalmessage:gsub("%[", "")
		finalmessage = finalmessage:gsub("]", "")
		finalmessage = finalmessage:gsub("{", "")
		finalmessage = finalmessage:gsub("}", "")
		finalmessage = finalmessage:gsub("£", "e")
		finalmessage = finalmessage:gsub("¨", "")
		finalmessage = finalmessage:gsub("ç", "c")
		finalmessage = finalmessage:gsub("¬", "")
		finalmessage = finalmessage:gsub("\\", "")
		finalmessage = finalmessage:gsub("1", "i")
		finalmessage = finalmessage:gsub("3", "e")
		finalmessage = finalmessage:gsub("4", "a")
		finalmessage = finalmessage:gsub("5", "s")
		finalmessage = finalmessage:gsub("0", "o")

		local lastchar = ""
		local output = ""
		for char in finalmessage:gmatch(".") do
			if(char ~= lastchar) then
				output = output .. char
			end
			lastchar = char
		end

		local send = true
		for i in pairs(blacklist) do
			if(output:find(blacklist[i])) then
				if(mode == "delete") then

				elseif(mode == "kick") then
					DropPlayer(source, kickmessage)
				end
				send = false
				break
			end
		end
		if(send) then
			local xPlayer = ESX.GetPlayerFromId(source)
			if CheckPhone(xPlayer.source) <= 0 then
				xPlayer.showNotification('Nie posiadasz telefonu.')
				return
			end

			if (xPlayer.secondjob.name == 'winiarz' or xPlayer.secondjob.name == 'weazel' or xPlayer.secondjob.name == 'taxi' or xPlayer.secondjob.name == 'slaughter' or xPlayer.secondjob.name == 'rafiner' or xPlayer.secondjob.name == 'pizzeria' or xPlayer.secondjob.name == 'miner' or xPlayer.secondjob.name == 'milkman' or xPlayer.secondjob.name == 'krawiec' or xPlayer.secondjob.name == 'kawiarnia' or xPlayer.secondjob.name == 'grower' or xPlayer.secondjob.name == 'fisherman' or xPlayer.secondjob.name == 'farming' or xPlayer.secondjob.name == 'courier' or xPlayer.secondjob.name == 'burgershot' or xPlayer.secondjob.name == 'baker' or xPlayer.secondjob.name == 'x-gamer') and xPlayer.secondjob.grade > 5 then
				if xPlayer.getAccount('bank').money >= 2500 then
					if os.time() < cdfirm then
						xPlayer.showNotification('~b~Poczekaj chwilę, nie możesz tak szybko wysyłać ogłoszeń firmy')
						return
					end
					args = table.concat(args, ' ')
					cdfirm = os.time() + 900
					TriggerClientEvent("manypackChat:sendNewsCompany", -1, xPlayer.source, xPlayer.secondjob.label, {120, 255, 120}, args)
					----exports['many-logs']:SendLog(source, "OGŁOSZENIE FIRMY: [" .. xPlayer.secondjob.label .. "]: " .. args, 'chat', '8359053')
					xPlayer.removeAccountMoney('bank', 2500)
					xPlayer.showNotification('~b~Pobrano ~r~2500$ ~b~za wysłanie ogłoszenia firmowego!')
				else
					xPlayer.showNotification('~b~Nie masz tyle pieniędzy [Wymaganie 10.000$ w banku]!')
				end
			else
				xPlayer.showNotification('~b~Nie możesz używać tej komendy!')
			end
		end
	end
end, false)

RegisterCommand('try', function(source, args, message, rawCommand)
	if(IsPlayerAceAllowed(source, "chatfilter:bypass")) then else
		CancelEvent()
		local finalmessage = message:lower()
		finalmessage = finalmessage:gsub(" ", "")
		finalmessage = finalmessage:gsub("%-", "")
		finalmessage = finalmessage:gsub("%.", "")
		finalmessage = finalmessage:gsub("$", "s")
		finalmessage = finalmessage:gsub("€", "e")
		finalmessage = finalmessage:gsub(",", "")
		finalmessage = finalmessage:gsub(";", "")
		finalmessage = finalmessage:gsub(":", "")
		finalmessage = finalmessage:gsub("*", "")
		finalmessage = finalmessage:gsub("_", "")
		finalmessage = finalmessage:gsub("|", "")
		finalmessage = finalmessage:gsub("/", "")
		finalmessage = finalmessage:gsub("<", "")
		finalmessage = finalmessage:gsub(">", "")
		finalmessage = finalmessage:gsub("ß", "ss")
		finalmessage = finalmessage:gsub("&", "")
		finalmessage = finalmessage:gsub("+", "")
		finalmessage = finalmessage:gsub("¦", "")
		finalmessage = finalmessage:gsub("§", "s")
		finalmessage = finalmessage:gsub("°", "")
		finalmessage = finalmessage:gsub("#", "")
		finalmessage = finalmessage:gsub("@", "a")
		finalmessage = finalmessage:gsub("\"", "")
		finalmessage = finalmessage:gsub("%(", "")
		finalmessage = finalmessage:gsub("%)", "")
		finalmessage = finalmessage:gsub("=", "")
		finalmessage = finalmessage:gsub("?", "")
		finalmessage = finalmessage:gsub("!", "")
		finalmessage = finalmessage:gsub("´", "")
		finalmessage = finalmessage:gsub("`", "")
		finalmessage = finalmessage:gsub("'", "")
		finalmessage = finalmessage:gsub("%^", "")
		finalmessage = finalmessage:gsub("~", "")
		finalmessage = finalmessage:gsub("%[", "")
		finalmessage = finalmessage:gsub("]", "")
		finalmessage = finalmessage:gsub("{", "")
		finalmessage = finalmessage:gsub("}", "")
		finalmessage = finalmessage:gsub("£", "e")
		finalmessage = finalmessage:gsub("¨", "")
		finalmessage = finalmessage:gsub("ç", "c")
		finalmessage = finalmessage:gsub("¬", "")
		finalmessage = finalmessage:gsub("\\", "")
		finalmessage = finalmessage:gsub("1", "i")
		finalmessage = finalmessage:gsub("3", "e")
		finalmessage = finalmessage:gsub("4", "a")
		finalmessage = finalmessage:gsub("5", "s")
		finalmessage = finalmessage:gsub("0", "o")

		local lastchar = ""
		local output = ""
		for char in finalmessage:gmatch(".") do
			if(char ~= lastchar) then
				output = output .. char
			end
			lastchar = char
		end

		local send = true
		for i in pairs(blacklist) do
			if(output:find(blacklist[i])) then
				if(mode == "delete") then

				elseif(mode == "kick") then
					DropPlayer(source, kickmessage)
				end
				send = false
				break
			end
		end
		if(send) then
			local xPlayer = ESX.GetPlayerFromId(source)
			local czas = os.date("%Y/%m/%d %X")
			local czy = math.random(1, 2)
			TriggerClientEvent("sendProximityMessageCzy", -1, source, source, table.concat(args, " "), czy)

			--[[local text = ''

			if czy == 1 then
				text = 'Udane'
			elseif czy == 2 then
				text = 'Nieudane'
			end

			for i = 1,#args do
				text = text .. ' ' .. args[i]
			end

			color = {r = 255, g = 182, b = 72, alpha = 240}
			----exports['many-logs']:SendLog(source, "DO: " .. text, 'chat', '3066993')
			TriggerClientEvent('esx_rpchat:triggerDisplay', -1, text, source, color)]]
		end
	end
end, false)

RegisterCommand('do', function(source, args, message, rawCommand)
	if(IsPlayerAceAllowed(source, "chatfilter:bypass")) then else
		CancelEvent()
		local finalmessage = message:lower()
		finalmessage = finalmessage:gsub(" ", "")
		finalmessage = finalmessage:gsub("%-", "")
		finalmessage = finalmessage:gsub("%.", "")
		finalmessage = finalmessage:gsub("$", "s")
		finalmessage = finalmessage:gsub("€", "e")
		finalmessage = finalmessage:gsub(",", "")
		finalmessage = finalmessage:gsub(";", "")
		finalmessage = finalmessage:gsub(":", "")
		finalmessage = finalmessage:gsub("*", "")
		finalmessage = finalmessage:gsub("_", "")
		finalmessage = finalmessage:gsub("|", "")
		finalmessage = finalmessage:gsub("/", "")
		finalmessage = finalmessage:gsub("<", "")
		finalmessage = finalmessage:gsub(">", "")
		finalmessage = finalmessage:gsub("ß", "ss")
		finalmessage = finalmessage:gsub("&", "")
		finalmessage = finalmessage:gsub("+", "")
		finalmessage = finalmessage:gsub("¦", "")
		finalmessage = finalmessage:gsub("§", "s")
		finalmessage = finalmessage:gsub("°", "")
		finalmessage = finalmessage:gsub("#", "")
		finalmessage = finalmessage:gsub("@", "a")
		finalmessage = finalmessage:gsub("\"", "")
		finalmessage = finalmessage:gsub("%(", "")
		finalmessage = finalmessage:gsub("%)", "")
		finalmessage = finalmessage:gsub("=", "")
		finalmessage = finalmessage:gsub("?", "")
		finalmessage = finalmessage:gsub("!", "")
		finalmessage = finalmessage:gsub("´", "")
		finalmessage = finalmessage:gsub("`", "")
		finalmessage = finalmessage:gsub("'", "")
		finalmessage = finalmessage:gsub("%^", "")
		finalmessage = finalmessage:gsub("~", "")
		finalmessage = finalmessage:gsub("%[", "")
		finalmessage = finalmessage:gsub("]", "")
		finalmessage = finalmessage:gsub("{", "")
		finalmessage = finalmessage:gsub("}", "")
		finalmessage = finalmessage:gsub("£", "e")
		finalmessage = finalmessage:gsub("¨", "")
		finalmessage = finalmessage:gsub("ç", "c")
		finalmessage = finalmessage:gsub("¬", "")
		finalmessage = finalmessage:gsub("\\", "")
		finalmessage = finalmessage:gsub("1", "i")
		finalmessage = finalmessage:gsub("3", "e")
		finalmessage = finalmessage:gsub("4", "a")
		finalmessage = finalmessage:gsub("5", "s")
		finalmessage = finalmessage:gsub("0", "o")

		local lastchar = ""
		local output = ""
		for char in finalmessage:gmatch(".") do
			if(char ~= lastchar) then
				output = output .. char
			end
			lastchar = char
		end

		local send = true
		for i in pairs(blacklist) do
			if(output:find(blacklist[i])) then
				if(mode == "delete") then

				elseif(mode == "kick") then
					DropPlayer(source, kickmessage)
				end
				send = false
				break
			end
		end
		if(send) then
			local xPlayer = ESX.GetPlayerFromId(source)
			local czas = os.date("%Y/%m/%d %X")
			TriggerClientEvent("sendProximityMessageDo", -1, source, source, table.concat(args, " "))

			local text = ''
			for i = 1,#args do
				text = text .. ' ' .. args[i]
			end

			color = {r = 238, g = 145, b = 4, alpha = 255}
			----exports['many-logs']:SendLog(source, "DO: " .. text, 'chat', '3066993')
			TriggerClientEvent('esx_rpchat:triggerDisplay', -1, text, source, color)
		end
	end
end, false)

local Colors = {
	['best'] = {0, 0, 0},
	['dev'] = {0, 0, 128},
	['superadmin'] = {255, 0, 0},
	['admin'] = {255, 0, 0},
	['starszyadmin'] = {50, 168, 82},
	['starszymod'] = {50, 168, 82},
	['mod'] = {132, 112, 255},
	['support'] = {255, 165, 0},
	['trialsupport'] = {255, 255, 0},
}

--[[RegisterCommand('ooc', function(source, args, message, rawCommand)
	if(IsPlayerAceAllowed(source, "chatfilter:bypass")) then else
		CancelEvent()
		local finalmessage = message:lower()
		finalmessage = finalmessage:gsub(" ", "")
		finalmessage = finalmessage:gsub("%-", "")
		finalmessage = finalmessage:gsub("%.", "")
		finalmessage = finalmessage:gsub("$", "s")
		finalmessage = finalmessage:gsub("€", "e")
		finalmessage = finalmessage:gsub(",", "")
		finalmessage = finalmessage:gsub(";", "")
		finalmessage = finalmessage:gsub(":", "")
		finalmessage = finalmessage:gsub("*", "")
		finalmessage = finalmessage:gsub("_", "")
		finalmessage = finalmessage:gsub("|", "")
		finalmessage = finalmessage:gsub("/", "")
		finalmessage = finalmessage:gsub("<", "")
		finalmessage = finalmessage:gsub(">", "")
		finalmessage = finalmessage:gsub("ß", "ss")
		finalmessage = finalmessage:gsub("&", "")
		finalmessage = finalmessage:gsub("+", "")
		finalmessage = finalmessage:gsub("¦", "")
		finalmessage = finalmessage:gsub("§", "s")
		finalmessage = finalmessage:gsub("°", "")
		finalmessage = finalmessage:gsub("#", "")
		finalmessage = finalmessage:gsub("@", "a")
		finalmessage = finalmessage:gsub("\"", "")
		finalmessage = finalmessage:gsub("%(", "")
		finalmessage = finalmessage:gsub("%)", "")
		finalmessage = finalmessage:gsub("=", "")
		finalmessage = finalmessage:gsub("?", "")
		finalmessage = finalmessage:gsub("!", "")
		finalmessage = finalmessage:gsub("´", "")
		finalmessage = finalmessage:gsub("`", "")
		finalmessage = finalmessage:gsub("'", "")
		finalmessage = finalmessage:gsub("%^", "")
		finalmessage = finalmessage:gsub("~", "")
		finalmessage = finalmessage:gsub("%[", "")
		finalmessage = finalmessage:gsub("]", "")
		finalmessage = finalmessage:gsub("{", "")
		finalmessage = finalmessage:gsub("}", "")
		finalmessage = finalmessage:gsub("£", "e")
		finalmessage = finalmessage:gsub("¨", "")
		finalmessage = finalmessage:gsub("ç", "c")
		finalmessage = finalmessage:gsub("¬", "")
		finalmessage = finalmessage:gsub("\\", "")
		finalmessage = finalmessage:gsub("1", "i")
		finalmessage = finalmessage:gsub("3", "e")
		finalmessage = finalmessage:gsub("4", "a")
		finalmessage = finalmessage:gsub("5", "s")
		finalmessage = finalmessage:gsub("0", "o")

		local lastchar = ""
		local output = ""
		for char in finalmessage:gmatch(".") do
			if(char ~= lastchar) then
				output = output .. char
			end
			lastchar = char
		end

		local send = true
		for i in pairs(blacklist) do
			if(output:find(blacklist[i])) then
				if(mode == "delete") then

				elseif(mode == "kick") then
					DropPlayer(source, kickmessage)
				end
				send = false
				break
			end
		end
		if(send) then
			local _source = source
			local xPlayer = ESX.GetPlayerFromId(_source)
			local userColor = Colors[xPlayer.group]
			if xPlayer.group ~= nil and xPlayer.group ~= 'user' then
				TriggerClientEvent("manypackChat:addOOC", -1, _source, GetPlayerName(_source), userColor, table.concat(args, " "), "fas fa-shield-alt")
				----exports['many-logs']:SendLog(_source, "OOC: " .. table.concat(args, " "), 'chat')
			end
		end
	end
end, false)]]

--[[RegisterCommand('crimeooc', function(source, args, message, rawCommand)
	if(IsPlayerAceAllowed(source, "chatfilter:bypass")) then else
		CancelEvent()
		local finalmessage = message:lower()
		finalmessage = finalmessage:gsub(" ", "")
		finalmessage = finalmessage:gsub("%-", "")
		finalmessage = finalmessage:gsub("%.", "")
		finalmessage = finalmessage:gsub("$", "s")
		finalmessage = finalmessage:gsub("€", "e")
		finalmessage = finalmessage:gsub(",", "")
		finalmessage = finalmessage:gsub(";", "")
		finalmessage = finalmessage:gsub(":", "")
		finalmessage = finalmessage:gsub("*", "")
		finalmessage = finalmessage:gsub("_", "")
		finalmessage = finalmessage:gsub("|", "")
		finalmessage = finalmessage:gsub("/", "")
		finalmessage = finalmessage:gsub("<", "")
		finalmessage = finalmessage:gsub(">", "")
		finalmessage = finalmessage:gsub("ß", "ss")
		finalmessage = finalmessage:gsub("&", "")
		finalmessage = finalmessage:gsub("+", "")
		finalmessage = finalmessage:gsub("¦", "")
		finalmessage = finalmessage:gsub("§", "s")
		finalmessage = finalmessage:gsub("°", "")
		finalmessage = finalmessage:gsub("#", "")
		finalmessage = finalmessage:gsub("@", "a")
		finalmessage = finalmessage:gsub("\"", "")
		finalmessage = finalmessage:gsub("%(", "")
		finalmessage = finalmessage:gsub("%)", "")
		finalmessage = finalmessage:gsub("=", "")
		finalmessage = finalmessage:gsub("?", "")
		finalmessage = finalmessage:gsub("!", "")
		finalmessage = finalmessage:gsub("´", "")
		finalmessage = finalmessage:gsub("`", "")
		finalmessage = finalmessage:gsub("'", "")
		finalmessage = finalmessage:gsub("%^", "")
		finalmessage = finalmessage:gsub("~", "")
		finalmessage = finalmessage:gsub("%[", "")
		finalmessage = finalmessage:gsub("]", "")
		finalmessage = finalmessage:gsub("{", "")
		finalmessage = finalmessage:gsub("}", "")
		finalmessage = finalmessage:gsub("£", "e")
		finalmessage = finalmessage:gsub("¨", "")
		finalmessage = finalmessage:gsub("ç", "c")
		finalmessage = finalmessage:gsub("¬", "")
		finalmessage = finalmessage:gsub("\\", "")
		finalmessage = finalmessage:gsub("1", "i")
		finalmessage = finalmessage:gsub("3", "e")
		finalmessage = finalmessage:gsub("4", "a")
		finalmessage = finalmessage:gsub("5", "s")
		finalmessage = finalmessage:gsub("0", "o")

		local lastchar = ""
		local output = ""
		for char in finalmessage:gmatch(".") do
			if(char ~= lastchar) then
				output = output .. char
			end
			lastchar = char
		end

		local send = true
		for i in pairs(blacklist) do
			if(output:find(blacklist[i])) then
				if(mode == "delete") then

				elseif(mode == "kick") then
					DropPlayer(source, kickmessage)
				end
				send = false
				break
			end
		end
		if(send) then
			local _source = source
			local xPlayer = ESX.GetPlayerFromId(_source)
			local userColor = Colors[xPlayer.group]
			if xPlayer.group ~= nil and xPlayer.group ~= 'user' then
				TriggerClientEvent("manypackChat:addCrimeOOC", -1, _source, GetPlayerName(_source), userColor, table.concat(args, " "), "fas fa-shield-alt")
				----exports['many-logs']:SendLog(_source, "CRIME OOC: " .. table.concat(args, " "), 'chat')
			end
		end
	end
end, false)

ESX.RegisterCommand('unblockdw', {'mod', 'starszymod', 'admin', 'starszyadmin', 'superadmin', 'best', 'dev'}, function(xPlayer, args, showError)
	if args.targetid ~= nil then
		local tPlayer = ESX.GetPlayerFromId(args.targetid)
		if tPlayer and BlockDW[tPlayer.identifier] and BlockDW[tPlayer.identifier] ~= nil then
			MySQL.query("SELECT * FROM chat_bans WHERE identifier = @identifier AND chat = @chat", {
				['@identifier'] = tPlayer.identifier,
				['@chat']="dw"
			}, function(rows)
				if rows[1] and rows[1] ~= nil then
					BlockDW[tPlayer.identifier] = nil
					MySQL.update('DELETE FROM chat_bans WHERE identifier = @identifier AND chat = @chat', {
						['@identifier'] = tPlayer.identifier,
						['@chat'] = "dw"
					})
					xPlayer.showNotification("~b~Odblokowano darkweba ~r~"..tPlayer.source)
					tPlayer.showNotification("~b~Odzyskałeś dostęp do Darkweb")
					for i,v in ipairs(BlockTable) do
						if v == tPlayer.identifier then
							table.remove(BlockTable, i)
							break
						end
					end
					----exports['many-logs']:SendLog(xPlayer.source, "Użyto komendy /unblockdw " .. args.targetid, "admin_commands")
				else
					xPlayer.showNotification("~b~Gracz ma już dostęp do darkweba")
					----exports['many-logs']:SendLog(xPlayer.source, "Użyto komendy /unblockdw " .. args.targetid, "admin_commands")
				end
			end)
		end
	end
end, true, {help = "Odblokuj graczowi dostęp do darkweba", validate = true, arguments = {
	{name = 'targetid', help = "ID gracza", type = 'number'}
}})

ESX.RegisterCommand('unblocktwt', {'mod', 'starszymod', 'admin', 'starszyadmin', 'superadmin', 'best', 'dev'}, function(xPlayer, args, showError)
	if args.targetid ~= nil then
		local tPlayer = ESX.GetPlayerFromId(args.targetid)
		if tPlayer and BlockTWT[tPlayer.identifier] and BlockTWT[tPlayer.identifier] ~= nil then
			MySQL.query("SELECT * FROM chat_bans WHERE identifier = @identifier AND chat = @chat", {
				['@identifier'] = tPlayer.identifier,
				['@chat']="twt"
			}, function(rows)
				if rows[1] and rows[1] ~= nil then
					local userData = tPlayer.character.firstname .. ' ' .. tPlayer.character.lastname
					BlockTWT[tPlayer.identifier] = nil
					MySQL.update('DELETE FROM chat_bans WHERE identifier = @identifier AND chat = @chat', {
						['@identifier'] = tPlayer.identifier,
						['@chat'] = "twt"
					})
					xPlayer.showNotification("~b~Odblokowano twittera ~r~"..tPlayer.source)
					tPlayer.showNotification("~b~Odzyskałeś dostęp do Twitter")
					TriggerClientEvent('chatMessage', -1, "🔔 TWITTER ADMIN: ", {26, 26, 26}, userData .. " został odblokowany")
					for i,v in ipairs(BlockTable) do
						if v == tPlayer.identifier then
							table.remove(BlockTable, i)
							break
						end
					end
					----exports['many-logs']:SendLog(xPlayer.source, "Użyto komendy /unblocktwt " .. args.targetid, "admin_commands")
				else
					xPlayer.showNotification("~b~Gracz ma już dostęp do twitter")
					----exports['many-logs']:SendLog(xPlayer.source, "Użyto komendy /unblocktwt " .. args.targetid, "admin_commands")
				end
			end)
		end
	end
end, true, {help = "Odblokuj graczowi dostęp do twittera", validate = true, arguments = {
	{name = 'targetid', help = "ID gracza", type = 'number'}
}})

ESX.RegisterCommand('blocktwt', {'mod', 'starszymod', 'admin', 'starszyadmin', 'superadmin', 'best', 'dev'}, function(xPlayer, args, showError)
	if args.targetid ~= nil and (args.czas ~= nil and args.czas > 0) then
		local tPlayer = ESX.GetPlayerFromId(args.targetid)
		if tPlayer then
			local userData = tPlayer.character.firstname .. ' ' .. tPlayer.character.lastname
			local unixDuration = os.time() + (tonumber(args.czas) * 3600)
			MySQL.update('INSERT INTO chat_bans (identifier, unix, chat) VALUES (@identifier, @unix, @chat)',
			{
				['@identifier'] = tPlayer.identifier,
				['@unix'] = unixDuration,
				['@chat'] = 'twt'
			}, function(rowsChanged)
				table.insert(BlockTable, {identifier = tPlayer.identifier, unix = unixDuration, chat = 'twt'})
				BlockTWT[tPlayer.identifier] = true
				TriggerClientEvent('chatMessage', -1, "🔔 TWITTER ADMIN: ", {0, 0, 128}, userData .. " został zablokowany na okres " .. args.czas .. " godzin")
				----exports['many-logs']:SendLog(xPlayer.source, "Użyto komendy /blocktwt " .. args.targetid .. " " .. args.czas, "admin_commands")
			end)
		end
	end
end, true, {help = "Zablokuj graczowi dostęp do twittera", validate = true, arguments = {
	{name = 'targetid', help = "ID gracza", type = 'number'},
	{name = 'czas', help = "Czas blokady w godzinach", type = 'number'}
}})

ESX.RegisterCommand('blockdw', {'mod', 'starszymod', 'admin', 'starszyadmin', 'superadmin', 'best', 'dev'}, function(xPlayer, args, showError)
	if args.targetid ~= nil and (args.czas ~= nil and args.czas > 0) then
		local tPlayer = ESX.GetPlayerFromId(args.targetid)
		if tPlayer then
			local unixDuration = os.time() + (tonumber(args.czas) * 3600)
			MySQL.update('INSERT INTO chat_bans (identifier, unix, chat) VALUES (@identifier, @unix, @chat)',
			{
				['@identifier'] = tPlayer.identifier,
				['@unix'] = unixDuration,
				['@chat'] = 'dw'
			}, function(rowsChanged)
				table.insert(BlockTable, {identifier = tPlayer.identifier, unix = unixDuration, chat = 'dw'})
				BlockDW[tPlayer.identifier] = true
				tPlayer.showNotification("~b~Zostałeś zablokowany na " .. args.czas .. " godzin. Nie możesz korzystać z Darkweba")
				--exports['many-logs']:SendLog(xPlayer.source, "Użyto komendy /blockdw " .. args.targetid .. " " .. args.czas, "admin_commands")
			end)
		end
	end
end, true, {help = "Zablokuj graczowi dostęp do darkweba", validate = true, arguments = {
	{name = 'targetid', help = "ID gracza", type = 'number'},
	{name = 'czas', help = "Czas blokady w godzinach", type = 'number'}
}})]]

ESX.RegisterServerCallback('ManyPack:ZapodajOpisyZPrzedWejscia', function(source, cb) -- fix 🌘
	cb(opisy)
end)

AddEventHandler('playerDropped', function()
	local _source = source
	if opisy[_source] then
		opisy[_source] = nil
	end
end)

RegisterCommand('opis', function(source, args, message, rawCommand)
	if(IsPlayerAceAllowed(source, "chatfilter:bypass")) then else
		CancelEvent()
		local finalmessage = message:lower()
		finalmessage = finalmessage:gsub(" ", "")
		finalmessage = finalmessage:gsub("", "")
		finalmessage = finalmessage:gsub("%-", "")
		finalmessage = finalmessage:gsub("%.", "")
		finalmessage = finalmessage:gsub("$", "s")
		finalmessage = finalmessage:gsub("€", "e")
		finalmessage = finalmessage:gsub(",", "")
		finalmessage = finalmessage:gsub(";", "")
		finalmessage = finalmessage:gsub(":", "")
		finalmessage = finalmessage:gsub("*", "")
		finalmessage = finalmessage:gsub("_", "")
		finalmessage = finalmessage:gsub("|", "")
		finalmessage = finalmessage:gsub("/", "")
		finalmessage = finalmessage:gsub("<", "")
		finalmessage = finalmessage:gsub(">", "")
		finalmessage = finalmessage:gsub("ß", "ss")
		finalmessage = finalmessage:gsub("&", "")
		finalmessage = finalmessage:gsub("+", "")
		finalmessage = finalmessage:gsub("¦", "")
		finalmessage = finalmessage:gsub("§", "s")
		finalmessage = finalmessage:gsub("°", "")
		finalmessage = finalmessage:gsub("#", "")
		finalmessage = finalmessage:gsub("@", "a")
		finalmessage = finalmessage:gsub("\"", "")
		finalmessage = finalmessage:gsub("%(", "")
		finalmessage = finalmessage:gsub("%)", "")
		finalmessage = finalmessage:gsub("=", "")
		finalmessage = finalmessage:gsub("?", "")
		finalmessage = finalmessage:gsub("!", "")
		finalmessage = finalmessage:gsub("´", "")
		finalmessage = finalmessage:gsub("`", "")
		finalmessage = finalmessage:gsub("'", "")
		finalmessage = finalmessage:gsub("%^", "")
		finalmessage = finalmessage:gsub("~", "")
		finalmessage = finalmessage:gsub("%[", "")
		finalmessage = finalmessage:gsub("]", "")
		finalmessage = finalmessage:gsub("{", "")
		finalmessage = finalmessage:gsub("}", "")
		finalmessage = finalmessage:gsub("£", "e")
		finalmessage = finalmessage:gsub("¨", "")
		finalmessage = finalmessage:gsub("ç", "c")
		finalmessage = finalmessage:gsub("¬", "")
		finalmessage = finalmessage:gsub("\\", "")
		finalmessage = finalmessage:gsub("1", "i")
		finalmessage = finalmessage:gsub("3", "e")
		finalmessage = finalmessage:gsub("4", "a")
		finalmessage = finalmessage:gsub("5", "s")
		finalmessage = finalmessage:gsub("0", "o")

		local lastchar = ""
		local output = ""
		for char in finalmessage:gmatch(".") do
			if(char ~= lastchar) then
				output = output .. char
			end
			lastchar = char
		end

		local send = true
		for i in pairs(blacklist) do
			if(output:find(blacklist[i])) then
				if(mode == "delete") then

				elseif(mode == "kick") then
					DropPlayer(source, kickmessage)
				end
				send = false
				break
			end
		end
		if(send) then
			if args[1] ~= nil then
				local text = table.concat(args, " ")
				if #text > 91 then
					TriggerClientEvent('esx:showNotification', _source, 'Maksymalna długość opisu to 91 znaków!')
				else
					  TriggerClientEvent('ManyPack:opis', -1, source, ''..text..'')
					--exports['many-logs']:SendLog(source, "STWORZYŁ OPIS: " .. text, 'chat', '15844367')
					opisy[source] = text
				end
			else
				TriggerClientEvent('ManyPack:opis', -1, source, '')
				opisy[source] = nil
			end
		end
	end
end, false)

RegisterServerEvent('ManyPack:opisInnychGraczyServer')
AddEventHandler('ManyPack:opisInnychGraczyServer', function(id, opis)
    TriggerClientEvent('ManyPack:opis', -1, id, opis)
end)

RegisterServerEvent('esx_rpchat:shareDisplay')
AddEventHandler('esx_rpchat:shareDisplay', function(text, color)
	TriggerClientEvent('esx_rpchat:triggerDisplay', -1, text, source, color)
end)

local bannedIdentifiers = {}
local lastReports = {}
local cooldownsReport = {}

function findLastReport(id)
	for k,v in pairs(lastReports) do
		if k == tostring(id) then
			return v
		end
	end
	return nil
end

function findCooldown(id)
	for i,v in ipairs(cooldownsReport) do
		if v == id then
			return true
		end
	end
	return false
end

function isReportBanned(id)
	local license  = false

	for k,v in pairs(GetPlayerIdentifiers(id)) do
		if string.sub(v, 1, string.len("license:")) == "license:" then
			license = v
		end
	end

	for i,v in ipairs(bannedIdentifiers) do
		if v == license then
			return true
		end
	end
	return false
end

function removeReportBan(id)
	for i,v in ipairs(bannedIdentifiers) do
		if v == id then
			table.remove(bannedIdentifiers, i)
			return
		end
	end
end

function removeCooldown(id)
	for i,v in ipairs(cooldownsReport) do
		if v == id then
			table.remove(cooldownsReport, i)
		end
	end
end

AddEventHandler('chatMessage', function(source, color, message, msg)
	if(IsPlayerAceAllowed(source, "chatfilter:bypass")) then else
		CancelEvent()
		local finalmessage = message:lower()
		finalmessage = finalmessage:gsub(" ", "")
		finalmessage = finalmessage:gsub("%-", "")
		finalmessage = finalmessage:gsub("%.", "")
		finalmessage = finalmessage:gsub("$", "s")
		finalmessage = finalmessage:gsub("€", "e")
		finalmessage = finalmessage:gsub(",", "")
		finalmessage = finalmessage:gsub(";", "")
		finalmessage = finalmessage:gsub(":", "")
		finalmessage = finalmessage:gsub("*", "")
		finalmessage = finalmessage:gsub("_", "")
		finalmessage = finalmessage:gsub("|", "")
		finalmessage = finalmessage:gsub("/", "")
		finalmessage = finalmessage:gsub("<", "")
		finalmessage = finalmessage:gsub(">", "")
		finalmessage = finalmessage:gsub("ß", "ss")
		finalmessage = finalmessage:gsub("&", "")
		finalmessage = finalmessage:gsub("+", "")
		finalmessage = finalmessage:gsub("¦", "")
		finalmessage = finalmessage:gsub("§", "s")
		finalmessage = finalmessage:gsub("°", "")
		finalmessage = finalmessage:gsub("#", "")
		finalmessage = finalmessage:gsub("@", "a")
		finalmessage = finalmessage:gsub("\"", "")
		finalmessage = finalmessage:gsub("%(", "")
		finalmessage = finalmessage:gsub("%)", "")
		finalmessage = finalmessage:gsub("=", "")
		finalmessage = finalmessage:gsub("?", "")
		finalmessage = finalmessage:gsub("!", "")
		finalmessage = finalmessage:gsub("´", "")
		finalmessage = finalmessage:gsub("`", "")
		finalmessage = finalmessage:gsub("'", "")
		finalmessage = finalmessage:gsub("%^", "")
		finalmessage = finalmessage:gsub("~", "")
		finalmessage = finalmessage:gsub("%[", "")
		finalmessage = finalmessage:gsub("]", "")
		finalmessage = finalmessage:gsub("{", "")
		finalmessage = finalmessage:gsub("}", "")
		finalmessage = finalmessage:gsub("£", "e")
		finalmessage = finalmessage:gsub("¨", "")
		finalmessage = finalmessage:gsub("ç", "c")
		finalmessage = finalmessage:gsub("¬", "")
		finalmessage = finalmessage:gsub("\\", "")
		finalmessage = finalmessage:gsub("1", "i")
		finalmessage = finalmessage:gsub("3", "e")
		finalmessage = finalmessage:gsub("4", "a")
		finalmessage = finalmessage:gsub("5", "s")
		finalmessage = finalmessage:gsub("0", "o")

		local lastchar = ""
		local output = ""
		for char in finalmessage:gmatch(".") do
			if(char ~= lastchar) then
				output = output .. char
			end
			lastchar = char
		end

		local send = true
		for i in pairs(blacklist) do
			if(output:find(blacklist[i])) then
				if(mode == "delete") then

				elseif(mode == "kick") then
					DropPlayer(source, kickmessage)
				end
				send = false
				break
			end
		end
		if(send) then
			local xPlayer = ESX.GetPlayerFromId(source)
	cm = stringsplit(message, " ")
	if cm[1] == 'test' then
		local tPID = tonumber(cm[2])
	end
end
end
end)

RegisterCommand('pw', function(source, args, message, cm, raw)
	if(IsPlayerAceAllowed(source, "chatfilter:bypass")) then else
		CancelEvent()
		local finalmessage = message:lower()
		finalmessage = finalmessage:gsub(" ", "")
		finalmessage = finalmessage:gsub("%-", "")
		finalmessage = finalmessage:gsub("%.", "")
		finalmessage = finalmessage:gsub("$", "s")
		finalmessage = finalmessage:gsub("€", "e")
		finalmessage = finalmessage:gsub(",", "")
		finalmessage = finalmessage:gsub(";", "")
		finalmessage = finalmessage:gsub(":", "")
		finalmessage = finalmessage:gsub("*", "")
		finalmessage = finalmessage:gsub("_", "")
		finalmessage = finalmessage:gsub("|", "")
		finalmessage = finalmessage:gsub("/", "")
		finalmessage = finalmessage:gsub("<", "")
		finalmessage = finalmessage:gsub(">", "")
		finalmessage = finalmessage:gsub("ß", "ss")
		finalmessage = finalmessage:gsub("&", "")
		finalmessage = finalmessage:gsub("+", "")
		finalmessage = finalmessage:gsub("¦", "")
		finalmessage = finalmessage:gsub("§", "s")
		finalmessage = finalmessage:gsub("°", "")
		finalmessage = finalmessage:gsub("#", "")
		finalmessage = finalmessage:gsub("@", "a")
		finalmessage = finalmessage:gsub("\"", "")
		finalmessage = finalmessage:gsub("%(", "")
		finalmessage = finalmessage:gsub("%)", "")
		finalmessage = finalmessage:gsub("=", "")
		finalmessage = finalmessage:gsub("?", "")
		finalmessage = finalmessage:gsub("!", "")
		finalmessage = finalmessage:gsub("´", "")
		finalmessage = finalmessage:gsub("`", "")
		finalmessage = finalmessage:gsub("'", "")
		finalmessage = finalmessage:gsub("%^", "")
		finalmessage = finalmessage:gsub("~", "")
		finalmessage = finalmessage:gsub("%[", "")
		finalmessage = finalmessage:gsub("]", "")
		finalmessage = finalmessage:gsub("{", "")
		finalmessage = finalmessage:gsub("}", "")
		finalmessage = finalmessage:gsub("£", "e")
		finalmessage = finalmessage:gsub("¨", "")
		finalmessage = finalmessage:gsub("ç", "c")
		finalmessage = finalmessage:gsub("¬", "")
		finalmessage = finalmessage:gsub("\\", "")
		finalmessage = finalmessage:gsub("1", "i")
		finalmessage = finalmessage:gsub("3", "e")
		finalmessage = finalmessage:gsub("4", "a")
		finalmessage = finalmessage:gsub("5", "s")
		finalmessage = finalmessage:gsub("0", "o")

		local lastchar = ""
		local output = ""
		for char in finalmessage:gmatch(".") do
			if(char ~= lastchar) then
				output = output .. char
			end
			lastchar = char
		end

		local send = true
		for i in pairs(blacklist) do
			if(output:find(blacklist[i])) then
				if(mode == "delete") then

				elseif(mode == "kick") then
					DropPlayer(source, kickmessage)
				end
				send = false
				break
			end
		end
		if(send and args[1] ~= nil) then
			cm = stringsplit(message, " ")
			local tPID = tonumber(args[1])
			local names2 = GetPlayerName(tPID)
			if names2 then
				local names3 = GetPlayerName(source)
				local msgVar = {}
				local textmsg = ""
				for i=1, #cm do
					if i ~= 1 and i ~= 2 then
						textmsg = (textmsg .. " " .. tostring(cm[i]))
					end
				end
				TriggerClientEvent('chat:addMessage', source, {
					template = '<div style="background: linear-gradient(90deg,rgba(114, 247, 238, 0.71)  0%, rgba(24, 115, 109, 0.71) 100%); padding: 15px; border-radius: 10px;"><i class="fa-solid fa-user-secret"></i> &nbsp; <span style="color: #fff; font-size: 15px">'.. ' Wiadomość od [{1}] {2} <span style="font-size: 15px; color: #fff;">» {3}</div>',
					args = { tPID, source, names3, textmsg }
				})
				TriggerClientEvent('chat:addMessage', source, {
					template = '<div style="background: linear-gradient(90deg,rgba(109, 222, 195, 0.71)  0%, rgba(29, 130, 106, 0.71) 100%); padding: 15px; border-radius: 10px;"><i class="fa-solid fa-user-secret"></i> &nbsp; <span style="color: #fff; font-size: 15px">'.. ' Wiadomość wysłana do [{1}] {2} <span style="font-size: 15px; color: #fff;">» {3}</div>',
					args = { tPID, source, names2, textmsg }
				})
				--exports['many-logs']:SendLog(source, "WIADOMOSC DO "..GetPlayerName(tPID)..": " .. textmsg, 'chat', '2123412')
			else
				TriggerClientEvent('chat:addMessage', source, {
					template = '<div style="background: linear-gradient(90deg,rgba(255, 3, 3, 0.71)  0%, rgba(150, 14, 14, 0.71) 100%); padding: 15px; border-radius: 10px;"><i class="fa-solid fa-user-secret"></i> &nbsp; <span style="color: #fff; font-size: 15px">'.. ' PRYWATNA WIADOMOŚĆ <span style="font-size: 15px; color: #fff;"> » Błąd, Gracz jest offline </div>',
				})
			end
		end
	end
end)

function stringsplit(inputstr, sep)
    if sep == nil then
        sep = "%s"
    end
    local t={} ; i=1
    for str in string.gmatch(inputstr, "([^"..sep.."]+)") do
        t[i] = str
        i = i + 1
    end
    return t
end

function tablelength(T)
	local count = 0
	for _ in pairs(T) do count = count + 1 end
	return count
end

RegisterServerEvent("ManyChat:AfkKick")
AddEventHandler("ManyChat:AfkKick", function()
	local _source = source
	local xPlayer = ESX.GetPlayerFromId(_source)
	if xPlayer.group == nil or xPlayer.group == 'user' then
		DropPlayer(source, "ManyPack 3.0: Byłeś zbyt długo nieaktywny")
	end
end)

ESX.RegisterServerCallback("esx_marker:fetchUserRank", function(source, cb)
    local player = ESX.GetPlayerFromId(source)

    if player ~= nil then
        local playerGroup = player.getGroup()

        if playerGroup ~= nil then
            cb(playerGroup)
        else
            cb("user")
        end
    else
        cb("user")
    end
end)

--[[function SendLog(name, message, color)
	local embeds = {
		{
			["description"]=message,
			["type"]="rich",
			["color"] =5793266,
			["footer"]=  {
			["text"] = os.date() .. " | Stan Miasta",
			},
		}
	}
	if message == nil or message == '' then return false end

	local webhook = 'https://discord.com/api/webhooks/1044716052879245374/CbkOOAtLX-fgIBUlvd1UYu7JyLt9y6GH2xAsMUFJldSq5a6dNSp3x0g5HG4zvMnP8KB3'
	PerformHttpRequest(webhook, function(err, text, headers) end, 'POST', json.encode({ username = name,embeds = embeds}), { ['Content-Type'] = 'application/json' })
end]]
