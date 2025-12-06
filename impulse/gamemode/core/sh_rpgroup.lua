impulse.Group = impulse.Group or {}
impulse.Group.Groups = impulse.Group.Groups or {}
impulse.Group.Invites = impulse.Group.Invites or {}

GROUP_ATM_WITHDRAW = 9
GROUP_STORAGE_DEPOSIT = 10
GROUP_STORAGE_WITHDRAW = 11
GROUP_MANAGE_ZONES = 12
GROUP_IS_OWNER = 99

RPGROUP_PERMISSIONS = {
	[0] = "Is default group",
	[2] = "Post to group chat",
	[3] = "Can add members",
	[4] = "Can remove members",
	[5] = "Can promote/demote members",
	[6] = "Can edit ranks",
	[8] = "Can edit info page",
	[GROUP_ATM_WITHDRAW] = "Can withdraw from group ATM",
	[GROUP_STORAGE_DEPOSIT] = "Can deposit to group storage",
	[GROUP_STORAGE_WITHDRAW] = "Can withdraw from group storage",
	[GROUP_MANAGE_ZONES] = "Can manage rebel zones",
	[GROUP_IS_OWNER] = "Is owner group"
	--[7] = "Access group storage",
	--[8] = ""
}

function meta:GroupHasPermission(act)
	local group = self:GetSyncVar(SYNC_GROUP_NAME, nil)
	local rank = self:GetSyncVar(SYNC_GROUP_RANK, nil)

	if not group or not rank then
		return false
	end

	local groupData = impulse.Group.Groups[group]

	if CLIENT then
		groupData = impulse.Group.Groups[1]
	end

	if not groupData then
		return false
	end

	if not groupData.Ranks then
		return false
	end
	
	if not groupData.Ranks[rank] then
		return false
	end

	if groupData.Ranks[rank][99] then -- is owner
		return true
	end

	if not groupData.Ranks[rank][act] then
		return false
	end

	return true
end