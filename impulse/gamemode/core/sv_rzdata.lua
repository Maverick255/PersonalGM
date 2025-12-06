if not file.IsDir("impulse/rebelzone", "DATA") then
	file.CreateDir("impulse/rebelzone", "DATA")
end

-- if not file.Exists("impulse/rebelzone/zones.txt", "DATA") then
	-- file.Write("impulse/rebelzone/zones.txt", "")
-- end

-- local tbl = {
	-- ["Known"] = false,
	-- ["Version"] = {
		-- ["Alpha"] = 2.1,
		-- ["Beta"] = 3
	-- },
	-- ["Other"] = "Twenty"
-- }

-- local tbljson = util.TableToJSON(tbl)

-- file.Write("impulse/rebelzone/zones.txt", tbljson)

-- local readtable = file.Read("impulse/rebelzone/zones.txt", "DATA")

-- local tbl2 = util.JSONToTable(readtable)

-- PrintTable(tbl2)