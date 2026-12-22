

--[[
    Totem Bar bindings
]]
_G["BINDING_NAME_CLICK MultiCastActionButton1:LeftButton"] = "Earth Totems"
_G["BINDING_NAME_CLICK MultiCastActionButton2:LeftButton"] = "Fire Totems"
_G["BINDING_NAME_CLICK MultiCastActionButton3:LeftButton"] = "Water Totems"
_G["BINDING_NAME_CLICK MultiCastActionButton4:LeftButton"] = "Air Totems"



local addonName, addon = ...;



addon.helptipData = {

    --[1] = character summary view
    [1] = {
        {
            text = "Your characters are shown in the list here.",
            buttonStyle = HelpTip.ButtonStyle.Next,
            targetPoint = HelpTip.Point.TopEdgeCenter,
        },
        {
            text = "You can filter the list by faction, class or profession.",
            buttonStyle = HelpTip.ButtonStyle.Next,
            targetPoint = HelpTip.Point.LeftEdgeCenter,
        },
        {
            text = "Character professions will show here. Your profession skill level will be shown as a status bar.",
            buttonStyle = HelpTip.ButtonStyle.Next,
            targetPoint = HelpTip.Point.TopEdgeCenter,
            offsetX = 120,
            offsetY = -5
        },
        {
            text = "This section shows where your character is, how much gold they have and when that character was last logged in.",
            buttonStyle = HelpTip.ButtonStyle.Okay,
            targetPoint = HelpTip.Point.TopEdgeCenter,
            offsetX = -130,
            offsetY = -15
        },
    },

    [2] = {
        {
            text = "Select a profession to view recipes.",
            buttonStyle = HelpTip.ButtonStyle.Next,
            targetPoint = HelpTip.Point.TopEdgeCenter,
        },
        {
            text = "You can also search for recipes.",
            buttonStyle = HelpTip.ButtonStyle.Next,
            targetPoint = HelpTip.Point.RightEdgeCenter,
        },
        {
            text = "Recipes will be listed here. Select a recipe to view its schematic.",
            buttonStyle = HelpTip.ButtonStyle.Next,
            targetPoint = HelpTip.Point.LeftEdgeCenter,
        },
        {
            text = "Recipe schematic information will show here.",
            buttonStyle = HelpTip.ButtonStyle.Next,
            targetPoint = HelpTip.Point.TopEdgeCenter,
        },
        {
            text = "You can |cff66BBFFRight Click|r to send the reagents costs to the guild chat.",
            buttonStyle = HelpTip.ButtonStyle.Okay,
            targetPoint = HelpTip.Point.RightEdgeCenter,
            offsetY = 180,
            offsetX = -660,
        },
        {
            text = "If you have the addon |cff66BBFFAuctionator|r you'll see the reagent cost listed here.",
            buttonStyle = HelpTip.ButtonStyle.Okay,
            targetPoint = HelpTip.Point.LeftEdgeCenter,
            offsetY = 35,
            offsetX = 610,
        },
        {
            text = "You can change the quantity to craft here, the reagent list will update automatically.",
            buttonStyle = HelpTip.ButtonStyle.Okay,
            targetPoint = HelpTip.Point.Center,
            offsetX = -75,
            offsetY = 20,
        },
    },

    [3] = {
        {
            text = "Characters who whisper you will show here",
            buttonStyle = HelpTip.ButtonStyle.Next,
            targetPoint = HelpTip.Point.TopEdgeCenter,
        },
        {
            text = "The whisper history between you and the other character will show here. If you whispered them from different characters (alts), the alt name will show above the message.",
            buttonStyle = HelpTip.ButtonStyle.Next,
            targetPoint = HelpTip.Point.TopEdgeCenter,
        },
        {
            text = "You can write your whisper message here. It'll be sent to the character currently showing in the chat history.",
            buttonStyle = HelpTip.ButtonStyle.Okay,
            targetPoint = HelpTip.Point.RightEdgeCenter,
        }
    },
    
    [4] = {

    },

    [5] = {
        {
            text = "You can record interactions with other players by right clicking their Unit Frame and selecting 'New Interaction'.\n\nYou can record mulitple interactions for characters and that history will show here.",
            buttonStyle = HelpTip.ButtonStyle.Okay,
            targetPoint = HelpTip.Point.TopEdgeCenter,
        },
    },
    
    [6] = {
        {
            text = "Click a member to see their profile (requires members to have the addon) only work for online players.",
            buttonStyle = HelpTip.ButtonStyle.Okay,
            targetPoint = HelpTip.Point.TopEdgeCenter,
            offsetY = -20
        },
    }
}