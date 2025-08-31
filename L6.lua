print("-------------and or特殊用法（三目运算符）---------------")
--and的规则：如果第一个参数为false，则返回第一个参数，否则返回第二个参数
--or的规则：如果第一个参数为true，则返回第一个参数，否则返回第二个参数
--在一条表达式中，对于and来说 有假则假，对于or来说 有真则真
--所以当条件判断满足了就会停止计算
print(1 and 2)
print(0 and 2)
print(true and 2)
print(nil and 2)
print(false and 2)

print(1 or 2)
print(false or 2)
print(true or 2)
print(nil or 2)
--lua本身没有三目运算符，但是可以通过and or特殊用法实现三目运算符
local x = 1
local y = 2
local z = (x>y) and x or y
print(z)

--or的规则：如果第一个参数为true，则返回第一个参数，否则返回第二个参数
--在一条表达式中，对于and来说 有假则假，对于or来说 有真则真
--所以当条件判断满足了就会停止计算
local score = 85
local grade = (score >= 90) and "优秀" or (score >= 80) and "良好" or (score >= 60) and "及格" or "不及格"
print("分数:" .. score .. " 等级:" .. grade)
print("-------------详细解释grade赋值语句的执行顺序---------------")
--原语句：local grade = (score >= 90) and "优秀" or (score >= 80) and "良好" or (score >= 60) and "及格" or "不及格"
--当score = 85时，执行顺序如下：
print("步骤1：计算 (score >= 90) = " .. tostring(score >= 90)) -- false
print("步骤2：由于第一个条件为false，(score >= 90) and \"优秀\" 返回false")

print("步骤3：计算 false or (score >= 80) and \"良好\"")
print("步骤4：计算 (score >= 80) = " .. tostring(score >= 80)) -- true
print("步骤5：由于第二个条件为true，(score >= 80) and \"良好\" 返回\"良好\"")

print("步骤6：计算 false or \"良好\"")
print("步骤7：由于or规则，第一个参数为false，返回第二个参数\"良好\"")

print("步骤8：由于已经得到非false值\"良好\"，后面的 or (score >= 60) and \"及格\" or \"不及格\" 不再执行")
print("步骤9：最终grade = \"良好\"")

print("-------------运算符优先级说明---------------")
print("and的优先级高于or，所以表达式实际上被解析为：")
print("((score >= 90) and \"优秀\") or ((score >= 80) and \"良好\") or ((score >= 60) and \"及格\") or \"不及格\"")

print("-------------短路求值说明---------------")
print("由于or的短路特性，一旦找到第一个为true的值就停止计算")
print("所以当score=85时，计算到\"良好\"就停止了，不会再计算后面的条件")

