print("-------------协程---------------")
print("-------------协程创建---------------")
--方式一
local co1 = coroutine.create(function()
    print("co1协程启动")
end)
--方式二
local co2 = coroutine.wrap(function()
    print("co2协程启动")
end)

print("co1的类型:",type(co1))
print("co2的类型:",type(co2))

print("-------------协程启动---------------")
--方式一
coroutine.resume(co1)

--方式二
co2()

print("-------------协程挂起和恢复---------------")
local co3 = coroutine.create(function()
    local i = 0
    while true do
        i = i + 1
        print("co3协程启动次数",i)
        print("运行中的协程：",coroutine.running())
        coroutine.yield(i)
        print("co3协程恢复")
    end
end)

local co4 = coroutine.wrap(function()
    local i = 0
    while true do
        i = i + 1
        print("co4协程启动次数",i)
        coroutine.yield(i)
        print("co4协程恢复")
    end
end)

--方式一,返回参数第一个默认为是否重启协程成功
coroutine.resume(co3)
coroutine.resume(co3)
coroutine.resume(co3)
local is_ok,i1 = coroutine.resume(co3)
print("is_ok:",is_ok)
print("i1:",i1)

--方式二,返回参数没有默认
co4()
co4()
co4()
local i2 = co4()
print("i2:",i2)


print("-------------协程的状态---------------")
print("co1状态：",coroutine.status(co1))
print("co3状态：",coroutine.status(co3))
print("co1的地址：",co1)
print("co2的地址：",co2)
print("co3的地址：",co3)
print("co4的地址：",co4)
print("运行中的协程：",coroutine.running())





