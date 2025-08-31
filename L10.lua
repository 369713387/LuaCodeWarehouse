print("-------------Lua自带库-示例总览---------------")

print("============= 基础/内建函数(_G) =============")
print("type/tostring/tonumber:", type(123), tostring(123), tonumber("456"))
print("select:", select("#", 10, 20, 30), select(2, "a", "b", "c"))

local baseT = { a = 1, b = 2, 10, 20, 30 }
print("pairs/ipairs/next:")
for k, v in pairs(baseT) do
	print("pairs:", k, v)
end
for i, v in ipairs(baseT) do
	print("ipairs:", i, v)
end
local nk, nv = next(baseT, nil)
print("next first:", nk, nv)

print("rawget/rawset/rawequal:")
local rt = {}
rawset(rt, "x", 100)
print("rawget(rt,'x')=", rawget(rt, "x"))
print("rawequal(1,1)=", rawequal(1, 1))

print("pcall/xpcall/assert/error:")
local function mayFail(x)
	if x < 0 then error("x < 0") end
	return x * 2
end
local ok1, res1 = pcall(mayFail, 2)
local ok2, err2 = pcall(mayFail, -1)
print("pcall ok:", ok1, res1)
print("pcall err:", ok2, err2)
local function handler(msg)
	return "handled:" .. tostring(msg)
end
local ok3, res3 = xpcall(function() return mayFail(-2) end, handler)
print("xpcall:", ok3, res3)
assert(true, "should not print")

print("load/loadfile/dofile:")
local ld1 = load("return 1+2")
print("load exec:", ld1 and ld1())
-- 注意：loadfile/dofile 需要文件存在
-- 这里演示 load 代替

print("collectgarbage:")
collectgarbage("collect")
print("collectgarbage 'count':", collectgarbage("count"))

print("============= string库 =============")
local s = "Hello Lua 世界 123"
print("len/byte/char:", #s, string.byte("ABC", 1, 3))
print("lower/upper:", string.lower(s), string.upper(s))
print("sub:", string.sub(s, 1, 5))
print("rep/reverse:", string.rep("ab", 3), string.reverse("abc"))
print("find:", string.find(s, "Lua"))
print("match(数字):", string.match(s, "%d+"))
print("gsub(替换):", (string.gsub("a-b-c", "-", "+")))
print(string.format("format: %s-%d-%0.2f", "x", 7, 3.14159))
for w in string.gmatch("one two three", "%w+") do
	print("gmatch:", w)
end
-- 可选: pack/unpack (5.3+)
do
	local ok, pack = pcall(function() return string.pack end)
	if ok and pack then
		local bin = string.pack(">I2I2", 10, 20)
		local a, b = string.unpack(">I2I2", bin)
		print("string.pack/unpack:", a, b)
	else
		print("string.pack/unpack 不可用(非Lua5.3+)")
	end
end

print("============= table库 =============")
local t = {3,1,2}
table.insert(t, 2, 99)
print("insert:", t[1], t[2], t[3], t[4])
table.remove(t, 3)
print("remove:", t[1], t[2], t[3])
table.sort(t)
print("sort:", t[1], t[2], t[3])
local join = table.concat({"a","b","c"}, ",")
print("concat:", join)
local unpackFn = table.unpack or unpack
local u1, u2 = unpackFn({10, 20})
print("unpack:", u1, u2)
do
	local ok, move = pcall(function() return table.move end)
	if ok and move then
		local s1 = {1,2,3,4}
		table.move(s1, 2, 3, 1)
		print("table.move:", s1[1], s1[2], s1[3], s1[4])
	else
		print("table.move 不可用(非Lua5.3+)")
	end
end

print("============= math库 =============")
math.randomseed(os.time())
print("abs/ceil/floor:", math.abs(-3.5), math.ceil(3.1), math.floor(3.9))
print("max/min:", math.max(1,9,3), math.min(1,9,3))
print("sin/cos/tan:", math.sin(1), math.cos(1), math.tan(1))
print("asin/acos/atan:", math.asin(0.5), math.acos(0.5), math.atan(1))
print("deg/rad:", math.deg(math.pi/2), math.rad(90))
print("sqrt/modf/fmod:", math.sqrt(9), select(1, math.modf(3.14)), math.fmod(7,3))
print("random:", math.random(1, 100))
print("huge/pi:", math.huge, math.pi)

print("============= os库 =============")
local now = os.time()
print("time:", now)
print("date(本地):", os.date("%Y-%m-%d %H:%M:%S", now))
print("date(UTC):", os.date("!*t", now).year)
print("difftime:", os.difftime(now, now - 10))
print("clock:", os.clock())
print("getenv PATH length:", (os.getenv("PATH") or ""):len())
do
	local tmp = os.tmpname()
	print("tmpname:", tmp)
	local f = io.open(tmp, "w+")
	if f then
		f:write("line1\nline2\n")
		f:flush()
		f:seek("set", 0)
		local all = f:read("*a")
		print("tmp file content:")
		print(all)
		f:close()
		os.remove(tmp)
	end
end

print("============= io库 =============")
print("io.type(stdin/out/err):", io.type(io.stdin), io.type(io.stdout), io.type(io.stderr))
do
	local fname = "_demo_io.txt"
	local f = io.open(fname, "w")
	if f then
		f:write("hello io\n")
		f:close()
	end
	for line in io.lines(fname) do
		print("io.lines:", line)
	end
	os.remove(fname)
end

print("============= package库 =============")
print("package.path (片段):", string.sub(package.path, 1, 60), "...")
print("package.cpath (片段):", string.sub(package.cpath, 1, 60), "...")
print("package.loaded['L5_require']:", tostring(package.loaded["L5_require"]))
do
	local ok, searchpath = pcall(function() return package.searchpath end)
	if ok and searchpath then
		local p = package.searchpath("L5_require", package.path)
		print("package.searchpath L5_require:", p)
	else
		print("package.searchpath 不可用(可能是Lua5.1)")
	end
end

print("============= coroutine库(简要) =============")
do
	local co = coroutine.create(function()
		coroutine.yield("yielded")
		return "done"
	end)
	print("status1:", coroutine.status(co))
	local ok, y = coroutine.resume(co)
	print("resume1:", ok, y, "status:", coroutine.status(co))
	local ok2, y2 = coroutine.resume(co)
	print("resume2:", ok2, y2, "status:", coroutine.status(co))
end

print("============= utf8库(如可用) =============")
do
	if utf8 and utf8.len then
		local us = "你好Lua"
		print("utf8.len:", utf8.len(us))
		local cp1 = utf8.codepoint(us, 1)
		print("utf8.codepoint(first):", cp1)
		print("utf8.char:", utf8.char(cp1))
	else
		print("utf8库不可用(非Lua5.3+)")
	end
end

print("============= debug库(如可用) =============")
do
	local ok, dbg = pcall(function() return debug end)
	if ok and dbg and dbg.getinfo then
		local function foo(a, b)
			return a + b
		end
		local info = debug.getinfo(foo)
		print("debug.getinfo.name:", info and info.name or "nil")
		print("debug.traceback(示例):\n" .. debug.traceback("trace demo", 1))
	else
		print("debug库不可用")
	end
end

print("============= bit32库(如可用, Lua5.2) =============")
do
	local ok, b = pcall(function() return bit32 end)
	if ok and b then
		print("bit32.band/bor/bxor:", b.band(0xF0, 0xCC), b.bor(0x0F, 0x30), b.bxor(0xAA, 0x55))
		print("bit32.lshift/rshift:", b.lshift(1, 4), b.rshift(16, 3))
	else
		print("bit32库不可用")
	end
end

print("============= 结束 =============")