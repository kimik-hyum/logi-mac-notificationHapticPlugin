tell application "System Events"
    tell process "NotificationCenter"
        try
            if (count of windows) > 0 then
                set allElements to entire contents of window 1
                repeat with uiItem in allElements
                    try
                        perform action "AXPress" of uiItem
                    end try
                end repeat
            end if
        end try
    end tell
end tell
