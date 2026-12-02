local keys <const> = "roygbv"
local n <const> = #keys
local hashes = {}

for i = 1, n do
	hashes[keys:sub(i, i)] = i - 1
end

local instructions_file <close> = io.open("./input02.txt", "rb")
assert(instructions_file, "No instruction file could be opened!")

local instructions = instructions_file:read("*a")

local steps = {}

for c in instructions:gmatch("[" .. keys .. "]") do
	steps[#steps + 1] = hashes[c]
end

local print_steps = function()
	local counter = 0
	for _, s in ipairs(steps) do
		local step = (s - (1 + counter % n)) % n + 1
		counter = counter + step
	end
	print(counter)
end

print_steps()

table.sort(steps, function(a, b)
	return (a - 1) % n > (b - 1) % n
end)

print_steps()
