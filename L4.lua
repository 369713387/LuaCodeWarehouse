print("-------------复杂数据类型 table字典---------------")

print("-------------字典---------------")

local dic = {
    ["name"] = "张三",
    ["age"] = 18,
    ["gender"] = "男"
}

print("-------------字典的遍历---------------")

for key, value in pairs(dic) do
    print("key:" ..key.." value:" ..value)
end

--新增
dic["address"] = "北京"

--修改
dic.name = "李四"
dic.age = 20
dic.gender = "女"

--查询
print(dic["name"])
print(dic["age"])
print(dic["gender"])
print(dic["address"])

print(dic.name)
print(dic.age)
print(dic.gender)
print(dic.address)

--删除
dic["address"] = nil


for key, value in pairs(dic) do
    print("key:" ..key.." value:" ..value)
end


print("-------------类和结构体---------------")
Player = {
    name = "萝拉",
    attack = 10,
    defense = 5,
    hp = 100,
    mp = 100,
    --函数的第一种声明方式
    skill = function()
        print("战士使用技能")
    end,
    run = function()
        print("战士跑路")
    end,
    ActionAttack = function()
        print("战士攻击")
    end,
    ActionDefense = function()
        --在表内部函数中调用本身属性或者方法，需要指定属性或者方法的归属对象。
        --错误方式：print("输出防御值" .. defense)
        print("输出防御值" .. Player.defense)
        print("战士防御")
    end,
    ChangeHp = function(me,value)
        me.hp = me.hp + value
        print("战士血量变化"..value.." 当前血量:"..me.hp)
    end,
}

--函数的第二种声明方式
Player.idle = function()
    print("战士待机")
end

print("战士血量:"..Player.hp)
print("战士攻击:"..Player.attack)   
print("战士防御:"..Player.defense)
print("战士魔法:"..Player.mp)

Player.idle()
Player.skill()
Player.run()
Player.ActionAttack()
Player.ActionDefense()
Player.ChangeHp(Player,-10)

-- Lua中:和.的区别，.是直接调用，:是间接调用，:调用时，会自动将对象作为第一个参数传入函数。
Player:ChangeHp(-20)

-- 函数第三种声明方式
function Player:die()
    print(self.name .. "战士死亡")
end

Player:die()
Player.die(Player)

print("-------------表的公共操作---------------")

local t1 = {{1,2,3,4,5},{6,7,8}}
local t2 = {9,10}

print("-------------插入---------------")

print("插入前：" .. #t1)

table.insert(t1,1)
print("插入后：" .. #t1)

print(t1[1][1])
print(t1[2][1])

print("-------------删除---------------")

table.remove(t1)
print("删除后：" .. #t1)

for key1, value1 in pairs(t1) do
    for key2, value2 in pairs(value1) do
        print("t1[key][value]:" .. t1[key1][key2])
    end
end

table.remove(t1,1)
print("删除后：" .. #t1)

for key1, value1 in pairs(t1) do
    for key2, value2 in pairs(value1) do
        print("t1[key][value]:" .. t1[key1][key2])
    end
end


print("-------------排序---------------")

local t3 = {1,5,3,54,52,16,7,58,91,210}
table.sort(t3)
for key, value in pairs(t3) do
    print("t3[value]:" .. value)
end

print("-------------降序---------------")

table.sort(t3,function(a,b)
    return a > b
end)

for key, value in pairs(t3) do
    print("t3[value]:" .. value)
end

print("-------------拼接---------------")

local t4 = {"abc","def","ghi"}

local str = table.concat(t4,"_")

print("str:" .. str)



