function meta:GetMoney()
	return self:GetSyncVar(SYNC_MONEY, 0)
end

function meta:GetBankMoney()
	return self:GetSyncVar(SYNC_BANKMONEY, 0)
end

function meta:GetGroupMoney()
	local grp = self:GetSyncVar(SYNC_GROUP_NAME)
	return impulse.Group.Groups[grp].GroupMoney
end

function meta:CanAfford(amount)
	return self:GetMoney() >= amount
end

function meta:CanAffordBank(amount)
	return self:GetBankMoney() >= amount
end

function meta:CanAffordGroupBank(amount)
	return self:GetGroupMoney() >= amount
end