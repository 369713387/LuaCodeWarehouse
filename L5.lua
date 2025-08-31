print("-------------多脚本执行---------------")

print("-------------全局变量和局部变量---------------")
global_var1 = 10
local local_var = 0
for i = 1, 10 do
    local local_var = 30
    local_var = local_var + i
    print("local_var:" .. local_var)
end
print("local_var:" .. local_var)

print("-------------脚本加载---------------")
local local_var2 = require("L5_require")
print(local_var2)

print("-------------脚本卸载---------------")
print("package.loaded[\"L5_require\"]:" .. tostring(package.loaded["L5_require"]))
package.loaded["L5_require"] = nil
print("package.loaded[\"L5_require\"]:" .. tostring(package.loaded["L5_require"]))

print("-------------大G表---------------")
for key, value in pairs(_G) do
    print(key,value)
end