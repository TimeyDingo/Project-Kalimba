function SaveSettings(Settings)
    local file = io.open("Settings.txt", "w")
    if file then
        -- Write each setting in the format key=value
        file:write("XRes=" .. tostring(Settings.XRes) .. "\n")
        file:write("YRes=" .. tostring(Settings.YRes) .. "\n")
        file:write("MSAA=" .. tostring(Settings.MSAA) .. "\n")
        file:write("Fullscreen=" .. tostring(Settings.Fullscreen) .. "\n")
        file:write("FontModRaw=" .. tostring(Settings.FontModRaw) .. "\n")
        file:write("FontModPercent=" .. tostring(Settings.FontModPercent) .. "\n")
        file:write("LineModifier=" .. tostring(Settings.LineModifier) .. "\n")
        file:write("AudioRaw=".. tostring(Settings.NoteSpeedRaw) .. "\n")
        file:write("AudioPercent=".. tostring(Settings.NoteSpeedPercent) .. "\n")
        file:write("TimerBox=".. tostring(Settings.TimerBox) .. "\n")
        file:write("ReducedFlicker=".. tostring(Settings.ReducedFlicker) .. "\n")
        file:write("FontSelected=".. tostring(Settings.FontSelected) .. "\n")
        file:write("Play=".. tostring(Settings.Play) .. "\n")
        file:close() -- Close the file
        return 1 -- Success
    else
        return 0 -- Error
    end
end
function LoadSettingsIO(Settings)
    local file = io.open("Settings.txt", "r")
    if file then
        local line=file:read("*l")
        Settings.XRes=tonumber(line:match("=(.+)"))
        line=file:read("*l")
        Settings.YRes=tonumber(line:match("=(.+)"))
        line=file:read("*l")
        Settings.MSAA=tonumber(line:match("=(.+)"))
        line=file:read("*l")
        Settings.Fullscreen=toboolean(line:match("=(.+)"))
        line=file:read("*l")
        Settings.FontModRaw=tonumber(line:match("=(.+)"))
        line=file:read("*l")
        Settings.FontModPercent=tonumber(line:match("=(.+)"))
        line=file:read("*l")
        Settings.LineModifier=tonumber(line:match("=(.+)"))
        line=file:read("*l")
        Settings.NoteSpeedRaw=tonumber(line:match("=(.+)"))
        line=file:read("*l")
        Settings.NoteSpeedPercent=tostring(line:match("=(.+)"))
        line=file:read("*l")
        Settings.TimerBox=toboolean(line:match("=(.+)"))
        line=file:read("*l")
        Settings.ReducedFlicker=toboolean(line:match("=(.+)"))
        line=file:read("*l")
        Settings.FontSelected=tostring(line:match("=(.+)"))
        line=file:read("*l")
        Settings.Play=toboolean(line:match("=(.+)"))
        file:close()
        return 1 -- Success
    else
        print("Error in LoadSettingsIO, file could not be opened")
        return 0 -- Error: file couldn't be opened
    end
end