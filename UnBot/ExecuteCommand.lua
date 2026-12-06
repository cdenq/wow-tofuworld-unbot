
function CommandUnBotSetting(index)
	UnBotHideAllSubFrame();
	UnBotCloseAllBagsFrame();
	OnlineFrame:Hide();
	NPCFrame:Hide();
	
	if (InspectFrame and InspectFrame:IsShown()) then
		DisplayInfomation("InspectFrame_Show "..UnitName(InspectFrame.unit)..", Name "..InspectFrame:GetName());
	end
end

function CommandShowOnlineFrame(index)
	if (OnlineFrame:IsShown()) then
		OnlineFrame:Hide();
	else
		OnlineFrame:Show();
	end
end

function CommandShowNPCFrame(index)
	if (NPCFrame:IsShown()) then
		NPCFrame:Hide();
	else
		NPCFrame:Show();
	end
end

function CommandShowStrategyFrame(index)
	local _, targetClass = UnitClass("target");
	local targetName = UnitName("target");
	local isParty = UnitInParty("target");
	local isRaid = UnitInRaid("target");
	if (targetName == nil or targetName == "") then
		DisplayInfomation("You have no target selected.");
		return;
	end
	if (not UnitIsPlayer("target")) then
		DisplayInfomation("You need to select a player bot as target.");
		return;
	end
	if (isParty == nil and isRaid == nil) then
		DisplayInfomation("Target is not in your party.");
		return;
	end
	-- if (not IsRealPartyLeader()) then
	-- 	DisplayInfomation("You are not the party leader.");
	-- 	return;
	-- end

	UnBotShowStrategyFrame(targetName, targetClass);
end

function CommandFriendsOnline(index)
	local num= GetNumFriends();
	if num>0 then
		for x=1,num,1 do
			local name,level,className,un2,online,un4 = GetFriendInfo(x);
			if (name ~= nil) then
				SendChatMessage(".playerbot bot add "..name, "SAY");
			end
		end
	else
		DisplayInfomation("You have no friends.");
	end
end

function CommandFriendsInvite(index)
	local num= GetNumFriends();
	if num>0 then
		local partyCount = GetNumPartyMembers();
		local raidCount = GetNumRaidMembers();
		for x=1,num,1 do
			local name,level,className,un2,online,un4 = GetFriendInfo(x);
			if (name ~= nil) then
				local isParty = UnitInParty(name);
				local isRaid = UnitInRaid(name);
				if (isParty == nil and isRaid == nil) then
					if (partyCount == 4 and raidCount == 0) then
						ConvertToRaid();
					end
					InviteUnit(name);
				end
			end
		end
	else
		DisplayInfomation("You have no friends.");
	end
end

function CommandListIcons(index)
	local iconsList = {};
	for i=1, #UnBotCommandIconsPath do iconsList[i] = {[1]=i} end
	CreateIconsByUnBotBagsFrame(0, "UnBotBagsFrameIcon",0,false,iconsList,UnitName("player"),UnitClass("player"),"All Icons Display",nil,nil,GetIconFunc);
end

function CommandInspectFrame(index)
	local targetClass = UnitClass("target");
	local targetName = UnitName("target");
	local isParty = UnitInParty("target");
	local isRaid = UnitInRaid("target");
	if (targetName == nil or targetName == "") then
		DisplayInfomation("You have no target selected.");
		return;
	end
	if (not UnitIsPlayer("target")) then
		DisplayInfomation("You need to select a player bot as target.");
		return;
	end
	if (isParty == nil and isRaid == nil) then
		DisplayInfomation("Target is not in your party.");
		return;
	end
	-- if (not IsRealPartyLeader()) then
	-- 	DisplayInfomation("You are not the party leader.");
	-- 	return;
	-- end
	InspectFrame_Show("target");
end

function CommandInitForLevel(index)
	local targetName = UnitName("target");
	if (targetName == nil or targetName == "") then
		DisplayInfomation("You have no target selected.");
		return;
	end
	if (not UnitIsPlayer("target")) then
		DisplayInfomation("You need to select a player bot as target.");
		return;
	end
	-- if (not IsRealPartyLeader()) then
	-- 	DisplayInfomation("You are not the party leader.");
	-- 	return;
	-- end
	local lv = UnitLevel("player");
	SendChatMessage(UnBotExecuteCommand[index]..tostring(lv), "SAY");
end

function CommandReadyCheck(index)
	-- if (not IsRealPartyLeader()) then
	-- 	DisplayInfomation("You are not the party leader.");
	-- 	return;
	-- end
	DoReadyCheck();
end

function CommandCombatStop(index)
	-- if (not IsRealPartyLeader()) then
	-- 	DisplayInfomation("You are not the party leader.");
	-- 	return;
	-- end

	if (UnitInRaid("player") ~= nil) then
		if (GetNumRaidMembers()>0) then
			for i=1, GetNumRaidMembers(), 1 do
				local name = (UnitName("raid"..i));
				if (name) then
					DisplayInfomation(name.." in raid leaves combat");
					SendChatMessage(UnBotExecuteCommand[index]..name, "PARTY");
				end
			end
		end
	else
		SendChatMessage(UnBotExecuteCommand[index]..UnitName("player"), "PARTY");
		if (GetNumPartyMembers()>0) then
			for i=1, GetNumPartyMembers(), 1 do
				local name = (UnitName("party"..i));
				if (name) then
					DisplayInfomation(name.." in party leaves combat");
					SendChatMessage(UnBotExecuteCommand[index]..name, "PARTY");
				end
			end
		end
	end
end

function CommandUninvite(index)
	-- if (not UnitIsPartyLeader("player")) then
	-- 	DisplayInfomation("You are not the party leader.");
	-- 	return;
	-- end
	SendChatMessage("nc +grind", "PARTY");
	SendChatMessage("stay", "PARTY");
	if (UnitInRaid("player") ~= nil) then
		if (GetNumRaidMembers()>0) then
			for i=1, GetNumRaidMembers(), 1 do
				local name = (UnitName("raid"..i));
				if (name and name ~= UnitName("player")) then
					UninviteUnit(name);
				end
			end
		end
	else
		if (GetNumPartyMembers()>0) then
			for i=1, GetNumPartyMembers(), 1 do
				local name = (UnitName("party"..i));
				if (name and name ~= UnitName("player")) then
					UninviteUnit(name);
				end
			end
		end
	end
end

function CommandUnBotItemList(index)
	local targetClass = UnitClass("target");
	local targetName = UnitName("target");
	local isParty = UnitInParty("target");
	local isRaid = UnitInRaid("target");
	if (targetName == nil or targetName == "") then
		DisplayInfomation("You have no target selected.");
		return;
	end
	if (not UnitIsPlayer("target")) then
		DisplayInfomation("You need to select a player bot as target.");
		return;
	end
	if (isParty == nil and isRaid == nil) then
		DisplayInfomation("Target is not in your party.");
		return;
	end
	-- if (not IsRealPartyLeader()) then
	-- 	DisplayInfomation("You are not the party leader.");
	-- 	return;
	-- end
	CreateIconsByUnBotBagsFrame(1, "UnBotItemList"..targetName,1,false,{},targetName,targetClass,"View Items",FlushItemsToBags,nil,GetItemFunc);
end

function CommandUnBotDestroyItem(index)
	local targetClass = UnitClass("target");
	local targetName = UnitName("target");
	local isParty = UnitInParty("target");
	local isRaid = UnitInRaid("target");
	if (targetName == nil or targetName == "") then
		DisplayInfomation("You have no target selected.");
		return;
	end
	if (not UnitIsPlayer("target")) then
		DisplayInfomation("You need to select a player bot as target.");
		return;
	end
	if (isParty == nil and isRaid == nil) then
		DisplayInfomation("Target is not in your party.");
		return;
	end
	-- if (not IsRealPartyLeader()) then
	-- 	DisplayInfomation("You are not the party leader.");
	-- 	return;
	-- end
	CreateIconsByUnBotBagsFrame(3, "UnBotDestroyItem"..targetName,1,true,{},targetName,targetClass,"Destroy Items",FlushItemsToBags,UnBotExecuteCommand[index],GetItemFunc);
end

function CommandUnBotEquipItem(index)
	local targetClass = UnitClass("target");
	local targetName = UnitName("target");
	local isParty = UnitInParty("target");
	local isRaid = UnitInRaid("target");
	if (targetName == nil or targetName == "") then
		DisplayInfomation("You have no target selected.");
		return;
	end
	if (not UnitIsPlayer("target")) then
		DisplayInfomation("You need to select a player bot as target.");
		return;
	end
	if (isParty == nil and isRaid == nil) then
		DisplayInfomation("Target is not in your party.");
		return;
	end
	-- if (not IsRealPartyLeader()) then
	-- 	DisplayInfomation("You are not the party leader.");
	-- 	return;
	-- end
	CreateIconsByUnBotBagsFrame(2, "UnBotEquipItem"..targetName,1,true,{},targetName,targetClass,"Equip Items",FlushItemsToBags,UnBotExecuteCommand[index],GetItemFunc);
end

function CommandUnBotSellItem(index)
	local targetClass = UnitClass("target");
	local targetName = UnitName("target");
	local isParty = UnitInParty("target");
	local isRaid = UnitInRaid("target");
	if (targetName == nil or targetName == "") then
		DisplayInfomation("You have no target selected.");
		return;
	end
	if (not UnitIsPlayer("target")) then
		DisplayInfomation("You need to select a player bot as target.");
		return;
	end
	if (isParty == nil and isRaid == nil) then
		DisplayInfomation("Target is not in your party.");
		return;
	end
	-- if (not IsRealPartyLeader()) then
	-- 	DisplayInfomation("You are not the party leader.");
	-- 	return;
	-- end
	CreateIconsByUnBotBagsFrame(4, "UnBotSellItem"..targetName,1,true,{},targetName,targetClass,"Sell Items",FlushItemsToBags,UnBotExecuteCommand[index],GetItemFunc);
end

function CommandUnBotUseItem(index)
	local targetClass = UnitClass("target");
	local targetName = UnitName("target");
	local isParty = UnitInParty("target");
	local isRaid = UnitInRaid("target");
	if (targetName == nil or targetName == "") then
		DisplayInfomation("You have no target selected.");
		return;
	end
	if (not UnitIsPlayer("target")) then
		DisplayInfomation("You need to select a player bot as target.");
		return;
	end
	if (isParty == nil and isRaid == nil) then
		DisplayInfomation("Target is not in your party.");
		return;
	end
	-- if (not IsRealPartyLeader()) then
	-- 	DisplayInfomation("You are not the party leader.");
	-- 	return;
	-- end
	CreateIconsByUnBotBagsFrame(5, "UnBotUseItem"..targetName,1,true,{},targetName,targetClass,"Use Items",FlushItemsToBags,UnBotExecuteCommand[index],GetItemFunc);
end

function CommandUnBotSpells(index)
	local targetClass = UnitClass("target");
	local targetName = UnitName("target");
	local isParty = UnitInParty("target");
	local isRaid = UnitInRaid("target");
	if (targetName == nil or targetName == "") then
		DisplayInfomation("You have no target selected.");
		return;
	end
	if (not UnitIsPlayer("target")) then
		DisplayInfomation("You need to select a player bot as target.");
		return;
	end
	if (isParty == nil and isRaid == nil) then
		DisplayInfomation("Target is not in your party.");
		return;
	end
	-- if (not IsRealPartyLeader()) then
	-- 	DisplayInfomation("You are not the party leader.");
	-- 	return;
	-- end
	CreateIconsByUnBotBagsFrame(0, "UnBotSpells"..targetName,2,false,{},targetName,targetClass,"Cast Spells",FlushItemsToBags,UnBotExecuteCommand[index],GetItemFunc);
end

function CommandAddFriends(index)
	if (UnitInRaid("player") ~= nil) then
		if (GetNumRaidMembers()>0) then
			for i=1, GetNumRaidMembers(), 1 do
				local name = (UnitName("raid"..i));
				if (name and name ~= UnitName("player")) then
					AddFriend(name);
					-- DisplayInfomation("Add friend "..name);
				end
			end
		end
	else
		if (GetNumPartyMembers()>0) then
			for i=1, GetNumPartyMembers(), 1 do
				local name = (UnitName("party"..i));
				if (name and name ~= UnitName("player")) then
					AddFriend(name);
					-- DisplayInfomation("Add friend "..name);
				end
			end
		end
	end
end


-- ---------------- Tofu Worldview commands (mod-tofubots-adjustments)

-- True when the target is a member of your party or raid other than you (one of your bots).
local function TargetIsPartyBot()
	if (not UnitExists("target") or not UnitIsPlayer("target") or UnitIsUnit("target", "player")) then
		return false;
	end
	return UnitInParty("target") ~= nil or UnitInRaid("target") ~= nil;
end

-- Sends the command to the targeted bot when you target one of your party's bots, else to the whole party (party chat). A creature target is left alone, so commands that use your target (ride) see it.
function CommandTofuBotOrParty(index)
	local command = UnBotExecuteCommand[index];
	if (TargetIsPartyBot()) then
		SendChatMessage(command, "WHISPER", nil, UnitName("target"));
		DisplayInfomation("Sent '"..command.."' to "..UnitName("target")..".");
	elseif (GetNumPartyMembers() > 0 or GetNumRaidMembers() > 0) then
		SendChatMessage(command, "PARTY");
	else
		DisplayInfomation("You are not in a group with any bots.");
	end
end

local function NeedPartyBotTarget()
	if (not TargetIsPartyBot()) then
		DisplayInfomation("Target one of your party's bots first.");
		return nil;
	end
	return UnitName("target");
end

-- Window of the targeted bot's vehicle spells (from "vcast ?"); a click sends "vcast <spell ID>", cast on your target at that moment.
function CommandTofuVehicleSpells(index)
	local targetName = NeedPartyBotTarget();
	if (targetName == nil) then
		return;
	end
	local targetClass = UnitClass("target");
	CreateIconsByUnBotBagsFrame(0, "UnBotVehicleSpells"..targetName, 3, false, {}, targetName, targetClass, "Vehicle Spells", FlushItemsToBags, UnBotExecuteCommand[index], GetItemFunc);
end

-- Window of the targeted bot's usable quest items (from "qitem ?"); a click sends "qitem <link>", used on your target at that moment.
function CommandTofuQuestItems(index)
	local targetName = NeedPartyBotTarget();
	if (targetName == nil) then
		return;
	end
	local targetClass = UnitClass("target");
	CreateIconsByUnBotBagsFrame(0, "UnBotQuestItems"..targetName, 4, false, {}, targetName, targetClass, "Quest Items", FlushItemsToBags, UnBotExecuteCommand[index], GetItemFunc);
end
