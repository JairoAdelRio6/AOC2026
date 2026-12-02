local ids = {}
local values = {}

for line in io.lines("./input01.txt") do
	local n = tonumber(line)
	if n then
		if not ids[n] then
			values[#values + 1] = { n, 1 }
			ids[n] = #values
		else
			local idx = ids[n]
			values[idx][2] = values[idx][2] + 1
		end
	end
end

local total = #values

table.sort(values, function(a, b)
	return a[2] > b[2]
end)

assert(#values >= 3, "List has too few elements!")

print(values[1][1] * values[2][1] * values[3][1])
print(values[total][1] * values[total - 1][1] * values[total - 2][1])
