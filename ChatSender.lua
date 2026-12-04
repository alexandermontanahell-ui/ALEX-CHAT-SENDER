
-- ALEX HUB | SAFE CHAT SENDER
-- Delta + Rayfield

local Players = game:GetService("Players")
local TextChatService = game:GetService("TextChatService")

local Rayfield = loadstring(game:HttpGet(
    "https://sirius.menu/rayfield"
))()

local Window = Rayfield:CreateWindow({
    Name = "ALEX HUB | CHAT",
    LoadingTitle = "ALEX HUB",
    LoadingSubtitle = "Chat Sender",
    ConfigurationSaving = {Enabled = false},
    Theme = "Default"
})

local Tab = Window:CreateTab("Chat", 4483362458)

local Message = "ALEX CHAT SENDER"
local Running = false

Tab:CreateInput({
    Name = "Enter Message",
    PlaceholderText = "Type your message...",
    RemoveTextAfterFocusLost = false,
    Callback = function(Text)
        Message = Text
    end
})

Tab:CreateToggle({
    Name = "Start Chat Sender",
    CurrentValue = false,
    Callback = function(Value)
        Running = Value

        if not Value then return end

        task.spawn(function()
            for i = 1, 100000000 do
                if not Running then break end

                local Channels = TextChatService:FindFirstChild("TextChannels")
                local General = Channels and Channels:FindFirstChild("RBXGeneral")

                if General and Message ~= "" then
                    pcall(function()
                        General:SendAsync(Message)
                    end)
                end

                task.wait(0)
            end

            Running = false
        end)
    end
})

Rayfield:Notify({
    Title = "ALEX HUB",
    Content = "Chat Sender Loaded!",
    Duration = 0
})
