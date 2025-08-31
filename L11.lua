print("-------------垃圾回收---------------")

test = {id = 1 , name = "1213"}

print("当前内存使用量:",collectgarbage("count"))

test = nil

collectgarbage("collect")

print("当前内存使用量:",collectgarbage("count"))