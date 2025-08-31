print("-------------元表---------------")
print("-------------元表概念---------------")
--元表是Lua中的一个重要概念，它是一个普通的表，用来定义原表(被设置元表的表)在特定操作下的行为
--当我们对一个表进行某些操作时(如相加、相减、函数调用等)，如果该表有元表，Lua会在元表中查找对应的元方法来执行
--简单来说，元表就是表的表，用来控制表的行为

--元表的作用：
--1. 改变表的操作行为(运算符重载)
--2. 控制表的访问方式
--3. 实现面向对象编程
--4. 提供默认值机制

--常见的元方法(metamethods)：
--__index: 当访问表中不存在的键时调用
--__newindex: 当给表中不存在的键赋值时调用
--__add: 定义加法操作
--__sub: 定义减法操作
--__mul: 定义乘法操作
--__div: 定义除法操作
--__tostring: 定义转换为字符串的操作
--__call: 使表可以像函数一样被调用

print("-------------设置元表---------------")

metatable1 = {}
childtable1 = {}
-- 第一个参数为子表,第二个参数为元表
setmetatable(childtable1,metatable1)

print("childtable1的地址:",metatable1)
print("childtable1的元表:",getmetatable(childtable1))

print("-------------特定操作---------------")
print("-------------特定操作-__tostring---------------")
metatable2 = {
    __tostring = function(self)
        return "我的年龄:" .. self.age
    end
}
childtable2 = {
    age = 18
}
-- 第一个参数为子表,第二个参数为元表
setmetatable(childtable2,metatable2)
print(tostring(childtable2))

print("-------------特定操作-__call---------------")

metatable3 = {
    __tostring = function(self)
        return "我的年龄:" .. self.num
    end,
    __call = function(self,powCount)
        return self.num ^ powCount
    end
}
childtable3 = {
    num = 2
}
-- 第一个参数为子表,第二个参数为元表
setmetatable(childtable3,metatable3)

local result = childtable3(4)
print("result:",result)

print("-------------特定操作-运算符重载---------------")

metatable4 = {
    __tostring = function(self)
        return "我的年龄:" .. self.num
    end,
    __call = function(self,powCount)
        return self.num ^ powCount
    end,
    __add = function(self,other)
        return self.num + other.num
    end,
    __sub = function(self,other)
        return self.num - other.num
    end,
    __mul = function(self,other)
        return self.num * other.num
    end,
    __div = function(self,other)
        return self.num / other.num
    end,
    __mod = function(self,other)
        return self.num % other.num
    end,
    __pow = function(self,other)
        return self.num ^ other.num
    end,
    __unm = function(self)
        return -self.num
    end,
    __len = function(self)
        return self.num
    end,
    __eq = function(self,other)
        return self.num == other.num
    end,
    __lt = function(self,other)
        return self.num < other.num
    end,
    __le = function(self,other)
        return self.num <= other.num
    end,
    __gt = function(self,other)
        return self.num > other.num
    end,
    __ge = function(self,other)
        return self.num >= other.num
    end,
    __concat = function(self,other)
        return self.num .. other.num
    end
}
childtable4 = {
    num = 9
}
childtable5 = {
    num = 3
}

setmetatable(childtable4,metatable4)
setmetatable(childtable5,metatable4)

print("childtable4 + childtable5:",childtable4 + childtable5)
print("childtable4 - childtable5:",childtable4 - childtable5)
print("childtable4 * childtable5:",childtable4 * childtable5)
print("childtable4 / childtable5:",childtable4 / childtable5)
print("childtable4 % childtable5:",childtable4 % childtable5)
print("childtable4 ^ childtable5:",childtable4 ^ childtable5)
print("-childtable4:",-childtable4)
print("#childtable4:",#childtable4)
print("childtable4 == childtable5:",childtable4 == childtable5)
print("childtable4 < childtable5:",childtable4 < childtable5)
print("childtable4 <= childtable5:",childtable4 <= childtable5)
print("childtable4 > childtable5:",childtable4 > childtable5)
print("childtable4 >= childtable5:",childtable4 >= childtable5)
print("childtable4 .. childtable5:",childtable4 .. childtable5)

print("-------------特定操作-__index---------------")
--__index: 当访问表中不存在的键时调用,如果没有元表，则返回nil,如果存在元表，则返回元表中的__index
metatable6 = {
    age = 18
}
metatable6.__index = metatable6
childtable6 = {}
setmetatable(childtable6,metatable6)

-- 使用childtable6.age访问键值，会触发元表的__index
print("childtable6.age:",childtable6.age)
-- 使用rawget设置键值，不会触发元表的__index
print("rawget(childtable6,\"age\"):",rawget(childtable6,"age"))

print("-------------特定操作-__newindex---------------")
-- __newindex: 当给表中不存在的键赋值时调用,如果没有元表，则返回nil,如果存在元表，则返回元表中的__newindex
metatable7 = {}
metatable7.__newindex = metatable7
childtable7 = {}
setmetatable(childtable7,metatable7)

-- 赋值的时候修改的是元表的__newindex的值
childtable7.age = 18
print("childtable7.age:",childtable7.age)
print("childtable7.age:",metatable7.age)

metatable8 = {}
metatable8.__newindex = metatable8
childtable8 = {}
setmetatable(childtable8,metatable8)

-- 赋值的时候修改的是childtable8表的值
rawset(childtable8,"age",18)

print("childtable8.age:",childtable8.age)
print("childtable8.age:",metatable8.age)