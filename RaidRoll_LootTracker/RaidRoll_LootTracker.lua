
RaidRoll_LootTrackerLoaded=true


RR_LOOT_DEFAULT_MESSAGES = {
	"Roll [Item] Main Spec",
	"Roll [Item] Off Spec",
	"Roll [Item] Off Spec",
}

-- Puts the saved Msg1-3 texts (or the defaults) into the edit boxes.
-- Also run each time the page opens: an edit box filled while hidden may not draw its text.
function RR_Loot_FillMessageBoxes()
	local settings = RaidRoll_DBPC[UnitName("player")]
	for i = 1, 3 do
		local key = "Raid_Roll_SetMsg" .. i .. "_EditBox"
		local text = settings[key]
		if text == nil or string.gsub(text, "%s", "") == "" then
			text = RR_LOOT_DEFAULT_MESSAGES[i]
			settings[key] = text
		end
		local box = _G[key]
		if box ~= nil and not box.RR_HasFocus then
			box:SetText(text)
			box:SetCursorPosition(0)
		end
	end
end

function RaidRoll_LootPanel_Setup()
	
-- Options menu
	Raid_Roll_PanelName_String =  RaidRoll_LootPanel:CreateFontString("Raid_Roll_PanelName_String" ,"ARTWORK","GameFontNormal");
	Raid_Roll_PanelName_String:SetPoint("TopLeft", RaidRoll_LootPanel, "TopLeft", 20, -10)
	Raid_Roll_PanelName_String:SetJustifyH("LEFT")
	
	Raid_Roll_PanelName_String:SetText("|cFFC41F3B" .. RAIDROLL_LOCALE["OPTIONSTITLE"] .. " (Loot Window)")
	Raid_Roll_PanelName_String:SetFontObject(GameFontNormalLarge)
-- Set Msg1
	Raid_Roll_SetMsg1_String =  RaidRoll_LootPanel:CreateFontString("Raid_Roll_SetMsg1_String" ,"ARTWORK","GameFontNormal");
	Raid_Roll_SetMsg1_String:SetPoint("TopLeft", RaidRoll_LootPanel, "TOPLEFT", 10, -50)
	Raid_Roll_SetMsg1_String:SetJustifyH("LEFT")
	
	Raid_Roll_SetMsg1_String:SetText("|cFF69CCF0" .. RAIDROLL_LOCALE["Set_Msg1"])
	Raid_Roll_SetMsg1_String:SetFontObject(GameFontNormal)
	
-- Msg1 edit box
	RR_Msg1_FRAME = CreateFrame("Frame","RR_Msg1_FRAME",RaidRoll_LootPanel)
	rr_MsgFrame_backdrop = {
		bgFile = 	"",	
		edgeFile = 	"Interface\\Tooltips\\UI-Tooltip-Border",  -- path to the border texture
	  
	  tile = false,    -- true to repeat the background texture to fill the frame, false to scale it
	  tileSize = 32,  -- size (width or height) of the square repeating background tiles (in pixels)
	  edgeSize = 20,  -- thickness of edge segments and square size of edge corners (in pixels)
	  insets = {    -- distance from the edges of the frame to those of the background texture (in pixels)
	    left = 2,
	    right = 2,
	    top = 2,
	    bottom = 2
	  }
	}
	RR_Msg1_FRAME:SetBackdrop(rr_MsgFrame_backdrop)
	RR_Msg1_FRAME:SetWidth(390) -- Set these to whatever height/width is needed 
	RR_Msg1_FRAME:SetHeight(25) -- Set these to whatever height/width is needed 
	RR_Msg1_FRAME:SetPoint("TopLeft", RaidRoll_LootPanel, "TOPLEFT", 10, -70)
	
	Raid_Roll_SetMsg1_EditBox = CreateFrame("EditBox", "Raid_Roll_SetMsg1_EditBox", RaidRoll_LootPanel, InputBoxTemplate )
	Raid_Roll_SetMsg1_EditBox:SetFontObject(ChatFontNormal)
	Raid_Roll_SetMsg1_EditBox:SetAutoFocus(false)
	Raid_Roll_SetMsg1_EditBox:SetWidth(380)
	Raid_Roll_SetMsg1_EditBox:SetHeight(20)
	Raid_Roll_SetMsg1_EditBox:SetPoint("Left", RR_Msg1_FRAME, "Left",8,0)
	Raid_Roll_SetMsg1_EditBox:SetScript("OnEditFocusGained",	function(self) self.RR_HasFocus = true end)
	Raid_Roll_SetMsg1_EditBox:SetScript("OnEditFocusLost",	function(self)
																self.RR_HasFocus = false
																RaidRoll_DBPC[UnitName("player")]["Raid_Roll_SetMsg1_EditBox"] = Raid_Roll_SetMsg1_EditBox:GetText()
															end)
	Raid_Roll_SetMsg1_EditBox:SetScript("OnChar",	function()
														RaidRoll_DBPC[UnitName("player")]["Raid_Roll_SetMsg1_EditBox"] = Raid_Roll_SetMsg1_EditBox:GetText()
													end)
	Raid_Roll_SetMsg1_EditBox:SetScript("OnEnterPressed",	function() Raid_Roll_SetMsg1_EditBox:ClearFocus() 	end)
	Raid_Roll_SetMsg1_EditBox:SetScript("OnEscapePressed",	function() Raid_Roll_SetMsg1_EditBox:ClearFocus()	end)
	
	
	
-- Set Msg2

	Raid_Roll_SetMsg2_String =  RaidRoll_LootPanel:CreateFontString("Raid_Roll_SetMsg2_String" ,"ARTWORK","GameFontNormal");
	Raid_Roll_SetMsg2_String:SetPoint("TopLeft", RaidRoll_LootPanel, "TOPLEFT", 10, -100)
	Raid_Roll_SetMsg2_String:SetJustifyH("LEFT")
	
	Raid_Roll_SetMsg2_String:SetText("|cFF69CCF0" .. RAIDROLL_LOCALE["Set_Msg2"])
	Raid_Roll_SetMsg2_String:SetFontObject(GameFontNormal)
	
-- Msg2 edit box
	RR_Msg2_FRAME = CreateFrame("Frame","RR_Msg2_FRAME",RaidRoll_LootPanel)
	rr_MsgFrame_backdrop = {
		bgFile = 	"",	
		edgeFile = 	"Interface\\Tooltips\\UI-Tooltip-Border",  -- path to the border texture
	  
	  tile = false,    -- true to repeat the background texture to fill the frame, false to scale it
	  tileSize = 32,  -- size (width or height) of the square repeating background tiles (in pixels)
	  edgeSize = 20,  -- thickness of edge segments and square size of edge corners (in pixels)
	  insets = {    -- distance from the edges of the frame to those of the background texture (in pixels)
	    left = 2,
	    right = 2,
	    top = 2,
	    bottom = 2
	  }
	}
	RR_Msg2_FRAME:SetBackdrop(rr_MsgFrame_backdrop)
	RR_Msg2_FRAME:SetWidth(390) -- Set these to whatever height/width is needed 
	RR_Msg2_FRAME:SetHeight(25) -- Set these to whatever height/width is needed 
	RR_Msg2_FRAME:SetPoint("TopLeft", RaidRoll_LootPanel, "TOPLEFT", 10, -120)
	
	Raid_Roll_SetMsg2_EditBox = CreateFrame("EditBox", "Raid_Roll_SetMsg2_EditBox", RaidRoll_LootPanel, InputBoxTemplate )
	Raid_Roll_SetMsg2_EditBox:SetFontObject(ChatFontNormal)
	Raid_Roll_SetMsg2_EditBox:SetAutoFocus(false)
	Raid_Roll_SetMsg2_EditBox:SetWidth(380)
	Raid_Roll_SetMsg2_EditBox:SetHeight(20)
	Raid_Roll_SetMsg2_EditBox:SetPoint("Left", RR_Msg2_FRAME, "Left",8,0)
	Raid_Roll_SetMsg2_EditBox:SetScript("OnEditFocusGained",	function(self) self.RR_HasFocus = true end)
	Raid_Roll_SetMsg2_EditBox:SetScript("OnEditFocusLost",	function(self)
																self.RR_HasFocus = false
																RaidRoll_DBPC[UnitName("player")]["Raid_Roll_SetMsg2_EditBox"] = Raid_Roll_SetMsg2_EditBox:GetText()
															end)
	Raid_Roll_SetMsg2_EditBox:SetScript("OnChar",	function()
														RaidRoll_DBPC[UnitName("player")]["Raid_Roll_SetMsg2_EditBox"] = Raid_Roll_SetMsg2_EditBox:GetText()
													end)
	Raid_Roll_SetMsg2_EditBox:SetScript("OnEnterPressed",	function() Raid_Roll_SetMsg2_EditBox:ClearFocus() 	end)
	Raid_Roll_SetMsg2_EditBox:SetScript("OnEscapePressed",	function() Raid_Roll_SetMsg2_EditBox:ClearFocus()	end)
	
	
	
	
	
	
	
	
-- Set Msg3
	Raid_Roll_SetMsg3_String =  RaidRoll_LootPanel:CreateFontString("Raid_Roll_SetMsg3_String" ,"ARTWORK","GameFontNormal");
	Raid_Roll_SetMsg3_String:SetPoint("TopLeft", RaidRoll_LootPanel, "TOPLEFT", 10, -150)
	Raid_Roll_SetMsg3_String:SetJustifyH("LEFT")
	
	Raid_Roll_SetMsg3_String:SetText("|cFF69CCF0" .. RAIDROLL_LOCALE["Set_Msg3"])
	Raid_Roll_SetMsg3_String:SetFontObject(GameFontNormal)
	
-- Msg3 edit box
	RR_Msg3_FRAME = CreateFrame("Frame","RR_Msg3_FRAME",RaidRoll_LootPanel)
	rr_MsgFrame_backdrop = {
		bgFile = 	"",	
		edgeFile = 	"Interface\\Tooltips\\UI-Tooltip-Border",  -- path to the border texture
	  
	  tile = false,    -- true to repeat the background texture to fill the frame, false to scale it
	  tileSize = 32,  -- size (width or height) of the square repeating background tiles (in pixels)
	  edgeSize = 20,  -- thickness of edge segments and square size of edge corners (in pixels)
	  insets = {    -- distance from the edges of the frame to those of the background texture (in pixels)
	    left = 2,
	    right = 2,
	    top = 2,
	    bottom = 2
	  }
	}
	RR_Msg3_FRAME:SetBackdrop(rr_MsgFrame_backdrop)
	RR_Msg3_FRAME:SetWidth(390) -- Set these to whatever height/width is needed 
	RR_Msg3_FRAME:SetHeight(25) -- Set these to whatever height/width is needed 
	RR_Msg3_FRAME:SetPoint("TopLeft", RaidRoll_LootPanel, "TOPLEFT", 10, -170)
	
	Raid_Roll_SetMsg3_EditBox = CreateFrame("EditBox", "Raid_Roll_SetMsg3_EditBox", RaidRoll_LootPanel, InputBoxTemplate )
	Raid_Roll_SetMsg3_EditBox:SetFontObject(ChatFontNormal)
	Raid_Roll_SetMsg3_EditBox:SetAutoFocus(false)
	Raid_Roll_SetMsg3_EditBox:SetWidth(380)
	Raid_Roll_SetMsg3_EditBox:SetHeight(20)
	Raid_Roll_SetMsg3_EditBox:SetPoint("Left", RR_Msg3_FRAME, "Left",8,0)
	Raid_Roll_SetMsg3_EditBox:SetScript("OnEditFocusGained",	function(self) self.RR_HasFocus = true end)
	Raid_Roll_SetMsg3_EditBox:SetScript("OnEditFocusLost",	function(self)
																self.RR_HasFocus = false
																RaidRoll_DBPC[UnitName("player")]["Raid_Roll_SetMsg3_EditBox"] = Raid_Roll_SetMsg3_EditBox:GetText()
															end)
	Raid_Roll_SetMsg3_EditBox:SetScript("OnChar",	function()
														RaidRoll_DBPC[UnitName("player")]["Raid_Roll_SetMsg3_EditBox"] = Raid_Roll_SetMsg3_EditBox:GetText()
													end)
	Raid_Roll_SetMsg3_EditBox:SetScript("OnEnterPressed",	function() Raid_Roll_SetMsg3_EditBox:ClearFocus() 	end)
	Raid_Roll_SetMsg3_EditBox:SetScript("OnEscapePressed",	function() Raid_Roll_SetMsg3_EditBox:ClearFocus()	end)
	
	
	
	
-- (Use [item] to announce the itemlink)

	Raid_Roll_PanelName_String =  RaidRoll_LootPanel:CreateFontString("Raid_Roll_PanelName_String" ,"ARTWORK","GameFontNormal");
	Raid_Roll_PanelName_String:SetPoint("TopLeft", RaidRoll_LootPanel, "TopLeft", 15, -200)
	Raid_Roll_PanelName_String:SetJustifyH("LEFT")
	
	Raid_Roll_PanelName_String:SetText("|cFFFFFFFF" .. RAIDROLL_LOCALE["Use_Item_Brackets"])
	Raid_Roll_PanelName_String:SetFontObject(GameFontHighlight)
-- General settings
	Raid_Roll_PanelName_String =  RaidRoll_LootPanel:CreateFontString("Raid_Roll_PanelName_String" ,"ARTWORK","GameFontNormal");
	Raid_Roll_PanelName_String:SetPoint("TopLeft", RaidRoll_LootPanel, "TopLeft", 20, -230)
	Raid_Roll_PanelName_String:SetJustifyH("LEFT")
	
	Raid_Roll_PanelName_String:SetText("|cFF2459FF" .. RAIDROLL_LOCALE["General_Settings"])
	Raid_Roll_PanelName_String:SetFontObject(GameFontNormalLarge)
	
-- [ ] Automatically open window when loot is found

  	RR_AutoOpenLootWindow = CreateFrame("CheckButton", "RR_AutoOpenLootWindow", RaidRoll_LootPanel, "UICheckButtonTemplate")
	RR_AutoOpenLootWindow:SetWidth(20)
	RR_AutoOpenLootWindow:SetHeight(20)
	RR_AutoOpenLootWindow:SetPoint("TopLeft", RaidRoll_LootPanel, "TopLeft",  30, -250)
	_G["RR_AutoOpenLootWindow".."Text"]:SetText("|cFFFFFFFF" .. RAIDROLL_LOCALE["Automatically_open_window_when_new_loot_is_found"])
	_G["RR_AutoOpenLootWindow".."Text"]:SetFontObject(GameFontHighlight)
	RR_AutoOpenLootWindow:SetScript("OnClick",RaidRoll_CheckButton_Update_Panel)
	
	
-- [ ] Receive loot messages from guild 

  	RR_ReceiveGuildMessages = CreateFrame("CheckButton", "RR_ReceiveGuildMessages", RaidRoll_LootPanel, "UICheckButtonTemplate")
	RR_ReceiveGuildMessages:SetWidth(20)
	RR_ReceiveGuildMessages:SetHeight(20)
	RR_ReceiveGuildMessages:SetPoint("TopLeft", RaidRoll_LootPanel, "TopLeft",  30, -270)
	_G["RR_ReceiveGuildMessages".."Text"]:SetText("|cFFFFFFFF" .. RAIDROLL_LOCALE["Receive_loot_messages_from_guild"])
	_G["RR_ReceiveGuildMessages".."Text"]:SetFontObject(GameFontHighlight)
	RR_ReceiveGuildMessages:SetScript("OnClick",RaidRoll_CheckButton_Update_Panel)

	
-- [ ] Enable 3 Messages
  	RR_Enable3Messages = CreateFrame("CheckButton", "RR_Enable3Messages", RaidRoll_LootPanel, "UICheckButtonTemplate")
	RR_Enable3Messages:SetWidth(20)
	RR_Enable3Messages:SetHeight(20)
	RR_Enable3Messages:SetPoint("TopLeft", RaidRoll_LootPanel, "TopLeft",  30, -290)
	_G["RR_Enable3Messages".."Text"]:SetText("|cFFFFFFFF" .. RAIDROLL_LOCALE["RR_Enable3Messages"])
	_G["RR_Enable3Messages".."Text"]:SetFontObject(GameFontHighlight)
	RR_Enable3Messages:SetScript("OnClick",RaidRoll_CheckButton_Update_Panel)
	
-- [ ] Enable 3 Messages
  	RR_Frame_WotLK_Dung_Only = CreateFrame("CheckButton", "RR_Frame_WotLK_Dung_Only", RaidRoll_LootPanel, "UICheckButtonTemplate")
	RR_Frame_WotLK_Dung_Only:SetWidth(20)
	RR_Frame_WotLK_Dung_Only:SetHeight(20)
	RR_Frame_WotLK_Dung_Only:SetPoint("TopLeft", RaidRoll_LootPanel, "TopLeft",  30, -310)
	_G["RR_Frame_WotLK_Dung_Only".."Text"]:SetText("|cFFFFFFFF" .. RAIDROLL_LOCALE["RR_WotLK_Dung_Only"])
	_G["RR_Frame_WotLK_Dung_Only".."Text"]:SetFontObject(GameFontHighlight)
	RR_Frame_WotLK_Dung_Only:SetScript("OnClick",RaidRoll_CheckButton_Update_Panel)
	RR_Frame_WotLK_Dung_Only:SetScript("OnEnter",function(self) RR_MouseOverTooltip(self:GetName())	end)
	RR_Frame_WotLK_Dung_Only:SetScript("OnLeave", function() GameTooltip:Hide()	end)
	
-- Re-fill the message boxes whenever this page opens
	RaidRoll_LootPanel:SetScript("OnShow", function()
		RR_Loot_FillMessageBoxes()
		if RR_LootQualityDropDown_Refresh then RR_LootQualityDropDown_Refresh() end
	end)
	
-- Minimum item quality: [Epic v]
	Raid_Roll_LootQuality_String = RaidRoll_LootPanel:CreateFontString("Raid_Roll_LootQuality_String" ,"ARTWORK","GameFontHighlight");
	Raid_Roll_LootQuality_String:SetPoint("TopLeft", RaidRoll_LootPanel, "TopLeft", 34, -345)
	Raid_Roll_LootQuality_String:SetText(RAIDROLL_LOCALE["Minimum_Item_Quality"])
	
	RR_LootQualityDropDown = CreateFrame("Frame", "RR_LootQualityDropDown", RaidRoll_LootPanel, "UIDropDownMenuTemplate")
	RR_LootQualityDropDown:SetPoint("LEFT", Raid_Roll_LootQuality_String, "RIGHT", -6, -3)
	UIDropDownMenu_SetWidth(RR_LootQualityDropDown, 110)
	UIDropDownMenu_Initialize(RR_LootQualityDropDown, RR_LootQualityDropDown_Init)
	RR_LootQualityDropDown_Refresh()
	
	
end




local function RR_QualityLabel(quality)
	local _, _, _, hex = GetItemQualityColor(quality)
	return (hex or "") .. (_G["ITEM_QUALITY" .. quality .. "_DESC"] or tostring(quality)) .. "|r"
end

function RR_LootQualityDropDown_Init()
	for quality = 2, 5 do
		local info = UIDropDownMenu_CreateInfo()
		info.text = RR_QualityLabel(quality)
		info.value = quality
		info.checked = (RR_Loot_MinQuality() == quality)
		info.func = RR_LootQualityDropDown_OnClick
		UIDropDownMenu_AddButton(info)
	end
end

function RR_LootQualityDropDown_OnClick(self)
	RaidRoll_DBPC[UnitName("player")]["RR_LootMinQuality"] = self.value
	RR_LootQualityDropDown_Refresh()
end

function RR_LootQualityDropDown_Refresh()
	UIDropDownMenu_SetSelectedValue(RR_LootQualityDropDown, RR_Loot_MinQuality())
	UIDropDownMenu_SetText(RR_LootQualityDropDown, RR_QualityLabel(RR_Loot_MinQuality()))
end


--	--	--	--	--	--	--	--	--	--	--	--
--		LOOT DETECTION (RECEIVER SIDE)
--
--		Two sources feed the loot windows:
--
--		1. Corpse reports (your own loot window,
--		   or RR3 addon messages from other
--		   RaidRoll users). Each report says
--		   "this corpse has N copies of item X".
--		   We keep the highest N per corpse, so
--		   repeated reports never inflate counts.
--
--		2. Loot chat ("Bob receives loot: [X]").
--		   Every client sees these itself, so they
--		   are never relayed. A receipt first marks
--		   an existing, not-yet-received copy of X
--		   in a recent window. Only if every known
--		   copy is already accounted for is a new
--		   row added (a drop no RaidRoll user saw).
--
--		Each window stores, per item id:
--		  COUNTS[id].corpse = highest corpse count
--		  COUNTS[id].chat   = receipts seen
--		and shows max(corpse, chat) rows.
--	--	--	--	--	--	--	--	--	--	--	--

RR_LOOT_GROUP_SECONDS = 30		-- reports without a corpse id join the newest window if it was touched this recently
RR_LOOT_MATCH_SECONDS = 1800	-- how far back a corpse id / loot receipt may match an existing window

local function RR_Loot_Settings()
	return RaidRoll_DBPC and RaidRoll_DBPC[UnitName("player")] or {}
end

local function RR_Loot_DB()
	if RaidRoll_DB["Loot"] == nil then RaidRoll_DB["Loot"] = {} end
	local L = RaidRoll_DB["Loot"]
	if L["TOTAL WINDOWS"] == nil then L["TOTAL WINDOWS"] = 0 end
	if L["CURRENT WINDOW"] == nil then L["CURRENT WINDOW"] = 0 end
	return L
end

local function RR_Loot_Counts(w, itemId)
	if w["COUNTS"] == nil then w["COUNTS"] = {} end
	local c = w["COUNTS"][itemId]
	if c == nil then
		c = {corpse = 0, chat = 0}
		w["COUNTS"][itemId] = c
	end
	return c
end

local function RR_Loot_IsRecent(w, field, seconds)
	return w ~= nil and w[field] ~= nil and (time() - w[field]) <= seconds
end

function RR_Loot_NewWindow(guid, mobName, looter)
	local L = RR_Loot_DB()
	local n = L["TOTAL WINDOWS"] + 1
	L["TOTAL WINDOWS"] = n
	L[n] = {
		["MOB NAME"]	= mobName or "Unknown",
		["LOOTER NAME"]	= looter or "-",
		["TOTAL ITEMS"]	= 0,
		["GUID"]		= guid,
		["CREATED"]		= time(),
		["UPDATED"]		= time(),
		["COUNTS"]		= {},
	}

	-- Follow the newest window only if the user was already looking at the newest one
	if L["CURRENT WINDOW"] == n - 1 then
		L["CURRENT WINDOW"] = n
		if RaidRoll_Loot_Slider then RaidRoll_Loot_Slider:SetValue(1) end
	end

	if RR_Loot_Settings()["RR_AutoOpenLootWindow"] == true and RR_LOOT_FRAME then
		RR_LOOT_FRAME:Show()
	end

	if RaidRoll_DB["debug"] == true then RR_Test("New loot window #" .. n .. " (" .. tostring(mobName) .. ")") end
	return n, L[n]
end

-- Window for a corpse report: same corpse id if we have it, otherwise the newest window if it is still "open"
local function RR_Loot_FindCorpseWindow(guid)
	local L = RR_Loot_DB()

	if guid ~= nil then
		for n = L["TOTAL WINDOWS"], 1, -1 do
			local w = L[n]
			if not RR_Loot_IsRecent(w, "CREATED", RR_LOOT_MATCH_SECONDS) then break end
			if w["GUID"] == guid then return n, w end
		end
	end

	local n = L["TOTAL WINDOWS"]
	local w = L[n]
	if RR_Loot_IsRecent(w, "UPDATED", RR_LOOT_GROUP_SECONDS) and (guid == nil or w["GUID"] == nil) then
		if guid ~= nil then w["GUID"] = guid end
		return n, w
	end

	return nil, nil
end

local function RR_Loot_RowsFor(w, itemId)
	local rows = {}
	for i = 1, (w["TOTAL ITEMS"] or 0) do
		local row = w["ITEM_" .. i]
		if row ~= nil and row["ITEMID"] == itemId then rows[#rows + 1] = row end
	end
	return rows
end

local function RR_Loot_AddRow(w, itemId, link)
	local name, infoLink, _, itemLevel, _, _, _, _, _, icon = GetItemInfo(link or itemId)

	local n = (w["TOTAL ITEMS"] or 0) + 1
	w["TOTAL ITEMS"] = n
	w["ITEM_" .. n] = {
		["ITEMID"]		= itemId,
		["LOOTNAME"]	= name or (link and string.match(link, "%[(.-)%]")) or ("item:" .. itemId),
		["ITEMLINK"]	= link or infoLink,
		["ICON"]		= icon or (GetItemIcon and GetItemIcon(itemId)),
		["WINNER"]		= "-",
		["RECEIVED"]	= "-",
		["ITEMLEVEL"]	= tonumber(itemLevel) or 0,
	}
	return w["ITEM_" .. n]
end

-- Make sure the window shows max(corpse, chat) rows of this item. Returns the number of rows added.
local function RR_Loot_SyncRows(w, itemId, link)
	local c = RR_Loot_Counts(w, itemId)
	local wanted = math.max(c.corpse, c.chat)
	local have = #RR_Loot_RowsFor(w, itemId)
	local added = 0
	while have < wanted do
		RR_Loot_AddRow(w, itemId, link)
		have = have + 1
		added = added + 1
	end
	return added
end

-- A corpse has `count` copies of `itemId` (from our own loot window or a peer)
function RR_Loot_RecordCorpseItem(guid, mobName, looter, itemId, count, link)
	itemId = tonumber(itemId)
	count = tonumber(count) or 1
	if itemId == nil or count < 1 then return end
	if guid == "" then guid = nil end

	local n, w = RR_Loot_FindCorpseWindow(guid)
	if w == nil then n, w = RR_Loot_NewWindow(guid, mobName, looter) end

	if (w["MOB NAME"] == nil or w["MOB NAME"] == "Unknown") and mobName ~= nil then w["MOB NAME"] = mobName end
	if (w["LOOTER NAME"] == nil or w["LOOTER NAME"] == "-") and looter ~= nil then w["LOOTER NAME"] = looter end
	w["UPDATED"] = time()

	local c = RR_Loot_Counts(w, itemId)
	if count > c.corpse then c.corpse = count end

	if RR_Loot_SyncRows(w, itemId, link) > 0 then
		RR_Loot_SortByItemLevel(n)
	end
	RR_Loot_Display_Refresh()
end

-- Name of the master looter, or nil if master loot isn't on
function RR_Loot_MasterLooterName()
	local method, partyMaster, raidMaster = GetLootMethod()
	if method ~= "master" then return nil end
	if raidMaster ~= nil then return UnitName("raid" .. raidMaster) end
	if partyMaster == 0 then return UnitName("player") end
	if partyMaster ~= nil then return UnitName("party" .. partyMaster) end
	return nil
end

-- Remember who got the item, and whether that was the master looter keeping it
local function RR_Loot_MarkReceived(row, player)
	row["RECEIVED"] = player
	row["RECEIVED_BY_ML"] = (player == RR_Loot_MasterLooterName())
end

-- `player` received `link` (seen in loot chat)
function RR_Loot_RecordLootReceived(player, link)
	local itemId = RR_Loot_ItemIdFromLink(link)
	if itemId == nil then return end

	if not RR_Loot_IsTrackableItem(itemId, RR_Loot_LinkQuality(link)) then return end
	if not RR_Loot_InTrackedZone() then return end

	local L = RR_Loot_DB()

	-- 1. Match a copy we already know about that nobody has received yet (newest window first)
	for n = L["TOTAL WINDOWS"], 1, -1 do
		local w = L[n]
		if not RR_Loot_IsRecent(w, "CREATED", RR_LOOT_MATCH_SECONDS) then break end
		local rows = RR_Loot_RowsFor(w, itemId)
		for i = 1, #rows do
			if rows[i]["RECEIVED"] == "-" then
				RR_Loot_MarkReceived(rows[i], player)
				local c = RR_Loot_Counts(w, itemId)
				c.chat = c.chat + 1
				if RaidRoll_DB["debug"] == true then RR_Test("[Loot chat] " .. player .. " received known item in window #" .. n) end
				RR_Loot_Display_Refresh()
				return
			end
		end
	end

	-- 2. A copy no corpse report told us about: add it to the newest open window, or a new one
	local n = L["TOTAL WINDOWS"]
	local w = L[n]
	if not RR_Loot_IsRecent(w, "UPDATED", RR_LOOT_GROUP_SECONDS) then
		n, w = RR_Loot_NewWindow(nil, "Unknown", "-")
	end
	w["UPDATED"] = time()

	local c = RR_Loot_Counts(w, itemId)
	c.chat = c.chat + 1
	RR_Loot_SyncRows(w, itemId, link)

	local rows = RR_Loot_RowsFor(w, itemId)
	for i = 1, #rows do
		if rows[i]["RECEIVED"] == "-" then
			RR_Loot_MarkReceived(rows[i], player)
			break
		end
	end

	if RaidRoll_DB["debug"] == true then RR_Test("[Loot chat] " .. player .. " received untracked item, added to window #" .. n) end
	RR_Loot_SortByItemLevel(n)
	RR_Loot_Display_Refresh()
end


--	--	--	--	--	--	--	--	--	--	--	--
--		LOOT CHAT PARSING
--		Built from the client's own (localized)
--		LOOT_ITEM* strings, like KRT does.
--	--	--	--	--	--	--	--	--	--	--	--

-- Turns "%s receives loot: %sx%d." into a Lua pattern plus the argument order of its captures
function RR_Loot_BuildMatcher(fmt)
	if type(fmt) ~= "string" then return nil end
	local order, auto = {}, 0

	local p = string.gsub(fmt, "%%(%d*)%$?([sd])", function(index, kind)
		if index == "" then
			auto = auto + 1
			index = auto
		else
			index = tonumber(index)
		end
		order[#order + 1] = index
		if kind == "d" then return "\2" end
		return "\1"
	end)

	p = string.gsub(p, "[%^%$%(%)%%%.%[%]%*%+%-%?]", "%%%0")
	p = string.gsub(p, "\1", "(.+)")
	p = string.gsub(p, "\2", "(%%d+)")

	return {pattern = "^" .. p .. "$", order = order}
end

-- Returns the format's arguments in their original order, or nil if msg doesn't match
function RR_Loot_Deformat(msg, matcher)
	if matcher == nil then return nil end
	local captures = {string.match(msg, matcher.pattern)}
	if #captures == 0 then return nil end
	local args = {}
	for i = 1, #captures do args[matcher.order[i]] = captures[i] end
	return args
end

local RR_LootChatMatchers

local function RR_Loot_GetChatMatchers()
	if RR_LootChatMatchers == nil then
		-- "Multiple" variants first, otherwise "[Item]x2" would match the plain pattern
		RR_LootChatMatchers = {
			{matcher = RR_Loot_BuildMatcher(LOOT_ITEM_MULTIPLE),		self = false},
			{matcher = RR_Loot_BuildMatcher(LOOT_ITEM),					self = false},
			{matcher = RR_Loot_BuildMatcher(LOOT_ITEM_SELF_MULTIPLE),	self = true},
			{matcher = RR_Loot_BuildMatcher(LOOT_ITEM_SELF),			self = true},
		}
	end
	return RR_LootChatMatchers
end

-- Returns player, itemLink for a "receives loot" chat line
function RR_Loot_ParseLootChat(msg)
	if type(msg) ~= "string" then return nil end
	local matchers = RR_Loot_GetChatMatchers()
	for i = 1, #matchers do
		local args = RR_Loot_Deformat(msg, matchers[i].matcher)
		if args ~= nil then
			if matchers[i].self then
				return UnitName("player"), args[1]
			else
				return args[1], args[2]
			end
		end
	end
	return nil
end

function RR_ChatLootReceived(msg)
	local player, link = RR_Loot_ParseLootChat(msg)
	if player ~= nil and link ~= nil then
		RR_Loot_RecordLootReceived(player, link)
	end
end

RR_LootChatFrame = CreateFrame("Frame")
RR_LootChatFrame:RegisterEvent("CHAT_MSG_LOOT")
RR_LootChatFrame:SetScript("OnEvent", function(self, event, msg)
	-- Wait until saved variables are loaded and the loot window has been built
	if RaidRoll_DB == nil or RaidRoll_Loot_Slider == nil then return end
	RR_ChatLootReceived(msg)
end)


--	--	--	--	--	--	--	--	--	--	--	--
--		ADDON MESSAGES FROM OTHER RAIDROLL USERS
--	--	--	--	--	--	--	--	--	--	--	--
function RR_AddonMessageReceived(String, Channel, Sender)
	if String == nil or RaidRoll_DB == nil or RaidRoll_Loot_Slider == nil then return end

	-- Ignore guild messages if that option is turned off
	if not (Channel == "RAID" or Channel == "PARTY" or (Channel == "GUILD" and RR_Loot_Settings()["RR_ReceiveGuildMessages"] == true)) then
		return
	end

	local fields = {strsplit(RR_LOOT_SEPARATOR, String)}
	local version = fields[1]

	if version == RR_LOOT_VERSION then
		-- RR3 \a guid \a mob \a looter \a itemId \a count \a itemLink
		local link = fields[7]
		if link == "" then link = nil end
		
		-- Peers share rares and up; keep only what our own quality setting allows
		local itemId = tonumber(fields[5])
		local rarity = RR_Loot_LinkQuality(link)
		if rarity == nil and itemId ~= nil then _, _, rarity = GetItemInfo(itemId) end
		if rarity ~= nil and not RR_Loot_IsTrackableItem(itemId, rarity) then return end
		
		RR_Loot_RecordCorpseItem(fields[2], fields[3], fields[4], fields[5], fields[6], link)

	elseif version == "Beta_2" then
		-- Older RaidRoll: Beta_2 \a looter \a mob \a itemId \a lootName \a itemLevel
		-- Duplicate copies were sent as "Name", "Name1", "Name2"... which tells us the copy number.
		local itemId = tonumber(fields[4])
		local lootName = fields[5] or ""
		if itemId == nil then return end

		local count = 1
		local realName = GetItemInfo(itemId)
		if realName ~= nil and string.sub(lootName, 1, string.len(realName)) == realName then
			count = (tonumber(string.sub(lootName, string.len(realName) + 1)) or 0) + 1
		end

		local _, link, rarity = GetItemInfo(itemId)
		if RR_Loot_IsNeverTrack(itemId, realName or lootName) then return end
		if rarity ~= nil and not RR_Loot_IsTrackableItem(itemId, rarity) then return end
		RR_Loot_RecordCorpseItem(nil, fields[3], fields[2], itemId, count, link)
	end
end

function RR_Loot_SortByItemLevel(window)
	local w = RaidRoll_DB["Loot"][window or RaidRoll_DB["Loot"]["TOTAL WINDOWS"]]
	if w == nil then return end
	local maxItems = w["TOTAL ITEMS"] or 0

	for j = 1, maxItems do
		for i = 1, maxItems - 1 do
			local first = w["ITEM_" .. i]["ITEMLEVEL"] or 0
			local second = w["ITEM_" .. i + 1]["ITEMLEVEL"] or 0
			if first < second then
				w["ITEM_" .. i], w["ITEM_" .. i + 1] = w["ITEM_" .. i + 1], w["ITEM_" .. i]
			end
		end
	end
end




-- /run T=time();Upd = CreateFrame("Frame");Upd:SetScript("OnUpdate",function() if time()>T+5 then T=time();DEFAULT_CHAT_FRAME:AddMessage(GetMouseFocus():GetName()); end end)

-- ChatFrameEditBox:IsShown()

-- sets up the loot frame
function RR_SetupLootFrame()




				



--Clear the database (debugging)
--RaidRoll_DB["Loot"] = {}

if RaidRoll_DB["Loot"] == nil then RaidRoll_DB["Loot"] = {} end
if RaidRoll_DB["Loot"]["TOTAL WINDOWS"] == nil then RaidRoll_DB["Loot"]["TOTAL WINDOWS"] = 0 end
if RaidRoll_DB["Loot"]["CURRENT WINDOW"] == nil then RaidRoll_DB["Loot"]["CURRENT WINDOW"] = 0 end





 
  
  
  

--RR_LOOT_FRAME = CreateFrame("Frame","RR_LOOT_FRAME",UIParent)

rr_LootFrame_backdrop = {
  --bgFile="Interface\DialogFrame\UI-DialogBox-Background",  -- path to the background texture
  --edgeFile="Interface\DialogFrame\UI-DialogBox-Border",  -- path to the border texture
  
	--bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background",  -- path to the background texture
	bgFile = 	"Interface\\Addons\\RaidRoll\\Images\\Lich_King",	--"Interface/Tooltips/UI-Tooltip-Background",
	edgeFile = 	"Interface\\Tooltips\\UI-Tooltip-Border",  -- path to the border texture
  
  tile = false,    -- true to repeat the background texture to fill the frame, false to scale it
  tileSize = 32,  -- size (width or height) of the square repeating background tiles (in pixels)
  edgeSize = 20,  -- thickness of edge segments and square size of edge corners (in pixels)
  insets = {    -- distance from the edges of the frame to those of the background texture (in pixels)
    left = 2,
    right = 2,
    top = 2,
    bottom = 2
  }
}

RR_ApplyDarkBackdrop(RR_LOOT_FRAME)

-- purple
--RR_LOOT_FRAME:SetBackdropColor(1,0,1,1);




RR_LOOT_FRAME:SetFrameStrata("MEDIUM")
RR_LOOT_FRAME:SetWidth(260) -- Set these to whatever height/width is needed 
RR_LOOT_FRAME:SetHeight(344) -- Set these to whatever height/width is needed
	

--RR_LOOT_FRAME:ClearAllPoints(); 
--RR_LOOT_FRAME:SetPoint("CENTER")


-- Debugging, auto-show the loot window
	if RaidRoll_DB["debug"] == true then RR_LOOT_FRAME:Show() end

RR_LOOT_FRAME:SetMovable(true)
RR_LOOT_FRAME:EnableMouse(true)
RR_LOOT_FRAME:SetScript("OnMouseDown",function()
  RR_LOOT_FRAME:StartMoving()
end)
RR_LOOT_FRAME:SetScript("OnMouseUp",function()
  RR_LOOT_FRAME:StopMovingOrSizing()
end)

RR_LOOT_FRAME:SetScript("OnShow",function()
  RaidRoll_Loot_Slider_Window_Scroll(0)
end)


if RaidRoll_DB["debug"] == true then RR_Test("Loot Frame - Loaded") end

if RR_LOOT_FRAME:IsShown() then
	if RaidRoll_DB["debug"] == true then RR_Test("Loot Frame - Shown") end
end





-- Create 5 strings and a header for the guild ranks
	Raid_Roll_Loot=CreateFrame("FRAME","Raid_Roll_Loot",RR_LOOT_FRAME);
	
	RR_Loot_String_WindowName = Raid_Roll_Loot:CreateFontString("Window Name","ARTWORK","GameFontNormal");
	RR_Loot_String_WindowName:SetPoint("TOPLEFT",RR_LOOT_FRAME,"TOPLEFT", 8, -8);
	RR_Loot_String_WindowName:SetJustifyH("LEFT")
	RR_Loot_String_WindowName:SetText("Loot Tracker")

	-- Boss dropdown: jump to the most recent recorded loot for a boss
	RR_Loot_BossLabel = Raid_Roll_Loot:CreateFontString("RR_Loot_BossLabel","ARTWORK","GameFontNormal");
	RR_Loot_BossLabel:SetPoint("TOPLEFT",RR_LOOT_FRAME,"TOPLEFT", 8, -53);
	RR_Loot_BossLabel:SetJustifyH("LEFT")
	RR_Loot_BossLabel:SetText(RAIDROLL_LOCALE["Boss"])

	RR_LootBossDropDown = CreateFrame("Frame", "RR_LootBossDropDown", RR_LOOT_FRAME, "UIDropDownMenuTemplate")
	RR_LootBossDropDown:SetPoint("LEFT", RR_Loot_BossLabel, "RIGHT", -6, -3)
	UIDropDownMenu_SetWidth(RR_LootBossDropDown, 175)
	UIDropDownMenu_Initialize(RR_LootBossDropDown, RR_LootBossDropDown_Init)

	RR_Loot_String_MobName = Raid_Roll_Loot:CreateFontString("Mob Name","ARTWORK","GameFontNormal");
	RR_Loot_String_MobName:SetPoint("TOPLEFT",RR_LOOT_FRAME,"TOPLEFT", 8, -259);
	RR_Loot_String_MobName:SetWidth(230)
	RR_Loot_String_MobName:SetHeight(13)
	RR_Loot_String_MobName:SetJustifyH("LEFT")
	RR_Loot_String_MobName:SetText(RAIDROLL_LOCALE["Mob"])
	
	RR_Loot_String_LooterName = Raid_Roll_Loot:CreateFontString("Looter Name","ARTWORK","GameFontNormal");
	RR_Loot_String_LooterName:SetPoint("TOPLEFT",RR_LOOT_FRAME,"TOPLEFT", 8, -272);
	RR_Loot_String_LooterName:SetWidth(230)
	RR_Loot_String_LooterName:SetHeight(13)
	RR_Loot_String_LooterName:SetJustifyH("LEFT")
	RR_Loot_String_LooterName:SetText(RAIDROLL_LOCALE["Looter_Name"])
	
	RR_Loot_HowManyLoots = Raid_Roll_Loot:CreateFontString("RR_Loot_HowManyLoots" ,"ARTWORK","GameFontNormal");
	RR_Loot_HowManyLoots:SetPoint("TOPLEFT",RR_LOOT_FRAME,"TOPLEFT", 8, -285);
	RR_Loot_HowManyLoots:SetWidth(230)
	RR_Loot_HowManyLoots:SetHeight(13)
	RR_Loot_HowManyLoots:SetJustifyH("Left")
	RR_Loot_HowManyLoots:SetText(RAIDROLL_LOCALE["Loots"])
	
	
	
	
	
--------------------THE BUTTONS   [<<] [<]   [>] [>>]--------------------
	RR_Loot_ButtonFirst = CreateFrame("Button", "RaidRoll_OptionButton", RR_LOOT_FRAME, "UIPanelButtonTemplate")
	RR_Loot_ButtonFirst:SetWidth(40)
	RR_Loot_ButtonFirst:SetHeight(20)
	RR_Loot_ButtonFirst:SetPoint("BottomLEFT", RR_LOOT_FRAME, "BottomLEFT", 5, 5)
	RR_Loot_ButtonFirst:SetText("<<")
	RR_Loot_ButtonFirst:SetScript("OnClick",function() RR_Loot_GotoWindow("First") end)
	
	RR_Loot_ButtonPrev = CreateFrame("Button", "RaidRoll_OptionButton", RR_LOOT_FRAME, "UIPanelButtonTemplate")
	RR_Loot_ButtonPrev:SetWidth(40)
	RR_Loot_ButtonPrev:SetHeight(20)
	RR_Loot_ButtonPrev:SetPoint("LEFT", RR_Loot_ButtonFirst, "Right", 0, 0)
	RR_Loot_ButtonPrev:SetText("<")
	RR_Loot_ButtonPrev:SetScript("OnClick",function() RR_Loot_GotoWindow("Prev") end)
	
	RR_Loot_ButtonNext = CreateFrame("Button", "RaidRoll_OptionButton", RR_LOOT_FRAME, "UIPanelButtonTemplate")
	RR_Loot_ButtonNext:SetWidth(40)
	RR_Loot_ButtonNext:SetHeight(20)
	RR_Loot_ButtonNext:SetPoint("LEFT", RR_Loot_ButtonPrev, "Right", 0, 0)
	RR_Loot_ButtonNext:SetText(">")
	RR_Loot_ButtonNext:SetScript("OnClick",function() RR_Loot_GotoWindow("Next") end)
	
	RR_Loot_ButtonLast = CreateFrame("Button", "RaidRoll_OptionButton", RR_LOOT_FRAME, "UIPanelButtonTemplate")
	RR_Loot_ButtonLast:SetWidth(40)
	RR_Loot_ButtonLast:SetHeight(20)
	RR_Loot_ButtonLast:SetPoint("LEFT", RR_Loot_ButtonNext, "Right", 0, 0)
	RR_Loot_ButtonLast:SetText(">>")
	RR_Loot_ButtonLast:SetScript("OnClick",function() RR_Loot_GotoWindow("Last") end)
	
	--[[
	RR_Loot_ButtonRequest = CreateFrame("Button", "RR_Loot_ButtonRequest", RR_LOOT_FRAME, "UIPanelButtonTemplate")
	RR_Loot_ButtonRequest:SetWidth(130)
	RR_Loot_ButtonRequest:SetHeight(20)
	RR_Loot_ButtonRequest:SetPoint("BottomLEFT", RR_LOOT_FRAME, "BottomLEFT", 5, 25)
	RR_Loot_ButtonRequest:SetText("Request Item Data")
	RR_Loot_ButtonRequest:SetScript("OnClick",	function() 
													SendAddonMessage( "RRL", "Request" ,"GUILD" );
													SendAddonMessage( "RRL", "Request" ,"RAID" );
												end)
	]]--
	
	
	
	RR_Loot_ButtonClear = CreateFrame("Button", "RR_Loot_ButtonClear", RR_LOOT_FRAME, "UIPanelButtonTemplate")
	RR_Loot_ButtonClear:SetWidth(80)
	RR_Loot_ButtonClear:SetHeight(20)
	RR_Loot_ButtonClear:SetPoint("BottomLEFT", RR_Loot_ButtonFirst, "TopLEFT", 0, 0)
	RR_Loot_ButtonClear:SetText(RAIDROLL_LOCALE["Clear_Data"])
	RR_Loot_ButtonClear:SetScript("OnClick",	function() 
													RR_ClearItems() 
												end)
	
	-- Roll time: [60] s  (same setting as the Roll Time slider in the options)
	RR_Loot_RollTimeLabel = Raid_Roll_Loot:CreateFontString("RR_Loot_RollTimeLabel" ,"ARTWORK","GameFontNormalSmall");
	RR_Loot_RollTimeLabel:SetPoint("LEFT", RR_Loot_ButtonClear, "RIGHT", 8, 0)
	RR_Loot_RollTimeLabel:SetText(RAIDROLL_LOCALE["Roll_Time_Label"])
	
	RR_Loot_RollTimeBox = CreateFrame("EditBox", "RR_Loot_RollTimeBox", RR_LOOT_FRAME, "InputBoxTemplate")
	RR_Loot_RollTimeBox:SetWidth(30)
	RR_Loot_RollTimeBox:SetHeight(16)
	RR_Loot_RollTimeBox:SetPoint("LEFT", RR_Loot_RollTimeLabel, "RIGHT", 8, 0)
	RR_Loot_RollTimeBox:SetAutoFocus(false)
	RR_Loot_RollTimeBox:SetNumeric(true)
	RR_Loot_RollTimeBox:SetMaxLetters(3)
	RR_Loot_RollTimeBox:SetJustifyH("CENTER")
	RR_Loot_RollTimeBox:EnableMouseWheel(true)
	RR_Loot_RollTimeBox:SetScript("OnEnterPressed", function(self) self:ClearFocus() end)
	RR_Loot_RollTimeBox:SetScript("OnEscapePressed", function(self) self:ClearFocus(); RR_Loot_RefreshRollTimeBox() end)
	RR_Loot_RollTimeBox:SetScript("OnEditFocusGained", function(self) self.RR_HasFocus = true end)
	RR_Loot_RollTimeBox:SetScript("OnEditFocusLost", function(self) self.RR_HasFocus = false; RR_Loot_SetRollTime(self:GetNumber()) end)
	RR_Loot_RollTimeBox:SetScript("OnMouseWheel", function(self, delta) RR_Loot_SetRollTime(RR_Loot_GetRollTime() + delta * 5) end)
	RR_Loot_RollTimeBox:SetScript("OnEnter",function(self) RR_MouseOverTooltip(self:GetName())	end)
	RR_Loot_RollTimeBox:SetScript("OnLeave", function() GameTooltip:Hide()	end)
	
	RR_Loot_RollTimeUnit = Raid_Roll_Loot:CreateFontString("RR_Loot_RollTimeUnit" ,"ARTWORK","GameFontNormalSmall");
	RR_Loot_RollTimeUnit:SetPoint("LEFT", RR_Loot_RollTimeBox, "RIGHT", 3, 0)
	RR_Loot_RollTimeUnit:SetText("s")
	
	RR_Loot_RefreshRollTimeBox()

	RR_Loot_LinkLootButton = CreateFrame("Button", "RR_Loot_LinkLootButton", RR_LOOT_FRAME, "UIPanelButtonTemplate")
	RR_Loot_LinkLootButton:SetWidth(65)
	RR_Loot_LinkLootButton:SetHeight(18)
	RR_Loot_LinkLootButton:SetPoint("TopRight", RR_LOOT_FRAME, "TopRight", -30, -8)
	RR_Loot_LinkLootButton:SetText(RAIDROLL_LOCALE["Link_Loot"])
	RR_Loot_LinkLootButton:SetScript("OnClick",function() RR_LinkLoot()	end)
	RR_Loot_LinkLootButton:SetScript("OnEnter",function(self) RR_MouseOverTooltip(self:GetName())	end)
	RR_Loot_LinkLootButton:SetScript("OnLeave", function() GameTooltip:Hide()	end)
	
	-- Gear button: opens the Loot Window options page
	RR_Loot_OptionsButton = CreateFrame("Button", "RR_Loot_OptionsButton", RR_LOOT_FRAME)
	RR_Loot_OptionsButton:SetWidth(18)
	RR_Loot_OptionsButton:SetHeight(18)
	RR_Loot_OptionsButton:SetPoint("RIGHT", RR_Loot_LinkLootButton, "LEFT", -3, 0)
	RR_Loot_OptionsButton:SetNormalTexture("Interface\\Icons\\INV_Misc_Gear_01")
	RR_Loot_OptionsButton:GetNormalTexture():SetTexCoord(0.08, 0.92, 0.08, 0.92)
	RR_Loot_OptionsButton:SetPushedTexture("Interface\\Icons\\INV_Misc_Gear_01")
	RR_Loot_OptionsButton:GetPushedTexture():SetTexCoord(0.14, 0.86, 0.14, 0.86)
	RR_Loot_OptionsButton:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
	RR_Loot_OptionsButton:SetScript("OnClick",function()
		-- Called twice: in 3.3.5 the first call can land on the wrong page if the options frame hasn't been opened yet
		InterfaceOptionsFrame_OpenToCategory(RaidRoll_LootPanel)
		InterfaceOptionsFrame_OpenToCategory(RaidRoll_LootPanel)
	end)
	RR_Loot_OptionsButton:SetScript("OnEnter",function(self) RR_MouseOverTooltip(self:GetName())	end)
	RR_Loot_OptionsButton:SetScript("OnLeave", function() GameTooltip:Hide()	end)

	
	--[[
	RR_Loot_ButtonMinMax = CreateFrame("Button", "RaidRoll_OptionButton", RR_LOOT_FRAME, "UIPanelButtonTemplate")
	RR_Loot_ButtonMinMax:SetWidth(30)
	RR_Loot_ButtonMinMax:SetHeight(20)
	RR_Loot_ButtonMinMax:SetPoint("BottomLEFT", RR_LOOT_FRAME, "BottomLEFT", 200, 5)
	RR_Loot_ButtonMinMax:SetText("Min")
	RR_Loot_ButtonMinMax:SetScript("OnClick",function() RR_Loot_WindowChangeSize("Min","Bottom") end)
	]]
	
--------------------THE BUTTONS   [MS] [OS] [Other]--------------------
	local RR_AnnounceLabels = {"MS", "OS", "Other"}
	for i=1,4 do
		for b=1,3 do
			local Btn = CreateFrame("Button", "RR_Loot_Announce_"..b.."_Button_"..i, RR_LOOT_FRAME, "UIPanelButtonTemplate")
			Btn:SetHeight(18)
			if b == 1 then
				Btn:SetPoint("TopLEFT", RR_LOOT_FRAME, "TopLEFT", 59, -102 - ((i-1) * 45))
			else
				Btn:SetPoint("LEFT", _G["RR_Loot_Announce_"..(b-1).."_Button_"..i], "RIGHT", 1, 0)
			end
			Btn:SetText(RR_AnnounceLabels[b])
			Btn:SetScript("OnClick",function(self) RR_LootButton(self:GetName())	end)
			Btn:SetScript("OnEnter",function(self) RR_MouseOverButton(self:GetName())	end)
			Btn:SetScript("OnLeave", function() GameTooltip:Hide()	end)
		end
	end
	RR_Loot_LayoutAnnounceButtons()
	
	
--[[
	RR_Loot_ButtonMinMaxTop = CreateFrame("Button", "RaidRoll_OptionButton", RR_LOOT_FRAME, "UIPanelButtonTemplate")
	RR_Loot_ButtonMinMaxTop:SetWidth(30)
	RR_Loot_ButtonMinMaxTop:SetHeight(20)
	RR_Loot_ButtonMinMaxTop:SetPoint("TopLEFT", RR_LOOT_FRAME, "TopLEFT", 200, -5)
	RR_Loot_ButtonMinMaxTop:SetText("Min")
	RR_Loot_ButtonMinMaxTop:SetScript("OnClick",function() RR_Loot_WindowChangeSize("Min","Top") end)
]]

	
--------------------THE SLIDER BAR--------------------------------

 RaidRoll_Loot_Slider = CreateFrame("Slider", "RaidRoll_Loot_Slider_ID", RR_LOOT_FRAME, "OptionsSliderTemplate")
 RaidRoll_Loot_Slider:SetWidth(10)
 RaidRoll_Loot_Slider:SetHeight(RR_LOOT_FRAME:GetHeight() - 84 )
 RaidRoll_Loot_Slider:SetPoint('TOPRIGHT', -8, -79)
 RaidRoll_Loot_Slider:SetOrientation('VERTICAL')
 

 _G[RaidRoll_Loot_Slider:GetName() .. 'Low']:SetText('');
 _G[RaidRoll_Loot_Slider:GetName() .. 'High']:SetText(''); 
 _G[RaidRoll_Loot_Slider:GetName() .. 'Text']:SetText('');


 
 RaidRoll_Loot_Slider:SetMinMaxValues(1, 1)
 RaidRoll_Loot_Slider:SetValueStep(1)
 RaidRoll_Loot_Slider:SetValue(1)

 RaidRoll_Loot_Slider:Show()
 
 
  RaidRoll_Loot_Slider:SetScript("OnValueChanged",function()
	RaidRoll_Loot_Slider_Window_Scroll(0)
  end)
 
 ----------------------------------------------------
 
 -- This allows scrolling and passes arg1 (the direction of the scrolling [1 or -1] )
RR_LOOT_FRAME:EnableMouseWheel(1)
 RR_LOOT_FRAME:SetScript("OnMouseWheel",function()
  RaidRoll_Loot_Slider_Window_Scroll(arg1)
end)

-------------------------------------------------------------

 Close_Button = CreateFrame("Button", "Close_Button", RR_LOOT_FRAME, "UIPanelCloseButton")
 Close_Button:SetWidth(30)
 Close_Button:SetHeight(30)
 Close_Button:SetPoint("TOPRIGHT", RR_LOOT_FRAME, "TOPRIGHT", -0, -0)

--------------------------------------------------------------------------------------------------------
	
	-- Create frames which will be used for items
	for i=1,4 do
		RR_Loot_LootID_String_i = Raid_Roll_Loot:CreateFontString("RR_Loot_LootID_String"..i ,"ARTWORK","GameFontNormalSmall");
		RR_Loot_LootID_String_i:SetPoint("TOPLEFT",RR_LOOT_FRAME,"TOPLEFT", 1, -34 - (i*45));
		RR_Loot_LootID_String_i:SetJustifyH("CENTER")
		RR_Loot_LootID_String_i:SetWidth(14); 
		RR_Loot_LootID_String_i:SetText(i)
		
		-- Small font, up to two lines, clipped above the buttons underneath
		RR_Loot_Name_String_i = Raid_Roll_Loot:CreateFontString("RR_Loot_Name_String"..i ,"ARTWORK","GameFontNormalSmall");
		RR_Loot_Name_String_i:SetPoint("TOPLEFT",RR_LOOT_FRAME,"TOPLEFT", 59, -34 - (i*45));
		RR_Loot_Name_String_i:SetJustifyH("LEFT")
		RR_Loot_Name_String_i:SetJustifyV("TOP")
		RR_Loot_Name_String_i:SetWidth(178);
		RR_Loot_Name_String_i:SetHeight(22); 
		RR_Loot_Name_String_i:SetText("Item "..i)
		RR_Loot_Name_String_i:SetNonSpaceWrap(true) 
		
		--[[
		RR_Loot_Won_String_i = Raid_Roll_Loot:CreateFontString("RR_Loot_Won_String"..i ,"ARTWORK","GameFontNormal");
		RR_Loot_Won_String_i:SetPoint("TOPLEFT",RR_Loot_Name_String_i,"TOPLEFT", 0, -11);
		RR_Loot_Won_String_i:SetJustifyH("LEFT")
		RR_Loot_Won_String_i:SetWidth(200); 
		--RR_Loot_Won_String_i:SetText("Won Item: "..i)
		]]
		
		--[[
		RR_Loot_Received_String_i = Raid_Roll_Loot:CreateFontString("RR_Loot_Received_String"..i ,"ARTWORK","GameFontNormal");
		RR_Loot_Received_String_i:SetPoint("TOPLEFT",RR_Loot_Won_String_i,"TOPLEFT", 0, -12);
		RR_Loot_Received_String_i:SetJustifyH("LEFT")
		RR_Loot_Received_String_i:SetWidth(200); 
		RR_Loot_Received_String_i:SetText("Received: "..i)
		]]
		
		RR_LootIcon = CreateFrame("Button","RR_LootIcon"..i,RR_LOOT_FRAME)
		--RR_LootIcon:SetFrameStrata("FULLSCREEN")
		RR_LootIcon:SetWidth(40) -- Set these to whatever height/width is needed 
		RR_LootIcon:SetHeight(40) -- Set these to whatever height/width is needed 
		--RR_LootIcon:ClearAllPoints(); 
		RR_LootIcon:SetPoint("TopLeft", "RR_LOOT_FRAME", "TopLeft", 16, -34 - (i*45))
		RR_LootIcon:SetBackdrop(rr_default_backdrop)
		--RR_LootIcon:Show()
		
		
		RR_LootIcon:SetScript("OnEnter", function(self) 
											RR_MouseOverName = self:GetName()
											RR_LootIcon:SetScript("OnUpdate", 	function() 
																					RR_MouseOver(RR_MouseOverName)	
																				end)
											end)
		
		
		
		RR_LootIcon:SetScript("OnLeave", function() 
											GameTooltip:Hide();	
											SetCursor(nil)
											RR_LootIcon:SetScript("OnUpdate", 	function() 
																					-- Dont do anything
																				end)
										end)
		
		
		
		RR_LootIcon:SetScript("OnMouseUp", function(self,button) 
												TryOnItem = false
												InsertItem = false
												if button == "LeftButton" then
													if IsControlKeyDown()  then
														TryOnItem = true
														RR_MouseOver(RR_MouseOverName,TryOnItem)
													elseif IsShiftKeyDown() then
														if ChatFrameEditBox:IsShown() then
															InsertItem = true
															RR_MouseOver(RR_MouseOverName,TryOnItem,InsertItem)
														end
													end
												end
											 end)
		
		
		
		
	end	
	
	RR_Loot_CurrentVsMaxWindow = Raid_Roll_Loot:CreateFontString("RR_Loot_CurrentVsMaxWindow_String" ,"ARTWORK","GameFontNormal");
	RR_Loot_CurrentVsMaxWindow:SetPoint("BottomRight",RR_LOOT_FRAME,"BottomRight", -20, 12);
	RR_Loot_CurrentVsMaxWindow:SetJustifyH("Right")
	RR_Loot_CurrentVsMaxWindow:SetWidth(60); 
	RR_Loot_CurrentVsMaxWindow:SetFont("Fonts\\FRIZQT__.TTF", 10)
	RR_Loot_CurrentVsMaxWindow:SetText("0/0")
	

	RR_Loot_PurgeNeverTracked()
	RR_Loot_Display_Refresh()
end

-- Roll time in seconds. Stored as Time_Offset (seconds added to the default 60), range 5-120.
function RR_Loot_GetRollTime()
	return 60 + (RaidRoll_DBPC[UnitName("player")]["Time_Offset"] or 0)
end

function RR_Loot_SetRollTime(seconds)
	seconds = math.floor(tonumber(seconds) or RR_Loot_GetRollTime())
	if seconds < 5 then seconds = 5 end
	if seconds > 120 then seconds = 120 end
	RaidRoll_DBPC[UnitName("player")]["Time_Offset"] = seconds - 60
	if RaidRoll_Rolling_Time_Slider then RaidRoll_Rolling_Time_Slider:SetValue(seconds - 60) end
	RR_Loot_RefreshRollTimeBox()
end

function RR_Loot_RefreshRollTimeBox()
	if RR_Loot_RollTimeBox and not RR_Loot_RollTimeBox.RR_HasFocus then
		RR_Loot_RollTimeBox:SetText(RR_Loot_GetRollTime())
	end
end

-- Sizes the MS / OS / Other buttons to fill the row (Other only when 3 messages are enabled)
function RR_Loot_LayoutAnnounceButtons()
	if _G["RR_Loot_Announce_1_Button_1"] == nil then return end
	local three = RaidRoll_DBPC and RaidRoll_DBPC[UnitName("player")] and RaidRoll_DBPC[UnitName("player")]["RR_Enable3Messages"] == true
	for i=1,4 do
		if three then
			_G["RR_Loot_Announce_1_Button_"..i]:SetWidth(55)
			_G["RR_Loot_Announce_2_Button_"..i]:SetWidth(55)
			_G["RR_Loot_Announce_3_Button_"..i]:SetWidth(64)
		else
			_G["RR_Loot_Announce_1_Button_"..i]:SetWidth(88)
			_G["RR_Loot_Announce_2_Button_"..i]:SetWidth(88)
			_G["RR_Loot_Announce_3_Button_"..i]:Hide()
		end
	end
end

-- The roll timer only matters when you can announce, so show it only alongside the MS / OS / Other buttons
function RR_Loot_UpdateRollTimeVisibility()
	if RR_Loot_RollTimeBox == nil then return end
	local shown = false
	for i=1,4 do
		local Btn = _G["RR_Loot_Announce_1_Button_"..i]
		if Btn ~= nil and Btn:IsShown() then shown = true end
	end
	if shown then
		RR_Loot_RollTimeLabel:Show()
		RR_Loot_RollTimeBox:Show()
		RR_Loot_RollTimeUnit:Show()
	else
		if RR_Loot_RollTimeBox.RR_HasFocus then RR_Loot_RollTimeBox:ClearFocus() end
		RR_Loot_RollTimeLabel:Hide()
		RR_Loot_RollTimeBox:Hide()
		RR_Loot_RollTimeUnit:Hide()
	end
end

-- Removes never-tracked items (emblems etc.) that are already saved, e.g. ones recorded while debug mode was on.
-- Windows left empty by this are removed.
function RR_Loot_PurgeNeverTracked()
	local L = RaidRoll_DB and RaidRoll_DB["Loot"]
	if L == nil or (L["TOTAL WINDOWS"] or 0) == 0 then return end

	local kept, current = {}, L["CURRENT WINDOW"] or 0
	local newCurrent = 0
	for n = 1, L["TOTAL WINDOWS"] do
		local w = L[n]
		if w ~= nil then
			local rows, removed = {}, false
			for i = 1, (w["TOTAL ITEMS"] or 0) do
				local row = w["ITEM_" .. i]
				if row ~= nil and RR_Loot_IsNeverTrack(row["ITEMID"], row["LOOTNAME"] or row["ITEMLINK"]) then
					removed = true
					if w["COUNTS"] ~= nil and row["ITEMID"] ~= nil then w["COUNTS"][row["ITEMID"]] = nil end
				elseif row ~= nil then
					rows[#rows + 1] = row
				end
			end
			for i = 1, (w["TOTAL ITEMS"] or 0) do w["ITEM_" .. i] = nil end
			for i = 1, #rows do w["ITEM_" .. i] = rows[i] end
			w["TOTAL ITEMS"] = #rows

			if #rows > 0 or not removed then
				kept[#kept + 1] = w
				if n <= current then newCurrent = #kept end
			end
		end
	end

	for n = 1, L["TOTAL WINDOWS"] do L[n] = nil end
	for n = 1, #kept do L[n] = kept[n] end
	L["TOTAL WINDOWS"] = #kept
	if newCurrent == 0 and #kept > 0 then newCurrent = 1 end
	L["CURRENT WINDOW"] = newCurrent
end

function RR_ClearItems()
	RaidRoll_DB["Loot"] = {}
	RaidRoll_DB["Loot"]["CURRENT WINDOW"] = 0
	RaidRoll_DB["Loot"]["TOTAL WINDOWS"] = 0
	RR_Loot_Display_Refresh()
end

--	--	--	--	--	--	--	--	--	--	--	--
--		BOSS DROPDOWN (LOOT WINDOW)
--		One entry per distinct boss name in the
--		recorded loot windows, in the order each
--		boss was first recorded. Selecting a boss
--		jumps to its most recent recorded window;
--		a boss recorded more than once shows the
--		count, e.g. "Lord Marrowgar (2)".
--	--	--	--	--	--	--	--	--	--	--	--	--

function RR_Loot_BossList()
	local list, byName = {}, {}
	local L = RaidRoll_DB and RaidRoll_DB["Loot"]
	if L == nil then return list end

	for n = 1, L["TOTAL WINDOWS"] or 0 do
		local w = L[n]
		if w ~= nil then
			local name = w["MOB NAME"]
			if name == nil or name == "" then name = "Unknown" end
			local entry = byName[name]
			if entry == nil then
				entry = {name = name, first = n, last = n, count = 0}
				byName[name] = entry
				list[#list + 1] = entry
			end
			entry.last = n
			entry.count = entry.count + 1
		end
	end

	for i = 1, #list do
		local entry = list[i]
		if entry.count > 1 then
			entry.label = entry.name .. " (" .. entry.count .. ")"
		else
			entry.label = entry.name
		end
	end

	return list
end

function RR_Loot_LastWindowForBoss(name)
	if name == nil then return nil end
	local L = RaidRoll_DB and RaidRoll_DB["Loot"]
	if L == nil then return nil end
	for n = L["TOTAL WINDOWS"] or 0, 1, -1 do
		local w = L[n]
		local mobName = w ~= nil and w["MOB NAME"] or nil
		if mobName == nil or mobName == "" then mobName = "Unknown" end
		if w ~= nil and mobName == name then return n end
	end
	return nil
end

local function RR_Loot_CurrentBossName()
	local L = RaidRoll_DB and RaidRoll_DB["Loot"]
	if L == nil then return nil end
	local current = L["CURRENT WINDOW"]
	local w = current ~= nil and L[current] or nil
	if w == nil then return nil end
	local name = w["MOB NAME"]
	if name == nil or name == "" then return "Unknown" end
	return name
end

function RR_LootBossDropDown_Init()
	local current = RR_Loot_CurrentBossName()
	local list = RR_Loot_BossList()
	for i = 1, #list do
		local entry = list[i]
		local info = UIDropDownMenu_CreateInfo()
		info.text = entry.label
		info.value = entry.name
		info.checked = (entry.name == current)
		info.tooltipTitle = entry.name
		info.func = RR_LootBossDropDown_OnClick
		UIDropDownMenu_AddButton(info)
	end
end

function RR_LootBossDropDown_OnClick(self)
	local window = RR_Loot_LastWindowForBoss(self.value)
	if window ~= nil then
		RR_Loot_GotoWindow(window)
	else
		RR_LootBossDropDown_Refresh()
	end
end

function RR_LootBossDropDown_Refresh()
	if RR_LootBossDropDown == nil then return end

	local list = RR_Loot_BossList()
	local current = RR_Loot_CurrentBossName()

	UIDropDownMenu_SetSelectedValue(RR_LootBossDropDown, current)

	local button = _G[RR_LootBossDropDown:GetName() .. "Button"]
	if #list == 0 then
		UIDropDownMenu_SetText(RR_LootBossDropDown, RAIDROLL_LOCALE["No_Boss_Recorded"])
		if button ~= nil then button:Disable() end
		return
	end

	if button ~= nil then button:Enable() end

	for i = 1, #list do
		if list[i].name == current then
			UIDropDownMenu_SetText(RR_LootBossDropDown, list[i].label)
			return
		end
	end

	UIDropDownMenu_SetText(RR_LootBossDropDown, RAIDROLL_LOCALE["Select_Boss"])
	UIDropDownMenu_SetSelectedValue(RR_LootBossDropDown, nil)
end

function RR_Loot_GotoWindow(WhichWindow)

	if RaidRoll_DB["Loot"]["TOTAL WINDOWS"] ~= 0 then
		if WhichWindow == "First" then
			RaidRoll_DB["Loot"]["CURRENT WINDOW"] = 1
		elseif WhichWindow == "Prev" then
			if RaidRoll_DB["Loot"]["CURRENT WINDOW"] > 1 then
				RaidRoll_DB["Loot"]["CURRENT WINDOW"] = RaidRoll_DB["Loot"]["CURRENT WINDOW"] - 1
			end
		elseif WhichWindow == "Next" then
			if RaidRoll_DB["Loot"]["CURRENT WINDOW"] < RaidRoll_DB["Loot"]["TOTAL WINDOWS"] then
				RaidRoll_DB["Loot"]["CURRENT WINDOW"] = RaidRoll_DB["Loot"]["CURRENT WINDOW"] + 1
			end
		elseif WhichWindow == "Last" then
			RaidRoll_DB["Loot"]["CURRENT WINDOW"] = RaidRoll_DB["Loot"]["TOTAL WINDOWS"]
		elseif type(WhichWindow) == "number" and WhichWindow >= 1 and WhichWindow <= RaidRoll_DB["Loot"]["TOTAL WINDOWS"] then
			-- Jump straight to a recorded window (used by the boss dropdown)
			RaidRoll_DB["Loot"]["CURRENT WINDOW"] = WhichWindow
		end
	end
	RaidRoll_Loot_Slider:SetValue(1)
	
	RR_Loot_Display_Refresh()
	
	if RaidRoll_DB["debug"] == true then 
		if RaidRoll_DB["Loot"]["CURRENT WINDOW"] 	~= nil then RR_Test("Current: " .. RaidRoll_DB["Loot"]["CURRENT WINDOW"]) end
		if RaidRoll_DB["Loot"]["TOTAL WINDOWS"] 	~= nil then RR_Test("Total:   " .. RaidRoll_DB["Loot"]["TOTAL WINDOWS"] ) end
	end
	
	RaidRoll_Loot_Slider_Window_Scroll(0)
end

-- Come back to this
function RaidRoll_Loot_Slider_Window_Scroll(direction)

	if RaidRoll_DB["Loot"]["TOTAL WINDOWS"] ~= 0 then
		-- Debugging, shows the direction and value
		if RaidRoll_DB["debug"] == true then RR_Test(direction) end
		if RaidRoll_DB["debug"] == true then RR_Test(RaidRoll_Loot_Slider:GetValue()) end
		
		--MOB_ID = RaidRoll_DB["Loot"][Current_Window]
		local Current_Window = RaidRoll_DB["Loot"]["CURRENT WINDOW"]
		
		if RaidRoll_DB["Loot"][Current_Window]["TOTAL ITEMS"] >= 4 then
			Loot_MaxNumber = RaidRoll_DB["Loot"][Current_Window]["TOTAL ITEMS"] - 3
		else
			Loot_MaxNumber = 1
		end
		
		RaidRoll_Loot_Slider:SetMinMaxValues(1, Loot_MaxNumber)
		
		
		RaidRoll_Loot_Slider:SetValue(RaidRoll_Loot_Slider:GetValue() - (direction * 1))
		
		if RaidRoll_Loot_Slider:GetValue() > Loot_MaxNumber then
			RaidRoll_Loot_Slider:SetValue(Loot_MaxNumber)
		end
		
		--RR_ScrollOffset = RaidRoll_Loot_Slider:GetValue() - 1
	 
		RR_Loot_Display_Refresh()
	end
	
	if GetMouseFocus() ~= nil then
		if GetMouseFocus():GetName() == "RR_LootIcon1" or GetMouseFocus():GetName() == "RR_LootIcon2" or GetMouseFocus():GetName() == "RR_LootIcon3" or GetMouseFocus():GetName() == "RR_LootIcon4" then
			RR_MouseOver(GetMouseFocus():GetName())
		end
	end
end




--	--	--	--	--	--	--	--	--	--	--	--
--		USED TO REFRESH THE LOOT WINDOW DISPLAY
--		FILLING IN ITEM NAMES, ITEM ICONS AND
--		MOB NAME. 
--	--	--	--	--	--	--	--	--	--	--	--
function RR_Loot_Display_Refresh()
	RR_Loot_Display_Refresh_Rows()
	RR_Loot_UpdateRollTimeVisibility()
	if RR_LootBossDropDown_Refresh then RR_LootBossDropDown_Refresh() end
end

function RR_Loot_Display_Refresh_Rows()

local Current_Window = RaidRoll_DB["Loot"]["CURRENT WINDOW"]
local Total_Windows = RaidRoll_DB["Loot"]["TOTAL WINDOWS"]

if Total_Windows == 0 then
	for i=1,4 do
		_G["RR_Loot_LootID_String"..i]:SetText("")
		
		_G["RR_Loot_Name_String"..i]:SetText("")
		_G["RR_LootIcon"..i]:SetBackdrop(rr_default_backdrop)
		
		_G["RR_Loot_Announce_1_Button_"..i]:Hide()
		_G["RR_Loot_Announce_2_Button_"..i]:Hide()
		_G["RR_Loot_Announce_3_Button_"..i]:Hide()
	end
	RR_Loot_String_MobName:SetText(RAIDROLL_LOCALE["Mob"])
	RR_Loot_String_LooterName:SetText(RAIDROLL_LOCALE["Looter_Name"])
	
	RR_Loot_CurrentVsMaxWindow:SetText("-/-")
	RR_Loot_HowManyLoots:SetText(RAIDROLL_LOCALE["Loots"])
end





if Current_Window <= 1 then
	RR_Loot_ButtonFirst:Disable()
	RR_Loot_ButtonPrev:Disable()
else
	RR_Loot_ButtonFirst:Enable()
	RR_Loot_ButtonPrev:Enable()
end

if Current_Window == Total_Windows then
	RR_Loot_ButtonNext:Disable()
	RR_Loot_ButtonLast:Disable()
else
	RR_Loot_ButtonNext:Enable()
	RR_Loot_ButtonLast:Enable()
end



	if RaidRoll_DB == nil then RaidRoll_DB = {} end
	if RaidRoll_DB["Loot"] == nil then RaidRoll_DB["Loot"] = {} end
	if RaidRoll_DB["Loot"][Current_Window] == nil then RaidRoll_DB["Loot"][Current_Window] = {} end
	if RaidRoll_DB["Loot"][Current_Window]["TOTAL ITEMS"] == nil then RaidRoll_DB["Loot"][Current_Window]["TOTAL ITEMS"] = 0 end

	if RaidRoll_DB["debug"] == true then 
		RR_Test("----RR_Loot_Display_Refresh 1----")
		RR_Test("Current_Window " .. Current_Window)
		RR_Test("TOTAL ITEMS " .. RaidRoll_DB["Loot"][Current_Window]["TOTAL ITEMS"])
	end

	if Current_Window ~= 0 then
	--Get the mob id for the current window
		--MOB_ID = RaidRoll_DB["Loot"][Current_Window]

		for i=1,4 do
			if i <= tonumber(RaidRoll_DB["Loot"][Current_Window]["TOTAL ITEMS"]) then
			--Get the slider offset
				j = i + RaidRoll_Loot_Slider:GetValue() - 1
				
				local MobName		= RaidRoll_DB["Loot"][Current_Window]["MOB NAME"]
				local LooterName	= RaidRoll_DB["Loot"][Current_Window]["LOOTER NAME"]
				
				if RaidRoll_DB["Loot"][Current_Window]["ITEM_"..j] == nil then RaidRoll_DB["Loot"][Current_Window]["ITEM_"..j] = {} end
				-- Items that weren't cached when they were recorded get their link/icon filled in later
				local Row = RaidRoll_DB["Loot"][Current_Window]["ITEM_"..j]
				if Row["ITEMID"] ~= nil and (Row["ITEMLINK"] == nil or Row["ICON"] == nil) then
					local _, InfoLink, _, InfoLevel, _, _, _, _, _, InfoIcon = GetItemInfo(Row["ITEMID"])
					Row["ITEMLINK"] = Row["ITEMLINK"] or InfoLink
					Row["ICON"] = Row["ICON"] or InfoIcon
					if (Row["ITEMLEVEL"] or 0) == 0 and InfoLevel then Row["ITEMLEVEL"] = InfoLevel end
				end
				
				local ItemLink 	= RaidRoll_DB["Loot"][Current_Window]["ITEM_"..j]["ITEMLINK"]
				local ItemIcon 	= RaidRoll_DB["Loot"][Current_Window]["ITEM_"..j]["ICON"]
				local Winner 		= RaidRoll_DB["Loot"][Current_Window]["ITEM_"..j]["WINNER"]
				local Received 	= RaidRoll_DB["Loot"][Current_Window]["ITEM_"..j]["RECEIVED"]
				
				
				if RaidRoll_DB["debug"] == true then 
					RR_Test("----RR_Loot_Display_Refresh----")
					RR_Test(MobName)
					RR_Test(LooterName)
					RR_Test(ItemLink)
					RR_Test(ItemIcon)
					RR_Test(Winner)
					RR_Test(Received)
				end
				
				
				
				
				_G["RR_Loot_LootID_String"..i]:SetText(j)
				
				_G["RR_Loot_Name_String"..i]:SetText(ItemLink)
				_G["RR_LootIcon"..i]:SetBackdrop( {bgFile = ItemIcon	})
				--_G["RR_Loot_Won_String"..i]:SetText("Won Item: " .. Winner)
				--_G["RR_Loot_Received_String"..i]:SetText("Received: " .. Received)
				
				
				if GetNumRaidMembers() ~= 0 then -- we are in a raid
					if IsRaidLeader() == nil and IsRaidOfficer() == nil then
						_G["RR_Loot_Announce_1_Button_"..i]:Hide()
						_G["RR_Loot_Announce_2_Button_"..i]:Hide()
						_G["RR_Loot_Announce_3_Button_"..i]:Hide()
					else
						_G["RR_Loot_Announce_1_Button_"..i]:Show()
						_G["RR_Loot_Announce_2_Button_"..i]:Show()
						if RaidRoll_DBPC[UnitName("player")]["RR_Enable3Messages"] == true then _G["RR_Loot_Announce_3_Button_"..i]:Show() end
					end
				else
					_G["RR_Loot_Announce_1_Button_"..i]:Show()
					_G["RR_Loot_Announce_2_Button_"..i]:Show()
					if RaidRoll_DBPC[UnitName("player")]["RR_Enable3Messages"] == true then _G["RR_Loot_Announce_3_Button_"..i]:Show() end
				end
				
				RR_Loot_String_MobName:SetText(RAIDROLL_LOCALE["Mob"].. MobName)
				RR_Loot_String_LooterName:SetText(RAIDROLL_LOCALE["Looter_Name"] .. LooterName)
				
				RR_Loot_CurrentVsMaxWindow:SetText(RaidRoll_DB["Loot"]["CURRENT WINDOW"].."/"..RaidRoll_DB["Loot"]["TOTAL WINDOWS"])
				RR_Loot_HowManyLoots:SetText(RAIDROLL_LOCALE["Loots"] .. RaidRoll_DB["Loot"][Current_Window]["TOTAL ITEMS"])
			else
				_G["RR_Loot_LootID_String"..i]:SetText("")
				
				_G["RR_Loot_Name_String"..i]:SetText("")
				_G["RR_LootIcon"..i]:SetBackdrop(rr_default_backdrop)
				--_G["RR_Loot_Won_String"..i]:SetText("")	--Won Item: ")
				
				_G["RR_Loot_Announce_1_Button_"..i]:Hide()
				_G["RR_Loot_Announce_2_Button_"..i]:Hide()
				_G["RR_Loot_Announce_3_Button_"..i]:Hide()
				
				--_G["RR_Loot_Received_String"..i]:SetText("Received: ")
				
			end
		end
	end
end




--	--	--	--	--	--	--	--	--	--	--	--
--		LINKS ALL THE LOOTS FOR THE CURRENT		--
--		WINDOW IN THE FORMAT: 					--
--		[ID] [ITEMLINK]							--
--		e.g. 1: [Sword of Awesomeness]				--
--	--	--	--	--	--	--	--	--	--	--	--
function RR_LinkLoot()
	if RaidRoll_DB["Loot"]["CURRENT WINDOW"] 	~= nil then
		Window = RaidRoll_DB["Loot"]["CURRENT WINDOW"]
		
		Max = RaidRoll_DB["Loot"][Window]["TOTAL ITEMS"]
		Name = RaidRoll_DB["Loot"][Window]["MOB NAME"]
		
		if GetNumRaidMembers() ~= 0 then -- we are in a raid
		-- Setup announce types (raid chat)
			rr_AnnounceType = "RAID"
		else 
		-- Setup announce types (Party and raid warning if in a party, say if alone)
			if GetNumPartyMembers() > 0 then
				rr_AnnounceType = "PARTY"
			else
				rr_AnnounceType = "SAY"
			end
		end
		
		if Name ~= nil then
			SendChatMessage(RAIDROLL_LOCALE["Displaying_Loots_for"] ..Name, rr_AnnounceType)
			
			for i=1,Max do
				Item = RaidRoll_DB["Loot"][Window]["ITEM_" .. i]["ITEMLINK"] 
				
				SendChatMessage(i..": "..Item, rr_AnnounceType)
			end
		end
	end
end






--	--	--	--	--	--	--	--	--	--	--	--
--		USED TO DISPLAY THE TOOLTIPS OF THE		--
--		ITEMS IN THE LOOT WINDOW WHEN YOU 		--
--		MOUSEOVER THEM. ALLOWS YOU TO LINK		--
--		THE ITEMS IN CHAT AND TRY ON THE ITEMS 	--
--		TOO.									--
--	--	--	--	--	--	--	--	--	--	--	--
-- Adds who first received the item to its tooltip (nothing until it has been looted)
function RR_Loot_AddReceiverLine(Row)
	local Received = Row["RECEIVED"]
	if Received == nil or Received == "-" then return end
	
	GameTooltip:AddLine(" ")
	if Row["RECEIVED_BY_ML"] == true then
		GameTooltip:AddDoubleLine(RAIDROLL_LOCALE["Looted_by_master_looter"], Received, 1, 0.82, 0, 1, 0.5, 0)
	else
		GameTooltip:AddDoubleLine(RAIDROLL_LOCALE["Received_by"], Received, 1, 0.82, 0, 0.12, 1, 0)
	end
	GameTooltip:Show()
end

function RR_MouseOver(ID,TryOnItem,InsertItem)

	local LootItemlink = nil

	--RR_Test(ID)

	if ID == "RR_LootIcon1" then i = 1 end
	if ID == "RR_LootIcon2" then i = 2 end
	if ID == "RR_LootIcon3" then i = 3 end
	if ID == "RR_LootIcon4" then i = 4 end
	
	j = i + RaidRoll_Loot_Slider:GetValue() - 1

	local Current_Window = RaidRoll_DB["Loot"]["CURRENT WINDOW"]
	--MOB_ID = RaidRoll_DB["Loot"][Current_Window]

	GameTooltip_SetDefaultAnchor( GameTooltip, UIParent )
	GameTooltip:ClearAllPoints(); 
	GameTooltip:SetPoint("bottomleft", _G[ID], "topright", 0, 0)
	GameTooltip:ClearLines()
	
	if RaidRoll_DB["Loot"][Current_Window] ~= nil then
		if RaidRoll_DB["Loot"][Current_Window]["ITEM_"..j] ~= nil then
			local Row = RaidRoll_DB["Loot"][Current_Window]["ITEM_"..j]
			if Row["ITEMLINK"] ~= nil then
				GameTooltip:SetHyperlink(Row["ITEMLINK"])
			end
			RR_Loot_AddReceiverLine(Row)
			
			LootItemlink = RaidRoll_DB["Loot"][Current_Window]["ITEM_"..j]["ITEMLINK"]
			
			
			
			if InsertItem == true then
				ChatFrameEditBox:Insert(LootItemlink)
			end
			
			if TryOnItem == true then
				DressUpItemLink(LootItemlink)
			end
			
			if IsControlKeyDown()  then
				ShowInspectCursor()
			else
				SetCursor(nil)
			end
		else
			SetCursor(nil)
		end
	else
		SetCursor(nil)
	end
	
	
--[[
	
	RR_GearItemlink1 = nil
	RR_GearItemlink2 = nil
	
	
	if Button ~= nil then
		if LootItemlink ~= nil then
			if IsEquippableItem(LootItemlink) then
				_, _, _, _, _, _, _, _,	itemEquipLoc = GetItemInfo(LootItemlink) 
				RR_Test(itemEquipLoc)
				Slot1, Slot2 = RR_GetpossibleSlots(itemEquipLoc)
				
				if Slot1 ~= nil then
					RR_GearItemlink1 = GetInventoryItemLink("player", Slot1)
				end
				if Slot2 ~= nil then
					RR_GearItemlink2 = GetInventoryItemLink("player", Slot2)
				end
			end
		end
	end
	
	
	
	
--	********************* SETUP COMPARE TOOLTIP 1 *********************
	GameTooltip_SetDefaultAnchor( RR_Compare_Tooltip1, UIParent )
	RR_Compare_Tooltip1:ClearAllPoints(); 
	
-- place the window on the left side if the gametooltip is on the right side of the screen, left it otherwise
	if GameTooltip:GetCenter() > UIParent:GetCenter() then
		RR_Compare_Tooltip1:SetPoint("right", GameTooltip, "left")
	else
		RR_Compare_Tooltip1:SetPoint("left", GameTooltip, "right")
	end
	
	RR_Compare_Tooltip1:ClearLines()
	
	if RaidRoll_DB["Loot"][Current_Window] ~= nil then
		if RaidRoll_DB["Loot"][Current_Window]["ITEM_"..j] ~= nil then
			if RR_GearItemlink1 ~= nil then
				RR_Compare_Tooltip1:SetHyperlink(RR_GearItemlink1)
			end
		end
	end
	
--	********************* SETUP COMPARE TOOLTIP 2 *********************
	GameTooltip_SetDefaultAnchor( RR_Compare_Tooltip2, UIParent )
	RR_Compare_Tooltip2:ClearAllPoints(); 
	
-- place the window on the left side if the gametooltip is on the right side of the screen, left it otherwise
	if GameTooltip:GetCenter() > UIParent:GetCenter() then
		RR_Compare_Tooltip2:SetPoint("right", RR_Compare_Tooltip1, "left")
	else
		RR_Compare_Tooltip2:SetPoint("left", RR_Compare_Tooltip1, "right")
	end
	
	RR_Compare_Tooltip2:ClearLines()
	
	if RaidRoll_DB["Loot"][Current_Window] ~= nil then
		if RaidRoll_DB["Loot"][Current_Window]["ITEM_"..j] ~= nil then
			if RR_GearItemlink2 ~= nil then
				RR_Compare_Tooltip2:SetHyperlink(RR_GearItemlink2)
			end
		end
	end
	]]
	
end 




--	--	--	--	--	--	--	--	--	--	--	--
--		THIS FUNCTION IS CALLED THEN YOU PRESS	--
--		ONE OF THE "MSG" OR "RAID ROLL" BUTTONS	--
--		ON THE LOOT WINDOW. IT CALLS 			--
--		RR_AnnounceMsg TO FIND OUT WHAT MESSAGE	--
--		SHOULD BE DISPLAYED.					--
--	--	--	--	--	--	--	--	--	--	--	--
function RR_LootButton(Whatbutton)


	_,_,AnnounceType,ID,Button,ItemID = strsplit("_" ,Whatbutton)

	if RaidRoll_DB["debug"] == true then 
		RR_Test(Whatbutton)
		RR_Test(AnnounceType)
		RR_Test(ID)	-- announce = button id, otherwise its the ItemID
		RR_Test(Button)	-- only used by announce buttons
		RR_Test(ItemID)	-- only used by announce buttons
	end
	
	if ItemID ~= nil then
		ItemID_2 = tonumber(ItemID)
		ItemID_2 = ItemID_2 + RaidRoll_Loot_Slider:GetValue() - 1
	end
	
	if ID ~= nil then
		ID_2 = tonumber(ID)
		ID_2 = ID_2 + RaidRoll_Loot_Slider:GetValue() - 1
	end

	if AnnounceType == "Announce" then
		ItemLink = RaidRoll_DB["Loot"][Current_Window]["ITEM_"..ItemID_2]["ITEMLINK"]
		
		AnnounceMessage,Channel = RR_AnnounceMsg(ID, ItemLink)
		
		SendChatMessage(AnnounceMessage, Channel)
	else
		
		RR_Command(RaidRoll_DB["Loot"][Current_Window]["ITEM_"..ID_2]["ITEMLINK"])
	end
end 




--	--	--	--	--	--	--	--	--	--	--	--
--		DISPLAYS A TOOLTIP WHEN YOU MOUSE OVER	--
--		ONE OF THE MSG BUTTONS THAT TELLS YOU 	--
--		THE MESSAGE THAT THEY WOULD DISPLAY		--
--	--	--	--	--	--	--	--	--	--	--	--
function RR_MouseOverButton(Whatbutton)

Current_Window = RaidRoll_DB["Loot"]["CURRENT WINDOW"]

	_,_,AnnounceType,ID,Button,ItemID = strsplit("_" ,Whatbutton)
	if RaidRoll_DB["debug"] == true then 
		RR_Test(Whatbutton)
		RR_Test(AnnounceType)
		RR_Test(ID)	-- announce = button id, otherwise its the ItemID
		RR_Test(Button)	-- only used by announce buttons
		RR_Test(ItemID)	-- only used by announce buttons
	end
	
	if ItemID ~= nil then
		ItemID_2 = tonumber(ItemID)
		ItemID_2 = ItemID_2 + RaidRoll_Loot_Slider:GetValue() - 1
	end
	
	if ID ~= nil then
		ID_2 = tonumber(ID)
		ID_2 = ID_2 + RaidRoll_Loot_Slider:GetValue() - 1
	end
	
	if AnnounceType == "Announce" then
		ItemLink = RaidRoll_DB["Loot"][Current_Window]["ITEM_"..ItemID_2]["ITEMLINK"]
		
		AnnounceMessage = RR_AnnounceMsg(ID, ItemLink)
		
		GameTooltip_SetDefaultAnchor( GameTooltip, UIParent )
		GameTooltip:ClearAllPoints(); 
		GameTooltip:SetPoint("bottomLEFT", _G["RR_Loot_Announce_".. ID .."_Button_"..ItemID], "top", 0, 0)
		GameTooltip:ClearLines()
		
		GameTooltip:AddLine(AnnounceMessage,1,1,1)
		GameTooltip:Show() 
		
		if RaidRoll_DB["debug"] == true then RR_Test(AnnounceMessage) end
	else
		ItemLink = RaidRoll_DB["Loot"][Current_Window]["ITEM_"..ID_2]["ITEMLINK"]
		
		AnnounceMessage = "<<Raid Rolling for: ".. ItemLink .." >> (ID - Name)"
		
		GameTooltip_SetDefaultAnchor( GameTooltip, UIParent )
		GameTooltip:ClearAllPoints(); 
		GameTooltip:SetPoint("bottomLEFT", _G["RR_Loot_RaidRollButton_".. ID], "top", 0, 0)
		GameTooltip:ClearLines()
		
		GameTooltip:AddLine(AnnounceMessage,1,1,1)
		GameTooltip:Show() 
		
		if RaidRoll_DB["debug"] == true then RR_Test(AnnounceMessage) end
	end

end




--	--	--	--	--	--	--	--	--	--	--	--
--		FINDS OUT WHAT CHANNEL THE MESSAGE 		--
--		SHOULD BE ANNOUNCED IN AND REPLACES		--
--		THE FIRST INSTANCE OF [ITEM] WITH THE		--
--		ITEMLINK OF THE ITEM BEING ROLLED ON.		--
--	--	--	--	--	--	--	--	--	--	--	--
function RR_AnnounceMsg(ID, ItemLink)

	if GetNumRaidMembers() ~= 0 then -- we are in a raid
	-- Setup announce types (if raid leader its raid warning, otherwise its raid chat)
		rr_AnnounceType1 = "RAID"
		if IsRaidLeader() ~= nil or IsRaidOfficer() ~= nil then
			rr_AnnounceType2 = "RAID_WARNING"
		else
			rr_AnnounceType2 = "RAID"
		end
	else 
	-- Setup announce types (Party and raid warning if in a party, say if alone)
		if GetNumPartyMembers() > 0 then
			rr_AnnounceType1 = "PARTY"
			rr_AnnounceType2 = "PARTY"
		else
			rr_AnnounceType1 = "SAY"
			rr_AnnounceType2 = "SAY"
		end
	end
	
	AnnounceMessage = _G["Raid_Roll_SetMsg"..ID.."_EditBox"]:GetText()
	
	AnnounceMessage_l = strlower(AnnounceMessage)
	
	startpos,endpos = strfind(AnnounceMessage_l, "%[item%]")
	
	if startpos ~= nil and endpos ~= nil then
		AnnounceMessage = string.sub(AnnounceMessage, 0, startpos-1) .. ItemLink .. string.sub(AnnounceMessage, endpos+1)
	end
	
	return AnnounceMessage,rr_AnnounceType2
end 
















--	--	--	--	--	--	--	--	--	--	--	--
--		OLD FUNCTIONS THAT ARE NOT BEING USED 	--
--		BUT MAY HAVE SOME USE IN THE FUTURE		--
--	--	--	--	--	--	--	--	--	--	--	--
--[[
function RR_Loot_WindowChangeSize(MinMax,TopBottom)

BottomLoc 	= RR_LOOT_FRAME:GetBottom();
xoff = RR_LOOT_FRAME:GetLeft()


	if RaidRoll_DB["debug"] == true then 
		RR_Test("-----")
		RR_Test(xoff)
		RR_Test(BottomLoc)

		RR_Test("-------")
		point, relativeTo, relativePoint, xOfs, yOfs = RR_LOOT_FRAME:GetPoint()
		RR_Test(point)
		RR_Test(relativeTo)
		RR_Test(relativePoint)
		RR_Test(xOfs)
		RR_Test(yOfs)
		RR_Test("---------")
	end




	if MinMax == "Min" then
		RR_Loot_ButtonMinMax:SetText("Max")
		RR_Loot_ButtonMinMax:SetScript("OnClick",function() RR_Loot_WindowChangeSize("Max") end)
		RR_LOOT_FRAME:SetHeight(30)
		
		--RR_Loot_ButtonMinMaxTop:Hide()
		
		for i=1,4 do
			_G["RR_Loot_Name_String" .. i]:Hide()
			--_G["RR_Loot_Won_String" .. i]:Hide() 
			--_G["RR_Loot_Received_String" .. i]:Hide()
			_G["RR_LootIcon"..i]:Hide()
			
			RR_Loot_String_MobName:Hide()
			RR_Loot_String_LooterName:Hide()
			
			RR_Loot_ButtonFirst:Hide()
			RR_Loot_ButtonPrev:Hide()
			RR_Loot_ButtonNext:Hide()
			RR_Loot_ButtonLast:Hide()
			
			RaidRoll_Loot_Slider:Hide()
		end	
		
	end
	
	if MinMax == "Max" then
		RR_Loot_ButtonMinMax:SetText("Min")
		RR_Loot_ButtonMinMax:SetScript("OnClick",function() RR_Loot_WindowChangeSize("Min") end)
		RR_LOOT_FRAME:SetHeight(270)
		
		--RR_Loot_ButtonMinMaxTop:Show()
		
		for i=1,4 do
			_G["RR_Loot_Name_String" .. i]:Show()
			--_G["RR_Loot_Won_String" .. i]:Show() 
			--_G["RR_Loot_Received_String" .. i]:Show()
			_G["RR_LootIcon"..i]:Show()
			
			RR_Loot_String_MobName:Show()
			RR_Loot_String_LooterName:Show()
			
			RR_Loot_ButtonFirst:Show()
			RR_Loot_ButtonPrev:Show()
			RR_Loot_ButtonNext:Show()
			RR_Loot_ButtonLast:Show()
			
			RaidRoll_Loot_Slider:Show()
		end	
		
	end
	
	if TopBottom == "Top" then
		RR_LOOT_FRAME:ClearAllPoints()
		RR_LOOT_FRAME:SetPoint("CENTER", nil, "topleft", xoff + (RR_LOOT_FRAME:GetWidth()/2),BottomLoc + (RR_LOOT_FRAME:GetHeight()/2))
	else
		RR_LOOT_FRAME:ClearAllPoints()
		RR_LOOT_FRAME:SetPoint("CENTER", nil, "bottomleft", xoff + (RR_LOOT_FRAME:GetWidth()/2),BottomLoc + (RR_LOOT_FRAME:GetHeight()/2))	
	end
	
	RR_LOOT_FRAME:ClearAllPoints()
	RR_LOOT_FRAME:SetPoint("CENTER", nil, "bottomleft", xoff + (RR_LOOT_FRAME:GetWidth()/2),BottomLoc + (RR_LOOT_FRAME:GetHeight()/2))
	
	
	
	
	


end 



function RR_GetpossibleSlots(itemEquipLoc)

	local ItemEquipLocations1 = {
		
		["INVTYPE_AMMO"] = 0,
		["INVTYPE_HEAD"] = 1,
		["INVTYPE_NECK"] = 2,
		["INVTYPE_SHOULDER"] = 3,
		["INVTYPE_BODY"] = 4,
		["INVTYPE_CHEST"] = 5,
		["INVTYPE_ROBE"] = 5,
		["INVTYPE_WAIST"] = 6,
		["INVTYPE_LEGS"] = 7,
		["INVTYPE_FEET"] = 8,
		["INVTYPE_WRIST"] = 9,
		["INVTYPE_HAND"] = 10,
		["INVTYPE_FINGER"] = 11,
		["INVTYPE_TRINKET"] = 13,
		["INVTYPE_CLOAK"] = 15,
		["INVTYPE_WEAPON"] = 16,
		["INVTYPE_SHIELD"] = 17,
		["INVTYPE_2HWEAPON"] = 16,
		["INVTYPE_WEAPONMAINHAND"] = 16,
		["INVTYPE_WEAPONOFFHAND"] = 17,
		["INVTYPE_HOLDABLE"] = 17,
		["INVTYPE_RANGED"] = 18,
		["INVTYPE_THROWN"] = 18,
		["INVTYPE_RANGEDRIGHT"] = 18,
		["INVTYPE_RELIC"] = 18,
		["INVTYPE_TABARD"] = 19,
		["INVTYPE_BAG"] = nil,
		["INVTYPE_QUIVER"] = nil
	}
	

	local ItemEquipLocations2 = {
		
		["INVTYPE_AMMO"] = nil,
		["INVTYPE_HEAD"] = nil,
		["INVTYPE_NECK"] = nil,
		["INVTYPE_SHOULDER"] = nil,
		["INVTYPE_BODY"] = nil,
		["INVTYPE_CHEST"] = nil,
		["INVTYPE_ROBE"] = nil,
		["INVTYPE_WAIST"] = nil,
		["INVTYPE_LEGS"] = nil,
		["INVTYPE_FEET"] = nil,
		["INVTYPE_WRIST"] = nil,
		["INVTYPE_HAND"] = nil,
		["INVTYPE_FINGER"] = 12,
		["INVTYPE_TRINKET"] = 14,
		["INVTYPE_CLOAK"] = nil,
		["INVTYPE_WEAPON"] = 17,
		["INVTYPE_SHIELD"] = nil,
		["INVTYPE_2HWEAPON"] = nil,
		["INVTYPE_WEAPONMAINHAND"] = nil,
		["INVTYPE_WEAPONOFFHAND"] = nil,
		["INVTYPE_HOLDABLE"] = nil,
		["INVTYPE_RANGED"] = nil,
		["INVTYPE_THROWN"] = nil,
		["INVTYPE_RANGEDRIGHT"] = nil,
		["INVTYPE_RELIC"] = nil,
		["INVTYPE_TABARD"] = nil,
		["INVTYPE_BAG"] = nil,
		["INVTYPE_QUIVER"] = nil
	}
	
	return ItemEquipLocations1[itemEquipLoc],ItemEquipLocations2[itemEquipLoc]
end
]]