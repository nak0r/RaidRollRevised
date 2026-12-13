
-- Create the frame for the options panel
function Setup_RR_Panel()
 RaidRoll_Panel = {};
 RaidRoll_Panel.panel = CreateFrame( "Frame", "Raid Roll Panel", UIParent );
 -- Register in the Interface Addon Options GUI
 -- Set the name for the Category for the Options Panel
 RaidRoll_Panel.panel.name = "Raid Roll";
 -- Add the panel to the Interface Options
 InterfaceOptions_AddCategory(RaidRoll_Panel.panel);
 
 
 
 
 if RaidRoll_LootTrackerLoaded==true then
	  RaidRoll_LootPanel = {};
	  RaidRoll_LootPanel = CreateFrame( "Frame", "Raid Roll Loot Panel", UIParent );
	 -- Register in the Interface Addon Options GUI
	 -- Set the name for the Category for the Options Panel
	 RaidRoll_LootPanel.name = "Loot Window";
	 RaidRoll_LootPanel.parent = "Raid Roll"
	 -- Add the panel to the Interface Options
	 InterfaceOptions_AddCategory(RaidRoll_LootPanel);
 end
 
 local x,y = 30,-120
 
 
 
 RaidRoll_Panel.panel:SetScript("OnShow", 	function()
												if RaidRoll_LootTrackerLoaded==true then
													Raid_Roll_SetMsg3_EditBox:SetCursorPosition(0)
													Raid_Roll_SetMsg2_EditBox:SetCursorPosition(0)
													Raid_Roll_SetMsg1_EditBox:SetCursorPosition(0)
												end
											end)
 

 
 
-- Options menu
	Raid_Roll_PanelName_String =  RaidRoll_Panel.panel:CreateFontString("Raid_Roll_PanelName_String" ,"ARTWORK","GameFontNormal");
	Raid_Roll_PanelName_String:SetPoint("TopLeft", RaidRoll_Panel.panel, "TopLeft", 20, -10)
	Raid_Roll_PanelName_String:SetJustifyH("LEFT")
	
	Raid_Roll_PanelName_String:SetText("|cFFC41F3B" .. RAIDROLL_LOCALE["OPTIONSTITLE"])
	Raid_Roll_PanelName_String:SetFontObject(GameFontNormalLarge)
	
-- General_Settings
	Raid_Roll_PanelName_String =  RaidRoll_Panel.panel:CreateFontString("Raid_Roll_PanelName_String" ,"ARTWORK","GameFontNormal");
	Raid_Roll_PanelName_String:SetPoint("TopLeft", RaidRoll_Panel.panel, "TopLeft", 20, -40)
	Raid_Roll_PanelName_String:SetJustifyH("LEFT")
	
	Raid_Roll_PanelName_String:SetText("|cFF2459FF" .. RAIDROLL_LOCALE["General_Settings"])
	Raid_Roll_PanelName_String:SetFontObject(GameFontNormalLarge)
 
-- [ ] Catch Unannounced Rolls
  	RR_RollCheckBox_Unannounced_panel = CreateFrame("CheckButton", "RR_RollCheckBox_Unannounced_panel", RaidRoll_Panel.panel, "UICheckButtonTemplate")
	RR_RollCheckBox_Unannounced_panel:SetWidth(20)
	RR_RollCheckBox_Unannounced_panel:SetHeight(20)
	RR_RollCheckBox_Unannounced_panel:SetPoint("TopLeft", RaidRoll_Panel.panel, "TopLeft",  30, -60)
	_G["RR_RollCheckBox_Unannounced_panel".."Text"]:SetText("|cFFFFFFFF" .. RAIDROLL_LOCALE["Catch_Unannounced_Rolls"])
	_G["RR_RollCheckBox_Unannounced_panel".."Text"]:SetFontObject(GameFontHighlight)
	RR_RollCheckBox_Unannounced_panel:SetScript("OnClick",RaidRoll_CheckButton_Update_Panel)
	RR_RollCheckBox_Unannounced_panel:SetScript("OnEnter",function(self) RR_MouseOverTooltip(self:GetName())	end)
	RR_RollCheckBox_Unannounced_panel:SetScript("OnLeave", function() GameTooltip:Hide()	end)

-- [ ] Allow all rolls (e.g. 1-50)
	RR_RollCheckBox_AllRolls_panel = CreateFrame("CheckButton", "RR_RollCheckBox_AllRolls_panel", RaidRoll_Panel.panel, "UICheckButtonTemplate")
	RR_RollCheckBox_AllRolls_panel:SetWidth(20)
	RR_RollCheckBox_AllRolls_panel:SetHeight(20)
	RR_RollCheckBox_AllRolls_panel:SetPoint("TopLeft", RaidRoll_Panel.panel, "TopLeft",  30, -80)
	_G["RR_RollCheckBox_AllRolls_panel".."Text"]:SetText("|cFFFFFFFF" .. RAIDROLL_LOCALE["Allow_all_rolls"])
	_G["RR_RollCheckBox_AllRolls_panel".."Text"]:SetFontObject(GameFontHighlight)
	RR_RollCheckBox_AllRolls_panel:SetScript("OnClick",RaidRoll_CheckButton_Update_Panel)
 	RR_RollCheckBox_AllRolls_panel:SetScript("OnEnter",function(self) RR_MouseOverTooltip(self:GetName())	end)
	RR_RollCheckBox_AllRolls_panel:SetScript("OnLeave", function() GameTooltip:Hide()	end)
	
-- [ ] Allow Extra Rolls
 	RR_RollCheckBox_ExtraRolls_panel = CreateFrame("CheckButton", "RaidRollCheckBox_ExtraRolls_panel", RaidRoll_Panel.panel, "UICheckButtonTemplate")
	RR_RollCheckBox_ExtraRolls_panel:SetWidth(20)
	RR_RollCheckBox_ExtraRolls_panel:SetHeight(20)
	RR_RollCheckBox_ExtraRolls_panel:SetPoint("TopLeft", RaidRoll_Panel.panel, "TopLeft",  30, -100)
	_G["RaidRollCheckBox_ExtraRolls_panel".."Text"]:SetText("|cFFFFFFFF" .. RAIDROLL_LOCALE["Allow_Extra_Rolls"])
	_G["RaidRollCheckBox_ExtraRolls_panel".."Text"]:SetFontObject(GameFontHighlight)
	RR_RollCheckBox_ExtraRolls_panel:SetScript("OnClick",RaidRoll_CheckButton_Update_Panel)
	RR_RollCheckBox_ExtraRolls_panel:SetScript("OnEnter",function(self) RR_MouseOverTooltip(self:GetName())	end)
	RR_RollCheckBox_ExtraRolls_panel:SetScript("OnLeave", function() GameTooltip:Hide()	end)
	
-- [ ] Announce winner to guild
	RR_RollCheckBox_GuildAnnounce = CreateFrame("CheckButton", "RR_RollCheckBox_GuildAnnounce", RaidRoll_Panel.panel, "UICheckButtonTemplate")
	RR_RollCheckBox_GuildAnnounce:SetWidth(20)
	RR_RollCheckBox_GuildAnnounce:SetHeight(20)
	RR_RollCheckBox_GuildAnnounce:SetPoint("TopLeft", RaidRoll_Panel.panel, "TopLeft",  30, -120)
	_G["RR_RollCheckBox_GuildAnnounce".."Text"]:SetText("|cFFFFFFFF" .. RAIDROLL_LOCALE["Announce_winner_to_guild"])
	_G["RR_RollCheckBox_GuildAnnounce".."Text"]:SetFontObject(GameFontHighlight)
	RR_RollCheckBox_GuildAnnounce:SetScript("OnClick",RaidRoll_CheckButton_Update_Panel)
	RR_RollCheckBox_GuildAnnounce:SetScript("OnEnter",function(self) RR_MouseOverTooltip(self:GetName())	end)
	RR_RollCheckBox_GuildAnnounce:SetScript("OnLeave", function() GameTooltip:Hide()	end)
	
-- [ ] Use officer channel
	RR_RollCheckBox_GuildAnnounce_Officer = CreateFrame("CheckButton", "RR_RollCheckBox_GuildAnnounce_Officer", RaidRoll_Panel.panel, "UICheckButtonTemplate")
	RR_RollCheckBox_GuildAnnounce_Officer:SetWidth(15)
	RR_RollCheckBox_GuildAnnounce_Officer:SetHeight(15)
	RR_RollCheckBox_GuildAnnounce_Officer:SetPoint("TopLeft", RaidRoll_Panel.panel, "TopLeft",  40, -135)
	_G["RR_RollCheckBox_GuildAnnounce_Officer".."Text"]:SetText("|cFFFFFFFF" .. RAIDROLL_LOCALE["Use_officer_channel"])
	_G["RR_RollCheckBox_GuildAnnounce_Officer".."Text"]:SetFontObject(GameFontHighlightSmall)
	RR_RollCheckBox_GuildAnnounce_Officer:SetScript("OnClick",RaidRoll_CheckButton_Update_Panel)
	RR_RollCheckBox_GuildAnnounce_Officer:SetScript("OnEnter",function(self) RR_MouseOverTooltip(self:GetName())	end)
	RR_RollCheckBox_GuildAnnounce_Officer:SetScript("OnLeave", function() GameTooltip:Hide()	end)
	
-- [ ] Auto Announce Countdown
 	RR_RollCheckBox_Auto_Announce = CreateFrame("CheckButton", "RR_RollCheckBox_Auto_Announce", RaidRoll_Panel.panel, "UICheckButtonTemplate")
	RR_RollCheckBox_Auto_Announce:SetWidth(20)
	RR_RollCheckBox_Auto_Announce:SetHeight(20)
	RR_RollCheckBox_Auto_Announce:SetPoint("TopLeft", RaidRoll_Panel.panel, "TopLeft",  240, -60)
	_G["RR_RollCheckBox_Auto_Announce".."Text"]:SetText("|cFFFFFFFF" .. RAIDROLL_LOCALE["Auto_Announce_Count"])
	_G["RR_RollCheckBox_Auto_Announce".."Text"]:SetFontObject(GameFontHighlight)
	RR_RollCheckBox_Auto_Announce:SetScript("OnClick",RaidRoll_CheckButton_Update_Panel)
	RR_RollCheckBox_Auto_Announce:SetScript("OnEnter",function(self) RR_MouseOverTooltip(self:GetName())	end)
	RR_RollCheckBox_Auto_Announce:SetScript("OnLeave", function() GameTooltip:Hide()	end)
	
-- [ ] Auto Close Window
 	RR_RollCheckBox_Auto_Close = CreateFrame("CheckButton", "RR_RollCheckBox_Auto_Close", RaidRoll_Panel.panel, "UICheckButtonTemplate")
	RR_RollCheckBox_Auto_Close:SetWidth(20)
	RR_RollCheckBox_Auto_Close:SetHeight(20)
	RR_RollCheckBox_Auto_Close:SetPoint("TopLeft", RaidRoll_Panel.panel, "TopLeft",  240, -80)
	_G["RR_RollCheckBox_Auto_Close".."Text"]:SetText("|cFFFFFFFF" .. RAIDROLL_LOCALE["Auto_Close_Window"])
	_G["RR_RollCheckBox_Auto_Close".."Text"]:SetFontObject(GameFontHighlight)
	RR_RollCheckBox_Auto_Close:SetScript("OnClick",RaidRoll_CheckButton_Update_Panel)
	RR_RollCheckBox_Auto_Close:SetScript("OnEnter",function(self) RR_MouseOverTooltip(self:GetName())	end)
	RR_RollCheckBox_Auto_Close:SetScript("OnLeave", function() GameTooltip:Hide()	end)
	
-- [ ] No countdown
 	RR_RollCheckBox_No_countdown = CreateFrame("CheckButton", "RR_RollCheckBox_No_countdown", RaidRoll_Panel.panel, "UICheckButtonTemplate")
	RR_RollCheckBox_No_countdown:SetWidth(20)
	RR_RollCheckBox_No_countdown:SetHeight(20)
	RR_RollCheckBox_No_countdown:SetPoint("TopLeft", RaidRoll_Panel.panel, "TopLeft",  240, -100)
	_G["RR_RollCheckBox_No_countdown".."Text"]:SetText("|cFFFFFFFF" .. RAIDROLL_LOCALE["No_countdown"])
	_G["RR_RollCheckBox_No_countdown".."Text"]:SetFontObject(GameFontHighlight)
	RR_RollCheckBox_No_countdown:SetScript("OnClick",RaidRoll_CheckButton_Update_Panel)
	RR_RollCheckBox_No_countdown:SetScript("OnEnter",function(self) RR_MouseOverTooltip(self:GetName())	end)
	RR_RollCheckBox_No_countdown:SetScript("OnLeave", function() GameTooltip:Hide()	end)

-- [ ] No countdown
 	RR_RollCheckBox_Multi_Rollers = CreateFrame("CheckButton", "RR_RollCheckBox_Multi_Rollers", RaidRoll_Panel.panel, "UICheckButtonTemplate")
	RR_RollCheckBox_Multi_Rollers:SetWidth(20)
	RR_RollCheckBox_Multi_Rollers:SetHeight(20)
	RR_RollCheckBox_Multi_Rollers:SetPoint("TopLeft", RaidRoll_Panel.panel, "TopLeft",  240, -120)
	_G["RR_RollCheckBox_Multi_Rollers".."Text"]:SetText("|cFFFFFFFF" .. RAIDROLL_LOCALE["Multi_Rollers"])
	_G["RR_RollCheckBox_Multi_Rollers".."Text"]:SetFontObject(GameFontHighlight)
	RR_RollCheckBox_Multi_Rollers:SetScript("OnClick",RaidRoll_CheckButton_Update_Panel)
	RR_RollCheckBox_Multi_Rollers:SetScript("OnEnter",function(self) RR_MouseOverTooltip(self:GetName())	end)
	RR_RollCheckBox_Multi_Rollers:SetScript("OnLeave", function() GameTooltip:Hide()	end)

-- Display Settings
	Raid_Roll_Display_Settings =  RaidRoll_Panel.panel:CreateFontString("Raid_Roll_Display_Settings" ,"ARTWORK","GameFontNormal");
	Raid_Roll_Display_Settings:SetPoint("TopLeft", RaidRoll_Panel.panel, "TopLeft", 20, -160)
	Raid_Roll_Display_Settings:SetJustifyH("LEFT")
	
	Raid_Roll_Display_Settings:SetText("|cFF2459FF" .. RAIDROLL_LOCALE["Raid_Roll_Display_Settings"])
	Raid_Roll_Display_Settings:SetFontObject(GameFontNormalLarge)
	
	
-- [ ] Show Group Number Beside Name
	RR_RollCheckBox_ShowGroupNumber_panel = CreateFrame("CheckButton", "RR_RollCheckBox_ShowGroupNumber_panel", RaidRoll_Panel.panel, "UICheckButtonTemplate")
	RR_RollCheckBox_ShowGroupNumber_panel:SetWidth(20)
	RR_RollCheckBox_ShowGroupNumber_panel:SetHeight(20)
	RR_RollCheckBox_ShowGroupNumber_panel:SetPoint("TopLeft", RaidRoll_Panel.panel, "TopLeft",  30, -180)
	_G["RR_RollCheckBox_ShowGroupNumber_panel".."Text"]:SetText("|cFFFFFFFF" .. RAIDROLL_LOCALE["Show_Group_Beside_Name"])
	_G["RR_RollCheckBox_ShowGroupNumber_panel".."Text"]:SetFontObject(GameFontHighlight)
	RR_RollCheckBox_ShowGroupNumber_panel:SetScript("OnClick",RaidRoll_CheckButton_Update_Panel)
	RR_RollCheckBox_ShowGroupNumber_panel:SetScript("OnEnter",function(self) RR_MouseOverTooltip(self:GetName())	end)
	RR_RollCheckBox_ShowGroupNumber_panel:SetScript("OnLeave", function() GameTooltip:Hide()	end)
	
-- [ ] Show Class Colors
	RR_RollCheckBox_ShowClassColors_panel = CreateFrame("CheckButton", "RR_RollCheckBox_ShowClassColors_panel", RaidRoll_Panel.panel, "UICheckButtonTemplate")
	RR_RollCheckBox_ShowClassColors_panel:SetWidth(20)
	RR_RollCheckBox_ShowClassColors_panel:SetHeight(20)
	RR_RollCheckBox_ShowClassColors_panel:SetPoint("TopLeft", RaidRoll_Panel.panel, "TopLeft",  240, -180)
	_G["RR_RollCheckBox_ShowClassColors_panel".."Text"]:SetText("|cFFFFFFFF" .. RAIDROLL_LOCALE["Show_Class_Colors"])
	_G["RR_RollCheckBox_ShowClassColors_panel".."Text"]:SetFontObject(GameFontHighlight)
	RR_RollCheckBox_ShowClassColors_panel:SetScript("OnClick",RaidRoll_CheckButton_Update_Panel)
	RR_RollCheckBox_ShowClassColors_panel:SetScript("OnEnter",function(self) RR_MouseOverTooltip(self:GetName())	end)
	RR_RollCheckBox_ShowClassColors_panel:SetScript("OnLeave", function() GameTooltip:Hide()	end)

	
	
	
	
	
	
	

	
	
	

	
 
 --------------------SLIDER BAR 1 : Scale--------------------------------

 -- Set Scale
	Raid_Roll_ScalePanelName_String =  RaidRoll_Panel.panel:CreateFontString("Raid_Roll_ScalePanelName_String" ,"ARTWORK","GameFontNormal");
	Raid_Roll_ScalePanelName_String:SetPoint("TopLeft", RaidRoll_Panel.panel, "TOPLEFT", 10, -215)
	Raid_Roll_ScalePanelName_String:SetJustifyH("LEFT")
	
	Raid_Roll_ScalePanelName_String:SetText("|cFF69CCF0" .. RAIDROLL_LOCALE["Set_Scale"])
	Raid_Roll_ScalePanelName_String:SetFontObject(GameFontNormal)
		
 RaidRoll_Scale_Slider = CreateFrame("Slider", "RaidRoll_Scale_Slider", RaidRoll_Panel.panel, "OptionsSliderTemplate")
 RaidRoll_Scale_Slider:SetWidth(300)
 RaidRoll_Scale_Slider:SetHeight( 20 )
 RaidRoll_Scale_Slider:SetPoint('TOPLEFT', 20, -240)
 RaidRoll_Scale_Slider:SetOrientation('HORIZONTAL')
 

	if RaidRoll_DB["Scale"] == nil then RaidRoll_DB["Scale"] = 100 end
 
 RaidRoll_Scale_Slider:SetMinMaxValues(1, 200)
 RaidRoll_Scale_Slider:SetValueStep(1)
 RaidRoll_Scale_Slider:SetValue(RaidRoll_DB["Scale"])
 
 
 
	_G[RaidRoll_Scale_Slider:GetName() .. 'Low']:SetText('1%');
	_G[RaidRoll_Scale_Slider:GetName() .. 'High']:SetText('200%'); 	
	_G[RaidRoll_Scale_Slider:GetName() .. 'Text']:SetText(RaidRoll_Scale_Slider:GetValue() .. "%");
	
	
 RaidRoll_Scale_Slider:Show()
 
 RR_RollFrame:SetScale(RaidRoll_Scale_Slider:GetValue()/100);
 
 
  RaidRoll_Scale_Slider:SetScript("OnValueChanged",function()
	RR_RollFrame:SetScale(RaidRoll_Scale_Slider:GetValue()/100);
	_G[RaidRoll_Scale_Slider:GetName() .. 'Text']:SetText(RaidRoll_Scale_Slider:GetValue() .. "%");
	RaidRoll_DB["Scale"] = RaidRoll_Scale_Slider:GetValue()
  end)
 ----------------------------------------------------
 
 
 
 
 --------------------SLIDER BAR 3: Extra Time--------------------------------

 -- Set Extra Rank Width
	Raid_Roll_PanelName_String =  RaidRoll_Panel.panel:CreateFontString("Raid_Roll_PanelName_String" ,"ARTWORK","GameFontNormal");
	Raid_Roll_PanelName_String:SetPoint("TopLeft", RaidRoll_Panel.panel, "TOPLEFT", 10, -275)
	Raid_Roll_PanelName_String:SetJustifyH("LEFT")
	
	Raid_Roll_PanelName_String:SetText("|cFF69CCF0" .. RAIDROLL_LOCALE["Set_Rolling_Time"])
	Raid_Roll_PanelName_String:SetFontObject(GameFontNormal)
	
 RaidRoll_Rolling_Time_Slider = CreateFrame("Slider", "RaidRoll_Rolling_Time_Slider", RaidRoll_Panel.panel, "OptionsSliderTemplate")
 RaidRoll_Rolling_Time_Slider:SetWidth(130)
 RaidRoll_Rolling_Time_Slider:SetHeight( 20 )
 RaidRoll_Rolling_Time_Slider:SetPoint('TOPLEFT', 20, -300)
 RaidRoll_Rolling_Time_Slider:SetOrientation('HORIZONTAL')
 

	if RaidRoll_DBPC[UnitName("player")]["Time_Offset"] == nil then RaidRoll_DBPC[UnitName("player")]["Time_Offset"] = 0 end
 
 RaidRoll_Rolling_Time_Slider:SetMinMaxValues(-55, 60)
 RaidRoll_Rolling_Time_Slider:SetValueStep(1)
 RaidRoll_Rolling_Time_Slider:SetValue(RaidRoll_DBPC[UnitName("player")]["Time_Offset"])
 
 
 
	_G[RaidRoll_Rolling_Time_Slider:GetName() .. 'Low']:SetText('5');
	_G[RaidRoll_Rolling_Time_Slider:GetName() .. 'High']:SetText('120'); 	
	_G[RaidRoll_Rolling_Time_Slider:GetName() .. 'Text']:SetText(RaidRoll_Rolling_Time_Slider:GetValue() + 60);


 RaidRoll_Rolling_Time_Slider:Show()
 
 
 
  RaidRoll_Rolling_Time_Slider:SetScript("OnValueChanged",function()
	RaidRoll_CheckButton_Update_Panel()
	_G[RaidRoll_Rolling_Time_Slider:GetName() .. 'Text']:SetText(RaidRoll_Rolling_Time_Slider:GetValue() + 60);
	RaidRoll_DBPC[UnitName("player")]["Time_Offset"] = RaidRoll_Rolling_Time_Slider:GetValue()
	if RR_Loot_RefreshRollTimeBox then RR_Loot_RefreshRollTimeBox() end
  end)
 ----------------------------------------------------RaidRoll_DBPC[UnitName("player")]["Time_Offset"]
 
 
 
 
	
	if RaidRoll_LootTrackerLoaded==true then
		RaidRoll_LootPanel_Setup()
	end
end


-- Called to update the options panel checkboxes
function RaidRoll_CheckButton_Update_Panel()


	if  RR_RollCheckBox_Multi_Rollers:GetChecked() then
		RaidRoll_DBPC[UnitName("player")]["RR_RollCheckBox_Multi_Rollers"] =  true
		RR_RollCheckBox_Multi_Rollers:SetChecked(true)
	else
		RaidRoll_DBPC[UnitName("player")]["RR_RollCheckBox_Multi_Rollers"] =  false
		RR_RollCheckBox_Multi_Rollers:SetChecked(false)
	end
	


	if  RR_RollCheckBox_GuildAnnounce:GetChecked() then
		RaidRoll_DBPC[UnitName("player")]["RR_RollCheckBox_GuildAnnounce"] =  true
		RR_RollCheckBox_GuildAnnounce:SetChecked(true)
	else
		RaidRoll_DBPC[UnitName("player")]["RR_RollCheckBox_GuildAnnounce"] =  false
		RR_RollCheckBox_GuildAnnounce:SetChecked(false)
	end

	if  RR_RollCheckBox_GuildAnnounce_Officer:GetChecked() then
		RaidRoll_DBPC[UnitName("player")]["RR_RollCheckBox_GuildAnnounce_Officer"] =  true
		RR_RollCheckBox_GuildAnnounce_Officer:SetChecked(true)
	else
		RaidRoll_DBPC[UnitName("player")]["RR_RollCheckBox_GuildAnnounce_Officer"] =  false
		RR_RollCheckBox_GuildAnnounce_Officer:SetChecked(false)
	end
	

	if  RR_RollCheckBox_No_countdown:GetChecked() then
		RaidRoll_DBPC[UnitName("player")]["RR_RollCheckBox_No_countdown"] =  true
		RR_RollCheckBox_No_countdown:SetChecked(true)
	else
		RaidRoll_DBPC[UnitName("player")]["RR_RollCheckBox_No_countdown"] =  false
		RR_RollCheckBox_No_countdown:SetChecked(false)
	end


	if  RR_RollCheckBox_Auto_Close:GetChecked() then
		RaidRoll_DBPC[UnitName("player")]["RR_RollCheckBox_Auto_Close"] =  true
		RR_RollCheckBox_Auto_Close:SetChecked(true)
	else
		RaidRoll_DBPC[UnitName("player")]["RR_RollCheckBox_Auto_Close"] =  false
		RR_RollCheckBox_Auto_Close:SetChecked(false)
	end

	if RaidRoll_LootTrackerLoaded==true then
		if  RR_ReceiveGuildMessages:GetChecked() then
			RaidRoll_DBPC[UnitName("player")]["RR_ReceiveGuildMessages"] =  true
			RR_ReceiveGuildMessages:SetChecked(true)
		else
			RaidRoll_DBPC[UnitName("player")]["RR_ReceiveGuildMessages"] =  false
			RR_ReceiveGuildMessages:SetChecked(false)
		end
		
		if  RR_Frame_WotLK_Dung_Only:GetChecked() then
			RaidRoll_DBPC[UnitName("player")]["RR_Frame_WotLK_Dung_Only"] =  true
			RR_Frame_WotLK_Dung_Only:SetChecked(true)
		else
			RaidRoll_DBPC[UnitName("player")]["RR_Frame_WotLK_Dung_Only"] =  false
			RR_Frame_WotLK_Dung_Only:SetChecked(false)
		end
		
		
		if  RR_Enable3Messages:GetChecked() then
			RaidRoll_DBPC[UnitName("player")]["RR_Enable3Messages"] =  true
			RR_Enable3Messages:SetChecked(true)
			RR_Loot_LayoutAnnounceButtons()
			RR_Loot_Display_Refresh()
		else
			RaidRoll_DBPC[UnitName("player")]["RR_Enable3Messages"] =  false
			RR_Enable3Messages:SetChecked(false)
			RR_Loot_LayoutAnnounceButtons()
			RR_Loot_Display_Refresh()
		end
		
		if  RR_AutoOpenLootWindow:GetChecked() then
			RaidRoll_DBPC[UnitName("player")]["RR_AutoOpenLootWindow"] =  true
			RR_AutoOpenLootWindow:SetChecked(true)
		else
			RaidRoll_DBPC[UnitName("player")]["RR_AutoOpenLootWindow"] =  false
			RR_AutoOpenLootWindow:SetChecked(false)
		end
	end


--RaidRoll_Allow_All:SetChecked(true);
	if  RR_RollCheckBox_Unannounced_panel:GetChecked() then
		RaidRoll_DBPC[UnitName("player")]["RR_Track_Unannounced_Rolls"] =  true
		RaidRoll_Catch_All:SetChecked(true)
		RR_RollCheckBox_Unannounced_panel:SetChecked(true)
		--RR_Test("Raid Roll: Auto-Tracking Rolls Enabled")
	else
		RaidRoll_DBPC[UnitName("player")]["RR_Track_Unannounced_Rolls"] =  false
		RaidRoll_Catch_All:SetChecked(false)
		RR_RollCheckBox_Unannounced_panel:SetChecked(false)
		--RR_Test("Raid Roll: Auto-Tracking Rolls Disabled")
	end
	
	
	if  RR_RollCheckBox_Auto_Announce:GetChecked() then
		RaidRoll_DBPC[UnitName("player")]["RR_RollCheckBox_Auto_Announce"] =  true
		RR_RollCheckBox_Auto_Announce:SetChecked(true)
	else
		RaidRoll_DBPC[UnitName("player")]["RR_RollCheckBox_Auto_Announce"] =  false
		RR_RollCheckBox_Auto_Announce:SetChecked(false)
	end
	

	if  RR_RollCheckBox_AllRolls_panel:GetChecked() then
		RaidRoll_DBPC[UnitName("player")]["RR_Accept_All_Rolls"] =  true
		RaidRoll_Allow_All:SetChecked(true)
		RR_RollCheckBox_AllRolls_panel:SetChecked(true)
		--RR_Test("Raid Roll: All rolls accepted")
	else
		RaidRoll_DBPC[UnitName("player")]["RR_Accept_All_Rolls"] =  false
		RaidRoll_Allow_All:SetChecked(false)
		RR_RollCheckBox_AllRolls_panel:SetChecked(false)
		--RR_Test("Raid Roll: Only 1-100 rolls accepted")
	end
	
	if RR_RollCheckBox_ExtraRolls_panel:GetChecked() then
		RaidRoll_DBPC[UnitName("player")]["RR_AllowExtraRolls"] =  true
		RR_RollCheckBox_ExtraRolls:SetChecked(true)
		RR_RollCheckBox_ExtraRolls_panel:SetChecked(true)
		--RR_Test("Raid Roll: All rolls accepted")
	else
		RaidRoll_DBPC[UnitName("player")]["RR_AllowExtraRolls"] =  false
		RR_RollCheckBox_ExtraRolls:SetChecked(false)
		RR_RollCheckBox_ExtraRolls_panel:SetChecked(false)
		--RR_Test("Raid Roll: Only 1-100 rolls accepted")
	end

	
	
	
	
	
	for i=1,6 do
		
		_G["Raid_Roll_Rank_String"..i-1]:Hide()
	end
	RR_RollFrame:SetWidth(215)
	_G["RR_Rolled"]:ClearAllPoints()
	_G["RR_Rolled"]:SetPoint("TOPLEFT", _G["RR_RollFrame"], "TOPLEFT",120,-30)
	
	_G["RR_Group0"]:ClearAllPoints()
	_G["RR_Group0"]:SetPoint("TOPLEFT", _G["RR_RollFrame"], "TOPLEFT",170,-30)
	
	
	if RR_RollCheckBox_ShowGroupNumber_panel:GetChecked() then
		RaidRoll_DBPC[UnitName("player")]["RR_ShowGroupNumber"] =  true
		RR_RollCheckBox_ShowGroupNumber_panel:SetChecked(true)
		
		for i=1,6 do
			_G["RR_Group"..i-1]:Show()
		end
		
		--RR_RollFrame:SetWidth(215)
	else
		RaidRoll_DBPC[UnitName("player")]["RR_ShowGroupNumber"] =  false
		RR_RollCheckBox_ShowGroupNumber_panel:SetChecked(false)
		
		for i=1,6 do
			_G["RR_Group"..i-1]:Hide()
		end
		
		RR_RollFrame:SetWidth(RR_RollFrame:GetWidth() - 30)
	end
	
	if RR_RollCheckBox_ShowClassColors_panel:GetChecked() then
		RaidRoll_DBPC[UnitName("player")]["RR_ShowClassColors"] =  true
		RR_RollCheckBox_ShowClassColors_panel:SetChecked(true)
	else
		RaidRoll_DBPC[UnitName("player")]["RR_ShowClassColors"] =  false
		RR_RollCheckBox_ShowClassColors_panel:SetChecked(false)
	end
	
	
	
	
	
	

	
	rr_RollSort(rr_CurrentRollID)
	
	if RR_HasDisplayedAlready ~= nil then
		RR_Display(rr_CurrentRollID)
	end
	
end
