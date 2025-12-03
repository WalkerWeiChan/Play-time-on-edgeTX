--[[
用于正点报时
使用方法
1.把脚本放在SD卡的SCRIPTS\FUNCTIONS目录下
2.声音文件拷贝到SD卡的SOUNDS\cn目录下
3.在系统设置里把脚本加到全局功能中
--]]


local app_ver = "A01"
local finish_time = "2025.12.03"
local time
local play

--初始化一些变量
local function init()
  play = 0
  print("on time alarm"..app_ver.." at "..finish_time)
  time = getDateTime()
  print("time is now "..time.hour..":"..time.min..":"..time.sec)
end


-- Main
local function run(event)

  time = getDateTime()
  --if time.min == 0 and time.sec == 0 and play == 1 then
  if time.sec == 0 and play == 1 then
  	playFile("00tmnow.wav")
  	if time.hour <= 12 then
  		playFile("00am.wav")
  	else
  		playFile("00pm.wav")
  	end
  	playNumber(time.hour,0)
  	playFile("00hour0.wav")
  	playHaptic(100,100)
  	play = 0
  else if time.sec ~= 0 then
  	play = 1
    end
  end

  return 1
end

return { init=init, run=run }
