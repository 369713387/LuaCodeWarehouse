print("-------------面向对象---------------")
print("-------------封装---------------")
Object = {}
-- 声明类的变量
Object.id = 1
-- 声明类的方法
function Object:Print()
    print("self.id:",self.id)
end
-- 声明类的构造函数
function Object:new()
    local obj = {}
    -- 设置元表为self
    setmetatable(obj,self)
    -- 设置元表的__index为self
    self.__index = self
    return obj
end

local newObject = Object:new()
print("newObject.id:",newObject.id)
newObject:Print()
-- 覆写了id变量
newObject.id = 2
-- Object的id不会被修改,而是在newObject表里新增一个叫id的键值
print("Object.id:",Object.id)
print("newObject.id:",newObject.id)
newObject:Print()

print("-------------继承---------------")

function Object:subClass(className)
    -- 创建一个新表
    _G[className] = {}
    -- 获取新表
    local subClass = _G[className]
    -- 设置新表的元表为self
    subClass.__index = subClass
    setmetatable(subClass,self)
    -- 设置base父类为self
    subClass.base = self
    return subClass
end

local Person = Object:subClass("Person")
Person.id = 100
local Man = Person:subClass("Man")
Man.sex = "男"
local Women = Person:subClass("Women")
Women.sex = "女"

local man = Man:new()
print("man.id:",man.id)
man.id = 101
print("man.id:",man.id)
print("man.sex:",man.sex)

local woman = Women:new()
print("woman.id:",woman.id)
woman.id = 102
print("woman.id:",woman.id)
print("woman.sex:",woman.sex)

print("-------------多态---------------")
-- 相同行为 不同执行逻辑 就是多态
local GameObject = Object:subClass("GameObject")
GameObject.PosY = 0
function GameObject:MoveUp()
    self.PosY = self.PosY + 1
    print("GameObject移动到:",self.PosY)
end

local Player = GameObject:subClass("Player")

local p1 = Player:new()
p1:MoveUp()

-- -- 覆写了MoveUp方法
-- function Player:MoveUp()
--     self.PosY = self.PosY + 1
--     print("Player移动到:",self.PosY)
-- end

-- local p2 = Player:new()
-- p2:MoveUp()

-- 覆写的同时要保留父类的逻辑
function Player:MoveUp()
    print("调用Player.MoveUp")
    -- 错误写法,这样写会导致使用同一个变量，不同的实例调用的都是父类GameObject表的PosY变量
    -- self.base:MoveUp()
    self.base.MoveUp(self)
end

local p3 = Player:new()
p3:MoveUp()

local p4 = Player:new()
p4:MoveUp()