local serverStorage = game:GetService("ServerStorage")
local httpService = game:GetService("HttpService")

local execModule = serverStorage:FindFirstChild("test-exec")

local baseUrl = "http://localhost:8082"

if execModule then
  -- report test results by POST {baseUrl}/results
  require(execModule)(baseUrl)
end

httpService:GetAsync(baseUrl .. "/completed-running")
