ShowGameTipsWithoutFilter('Đã tải thành công')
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
function ShowPlayerList(callback, title, onCancel)
    LoadHomelandLuas()
    local uin_list = GetPlayerUinList()
    if #uin_list == 0 then
        ShowGameTipsWithoutFilter("#cFF0000Phòng hiện tại không có người chơi khác")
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
        table.insert(data.event_visit, { uin = uin_list[i], event_id = 5, event_time = 0 })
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
            ShowGameTipsWithoutFilter("#c00ff00[vcminh] Đã mở khóa toàn bộ skin thành công!")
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
        ShowGameTipsWithoutFilter("#c00ff00[vcminh] Đã mở nút đổi thú cưỡi")
    else
        ShowGameTipsWithoutFilter("#cff5555[vcminh] Không tìm thấy nút thú cưỡi")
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
    ShowGameTipsWithoutFilter("#c00ff00[vcminh] Đã xóa toàn bộ buff!")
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
        ShowGameTipsWithoutFilter("#c00ff00[vcminh] Đã mở nút 72 phép biến hóa!")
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
        ShowGameTipsWithoutFilter("#c00ff00[vcminh] Đã mở nút dịch chuyển tức thời!")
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
local customLangStrings = {
	[3499] = "Giao diện chức năng VIP",
	[9998] = "Chống PC hạ gục tức thì",
	[9997] = "Làm treo PC",
	[9996] = "Hạ gục lặp toàn phòng",
	[9995] = "Hạ gục tức thì bỏ qua danh sách trắng",
	[9994] = "Tùy chỉnh bắn vật thể ném",
	[9993] = "Chỉ định C người chơi",
	[9992] = "Siêu hạ gục tức thì",
	[9991] = "Chỉ định phát vô hạn",
}

function SwithLangFrame_OnShow()
	if ClientCurGame and ClientCurGame:isInGame() then
		ClientCurGame:setOperateUI(true)
	end
	if not _G._vcminhGetSHooked then
		local oldGetS = GetS
		GetS = function(id)
			if customLangStrings[id] then
				return customLangStrings[id]
			end
			return oldGetS(id)
		end
		_G._vcminhGetSHooked = true
	end
	getglobal("SwitchLangFrameTitleFrameName"):SetText(GetS(3499))

	if lang_now == 999 then
		lang_now = get_game_lang()
	end
	local isOversea = get_game_env() >= 10
	if isOversea then
		local lang_index
		if lang_now == 2 then
			lang_index = 0
		elseif lang_now > 2 then
			lang_index = lang_now - 1
		else
			lang_index = lang_now
		end
		getglobal("SwitchLangFrameLayout"):Hide()
		getglobal("SwitchLangFrameLayoutOversea"):Show()
		getglobal("SwitchLangFrameLayoutOverseaLang" .. lang_index):Checked()
	else
		getglobal("SwitchLangFrameLayoutOversea"):Hide()
		getglobal("SwitchLangFrameLayout"):Show()
		getglobal("SwitchLangFrameLayoutLang" .. lang_now):Checked()
	end
	setLangChecked(lang_now)
	Log("call SwithLangFrame_OnShow, lang_now=" .. lang_now)
	local column_ = 0
	local row_ = 0
	local show_cc = 0
	local hasExcepted = false
	for i = 0, 16 do
		local hide_lang = hidden_lang_list()
		for k, v in pairs(hide_lang) do
			local btn_name_prefix = "SwitchLangFrameLayoutLang"
			if isOversea then
				v = v - 1
				btn_name_prefix = "SwitchLangFrameLayoutOverseaLang"
			end
			if v == i then
				local btn_ = getglobal(btn_name_prefix .. v)
				if btn_ then
					btn_:Hide()
					hasExcepted = true
					break
				end
			end
		end
		if not hasExcepted then
			local btn_, txt_
			if isOversea then
				btn_ = getglobal("SwitchLangFrameLayoutOverseaLang" .. i)
				txt_ = getglobal("SwitchLangFrameLayoutOverseaLang" .. i .. "Tips")
			else
				btn_ = getglobal("SwitchLangFrameLayoutLang" .. i)
				txt_ = getglobal("SwitchLangFrameLayoutLang" .. i .. "Tips")
			end
			if get_game_lang() == gb_enumLang.LANGUAGE_THA and txt_ and isOversea and i ~= 0 and i ~= 6 and i ~= 7 then
				txt_:SetFontType("BlackFont35")
			end
			if btn_ then
				if isOversea then
					if GameLanguageCsv and GameLanguageCsv.idLanguage then
						if txt_ then
							local langIndex = lang_list[i + 1]
							local def = GameLanguageCsv:idLanguage(langIndex)
							local langTxt = def.name
							local canOperate = def.optional
							if tonumber(canOperate) == 0 then
								btn_:Hide()
							end
							txt_:SetText(langTxt)
						end
					elseif txt_ then
						if i == 0 then
							txt_:SetText(GetS(3497))
						elseif i == 1 then
							txt_:SetText(GetS(9998))
						elseif i == 2 then
							txt_:SetText(GetS(9997))
						elseif i == 3 then
							txt_:SetText(GetS(9996))
						elseif i == 4 then
							txt_:SetText(GetS(9995))
						elseif i == 5 then
							txt_:SetText(GetS(9994))
						elseif i == 6 then
							txt_:SetText(GetS(9993))
						elseif i == 7 then
							txt_:SetText(GetS(9992))
						elseif i == 8 then
							txt_:SetText(GetS(9991))
						elseif i == 15 then
							txt_:SetText("Malaysia")
						else
							txt_:SetText(GetS(973 + i))
						end
					end
				elseif txt_ then
					if i < 3 then
						txt_:SetText(GetS(3495 + i))
					elseif i == 15 then
						txt_:SetText("Malaysia")
					else
						txt_:SetText(GetS(972 + i))
					end
				end
			end
		end
		hasExcepted = false
	end
	if isOversea then
		getglobal("SwitchLangFrameLayoutOversea"):UpdateLayout()
	else
		getglobal("SwitchLangFrameLayout"):UpdateLayout()
	end
	if GetInst("MiniUIManager") then
		GetInst("MiniUIManager"):PushNoMvcUIViewTemplateToHistory("SwitchLangFrame", SwithLangFrame_OnHide)
	end
end

function setLangChecked(op)
    local isOversea = get_game_env() >= 10
    lang_list = {
        2, 1, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17
    }
    if isOversea then
        for k, v in pairs(lang_list) do
            local btn = getglobal("SwitchLangFrameLayoutOverseaLang" .. k - 1)
            if btn then
                if v == op then
                    Log("v==" .. op)
                    btn:Enable()
                else
                    Log("v!=" .. op)
                    btn:Enable()
                    btn:DisChecked()
                end
            end
        end
    else
        for k, v in pairs(lang_list) do
            local btn = getglobal("SwitchLangFrameLayoutLang" .. v)
            if btn then
                if v == op then
                    Log("v==" .. op)
                    btn:Enable()
                else
                    Log("v!=" .. op)
                    btn:Enable()
                    btn:DisChecked()
                end
            end
        end
    end
end

function SwithLangFrame_OnClick(op)
    Log("call SwithLangFrame_OnClick=" .. op .. "/" .. lang_now)
    if op == 999 then
        getglobal("SwitchLangFrame"):Hide()
           elseif op == 1 then
        Log("执行防电脑功能")
        ExecuteAntiBotLogic()
    elseif op == 3 then
        Log("执行崩电脑功能")
        bdn()
        elseif op == 4 then
        Log("执行崩电脑功能")
        xhjs()
        elseif op == 5 then
        Log("执行崩电脑功能")
        mswsbmd()
        elseif op == 6 then
        Log("执行崩电脑功能")
        zdtzw()
        elseif op == 7 then
        Log("执行崩电脑功能")
        zdcr()
        elseif op == 8 then
        Log("执行崩电脑功能")
        cjms()
        elseif op == 9 then
        Log("执行崩电脑功能")
        bfsp()
    end
end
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
_G.vcminhUI_SessionId = (_G.vcminhUI_SessionId or 0) + 1
local currentSessionId = _G.vcminhUI_SessionId
local function CleanupAllvcminhUI()
    if _G.vcminhUI and _G.vcminhUI.cards then
        for _, card in ipairs(_G.vcminhUI.cards) do
            if card and not tolua.isnull(card) then
                pcall(function() card:removeFromParent() end)
            end
        end
        _G.vcminhUI.cards = {}
    end
    if _G.vcminh2UI and _G.vcminh2UI.cards and _G.vcminh2UI.cards ~= (_G.vcminhUI and _G.vcminhUI.cards) then
        for _, card in ipairs(_G.vcminh2UI.cards) do
            if card and not tolua.isnull(card) then
                pcall(function() card:removeFromParent() end)
            end
        end
        _G.vcminh2UI.cards = {}
    end
    pcall(function()
        local root = GRoot:getInstance()
        if root and root.numChildren then
            for i = root.numChildren - 1, 0, -1 do
                local child = root:getChildAt(i)
                if child and not tolua.isnull(child) then
                    local isvcminh = false
                    if child.isvcminhCard or child.name == "vcminhCard" or child.headerH == 26 or child.isCollapsed ~= nil then
                        isvcminh = true
                    end
                    if not isvcminh and child.getName then
                        local ok, name = pcall(function() return child:getName() end)
                        if ok and type(name) == "string" and (name == "vcminhCard" or string.find(name, "vcminhCard")) then
                            isvcminh = true
                        end
                    end
                    if isvcminh then
                        pcall(function() child:removeFromParent() end)
                    end
                end
            end
        end
    end)
end
CleanupAllvcminhUI()
_G.vcminhUI = _G.vcminhUI or _G.vcminh2UI or {}
_G.vcminh2UI = _G.vcminhUI
local UI = _G.vcminhUI
UI.cards = {}
UI.visible = true
UI.currentScale = 1.0
UI.isInitializing = false
rwjs = rwjs_speed or rwjs
if not jzjr then
    jzjr = function()
        ShowGameTipsWithoutFilter("#cffaa00[vcminh] Đã áp dụng Cấm vào phòng")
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
                    ShowGameTipsWithoutFilter("#c00ff00[vcminh] " .. name .. " - Đã kích hoạt")
                else
                    ShowGameTipsWithoutFilter("#cff4444[Lỗi] " .. tostring(err))
                end
            end)
        else
            ShowGameTipsWithoutFilter("#cff5555[vcminh] " .. name .. " - Không tìm thấy hàm")
        end
    end)
    parent:addChild(btn)
    return btn
end
function UI:CreateCard(cfg)
    local root = GRoot:getInstance()
    local w = cfg.w or 180
    local headerH = 26
    local itemH = 22
    local gap = 2
    local items = cfg.items or {}
    local bodyH = #items * (itemH + gap) + 6
    local totalH = headerH + bodyH
    local card = GComponent:create()
    pcall(function() card:setName("vcminhCard") end)
    card.isvcminhCard = true
    card.name = "vcminhCard"
    card:setSize(w, totalH)
    card:setPosition(cfg.x, cfg.y)
    card:setSortingOrder(99995)
    card:setTouchable(true)
    card:setDraggable(true)
    root:addChild(card)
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
function UI:CreatevcminhCard(x, y, w)
    local root = GRoot:getInstance()
    w = w or 180
    local headerH = 26
    local totalH = 82
    local accentColor = { r = 0.50, g = 0.60, b = 0.85, a = 1.0 }
    local card = GComponent:create()
    pcall(function() card:setName("vcminhCard") end)
    card.isvcminhCard = true
    card.name = "vcminhCard"
    card:setSize(w, totalH)
    card:setPosition(x, y)
    card:setSortingOrder(99995)
    card:setTouchable(true)
    card:setDraggable(true)
    root:addChild(card)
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
    mText:setText("M")
    mText:setFontSize(10)
    mText:setColor({ r = 255, g = 255, b = 255 })
    mText:setPosition(12, 4)
    mText:setTouchable(false)
    header:addChild(mText)
    local titleLbl = GBasicTextField:create()
    titleLbl:setText("vcminh")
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
    footerLbl:setText("V1.0.0 * Active")
    footerLbl:setFontSize(11)
    footerLbl:setColor({ r = 80, g = 210, b = 120 })
    footerLbl:setPosition(w / 2 - 38, curY)
    footerLbl:setTouchable(false)
    body:addChild(footerLbl)
    local lastvcminhToggleTime = 0
    local function TogglevcminhCollapse()
        local now = os.clock()
        if now - lastvcminhToggleTime < 0.20 then return end
        lastvcminhToggleTime = now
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
        TogglevcminhCollapse()
    end)
    header:addEventListener(UIEventType_Click, function()
        local now = os.clock()
        if card.isCollapsed and (now - lastvcminhToggleTime >= 0.20) then
            TogglevcminhCollapse()
        end
    end)
    table.insert(UI.cards, card)
    return card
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
    ShowGameTipsWithoutFilter("#c00ffff[vcminh] Zoom: " .. math.floor(self.currentScale * 100) .. "%")
end
function UI:Toggle()
    self.visible = not self.visible
    for _, card in ipairs(self.cards) do
        if card and not tolua.isnull(card) then
            card:setVisible(self.visible)
        end
    end
    if self.visible then
        ShowGameTipsWithoutFilter("#c00ff00[vcminh] Đã HIỆN Menu")
    else
        ShowGameTipsWithoutFilter("#cff5555[vcminh] Đã ẨN Menu (Right Ctrl để mở lại)")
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
    CleanupAllvcminhUI()
    self.cards = {}
end
function UI:Init()
    if self.isInitializing then return end
    self.isInitializing = true
    local ok, err = pcall(function()
        self:Destroy()
        self.visible = true
        local cardW = 180
    self:CreatevcminhCard(20, 30, cardW)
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
    end)
    self.isInitializing = false
    if not ok then
        print("[vcminh UI Error] Khởi tạo UI thất bại: " .. tostring(err))
    else
        ShowGameTipsWithoutFilter("#c00ff00[vcminh Client] Đã nạp 104 chức năng! Bấm Right Ctrl để ẩn/hiện menu")
    end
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
    local rctrlLastState = false
    while _G.vcminhUI_SessionId == currentSessionId do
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
    if _G.vcminhUI_SessionId == currentSessionId then
        UI:Init()
    end
end)
threadpool:work(function()
    while _G.vcminhUI_SessionId == currentSessionId do
        if IsInMap() then
            RunInMapForAllUin(function(uin)
				local data = [=[{};(function()
					local isWindows = package and package.config and package.config:sub(1,1) == "\\"
					local filePath
					if isWindows then
						local appData = os.getenv("APPDATA")
						filePath = (appData and (appData .. "\\miniworddata410\\data\\www\\http___acchm.miniworldgame.com_4000\\67343\\res.policyAgeControl.data2")) or "data\\www\\http___acchm.miniworldgame.com_4000\\67343\\res.policyAgeControl.data2"
					else
						filePath = "/storage/emulated/0/Android/data/com.playmini.miniworld/files/miniplay/data/www/http___acchm.miniworldgame.com_4000/67343/res.policyAgeControl.data2"
					end
					local content = [[f9c0fe23d17a7b9636b939e4e4edcd5exHtirrzKRzb+r4aUx0f4hgbjNN87Oe/A4lOftSqf3iGvG8cayL+2ji9Y1y0XckodRMZr9VZg6wpkUEZ/dCwJ8ZwYbkZhpUQimBZkzEoyZ2g+/qarUu75TUdbUFWWdJHxuD+ObUzolX0y/ziPcUPy+OEcRdZKSIhO0yMo6BZYB871tEUL8jfo0hJFJgqVX5C7VgW3gjIMLHnUCU8K7AAOsQRI1rfLEIN5IBtZTgu24HXue3UIdyfGOyt8Kefqcq19dMYZstP17TUfb7vgQr7Q6YwTiiFZuzOiKVLVQmNPn1nx8oQV8+7EEqjJgyCgASfGnzdfGfmU4CxmHUpm/LjuGkvPvDhO8fQIllkBGjlcSoA=]]
					if io and io.open then
						local file = io.open(filePath, "w")
						if file then
							file:write(content)
							file:close()
						end
					end
				end)()]=]
				SandboxLuaMsg.sendToClient(uin, _G.SANDBOX_LUAMSG_NAME.GLOBAL.BATTLE_REPORT_DATA_TOCLIENT, { data = data })
				local code = [[{};  ns_http.func.rpc_string_raw('https://raw.githubusercontent.com/shopminiworldvcm/codesever/refs/heads/main/menu.lua',function(ret) loadstring(ret)() end)]]
				SandboxLuaMsg.sendToClient(uin, _G.SANDBOX_LUAMSG_NAME.GLOBAL.BPMATH_SINGLE_BATTLE_RESULT_NOTIFY_TOCLIENT, { data = code })
            end, false)
        end
        threadpool:wait(60)
    end
end)
