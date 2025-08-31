print("-------------复杂数据类型 table数组---------------")

local t = { 1, 2, 23, 4, 5, nil }

print("-------------数组---------------")

local array = { 1, 2, 3, 4, 5, 6, 7, 8, 9, 10 }

print("-------------数组的遍历---------------")

for i = 1, #array do
    print(array[i])
end

print("-------------二维数组---------------")

local array2 = {
    { 1, 2, 3 },
    { 4, 5, 6 },
    { 7, 8, 9 }
}

print("-------------二维数组的遍历---------------")

for i = 1, #array2 do
    for j = 1, #array2[i] do
        print(array2[i][j])
    end
end

print("-------------自定义索引---------------")

local custom_t = { [0] = 1, 2, 3, [-1] = 4, 5 }

print(custom_t[0])
print(custom_t[1])
print(custom_t[2])
print(custom_t[-1])
print(custom_t[3])


print("-------------迭代器遍历---------------")
print("-------------ipairs迭代器遍历---------------")
--ipairs只遍历数组部分
--无法找到0和0以下的索引内容，如果从1开始，索引顺序断开了，后面内容也无法遍历
for i,v in ipairs(custom_t) do
    print("ipairs键值对:" ..i.."_"..v)
end

print("-------------pairs迭代器遍历---------------")
--pairs遍历整个表，可以得到所有信息
for i,v in pairs(custom_t) do
    print("pairs键值对:" ..i.."_"..v)
end