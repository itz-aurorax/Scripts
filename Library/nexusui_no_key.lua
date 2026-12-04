local chatgptfr = cloneref or function(service) return service end

local oMgThisTweenServiceIsSoCool = chatgptfr(game:GetService("TweenService"))
local thisInputServiceGoesHard = chatgptfr(game:GetService("UserInputService"))
local runServiceMoreLikeWalkService = chatgptfr(game:GetService("RunService"))
local playersAreNoobs = chatgptfr(game:GetService("Players"))
local textServiceBeLikeText = chatgptfr(game:GetService("TextService"))
local coreGuiMoreLikeBoreGui = chatgptfr(game:GetService("CoreGui"))
local guiServiceIsCool = chatgptfr(game:GetService("GuiService"))
local httpServiceNoCap = chatgptfr(game:GetService("HttpService"))
local lightingServiceLooksClean = chatgptfr(game:GetService("Lighting"))
local contentProviderIsCool = chatgptfr(game:GetService("ContentProvider"))

local superMegaAwesomeLibrary = {}
superMegaAwesomeLibrary.__index = superMegaAwesomeLibrary

local theOneAndOnlyPlayer = playersAreNoobs.LocalPlayer
local mouseGoClickClick = theOneAndOnlyPlayer:GetMouse()

local isMobileUserSadly = thisInputServiceGoesHard.TouchEnabled and not thisInputServiceGoesHard.KeyboardEnabled
local mobileScaleFactor = isMobileUserSadly and 0.7 or 1
local defaultNexusUIFontEnum = Enum.Font.SourceSansSemibold
local defaultNexusUIFontFamily = "rbxasset://fonts/families/SourceSansPro.json"
local defaultNexusDynamicIslandLogo = "https://raw.githubusercontent.com/ryudacatt/assetsfora/main/logo.png"
local defaultNexusNotificationLogo = defaultNexusDynamicIslandLogo
local defaultNexusBackgroundImage = defaultNexusDynamicIslandLogo
local defaultNexusUIClientVersion = "2.0.0"
local nativeRobloxFontDatatype = Font
local capturedNexusUIPcall = pcall
local capturedNexusUITostring = tostring
local capturedNexusUIRawget = rawget
local capturedNexusUIRawset = rawset
local capturedNexusUITask = task
local capturedNexusUITaskSpawn = task and task.spawn or nil
local capturedNexusUITaskWait = task and task.wait or nil
local capturedNexusUIStringByte = string.byte
local capturedNexusUIMathFloor = math.floor

local resolveFirstDefined -- Forward declare func superMegaAwesomeLibrary.new

local function resolveNexusUIFontEnum(weight)
    if weight == Enum.FontWeight.ExtraBold or weight == Enum.FontWeight.Heavy then
        return Enum.Font.GothamBlack
    end
    if weight == Enum.FontWeight.Bold then
        return Enum.Font.GothamBold
    end
    if weight == Enum.FontWeight.Medium then
        return Enum.Font.GothamMedium
    end
    return defaultNexusUIFontEnum
end

local NexusUIFontFaceSupported = false

local function createNexusNativeFontFromFamily(family, weight, style)
    if not nativeRobloxFontDatatype or type(nativeRobloxFontDatatype.new) ~= "function" then
        return nil
    end

    local okFont, nativeFont = pcall(nativeRobloxFontDatatype.new, family, weight, style)
    if okFont then
        return nativeFont
    end

    return nil
end

local function createNexusNativeFontFromEnum(enumFont)
    if not nativeRobloxFontDatatype or type(nativeRobloxFontDatatype.fromEnum) ~= "function" then
        return nil
    end

    local okFont, nativeFont = pcall(nativeRobloxFontDatatype.fromEnum, enumFont)
    if okFont then
        return nativeFont
    end

    return nil
end

local function makeNexusUIFontDescriptor(family, weight, style, enumFont, nativeFont)
    local resolvedWeight = weight or Enum.FontWeight.SemiBold
    local resolvedStyle = style or Enum.FontStyle.Normal
    local resolvedEnumFont = enumFont or resolveNexusUIFontEnum(resolvedWeight)

    return {
        __NexusUIFontDescriptor = true,
        Family = family or defaultNexusUIFontFamily,
        Weight = resolvedWeight,
        Style = resolvedStyle,
        EnumFont = resolvedEnumFont,
        NativeFont = nativeFont
    }
end
 
local function isNexusUIFontDescriptor(value)
    return type(value) == "table" and value.__NexusUIFontDescriptor == true
end

local function getFallbackNexusUIFont(value, fallbackEnum)
    if isNexusUIFontDescriptor(value) then
        return value.EnumFont or fallbackEnum or defaultNexusUIFontEnum
    end
    return fallbackEnum or defaultNexusUIFontEnum
end

local function applyNexusUIFont(instance, value, fallbackEnum)
    if not instance or not (instance:IsA("TextLabel") or instance:IsA("TextButton") or instance:IsA("TextBox")) then
        return false
    end

    local nativeFont = nil
    if isNexusUIFontDescriptor(value) then
        nativeFont = value.NativeFont
    elseif typeof(value) == "Font" then
        nativeFont = value
    end

    if nativeFont ~= nil then
        local okNative = pcall(function()
            instance.FontFace = nativeFont
        end)
        if okNative then
            NexusUIFontFaceSupported = true
            return true
        end
    end

    pcall(function()
        instance.Font = getFallbackNexusUIFont(value, fallbackEnum)
    end)

    return false
end

local Font = {
    new = function(family, weight, style)
        family = family or defaultNexusUIFontFamily
        weight = weight or Enum.FontWeight.SemiBold
        style = style or Enum.FontStyle.Normal
        local fallbackEnum = resolveNexusUIFontEnum(weight)
        local nativeFont = createNexusNativeFontFromFamily(family, weight, style) or createNexusNativeFontFromEnum(fallbackEnum)
        return makeNexusUIFontDescriptor(family, weight, style, fallbackEnum, nativeFont)
    end,
    fromEnum = function(enumFont)
        enumFont = enumFont or defaultNexusUIFontEnum
        local nativeFont = createNexusNativeFontFromEnum(enumFont)
        return makeNexusUIFontDescriptor(defaultNexusUIFontFamily, Enum.FontWeight.SemiBold, Enum.FontStyle.Normal, enumFont, nativeFont)
    end
}

local function makeThingExist(className, properties)
    local whatWeJustMade = Instance.new(className)
    for property, value in pairs(properties) do
        if property ~= "Parent" then
            if property == "FontFace" then
                applyNexusUIFont(whatWeJustMade, value)
            else
                pcall(function()
                    whatWeJustMade[property] = value
                end)
            end
        end
    end
    if properties.Parent then
        whatWeJustMade.Parent = properties.Parent
    end
    return whatWeJustMade
end

local function smoothMoveGoWoosh(instance, properties, duration, easingStyle, easingDirection)
    local tweenInfoYay = TweenInfo.new(duration or 0.22, easingStyle or Enum.EasingStyle.Quint, easingDirection or Enum.EasingDirection.Out)
    local tweenGoVroom = oMgThisTweenServiceIsSoCool:Create(instance, tweenInfoYay, properties)
    tweenGoVroom:Play()
    return tweenGoVroom
end
-- Creds to luke
local springSleepOffsetSqLimit = (1 / 3840) ^ 2
local springSleepVelocitySqLimit = 1e-4
local springEpsilon = 1e-5
local springPi = math.pi
local springStates = setmetatable({}, {__mode = "k"})

local function getSpringMagnitudeSq(vectorValues)
    local total = 0
    for _, value in ipairs(vectorValues) do
        total = total + value ^ 2
    end
    return total
end

local function getSpringDistanceSq(vector0, vector1)
    local total = 0
    for index, value in ipairs(vector0) do
        total = total + (vector1[index] - value) ^ 2
    end
    return total
end

local LinearSpring = {}
LinearSpring.__index = LinearSpring

function LinearSpring.new(dampingRatio, frequency, positionValue, typeMetadata, rawTarget)
    local intermediatePosition = typeMetadata.toIntermediate(positionValue)
    return setmetatable({
        d = dampingRatio,
        f = frequency,
        g = intermediatePosition,
        p = intermediatePosition,
        v = table.create(#intermediatePosition, 0),
        typedat = typeMetadata,
        rawTarget = rawTarget
    }, LinearSpring)
end

function LinearSpring:setGoal(goal)
    self.rawTarget = goal
    self.g = self.typedat.toIntermediate(goal)
end

function LinearSpring:canSleep()
    return getSpringMagnitudeSq(self.v) <= springSleepVelocitySqLimit
        and getSpringDistanceSq(self.p, self.g) <= springSleepOffsetSqLimit
end

function LinearSpring:step(dt)
    local dampingRatio = self.d
    local angularFrequency = self.f * 2 * springPi
    local goal = self.g
    local position = self.p
    local velocity = self.v

    if dampingRatio == 1 then
        local q = math.exp(-angularFrequency * dt)
        local w = dt * q
        local c0 = q + w * angularFrequency
        local c2 = q - w * angularFrequency
        local c3 = w * angularFrequency * angularFrequency
        for index = 1, #position do
            local offset = position[index] - goal[index]
            position[index] = offset * c0 + velocity[index] * w + goal[index]
            velocity[index] = velocity[index] * c2 - offset * c3
        end
    elseif dampingRatio < 1 then
        local q = math.exp(-dampingRatio * angularFrequency * dt)
        local c = math.sqrt(1 - dampingRatio * dampingRatio)
        local i = math.cos(dt * angularFrequency * c)
        local j = math.sin(dt * angularFrequency * c)
        local z = c > springEpsilon and (j / c) or (dt * angularFrequency)
        local y = angularFrequency * c > springEpsilon and (j / (angularFrequency * c)) or dt
        for index = 1, #position do
            local offset = position[index] - goal[index]
            position[index] = (offset * (1 + z * dampingRatio) + velocity[index] * y) * q + goal[index]
            velocity[index] = (velocity[index] * (1 - z * dampingRatio) - offset * (z * angularFrequency)) * q
        end
    else
        local c = math.sqrt(dampingRatio * dampingRatio - 1)
        local r1 = -angularFrequency * (dampingRatio - c)
        local r2 = -angularFrequency * (dampingRatio + c)
        local ec1 = math.exp(r1 * dt)
        local ec2 = math.exp(r2 * dt)
        for index = 1, #position do
            local offset = position[index] - goal[index]
            local coefficient2 = (velocity[index] - offset * r1) / (2 * angularFrequency * c)
            local coefficient1 = ec1 * (offset - coefficient2)
            position[index] = coefficient1 + coefficient2 * ec2 + goal[index]
            velocity[index] = coefficient1 * r1 + coefficient2 * ec2 * r2
        end
    end

    return self.typedat.fromIntermediate(position)
end

local springTypeMetadata = {
    number = {
        springType = LinearSpring.new,
        toIntermediate = function(value)
            return {value}
        end,
        fromIntermediate = function(value)
            return value[1]
        end
    },
    UDim2 = {
        springType = LinearSpring.new,
        toIntermediate = function(value)
            return {value.X.Scale, value.X.Offset, value.Y.Scale, value.Y.Offset}
        end,
        fromIntermediate = function(value)
            return UDim2.new(value[1], value[2], value[3], value[4])
        end
    },
    Vector2 = {
        springType = LinearSpring.new,
        toIntermediate = function(value)
            return {value.X, value.Y}
        end,
        fromIntermediate = function(value)
            return Vector2.new(value[1], value[2])
        end
    },
    Vector3 = {
        springType = LinearSpring.new,
        toIntermediate = function(value)
            return {value.X, value.Y, value.Z}
        end,
        fromIntermediate = function(value)
            return Vector3.new(value[1], value[2], value[3])
        end
    },
    Color3 = {
        springType = LinearSpring.new,
        toIntermediate = function(value)
            return {value.R, value.G, value.B}
        end,
        fromIntermediate = function(value)
            return Color3.new(value[1], value[2], value[3])
        end
    }
}

local spr = {}

runServiceMoreLikeWalkService.Stepped:Connect(function(_, dt)
    for instance, state in pairs(springStates) do
        local stateValid = true
        for property, spring in pairs(state) do
            local okStep = pcall(function()
                if spring:canSleep() then
                    state[property] = nil
                    instance[property] = spring.rawTarget
                else
                    instance[property] = spring:step(dt)
                end
            end)
            if not okStep then
                state[property] = nil
                stateValid = false
            end
        end
        if not next(state) or not stateValid then
            springStates[instance] = nil
        end
    end
end)

function spr.target(instance, dampingRatio, frequency, properties)
    if not instance or type(properties) ~= "table" then
        return
    end

    local state = springStates[instance] or {}
    springStates[instance] = state

    for property, target in pairs(properties) do
        local typeMeta = springTypeMetadata[typeof(target)]
        if typeMeta then
            local currentValue = instance[property]
            local spring = state[property] or typeMeta.springType(dampingRatio, frequency, currentValue, typeMeta, target)
            state[property] = spring
            spring.d = dampingRatio
            spring.f = frequency
            spring:setGoal(target)
        end
    end
end

function spr.springend(instance, property)
    while springStates[instance] and springStates[instance][property] do
        task.wait()
    end
end

spr.Totallyspringedoff = spr.springend

local function springMoveGoBoing(instance, properties, dampingRatio, frequency)
    spr.target(instance, dampingRatio or 0.88, frequency or 5.2, properties)
end

local function disconnectNexusConnection(conn)
    if conn and typeof(conn) == "RBXScriptConnection" then
        pcall(function()
            if conn.Connected then
                conn:Disconnect()
            end
        end)
    elseif type(conn) == "function" then
        pcall(conn)
    end
end

local function isNexusUIGuiObjectActuallyVisible(guiObject)
    if not guiObject or not guiObject:IsA("GuiObject") then
        return false
    end
    if guiObject.AbsoluteSize.X <= 0 or guiObject.AbsoluteSize.Y <= 0 then
        return false
    end

    local current = guiObject
    while current do
        if current:IsA("GuiObject") and current.Visible == false then
            return false
        end
        if current:IsA("ScreenGui") then
            break
        end
        current = current.Parent
    end

    return true
end

local function makeDraggableCuzWeCan(frame, handle, libraryRef)
    local amIDragging = false
    local activeDragInput
    local whereDidIStart
    local whereWasIBefore
    local targetDragPosition = frame.Position
    local dragLerpSpeed = isMobileUserSadly and 18 or 22
    local renderDragConn
    
    handle = handle or frame

    local function stopDragLoop()
        disconnectNexusConnection(renderDragConn)
        renderDragConn = nil
    end

    local function ensureDragLoop()
        if renderDragConn and renderDragConn.Connected then
            return
        end
        renderDragConn = runServiceMoreLikeWalkService.RenderStepped:Connect(function(dt)
            if not frame or not frame.Parent then
                stopDragLoop()
                return
            end
            local currentPos = frame.Position
            local goalPos = targetDragPosition
            local offsetDelta = math.abs(goalPos.X.Offset - currentPos.X.Offset) + math.abs(goalPos.Y.Offset - currentPos.Y.Offset)
            if offsetDelta <= 0.1 then
                if currentPos ~= goalPos then
                    frame.Position = goalPos
                end
                if not amIDragging then
                    stopDragLoop()
                end
                return
            end
            local alpha = math.clamp(1 - math.exp(-dragLerpSpeed * dt), 0, 0.45)
            frame.Position = currentPos:Lerp(goalPos, alpha)
        end)
        if libraryRef and type(libraryRef._TrackConnection) == "function" then
            libraryRef:_TrackConnection(renderDragConn)
        end
    end
    
    local function updateTargetPositionYay(input)
        local howMuchDidIMove = input.Position - whereDidIStart
        targetDragPosition = UDim2.new(
            whereWasIBefore.X.Scale,
            whereWasIBefore.X.Offset + howMuchDidIMove.X,
            whereWasIBefore.Y.Scale,
            whereWasIBefore.Y.Offset + howMuchDidIMove.Y
        )
    end
    
    local inputBeganConn = handle.InputBegan:Connect(function(input)
        local isMouse = input.UserInputType == Enum.UserInputType.MouseButton1
        local isTouch = input.UserInputType == Enum.UserInputType.Touch
        if not isMouse and not isTouch then
            return
        end

        amIDragging = true
        activeDragInput = isTouch and input or nil
        whereDidIStart = input.Position
        whereWasIBefore = frame.Position
        targetDragPosition = frame.Position
        ensureDragLoop()
        
        local inputEndConn
        inputEndConn = input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                if frame and frame.Parent then
                    frame.Position = targetDragPosition
                end
                amIDragging = false
                activeDragInput = nil
                stopDragLoop()
                if inputEndConn then
                    inputEndConn:Disconnect()
                    inputEndConn = nil
                end
            end
        end)
        if libraryRef and type(libraryRef._TrackConnection) == "function" then
            libraryRef:_TrackConnection(inputEndConn)
        end
    end)
    
    local userInputChangedConn = thisInputServiceGoesHard.InputChanged:Connect(function(input)
        if not amIDragging then
            return
        end
        if input.UserInputType == Enum.UserInputType.MouseMovement then
            updateTargetPositionYay(input)
        elseif input.UserInputType == Enum.UserInputType.Touch and (activeDragInput == nil or input == activeDragInput) then
            updateTargetPositionYay(input)
        end
    end)

    if libraryRef and type(libraryRef._TrackConnection) == "function" then
        libraryRef:_TrackConnection(inputBeganConn)
        libraryRef:_TrackConnection(userInputChangedConn)
    end
end

local function startFloatingPositionTracker(libraryRef, anchorInstance, updateFn)
    if type(updateFn) ~= "function" or not anchorInstance then
        return nil
    end

    local active = true
    local connections = {}

    local function bindSignal(instance, propertyName)
        if not instance then
            return
        end
        table.insert(connections, libraryRef:_TrackConnection(instance:GetPropertyChangedSignal(propertyName):Connect(updateFn)))
    end

    bindSignal(anchorInstance, "AbsolutePosition")
    bindSignal(anchorInstance, "AbsoluteSize")
    table.insert(connections, libraryRef:_TrackConnection(anchorInstance.AncestryChanged:Connect(updateFn)))

    if libraryRef and libraryRef.screenGuiYay then
        bindSignal(libraryRef.screenGuiYay, "AbsoluteSize")
    end

    updateFn()

    return function()
        if not active then
            return
        end
        active = false
        for i = #connections, 1, -1 do
            disconnectNexusConnection(connections[i])
            connections[i] = nil
        end
    end
end

local function attachNexusUIScrollbar(libraryRef, scrollFrame, parentInstance, options)
    if not libraryRef or not scrollFrame or not parentInstance then
        return nil
    end

    options = options or {}

    local trackWidth = math.max(4, math.floor((options.TrackWidth or (6 * mobileScaleFactor)) + 0.5))
    local thumbWidth = math.max(2, math.min(trackWidth - 1, math.floor((options.ThumbWidth or (3 * mobileScaleFactor)) + 0.5)))
    local edgeInset = math.max(1, math.floor((options.EdgeInset or (2 * mobileScaleFactor)) + 0.5))
    local verticalInset = math.max(2, math.floor((options.VerticalInset or (4 * mobileScaleFactor)) + 0.5))
    local minThumbHeight = math.max(18, math.floor((options.MinThumbHeight or (26 * mobileScaleFactor)) + 0.5))
    local idleThumbHeight = math.max(minThumbHeight, math.floor((options.IdleThumbHeight or (42 * mobileScaleFactor)) + 0.5))
    local alwaysShowTrack = options.AlwaysShowTrack == true
    local zIndex = options.ZIndex or ((scrollFrame.ZIndex or 1) + 2)

    local trackFrame = makeThingExist("Frame", {
        Name = "NexusUIScrollbarTrack",
        BackgroundColor3 = Color3.fromRGB(11, 11, 14),
        BackgroundTransparency = 0.12,
        BorderSizePixel = 0,
        Visible = false,
        ZIndex = zIndex,
        Parent = parentInstance
    })
    makeThingExist("UICorner", {CornerRadius = UDim.new(1, 0), Parent = trackFrame})

    local thumbFrame = makeThingExist("Frame", {
        Name = "NexusUIScrollbarThumb",
        AnchorPoint = Vector2.new(0.5, 0),
        BackgroundColor3 = libraryRef.config.AccentColor,
        BorderSizePixel = 0,
        Position = UDim2.new(0.5, 0, 0, 0),
        Size = UDim2.new(0, thumbWidth, 0, minThumbHeight),
        ZIndex = zIndex + 1,
        Parent = trackFrame
    })
    makeThingExist("UICorner", {CornerRadius = UDim.new(1, 0), Parent = thumbFrame})

    local function resolveCanvasHeight()
        local canvasHeight = math.max(scrollFrame.CanvasSize.Y.Offset, 0)
        local okAbsoluteCanvas, absoluteCanvasSize = pcall(function()
            return scrollFrame.AbsoluteCanvasSize
        end)
        if okAbsoluteCanvas and typeof(absoluteCanvasSize) == "Vector2" then
            canvasHeight = math.max(canvasHeight, absoluteCanvasSize.Y)
        end
        return canvasHeight
    end

    local function updateScrollbar()
        if libraryRef._destroyed or not scrollFrame.Parent or not parentInstance.Parent or not trackFrame.Parent then
            return false
        end

        local frameSize = scrollFrame.AbsoluteSize
        local windowHeight = frameSize.Y
        local frameVisible = scrollFrame.Visible and frameSize.X > 0 and frameSize.Y > 0
        local canvasHeight = math.max(resolveCanvasHeight(), windowHeight)
        local canScroll = frameVisible and canvasHeight > (windowHeight + 1)

        if not frameVisible then
            trackFrame.Visible = false
            thumbFrame.Visible = false
            return true
        end

        local parentAbsolute = parentInstance.AbsolutePosition
        local frameAbsolute = scrollFrame.AbsolutePosition
        local trackHeight = math.max(0, frameSize.Y - (verticalInset * 2))
        if trackHeight <= 2 then
            trackFrame.Visible = false
            return true
        end
        local trackX = math.floor((frameAbsolute.X - parentAbsolute.X) + frameSize.X - trackWidth - edgeInset + 0.5)
        local trackY = math.floor((frameAbsolute.Y - parentAbsolute.Y) + verticalInset + 0.5)

        trackFrame.Visible = true
        trackFrame.Position = UDim2.fromOffset(trackX, trackY)
        trackFrame.Size = UDim2.fromOffset(trackWidth, math.floor(trackHeight + 0.5))
        trackFrame.BackgroundColor3 = Color3.fromRGB(11, 11, 14)
        thumbFrame.BackgroundColor3 = libraryRef.config.AccentColor

        if not canScroll then
            trackFrame.Visible = alwaysShowTrack
            thumbFrame.Visible = alwaysShowTrack
            if alwaysShowTrack then
                local restingThumbHeight = math.min(idleThumbHeight, trackHeight)
                thumbFrame.Size = UDim2.fromOffset(thumbWidth, math.floor(restingThumbHeight + 0.5))
                thumbFrame.Position = UDim2.fromOffset(math.floor(trackWidth * 0.5 + 0.5), math.floor(math.max(0, (trackHeight - restingThumbHeight) * 0.08) + 0.5))
            end
            return true
        end

        thumbFrame.Visible = true
        local minimumThumbHeight = math.min(minThumbHeight, trackHeight)
        local thumbHeight = math.clamp((windowHeight / canvasHeight) * trackHeight, minimumThumbHeight, trackHeight)
        local maxScroll = math.max(canvasHeight - windowHeight, 0)
        local scrollRatio = maxScroll > 0 and math.clamp(scrollFrame.CanvasPosition.Y / maxScroll, 0, 1) or 0
        local thumbTravel = math.max(trackHeight - thumbHeight, 0)

        thumbFrame.Size = UDim2.fromOffset(thumbWidth, math.floor(thumbHeight + 0.5))
        thumbFrame.Position = UDim2.fromOffset(math.floor(trackWidth * 0.5 + 0.5), math.floor((thumbTravel * scrollRatio) + 0.5))

        return true
    end

    local function bindProperty(propertyName)
        local okSignal, signal = pcall(function()
            return scrollFrame:GetPropertyChangedSignal(propertyName)
        end)
        if okSignal and signal then
            libraryRef:_TrackConnection(signal:Connect(updateScrollbar))
        end
    end

    bindProperty("CanvasPosition")
    bindProperty("CanvasSize")
    bindProperty("AbsoluteSize")
    bindProperty("AbsoluteCanvasSize")
    bindProperty("Visible")

    local stopFloatingTracker = startFloatingPositionTracker(libraryRef, scrollFrame, updateScrollbar)
    if stopFloatingTracker then
        libraryRef:_TrackConnection(stopFloatingTracker)
    end

    if type(libraryRef._scrollbarRefreshers) == "table" then
        table.insert(libraryRef._scrollbarRefreshers, updateScrollbar)
    end

    updateScrollbar()

    return {
        Track = trackFrame,
        Thumb = thumbFrame,
        Refresh = updateScrollbar
    }
end

local function getPlayerAvatarCuzTheyreBeautiful(userId)
    local didItWork, whatWeGot = pcall(function()
        return playersAreNoobs:GetUserThumbnailAsync(userId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size420x420)
    end)
    if didItWork then
        return whatWeGot
    end
    return "rbxassetid://135756197673563"
end

local function resolveAvatar3DUserIdFromRobloxEndpoint(defaultUserId)
    local fallbackUserId = tonumber(defaultUserId) or 1
    local endpoint = "https://thumbnails.roblox.com/v1/users/avatar-3d?userId=" .. tostring(fallbackUserId)

    local okBody, rawBody = pcall(function()
        return game:HttpGet(endpoint)
    end)
    if not okBody or type(rawBody) ~= "string" or rawBody == "" then
        return fallbackUserId, nil
    end

    local okDecode, payload = pcall(function()
        return httpServiceNoCap:JSONDecode(rawBody)
    end)
    if not okDecode or type(payload) ~= "table" then
        return fallbackUserId, nil
    end

    local resolvedUserId = tonumber(payload.targetId) or tonumber(payload.userId) or fallbackUserId
    local imageUrl = type(payload.imageUrl) == "string" and payload.imageUrl or nil
    return resolvedUserId, imageUrl
end

local function howWideIsThisText(text, textSize, font)
    local textBoundsYay = textServiceBeLikeText:GetTextSize(text, textSize, font or Enum.Font.GothamSemibold, Vector2.new(math.huge, math.huge))
    return textBoundsYay.X
end

local function truncateTextLikeABoss(text, maxWidth, textSize, font)
    local fullWidth = howWideIsThisText(text, textSize, font)
    if fullWidth <= maxWidth then
        return text
    end
    
    local truncated = text
    while howWideIsThisText(truncated .. "...", textSize, font) > maxWidth and #truncated > 0 do
        truncated = truncated:sub(1, -2)
    end
    return truncated .. "..."
end

local function normalizeSearchText(text)
    return string.lower(tostring(text or "")):gsub("^%s+", ""):gsub("%s+$", "")
end

local function compactSearchText(text)
    return normalizeSearchText(text):gsub("[^%w]+", "")
end

local function tokenizeSearchText(text)
    local tokens = {}
    local seen = {}
    for token in normalizeSearchText(text):gmatch("[%w]+") do
        if not seen[token] then
            seen[token] = true
            table.insert(tokens, token)
        end
    end
    return tokens
end

local function buildSearchQueryInfo(query)
    local normalized = normalizeSearchText(query)
    local tokens = tokenizeSearchText(normalized)
    return {
        Normalized = normalized,
        Compact = compactSearchText(normalized),
        Tokens = tokens,
        TokenCount = #tokens
    }
end

local function computeCompactSubsequenceScore(queryCompact, candidateCompact)
    if queryCompact == "" or candidateCompact == "" or #queryCompact > #candidateCompact then
        return 0, false
    end

    local queryIndex = 1
    local startIndex = nil

    for candidateIndex = 1, #candidateCompact do
        if candidateCompact:sub(candidateIndex, candidateIndex) == queryCompact:sub(queryIndex, queryIndex) then
            if startIndex == nil then
                startIndex = candidateIndex
            end
            queryIndex = queryIndex + 1
            if queryIndex > #queryCompact then
                local span = candidateIndex - startIndex + 1
                local extraGap = math.max(0, span - #queryCompact)
                local score = 170 - math.min(90, extraGap * 8) - math.min(36, (startIndex - 1) * 3)
                return math.max(score, 36), true
            end
        end
    end

    return 0, false
end

local function scoreSearchCandidate(queryInfo, candidateText)
    local candidateNormalized = normalizeSearchText(candidateText)
    if candidateNormalized == "" then
        return 0, 0, false
    end

    if queryInfo.Normalized == "" then
        return 1, 0, true
    end

    local candidateCompact = compactSearchText(candidateNormalized)
    local bestScore = 0
    local tokenMatches = 0
    local directIndex = string.find(candidateNormalized, queryInfo.Normalized, 1, true)

    if candidateNormalized == queryInfo.Normalized then
        bestScore = math.max(bestScore, 1240)
    end
    if candidateCompact ~= "" and candidateCompact == queryInfo.Compact and queryInfo.Compact ~= "" then
        bestScore = math.max(bestScore, 1180)
    end
    if directIndex then
        local directScore = directIndex == 1 and 1020 or math.max(660, 890 - ((directIndex - 1) * 22))
        local previousChar = directIndex > 1 and candidateNormalized:sub(directIndex - 1, directIndex - 1) or ""
        if directIndex == 1 or previousChar:match("[^%w]") then
            directScore = directScore + 72
        end
        bestScore = math.max(bestScore, directScore)
    end

    for _, queryToken in ipairs(queryInfo.Tokens) do
        local tokenScore = 0
        for candidateWord in candidateNormalized:gmatch("[%w]+") do
            if candidateWord == queryToken then
                tokenScore = math.max(tokenScore, 250)
            elseif candidateWord:sub(1, #queryToken) == queryToken then
                tokenScore = math.max(tokenScore, 212)
            else
                local tokenIndex = string.find(candidateWord, queryToken, 1, true)
                if tokenIndex then
                    tokenScore = math.max(tokenScore, tokenIndex == 1 and 186 or 146)
                end
            end
        end

        if tokenScore == 0 and candidateCompact ~= "" then
            local fuzzyScore, matched = computeCompactSubsequenceScore(queryToken, candidateCompact)
            if matched then
                tokenScore = math.max(tokenScore, math.max(fuzzyScore - 52, 52))
            end
        end

        if tokenScore > 0 then
            tokenMatches = tokenMatches + 1
            bestScore = math.max(bestScore, tokenScore)
        end
    end

    if tokenMatches > 0 then
        bestScore = bestScore + (tokenMatches * 96)
        if tokenMatches == queryInfo.TokenCount and queryInfo.TokenCount > 1 then
            bestScore = bestScore + 185
        elseif queryInfo.TokenCount > tokenMatches then
            bestScore = bestScore - ((queryInfo.TokenCount - tokenMatches) * 70)
        end
    end

    local fuzzyScore, fuzzyMatched = computeCompactSubsequenceScore(queryInfo.Compact, candidateCompact)
    if fuzzyMatched then
        bestScore = math.max(bestScore, fuzzyScore + (tokenMatches * 44))
    end

    return math.max(bestScore, 0), tokenMatches, bestScore > 0 or fuzzyMatched or directIndex ~= nil
end

local function scoreSearchTermList(queryInfo, termList)
    if queryInfo.Normalized == "" then
        return 1, 0, true
    end

    if type(termList) ~= "table" then
        return 0, 0, false
    end

    local bestScore = 0
    local maxTokenMatches = 0
    local matched = false
    local normalizedTerms = {}

    for _, term in ipairs(termList) do
        local normalized = normalizeSearchText(term)
        if normalized ~= "" then
            table.insert(normalizedTerms, normalized)
            local score, tokenMatches, didMatch = scoreSearchCandidate(queryInfo, normalized)
            if score > bestScore then
                bestScore = score
            end
            if tokenMatches > maxTokenMatches then
                maxTokenMatches = tokenMatches
            end
            matched = matched or didMatch
        end
    end

    if #normalizedTerms > 1 then
        local combinedScore, combinedTokenMatches, combinedMatched = scoreSearchCandidate(queryInfo, table.concat(normalizedTerms, " "))
        combinedScore = combinedScore + math.min(120, #normalizedTerms * 12)
        if combinedScore > bestScore then
            bestScore = combinedScore
        end
        if combinedTokenMatches > maxTokenMatches then
            maxTokenMatches = combinedTokenMatches
        end
        matched = matched or combinedMatched
    end

    return bestScore, maxTokenMatches, matched
end

local function normalizeDropdownOptions(options)
    local normalized = {}
    if type(options) == "table" then
        for _, option in ipairs(options) do
            if option ~= nil then
                table.insert(normalized, option)
            end
        end
    end
    if #normalized == 0 then
        normalized[1] = "None"
    end
    return normalized
end

local function getDropdownOptionsSignature(options)
    if type(options) ~= "table" then
        return "0"
    end
    local count = #options
    if count <= 0 then
        return "0"
    end
    local signaturePieces = table.create and table.create(count + 1, "") or {}
    signaturePieces[1] = tostring(count)
    for index, option in ipairs(options) do
        signaturePieces[index + 1] = tostring(option)
    end
    return table.concat(signaturePieces, "\31")
end

local function getNumberDecimalPlaces(value)
    if type(value) ~= "number" then
        return 0
    end
    local valueString = tostring(value)
    local decimalPart = valueString:match("%.(%d+)")
    if decimalPart then
        return #decimalPart
    end
    local exponentPart = valueString:match("[eE]([%+%-]?%d+)")
    if exponentPart then
        local exponent = tonumber(exponentPart) or 0
        if exponent < 0 then
            return -exponent
        end
    end
    return 0
end

local function roundToDecimalPlaces(value, decimals)
    if decimals <= 0 then
        if value >= 0 then
            return math.floor(value + 0.5)
        end
        return math.ceil(value - 0.5)
    end
    local factor = 10 ^ decimals
    if value >= 0 then
        return math.floor(value * factor + 0.5) / factor
    end
    return math.ceil(value * factor - 0.5) / factor
end

local function resolveSliderPrecision(minValue, maxValue, increment, defaultValue)
    local precision = 0
    precision = math.max(precision, getNumberDecimalPlaces(minValue))
    precision = math.max(precision, getNumberDecimalPlaces(maxValue))
    precision = math.max(precision, getNumberDecimalPlaces(increment))
    precision = math.max(precision, getNumberDecimalPlaces(defaultValue))
    return math.clamp(precision, 0, 6)
end

local function normalizeSliderValue(value, minValue, maxValue, increment, precision)
    local numericValue = tonumber(value) or minValue
    numericValue = math.clamp(numericValue, minValue, maxValue)
    local normalizedIncrement = math.max(math.abs(tonumber(increment) or 1), 1e-6)
    local steps = math.floor(((numericValue - minValue) / normalizedIncrement) + 0.5)
    local snappedValue = minValue + (steps * normalizedIncrement)
    snappedValue = roundToDecimalPlaces(snappedValue, precision)
    return math.clamp(snappedValue, minValue, maxValue)
end

local function formatSliderValue(value, precision)
    if precision <= 0 then
        return tostring(roundToDecimalPlaces(value, 0))
    end
    local formatted = string.format("%." .. tostring(precision) .. "f", value)
    formatted = formatted:gsub("(%..-)0+$", "%1"):gsub("%.$", "")
    return formatted
end

local function serializeConfigValue(value)
    local valueType = typeof(value)
    if valueType == "Color3" then
        return {
            __type = "Color3",
            r = value.R,
            g = value.G,
            b = value.B
        }
    end
    if valueType == "EnumItem" and value.EnumType == Enum.KeyCode then
        return {
            __type = "KeyCode",
            value = value.Name
        }
    end
    return value
end

local function deserializeConfigValue(value)
    if type(value) ~= "table" or not value.__type then
        return value
    end
    if value.__type == "Color3" and value.r and value.g and value.b then
        return Color3.new(value.r, value.g, value.b)
    end
    if value.__type == "KeyCode" and value.value then
        return Enum.KeyCode[value.value] or Enum.KeyCode.Unknown
    end
    return value
end

local function sanitizeConfigName(name)
    local cleanName = tostring(name or "default")
    cleanName = cleanName:gsub("[\\/:*?\"<>|]", "_")
    cleanName = cleanName:gsub("^%s+", ""):gsub("%s+$", "")
    if cleanName == "" then
        cleanName = "default"
    end
    return cleanName
end

local function getNexusUIConfigFolderPath()
    return "Nexushub/configs"
end

local function getLegacyNexusUIConfigFolderPath()
    return "NexusUIConfigs"
end

local function ensureNexusUIConfigFolder()
    local folder = getNexusUIConfigFolderPath()
    local rootFolder = "Nexushub"

    if makefolder and (not isfolder or not isfolder(rootFolder)) then
        pcall(function()
            makefolder(rootFolder)
        end)
    end

    if isfolder and isfolder(folder) then
        return true, folder
    end

    if makefolder then
        pcall(function()
            makefolder(folder)
        end)
    end

    if isfolder and isfolder(folder) then
        return true, folder
    end

    return false, folder
end

local function getNexusUIConfigFileName(configName)
    return sanitizeConfigName(configName) .. ".pak"
end

local function getWritableNexusUIConfigPath(configName)
    local fileName = getNexusUIConfigFileName(configName)
    local okFolder, folder = ensureNexusUIConfigFolder()
    if okFolder then
        return folder .. "/" .. fileName, true
    end
    return fileName, false
end

local function getReadableNexusUIConfigPaths(configName)
    local fileName = getNexusUIConfigFileName(configName)
    local legacyFileName = sanitizeConfigName(configName) .. ".json"
    local folder = getNexusUIConfigFolderPath()
    local legacyFolder = getLegacyNexusUIConfigFolderPath()
    return {
        folder .. "/" .. fileName,
        folder .. "\\" .. fileName,
        folder .. "/" .. legacyFileName,
        folder .. "\\" .. legacyFileName,
        legacyFolder .. "/" .. fileName,
        legacyFolder .. "\\" .. fileName,
        legacyFolder .. "/" .. legacyFileName,
        legacyFolder .. "\\" .. legacyFileName,
        legacyFileName,
        fileName
    }
end

local function getNexusUIAssetFolderPath()
    return getNexusUIConfigFolderPath() .. "/assetys"
end

local function ensureNexusUIAssetFolder()
    local folder = getNexusUIAssetFolderPath()

    if isfolder and isfolder(folder) then
        return true, folder
    end

    ensureNexusUIConfigFolder()

    if makefolder then
        pcall(function()
            makefolder(folder)
        end)
    end

    if isfolder and isfolder(folder) then
        return true, folder
    end

    return false, folder
end

local function getNexusUIAssetLoader()
    if type(getcustomasset) == "function" then
        return getcustomasset
    end
    if type(getsynasset) == "function" then
        return getsynasset
    end
    if type(syn) == "table" and type(syn.asset) == "function" then
        return syn.asset
    end
    return nil
end

local function getNexusUIRequestFunction()
    if type(request) == "function" then
        return request
    end
    if type(http_request) == "function" then
        return http_request
    end
    if type(syn) == "table" and type(syn.request) == "function" then
        return syn.request
    end
    if type(http) == "table" and type(http.request) == "function" then
        return http.request
    end
    if type(fluxus) == "table" and type(fluxus.request) == "function" then
        return fluxus.request
    end
    return nil
end

local function sanitizeNexusUIAssetName(name)
    local sanitized = tostring(name or "background")
    sanitized = sanitized:gsub("[\\/:*?\"<>|]", "_")
    sanitized = sanitized:gsub("[%c%s]+", "_")
    sanitized = sanitized:gsub("[^%w%._%-]", "_")
    sanitized = sanitized:gsub("_+", "_")
    sanitized = sanitized:gsub("^_+", ""):gsub("_+$", "")
    if sanitized == "" then
        sanitized = "background"
    end
    if #sanitized > 48 then
        sanitized = sanitized:sub(1, 48)
    end
    return sanitized
end

local function hashNexusUIText(text)
    local hash = 0
    local input = tostring(text or "")
    for index = 1, #input do
        hash = (hash * 131 + string.byte(input, index)) % 2147483647
    end
    return string.format("%08x", hash)
end

local function getNexusUIHeaderValue(headers, headerName)
    if type(headers) ~= "table" then
        return nil
    end
    local targetName = string.lower(tostring(headerName or ""))
    for key, value in pairs(headers) do
        if string.lower(tostring(key)) == targetName then
            return value
        end
    end
    return nil
end

local function getNexusUIImageExtension(source, contentType)
    local normalizedSource = tostring(source or "")
    local pathWithoutQuery = normalizedSource:match("^[^%?#]+") or normalizedSource
    local directExtension = pathWithoutQuery:match("%.([%w]+)$")
    if directExtension then
        directExtension = string.lower(directExtension)
        if directExtension == "png" or directExtension == "jpg" or directExtension == "jpeg" or directExtension == "webp" or directExtension == "bmp" or directExtension == "gif" then
            return "." .. directExtension
        end
    end

    local normalizedType = string.lower(tostring(contentType or ""))
    if normalizedType:find("png", 1, true) then
        return ".png"
    end
    if normalizedType:find("jpeg", 1, true) or normalizedType:find("jpg", 1, true) then
        return ".jpg"
    end
    if normalizedType:find("webp", 1, true) then
        return ".webp"
    end
    if normalizedType:find("bmp", 1, true) then
        return ".bmp"
    end
    if normalizedType:find("gif", 1, true) then
        return ".gif"
    end

    return ".png"
end

local function fetchNexusUIRemoteImage(url, headers)
    local requestFn = getNexusUIRequestFunction()
    if requestFn then
        local okResponse, response = pcall(function()
            return requestFn({
                Url = url,
                Method = "GET",
                Headers = type(headers) == "table" and headers or nil
            })
        end)

        if okResponse and type(response) == "table" then
            local statusCode = tonumber(response.StatusCode or response.Status or response.Code or 0) or 0
            local body = response.Body or response.body or response.ResponseBody or response.responseBody
            if statusCode >= 200 and statusCode < 300 and type(body) == "string" and body ~= "" then
                return true, body, response.Headers or response.headers
            end
        end
    end

    local okRequestAsync, requestAsyncResponse = pcall(function()
        return httpServiceNoCap:RequestAsync({
            Url = url,
            Method = "GET",
            Headers = type(headers) == "table" and headers or nil
        })
    end)
    if okRequestAsync and type(requestAsyncResponse) == "table" then
        local statusCode = tonumber(requestAsyncResponse.StatusCode or requestAsyncResponse.Status or requestAsyncResponse.Code or 0) or 0
        local body = requestAsyncResponse.Body or requestAsyncResponse.body or requestAsyncResponse.ResponseBody or requestAsyncResponse.responseBody
        local success = requestAsyncResponse.Success
        if ((success == true) or (success == nil and statusCode >= 200 and statusCode < 300))
            and type(body) == "string" and body ~= "" then
            return true, body, requestAsyncResponse.Headers or requestAsyncResponse.headers
        end
    end

    local okHttpServiceGet, httpServiceBody = pcall(function()
        return httpServiceNoCap:GetAsync(url, false, type(headers) == "table" and headers or nil)
    end)
    if okHttpServiceGet and type(httpServiceBody) == "string" and httpServiceBody ~= "" then
        return true, httpServiceBody, nil
    end

    local okHttpGet, body = pcall(function()
        return game:HttpGet(url)
    end)
    if okHttpGet and type(body) == "string" and body ~= "" then
        return true, body, nil
    end

    return false, nil, "Failed to download image body."
end

local function normalizeNexusUIBackgroundImageSource(source)
    if source == nil then
        return ""
    end
    if type(source) == "number" then
        local rounded = math.floor(source + 0.5)
        if rounded > 0 then
            return "rbxassetid://" .. tostring(rounded)
        end
        return ""
    end

    local normalized = tostring(source)
    normalized = normalized:gsub("^%s+", ""):gsub("%s+$", "")
    if normalized == "" then
        return ""
    end
    if normalized:match("^%d+$") then
        return "rbxassetid://" .. normalized
    end
    return normalized
end

local function resolveNexusUIBackgroundImageSource(source, headers)
    local normalizedSource = normalizeNexusUIBackgroundImageSource(source)
    local result = {
        Source = normalizedSource,
        ResolvedImage = "",
        LocalPath = nil,
        IsCustomAsset = false,
        Error = nil
    }

    if normalizedSource == "" then
        return result
    end

    if normalizedSource:match("^rbxassetid://") or normalizedSource:match("^rbxasset://") then
        result.ResolvedImage = normalizedSource
        return result
    end

    local assetLoader = getNexusUIAssetLoader()

    if isfile then
        local okExists, exists = pcall(function()
            return isfile(normalizedSource)
        end)
        if okExists and exists then
            if assetLoader then
                local okAsset, assetId = pcall(assetLoader, normalizedSource)
                if okAsset and type(assetId) == "string" then
                    result.ResolvedImage = assetId
                    result.LocalPath = normalizedSource
                    result.IsCustomAsset = true
                    return result
                end
                result.Error = "Failed to load custom asset: " .. tostring(assetId)
                return result
            end
            result.Error = "Custom asset loader is unavailable in this executor."
            return result
        end
    end

    if normalizedSource:match("^https?://") then
        if not writefile then
            result.Error = "writefile API is unavailable in this executor."
            return result
        end
        if not assetLoader then
            result.Error = "Custom asset loader is unavailable in this executor."
            return result
        end

        local okAssetFolder, assetFolder = ensureNexusUIAssetFolder()
        if not okAssetFolder then
            result.Error = "Failed to create asset cache folder."
            return result
        end

        local sourceStem = normalizedSource:match("/([^/%?#]+)") or "background"
        sourceStem = sourceStem:gsub("%.[%w]+$", "")
        sourceStem = sanitizeNexusUIAssetName(sourceStem)

        local cachedExtension = getNexusUIImageExtension(normalizedSource, nil)
        local cachedPath = assetFolder .. "/" .. sourceStem .. "_" .. hashNexusUIText(normalizedSource) .. cachedExtension

        local hasCachedFile = false
        if isfile then
            local okCached, cachedExists = pcall(function()
                return isfile(cachedPath)
            end)
            hasCachedFile = okCached and cachedExists == true
        end

        if not hasCachedFile then
            local okFetch, body, headersOrError = fetchNexusUIRemoteImage(normalizedSource, headers)
            if not okFetch or type(body) ~= "string" or body == "" then
                result.Error = tostring(headersOrError or "Unknown download failure.")
                return result
            end

            local resolvedExtension = getNexusUIImageExtension(normalizedSource, getNexusUIHeaderValue(headersOrError, "Content-Type"))
            if resolvedExtension ~= cachedExtension then
                cachedExtension = resolvedExtension
                cachedPath = assetFolder .. "/" .. sourceStem .. "_" .. hashNexusUIText(normalizedSource) .. cachedExtension
            end

            local okWrite, errWrite = pcall(function()
                writefile(cachedPath, body)
            end)
            if not okWrite then
                result.Error = "Failed to cache downloaded image: " .. tostring(errWrite)
                return result
            end
        end

        local okAsset, assetId = pcall(assetLoader, cachedPath)
        if okAsset and type(assetId) == "string" then
            result.ResolvedImage = assetId
            result.LocalPath = cachedPath
            result.IsCustomAsset = true
            return result
        end

        result.Error = "Failed to register cached image as a Roblox asset."
        return result
    end

    result.ResolvedImage = normalizedSource
    return result
end

local function resolveNexusUIRelativeUrl(baseUrl, maybeRelativeUrl)
    local candidate = tostring(maybeRelativeUrl or "")
    if candidate == "" then
        return ""
    end
    if candidate:match("^https?://") then
        return candidate
    end

    local origin = tostring(baseUrl or ""):match("^(https?://[^/]+)")
    if candidate:sub(1, 1) == "/" and origin then
        return origin .. candidate
    end

    local baseDirectory = tostring(baseUrl or ""):match("^(.*[/\\])") or tostring(baseUrl or "")
    return baseDirectory .. candidate
end

local function appendNexusUIQueryValue(url, key, value)
    local normalizedUrl = tostring(url or "")
    if normalizedUrl == "" or not normalizedUrl:match("^https?://") then
        return normalizedUrl
    end
    if value == nil or value == "" then
        return normalizedUrl
    end
    local queryKey = tostring(key or "")
    if queryKey == "" then
        return normalizedUrl
    end
    if normalizedUrl:find("[?&]" .. queryKey .. "=", 1, false) then
        return normalizedUrl
    end
    local separator = normalizedUrl:find("?", 1, true) and "&" or "?"
    return normalizedUrl .. separator .. queryKey .. "=" .. httpServiceNoCap:UrlEncode(tostring(value or ""))
end

local function loadNexusUIJsonDocument(source, headers)
    if type(source) == "table" then
        return true, source
    end

    local normalizedSource = tostring(source or ""):gsub("^%s+", ""):gsub("%s+$", "")
    if normalizedSource == "" then
        return false, "JSON source is empty."
    end

    local body = nil
    if normalizedSource:match("^https?://") then
        local okFetch, fetchedBody, fetchError = fetchNexusUIRemoteImage(normalizedSource, headers)
        if not okFetch or type(fetchedBody) ~= "string" or fetchedBody == "" then
            return false, "Failed to fetch JSON: " .. tostring(fetchError)
        end
        body = fetchedBody
    else
        if type(readfile) ~= "function" then
            return false, "readfile API is unavailable."
        end
        local okRead, fileBody = pcall(function()
            return readfile(normalizedSource)
        end)
        if not okRead or type(fileBody) ~= "string" or fileBody == "" then
            return false, "Failed to read JSON source: " .. normalizedSource
        end
        body = fileBody
    end

    local okDecode, decoded = pcall(function()
        return httpServiceNoCap:JSONDecode(body)
    end)
    if not okDecode or type(decoded) ~= "table" then
        return false, "JSON source is invalid."
    end

    return true, decoded
end

local NexusUIRuntimeInstanceKey = "__NEXUS_UI_ACTIVE_LIBRARY"
local LegacyNexusUIRuntimeInstanceKey = "__Nexus_UI_ACTIVE_LIBRARY"
local NexusUIScreenGuiName = "NexusUIRoot"
local LegacyNexusUIScreenGuiName = "v0rtexdBestUIEver"

local function getNexusUISharedEnvironment()
    if type(getgenv) == "function" then
        local okEnv, sharedEnv = pcall(getgenv)
        if okEnv and type(sharedEnv) == "table" then
            return sharedEnv
        end
    end
    return _G
end

local function destroyExistingNexusUIScreenGuis()
    local roots = {}
    local seenRoots = {}

    local function addRoot(root)
        if not root or seenRoots[root] then
            return
        end
        seenRoots[root] = true
        table.insert(roots, root)
    end

    addRoot(coreGuiMoreLikeBoreGui)

    if type(gethui) == "function" then
        local okHui, huiRoot = pcall(gethui)
        if okHui then
            addRoot(huiRoot)
        end
    end

    if theOneAndOnlyPlayer then
        local okPlayerGui, playerGui = pcall(function()
            return theOneAndOnlyPlayer:FindFirstChild("PlayerGui")
        end)
        if okPlayerGui then
            addRoot(playerGui)
        end
    end

    for _, root in ipairs(roots) do
        local okChildren, children = pcall(function()
            return root:GetChildren()
        end)
        if okChildren and type(children) == "table" then
            for _, child in ipairs(children) do
                if child and child:IsA("ScreenGui") and (child.Name == NexusUIScreenGuiName or child.Name == LegacyNexusUIScreenGuiName) then
                    pcall(function()
                        child:Destroy()
                    end)
                end
            end
        end
    end
end

local function cleanupPreviousNexusUIInstance()
    local sharedEnv = getNexusUISharedEnvironment()
    local previousInstance = rawget(sharedEnv, NexusUIRuntimeInstanceKey) or rawget(sharedEnv, LegacyNexusUIRuntimeInstanceKey)
    if previousInstance and type(previousInstance) == "table" and type(previousInstance.Destroy) == "function" then
        pcall(function()
            previousInstance:Destroy()
        end)
    end
    rawset(sharedEnv, NexusUIRuntimeInstanceKey, nil)
    rawset(sharedEnv, LegacyNexusUIRuntimeInstanceKey, nil)
    destroyExistingNexusUIScreenGuis()
end

local function cloneNexusUITable(source)
    local cloned = {}
    if type(source) ~= "table" then
        return cloned
    end
    for key, value in pairs(source) do
        cloned[key] = value
    end
    return cloned
end

local function mergeIntoNexusUITable(target, source)
    if type(target) ~= "table" or type(source) ~= "table" then
        return target
    end
    for key, value in pairs(source) do
        target[key] = value
    end
    return target
end

function superMegaAwesomeLibrary.SetClientVersion(clientVersion)
    local sharedEnv = getNexusUISharedEnvironment()
    local normalized = tostring(clientVersion or defaultNexusUIClientVersion):gsub("^%s+", ""):gsub("%s+$", "")
    if normalized == "" then
        normalized = defaultNexusUIClientVersion
    end
    rawset(sharedEnv, "NexusUIClientVersion", normalized)
    rawset(sharedEnv, "NexusUIVersion", normalized)
    return normalized
end

function superMegaAwesomeLibrary.SetClientProduct(clientProduct, scriptId)
    local sharedEnv = getNexusUISharedEnvironment()
    local normalizedProduct = tostring(clientProduct or "ui_v2"):gsub("^%s+", ""):gsub("%s+$", "")
    local normalizedScriptId = tostring(scriptId or normalizedProduct):gsub("^%s+", ""):gsub("%s+$", "")
    if normalizedProduct == "" then
        normalizedProduct = "ui_v2"
    end
    if normalizedScriptId == "" then
        normalizedScriptId = normalizedProduct
    end
    rawset(sharedEnv, "NexusUIClientProduct", normalizedProduct)
    rawset(sharedEnv, "NexusUIProduct", normalizedProduct)
    rawset(sharedEnv, "NexusUIScriptId", normalizedScriptId)
    return normalizedProduct, normalizedScriptId
end

function superMegaAwesomeLibrary.new(config)
    cleanupPreviousNexusUIInstance()

    local self = setmetatable({}, superMegaAwesomeLibrary)
    
    self.config = config or {}
    local visualConfig = type(self.config.Visuals) == "table" and self.config.Visuals or {}
    self.config.Name = self.config.Name or "Nexus"
    self.config.AccentColor = self.config.AccentColor or Color3.fromRGB(168, 85, 247)
    self.config.BackgroundColor = self.config.BackgroundColor or Color3.fromRGB(16, 16, 16)
    self.config.SecondaryColor = self.config.SecondaryColor or Color3.fromRGB(18, 18, 18)
    self.config.TextColor = self.config.TextColor or Color3.fromRGB(255, 255, 255)
    self.config.SubTextColor = self.config.SubTextColor or Color3.fromRGB(124, 124, 124)
    self.config.DynamicIslandLogoSource = resolveFirstDefined(visualConfig.DynamicIslandLogoSource, self.config.DynamicIslandLogoSource, self.config.LogoSource, defaultNexusDynamicIslandLogo)
    self.config.DynamicIslandTitle = tostring(resolveFirstDefined(visualConfig.DynamicIslandTitle, self.config.DynamicIslandTitle, "NEXUS") or "NEXUS")
    self.config.NotificationIconSource = resolveFirstDefined(
        visualConfig.NotificationIconSource,
        self.config.NotificationIconSource,
        self.config.NotificationIcon,
        self.config.DynamicIslandLogoSource,
        defaultNexusNotificationLogo
    )
    self.config.DynamicIslandClickable = resolveFirstDefined(visualConfig.DynamicIslandClickable, self.config.DynamicIslandClickable)
    if self.config.DynamicIslandClickable == nil then
        self.config.DynamicIslandClickable = true
    end
    local backgroundImageEnabled = resolveFirstDefined(visualConfig.BackgroundImageEnabled, self.config.BackgroundImageEnabled)
    local backgroundImageSource = resolveFirstDefined(visualConfig.BackgroundImageSource, self.config.BackgroundImageSource, self.config.BackgroundImage)
    if backgroundImageEnabled == false then
        backgroundImageSource = ""
    elseif backgroundImageSource == nil then
        backgroundImageSource = defaultNexusBackgroundImage
    end
    self.config.BackgroundImageSource = backgroundImageSource
    self.config.BackgroundImageTransparency = math.clamp(tonumber(resolveFirstDefined(visualConfig.BackgroundImageTransparency, self.config.BackgroundImageTransparency)) or 0.9, 0, 1)
    self.config.BackgroundOverlayOpacity = math.clamp(tonumber(resolveFirstDefined(visualConfig.BackgroundOverlayOpacity, self.config.BackgroundOverlayOpacity)) or 0.1, 0, 1)
    self._backgroundImageState = resolveNexusUIBackgroundImageSource(self.config.BackgroundImageSource)
    self.config.BackgroundImage = self._backgroundImageState.ResolvedImage or ""
    self._backgroundOverlayOpacity = self.config.BackgroundOverlayOpacity
    self._configuredVideoLayers = resolveFirstDefined(visualConfig.VideoLayers, self.config.VideoLayers)
    self._configuredBackgroundVideo = resolveFirstDefined(visualConfig.BackgroundVideo, self.config.BackgroundVideo)
    self._configuredIntroVideo = resolveFirstDefined(visualConfig.IntroVideo, self.config.IntroVideo)
    self._configuredLoadingVideo = resolveFirstDefined(visualConfig.LoadingVideo, self.config.LoadingVideo)
    self._configuredVideoApiKey = resolveFirstDefined(visualConfig.VideoApiKey, visualConfig.ApiKey, self.config.VideoApiKey, self.config.ApiKey)
    self._allowUserCustomization = resolveFirstDefined(visualConfig.AllowUserCustomization, self.config.AllowUserCustomization, self.config.EnableUserCustomization)
    if self._allowUserCustomization == nil then
        self._allowUserCustomization = self.config.DisableUserCustomization ~= true and self.config.EnableUserCustomization == true
    end
    if self._allowUserCustomization == nil then
        self._allowUserCustomization = false
    end
    
    self.sectionsAreAwesome = {}
    self.tabsGoWoosh = {}
    self.currentTabYay = nil
    self.notificationsAreCool = {}
    self.isToggledOn = true
    self.dropdownHolderRef = nil
    self.toggleKeyCode = Enum.KeyCode.RightControl
    self.toggleButtonVisible = resolveFirstDefined(
        visualConfig.LegacyMobileToggle,
        self.config.LegacyMobileToggle,
        visualConfig.ShowMobileToggle,
        self.config.ShowMobileToggle,
        self.config.ToggleButtonVisible
    ) == true and self.config.DynamicIslandClickable ~= true
    self._destroyed = false
    self._connections = {}
    self._videoLayers = {}
    self._preloadedVideoAssetStore = {}
    self._videoLayerCounter = 0
    self._configuredVideoLayersCreated = false
    self._configuredVideoAssetsPrepared = false
    self._trackedControls = {}
    self._lastControlRegistration = 0
    self._autoConfigName = sanitizeConfigName((self.config.Name or "NexusUI") .. "_last")
    local autoConfigSetting = self.config.AutoConfig
    if autoConfigSetting == nil then
        autoConfigSetting = self.config.AutoSaveConfig
    end
    if autoConfigSetting == nil then
        autoConfigSetting = false
    end
    self._autoConfigEnabled = autoConfigSetting == true
    self._autoConfigLoadAttempted = not self._autoConfigEnabled
    self._autoConfigAccumulator = 0
    self._autoConfigInterval = 1.2
    self._autoConfigSnapshot = nil
    self._isApplyingConfig = false
    self._configPathHints = {}
    self._smoothScrollFrames = {}
    self._scrollbarRefreshers = {}
    self._searchQuery = ""
    self._searchEntries = {}
    self._activeSearchEntry = nil
    self._searchResultCount = 0
    self._searchFocusNonce = 0
    self._fpsRollingSize = 60
    self._fpsRollingWindow = table.create and table.create(self._fpsRollingSize, 0) or {}
    self._fpsRollingTotal = 0
    self._fpsRollingIndex = 1
    self._fpsRollingCount = 0
    self._latestFPSValue = 0
    self._cachedViewportSize = Vector2.new(1280, 720)
    self._cachedViewportWidth = 1280
    self._cachedViewportHeight = 720
    self._cachedViewportAreaScale = 1
    self._blurEffectRef = nil
    self._snowflakes = {}
    self._snowSpawnAccumulator = 0
    self._snowMaxFlakes = isMobileUserSadly and 45 or 90
    self._snowFrostExposure = 0
    self._snowFrostIntensity = 0
    self._snowFrostTargets = {}
    self._overlayPhysicsEnabled = resolveFirstDefined(visualConfig.OverlayPhysics, self.config.DefaultOverlayPhysics, self.config.OverlayPhysicsEnabled) == true
    self._lastSnowPhysicsPosition = nil
    self._snowPhysicsMoveAccumulator = 0
    self._snowGravityConstt = math.max(tonumber(resolveFirstDefined(visualConfig.GravityConstt, self.config.GravityConstt)) or (228 * mobileScaleFactor), 24 * mobileScaleFactor)
    self._uiGravityField = {
        Gravity = Vector2.new(0, self._snowGravityConstt),
        Position = nil,
        Velocity = Vector2.new(0, 0),
        Acceleration = Vector2.new(0, 0)
    }
    self._rainOverlayDisabledNotified = false
    self._overlayMode = tostring(resolveFirstDefined(visualConfig.OverlayMode, self.config.DefaultOverlayMode) or "Snow")
    self._lastActiveOverlayMode = "Snow"
    self._overlayModes = {"Snow", "Stars", "None"}
    self._backgroundFxTime = 0
    self._backgroundFxAccumulator = 0
    self._textGradientAnimationTime = 0
    self._gradientAnimationAccumulator = 0
    self._overlayUpdateAccumulator = 0
    self._watermarkUpdateAccumulator = 0
    self._watermarkLastWidth = 0
    self._refreshJobs = {}
    self._notificationTimestamps = {}
    self._dynamicIslandLogoState = resolveNexusUIBackgroundImageSource(self.config.DynamicIslandLogoSource)
    self._notificationLogoState = resolveNexusUIBackgroundImageSource(self.config.NotificationIconSource)
    self._dynamicIslandNotificationCount = 0
    self._notificationAnchorTracker = nil
    self._watermarkStatusText = "READY"
    self._watermarkStatusColor = self.config.AccentColor
    self._uiVisualSettings = {
        Blur = resolveFirstDefined(visualConfig.Blur, self.config.DefaultBlur, self.config.BlurEnabled) == true,
        Snow = resolveFirstDefined(visualConfig.OverlayEnabled, self.config.OverlayEnabled, self.config.DefaultOverlayEnabled) == true,
        BackgroundEffects = resolveFirstDefined(visualConfig.BackgroundEffects, self.config.BackgroundEffectsEnabled, self.config.DefaultBackgroundEffects) ~= false,
        TextGradient = resolveFirstDefined(visualConfig.TextGradient, self.config.TextGradientEnabled, self.config.DefaultTextGradient) ~= false,
        ESPSelfPreview = resolveFirstDefined(visualConfig.ESPSelfPreview, self.config.ESPSelfPreviewEnabled) == true,
        HideName = resolveFirstDefined(visualConfig.HideName, self.config.HideName) ~= false
    }
    self._fontPresets = {
        {Name = "Builder Sans", EnumFont = Enum.Font.BuilderSans, Family = "rbxasset://fonts/families/BuilderSans.json", Weight = Enum.FontWeight.Regular},
        {Name = "Builder Sans Medium", EnumFont = Enum.Font.BuilderSansMedium, Family = "rbxasset://fonts/families/BuilderSans.json", Weight = Enum.FontWeight.Medium},
        {Name = "Builder Sans Bold", EnumFont = Enum.Font.BuilderSansBold, Family = "rbxasset://fonts/families/BuilderSans.json", Weight = Enum.FontWeight.Bold},
        {Name = "Builder Sans ExtraBold", EnumFont = Enum.Font.BuilderSansExtraBold, Family = "rbxasset://fonts/families/BuilderSans.json", Weight = Enum.FontWeight.Heavy},
        {Name = "Montserrat", EnumFont = Enum.Font.Gotham, Family = "rbxasset://fonts/families/Montserrat.json", Weight = Enum.FontWeight.SemiBold},
        {Name = "Arimo", EnumFont = Enum.Font.Arimo, Family = "rbxasset://fonts/families/Arimo.json", Weight = Enum.FontWeight.Regular},
        {Name = "Arimo Bold", EnumFont = Enum.Font.ArimoBold, Family = "rbxasset://fonts/families/Arimo.json", Weight = Enum.FontWeight.Bold},
        {Name = "Source Sans Pro", EnumFont = Enum.Font.SourceSans, Family = "rbxasset://fonts/families/SourceSansPro.json", Weight = Enum.FontWeight.Regular},
        {Name = "Source Sans Semibold", EnumFont = Enum.Font.SourceSansSemibold, Family = "rbxasset://fonts/families/SourceSansPro.json", Weight = Enum.FontWeight.SemiBold},
        {Name = "Roboto", EnumFont = Enum.Font.Roboto, Family = "rbxasset://fonts/families/Roboto.json", Weight = Enum.FontWeight.Regular},
        {Name = "Roboto Condensed", EnumFont = Enum.Font.RobotoCondensed, Family = "rbxasset://fonts/families/RobotoCondensed.json", Weight = Enum.FontWeight.Regular},
        {Name = "Roboto Mono", EnumFont = Enum.Font.RobotoMono, Family = "rbxasset://fonts/families/RobotoMono.json", Weight = Enum.FontWeight.Regular},
        {Name = "Nunito", EnumFont = Enum.Font.Nunito, Family = "rbxasset://fonts/families/Nunito.json", Weight = Enum.FontWeight.SemiBold},
        {Name = "Ubuntu", EnumFont = Enum.Font.Ubuntu, Family = "rbxasset://fonts/families/Ubuntu.json", Weight = Enum.FontWeight.Regular},
        {Name = "Titillium Web", EnumFont = Enum.Font.TitilliumWeb, Family = "rbxasset://fonts/families/TitilliumWeb.json", Weight = Enum.FontWeight.SemiBold},
        {Name = "Oswald", EnumFont = Enum.Font.Oswald, Family = "rbxasset://fonts/families/Oswald.json", Weight = Enum.FontWeight.SemiBold},
        {Name = "Merriweather", EnumFont = Enum.Font.Merriweather, Family = "rbxasset://fonts/families/Merriweather.json", Weight = Enum.FontWeight.Regular},
        {Name = "Michroma", EnumFont = Enum.Font.Michroma, Family = "rbxasset://fonts/families/Michroma.json", Weight = Enum.FontWeight.Regular},
        {Name = "Jura", EnumFont = Enum.Font.Jura, Family = "rbxasset://fonts/families/Jura.json", Weight = Enum.FontWeight.SemiBold},
        {Name = "Josefin Sans", EnumFont = Enum.Font.JosefinSans},
        {Name = "Kalam", EnumFont = Enum.Font.Kalam},
        {Name = "Indie Flower", EnumFont = Enum.Font.IndieFlower},
        {Name = "Luckiest Guy", EnumFont = Enum.Font.LuckiestGuy},
        {Name = "Fredoka One", EnumFont = Enum.Font.FredokaOne},
        {Name = "Grenze Gotisch", EnumFont = Enum.Font.GrenzeGotisch},
        {Name = "Amatic SC", EnumFont = Enum.Font.AmaticSC, Family = "rbxasset://fonts/families/AmaticSC.json", Weight = Enum.FontWeight.Bold},
        {Name = "Bangers", EnumFont = Enum.Font.Bangers, Family = "rbxasset://fonts/families/Bangers.json", Weight = Enum.FontWeight.Regular},
        {Name = "Creepster", EnumFont = Enum.Font.Creepster, Family = "rbxasset://fonts/families/Creepster.json", Weight = Enum.FontWeight.Regular},
        {Name = "Denk One", EnumFont = Enum.Font.DenkOne, Family = "rbxasset://fonts/families/DenkOne.json", Weight = Enum.FontWeight.Regular},
        {Name = "Fondamento", EnumFont = Enum.Font.Fondamento, Family = "rbxasset://fonts/families/Fondamento.json", Weight = Enum.FontWeight.Regular},
        {Name = "Patrick Hand", EnumFont = Enum.Font.PatrickHand, Family = "rbxasset://fonts/families/PatrickHand.json", Weight = Enum.FontWeight.Regular},
        {Name = "Permanent Marker", EnumFont = Enum.Font.PermanentMarker, Family = "rbxasset://fonts/families/PermanentMarker.json", Weight = Enum.FontWeight.Regular},
        {Name = "Sarpanch", EnumFont = Enum.Font.Sarpanch, Family = "rbxasset://fonts/families/Sarpanch.json", Weight = Enum.FontWeight.SemiBold},
        {Name = "Special Elite", EnumFont = Enum.Font.SpecialElite, Family = "rbxasset://fonts/families/SpecialElite.json", Weight = Enum.FontWeight.Regular},
        {Name = "Sci-Fi", EnumFont = Enum.Font.SciFi, Family = "rbxasset://fonts/families/Zekton.json", Weight = Enum.FontWeight.Regular},
        {Name = "Highway Gothic", EnumFont = Enum.Font.Highway, Family = "rbxasset://fonts/families/HighwayGothic.json", Weight = Enum.FontWeight.Regular},
        {Name = "Bodoni", EnumFont = Enum.Font.Bodoni},
        {Name = "Garamond", EnumFont = Enum.Font.Garamond},
        {Name = "Cartoon", EnumFont = Enum.Font.Cartoon},
        {Name = "Code", EnumFont = Enum.Font.Code},
        {Name = "Builder Mono", EnumFont = Enum.Font.RobotoMono, Family = "rbxasset://fonts/families/BuilderMono.json", Weight = Enum.FontWeight.Regular},
        {Name = "Builder Extended", EnumFont = Enum.Font.BuilderSansExtraBold, Family = "rbxasset://fonts/families/BuilderExtended.json", Weight = Enum.FontWeight.Heavy},
        {Name = "Comic Neue Angular", EnumFont = Enum.Font.Cartoon, Family = "rbxasset://fonts/families/ComicNeueAngular.json", Weight = Enum.FontWeight.Bold},
        {Name = "Roman Antique", EnumFont = Enum.Font.Antique, Family = "rbxasset://fonts/families/RomanAntique.json", Weight = Enum.FontWeight.Regular},
        {Name = "Press Start 2P", EnumFont = Enum.Font.Arcade, Family = "rbxasset://fonts/families/PressStart2P.json", Weight = Enum.FontWeight.Regular},
        {Name = "Balthazar", EnumFont = Enum.Font.Garamond, Family = "rbxasset://fonts/families/Balthazar.json", Weight = Enum.FontWeight.Regular},
        {Name = "Accanthis ADF Std", EnumFont = Enum.Font.Garamond, Family = "rbxasset://fonts/families/AccanthisADFStd.json", Weight = Enum.FontWeight.Regular}
    }
    self._fontPresetIndex = math.clamp(math.floor(tonumber(resolveFirstDefined(visualConfig.FontPresetIndex, self.config.DefaultFontPresetIndex, self.config.FontPresetIndex)) or 1), 1, #self._fontPresets)
    self._gradientLabels = {}
    self._gradientObjects = {}
    self._espPreviewProvider = nil
    self._espPreviewData = nil
    self._espPreviewState = nil
    self._espPreviewResolveAccumulator = 0
    self._espPreviewUpdateAccumulator = 0
    self._espPreviewWasShowing = false
    self._espPreviewPanel = nil
    self._espPreviewViewport = nil
    self._espPreviewWorldModel = nil
    self._espPreviewCamera = nil
    self._espPreviewCharacter = nil
    self._espPreviewLastCharacter = nil
    self._espPreviewPartDefaults = {}
    self._espPreviewHeadPart = nil
    self._espPreviewRootPart = nil
    self._espPreviewVisualState = nil
    self._espPreviewVisualDirty = false
    self._espPreviewProjectionCache = nil
    self._espPreviewProjectionDirty = true
    self._espPreviewHighlight = nil
    self._espPreviewHeaderTag = nil
    self._espPreviewBox = nil
    self._espPreviewBoxStroke = nil
    self._espPreviewHealthTrack = nil
    self._espPreviewHealthFill = nil
    self._espPreviewDot = nil
    self._espPreviewTracer = nil
    self._espPreviewName = nil
    self._espPreviewItem = nil
    self._espPreviewDistance = nil
    self._espPreviewWalkTrack = nil
    self._espPreviewAnimationId = nil
    self._espPreviewAvatar3DUserId = tonumber(theOneAndOnlyPlayer.UserId) or 0
    self._espPreviewAvatar3DImageUrl = nil
    self._espPreviewRotationYaw = math.rad(180)
    self._espPreviewRotationTargetYaw = math.rad(180)
    self._espPreviewStaticMode = true
    self._espPreviewAllowManualRotation = true
    self._espPreviewPivotYOffset = -2
    self._espPreviewRotateCapture = nil
    self._espPreviewIsRotating = false
    self._espPreviewRotateInput = nil
    self._espPreviewRotateLastX = 0
    
    self:_PrepareConfiguredVideoAssets()
    self:CreateUIBecauseWeNeedIt()
    rawset(getNexusUISharedEnvironment(), NexusUIRuntimeInstanceKey, self)
    rawset(getNexusUISharedEnvironment(), LegacyNexusUIRuntimeInstanceKey, self)
    
    return self
end

function superMegaAwesomeLibrary:_SetWatermarkStatus(text, color)
    self._watermarkStatusText = tostring(text or "READY")
    self._watermarkStatusColor = color or self.config.AccentColor or Color3.fromRGB(2, 133, 255)

    if self.watermarkStatusLabel and self.watermarkStatusLabel.Parent then
        self.watermarkStatusLabel.Text = self._watermarkStatusText
        self.watermarkStatusLabel.TextColor3 = self._watermarkStatusColor
    end

    if self.watermarkStatusFrame and self.watermarkStatusFrame.Parent then
        self.watermarkStatusFrame.BackgroundColor3 = self._watermarkStatusColor:Lerp(Color3.fromRGB(9, 9, 10), 0.72)
    end

    if self.watermarkPulseDot and self.watermarkPulseDot.Parent then
        self.watermarkPulseDot.BackgroundColor3 = self._watermarkStatusColor
    end
end

function superMegaAwesomeLibrary:_SetDynamicIslandNotificationCount(count)
    local normalizedCount = math.max(0, math.floor((tonumber(count) or 0) + 0.5))
    self._dynamicIslandNotificationCount = normalizedCount

    if self.watermarkNotificationBadge and self.watermarkNotificationBadge.Parent then
        self.watermarkNotificationBadge.Visible = normalizedCount > 0
        self.watermarkNotificationBadge.BackgroundColor3 = self.config.AccentColor
    end

    if self.watermarkNotificationBadgeLabel and self.watermarkNotificationBadgeLabel.Parent then
        if normalizedCount > 99 then
            self.watermarkNotificationBadgeLabel.Text = "99+"
        else
            self.watermarkNotificationBadgeLabel.Text = tostring(normalizedCount)
        end
    end
end

function superMegaAwesomeLibrary:_RefreshNotificationHolderPosition()
    if not (self.notificationHolderFrame and self.notificationHolderFrame.Parent) then
        return
    end

    local xOffset = 0
    local yOffset = math.floor(68 * mobileScaleFactor + 0.5)
    if self.watermarkFrame and self.watermarkFrame.Parent then
        local absolutePosition = self.watermarkFrame.AbsolutePosition
        local absoluteSize = self.watermarkFrame.AbsoluteSize
        xOffset = math.floor(absolutePosition.X + (absoluteSize.X * 0.5) + 0.5)
        yOffset = math.floor(absolutePosition.Y + absoluteSize.Y + (12 * mobileScaleFactor) + 0.5)
        self.notificationHolderFrame.Position = UDim2.new(0, xOffset, 0, yOffset)
        return
    end

    self.notificationHolderFrame.Position = UDim2.new(0.5, 0, 0, yOffset)
end

function superMegaAwesomeLibrary:_TrackConnection(conn)
    if conn then
        table.insert(self._connections, conn)
        if #self._connections % 100 == 0 then
            local activeConnections = {}
            for _, item in ipairs(self._connections) do
                if item then
                    if typeof(item) == "RBXScriptConnection" then
                        if item.Connected then
                            table.insert(activeConnections, item)
                        end
                    else
                        table.insert(activeConnections, item)
                    end
                end
            end
            self._connections = activeConnections
        end
    end
    return conn
end

function superMegaAwesomeLibrary:RegisterControl(flag, getter, setter)
    if type(flag) ~= "string" or flag == "" then return end
    if type(getter) ~= "function" or type(setter) ~= "function" then return end
    self._trackedControls[flag] = {
        get = getter,
        set = setter
    }
    self._lastControlRegistration = os.clock()
end

function superMegaAwesomeLibrary:_RegisterRefreshJob(interval, isAliveFn, stepFn)
    if type(stepFn) ~= "function" then
        return nil
    end

    local job = {
        Interval = math.max(tonumber(interval) or 0.5, 0.05),
        IsAlive = isAliveFn,
        Step = stepFn,
        Accumulator = 0
    }

    table.insert(self._refreshJobs, job)
    return job
end

function superMegaAwesomeLibrary:_StepRefreshJobs(dt)
    if not self._refreshJobs then
        return
    end

    local resolvedDt = tonumber(dt) or 0
    for index = #self._refreshJobs, 1, -1 do
        local job = self._refreshJobs[index]
        local keepJob = true

        if type(job) ~= "table" or type(job.Step) ~= "function" then
            keepJob = false
        elseif type(job.IsAlive) == "function" then
            local okAlive, isAlive = pcall(job.IsAlive)
            keepJob = okAlive and isAlive ~= false
        end

        if not keepJob then
            table.remove(self._refreshJobs, index)
        else
            job.Accumulator = (job.Accumulator or 0) + resolvedDt
            if job.Accumulator >= (job.Interval or 0.5) then
                job.Accumulator = 0
                local okStep, keepResult = pcall(job.Step)
                if not okStep or keepResult == false then
                    table.remove(self._refreshJobs, index)
                end
            end
        end
    end
end

function superMegaAwesomeLibrary:_BuildConfigPayload()
    local payload = {
        version = 3,
        ui = self.config.Name,
        controls = {},
        visuals = {
            accentColor = serializeConfigValue(self.config.AccentColor),
            blurEnabled = self._uiVisualSettings.Blur == true,
            overlayEnabled = self._uiVisualSettings.Snow == true,
            overlayMode = self._overlayMode,
            overlayPhysics = self._overlayPhysicsEnabled == true,
            backgroundEffects = self._uiVisualSettings.BackgroundEffects == true,
            backgroundOverlayOpacity = self._backgroundOverlayOpacity,
            backgroundImageSource = self.config.BackgroundImageSource,
            backgroundImageTransparency = self.config.BackgroundImageTransparency,
            textGradient = self._uiVisualSettings.TextGradient == true,
            espPreview = self._uiVisualSettings.ESPSelfPreview == true,
            hideName = self._uiVisualSettings.HideName == true,
            fontPresetIndex = tonumber(self._fontPresetIndex) or 1,
            autoSaveConfig = self._autoConfigEnabled == true
        }
    }

    local trackedFlags = {}
    for flag in pairs(self._trackedControls) do
        table.insert(trackedFlags, flag)
    end
    table.sort(trackedFlags)

    for _, flag in ipairs(trackedFlags) do
        local control = self._trackedControls[flag]
        if control and type(control.get) == "function" then
            local ok, value = pcall(control.get)
            if ok then
                payload.controls[flag] = serializeConfigValue(value)
            end
        end
    end

    return payload
end

function superMegaAwesomeLibrary:_BuildAutoConfigSnapshot()
    local payload = self:_BuildConfigPayload()
    local okEncode, encoded = pcall(function()
        return httpServiceNoCap:JSONEncode(payload)
    end)

    if okEncode then
        return encoded
    end

    return nil
end

function superMegaAwesomeLibrary:_TryAutoSaveConfig(forceSave)
    if self._destroyed or not self._autoConfigEnabled or self._isApplyingConfig then
        return false
    end

    if not writefile or next(self._trackedControls) == nil then
        return false
    end

    local snapshot = self:_BuildAutoConfigSnapshot()
    if not snapshot then
        return false
    end

    if not forceSave and snapshot == self._autoConfigSnapshot then
        return false
    end

    local okSave = self:SaveConfig(self._autoConfigName)
    if okSave then
        self._autoConfigSnapshot = snapshot
    end

    return okSave == true
end

function superMegaAwesomeLibrary:_TryAutoLoadConfig(forceAttempt)
    if self._destroyed then
        return false
    end

    if self._autoConfigLoadAttempted and not forceAttempt then
        return false
    end

    if not readfile or next(self._trackedControls) == nil then
        return false
    end

    self._isApplyingConfig = true
    local okLoad = self:LoadConfig(self._autoConfigName)
    self._isApplyingConfig = false
    self._autoConfigLoadAttempted = true
    self._autoConfigAccumulator = 0
    self._autoConfigSnapshot = self:_BuildAutoConfigSnapshot()
    return okLoad == true
end

function superMegaAwesomeLibrary:_RefreshViewportMetrics()
    local viewportTarget = nil
    if self.snowLayerFrame and self.snowLayerFrame.Parent then
        viewportTarget = self.snowLayerFrame
    elseif self.mainFrameYay and self.mainFrameYay.Parent then
        viewportTarget = self.mainFrameYay
    else
        viewportTarget = self.screenGuiYay
    end
    local viewportSize = (viewportTarget and viewportTarget.AbsoluteSize) or Vector2.new(0, 0)
    local width = math.max(200, math.floor(viewportSize.X > 0 and viewportSize.X or 1280))
    local height = math.max(320, math.floor(viewportSize.Y > 0 and viewportSize.Y or 720))
    self._cachedViewportSize = Vector2.new(width, height)
    self._cachedViewportWidth = width
    self._cachedViewportHeight = height
    self._cachedViewportAreaScale = math.clamp(math.sqrt((width * height) / (1280 * 720)), isMobileUserSadly and 0.52 or 0.68, 1.12)
end

function superMegaAwesomeLibrary:_InvalidateESPPreviewProjection(clearCache)
    self._espPreviewProjectionDirty = true
    if clearCache then
        self._espPreviewProjectionCache = nil
    end
end

function superMegaAwesomeLibrary:_EnsureBlurEffect()
    if self._blurEffectRef and self._blurEffectRef.Parent then
        return self._blurEffectRef
    end
    local existingBlur = lightingServiceLooksClean:FindFirstChild("NexusUIBlurEffect")
    if existingBlur and existingBlur:IsA("BlurEffect") then
        self._blurEffectRef = existingBlur
        return existingBlur
    end
    self._blurEffectRef = makeThingExist("BlurEffect", {
        Name = "NexusUIBlurEffect",
        Size = 0,
        Enabled = true,
        Parent = lightingServiceLooksClean
    })
    return self._blurEffectRef
end

function superMegaAwesomeLibrary:_SetBlurActive(active, instant)
    local blur = self:_EnsureBlurEffect()
    local shouldEnable = self._uiVisualSettings.Blur and active
    local targetSize = shouldEnable and (isMobileUserSadly and 14 or 18) or 0
    if instant then
        blur.Size = targetSize
        return
    end
    smoothMoveGoWoosh(blur, {Size = targetSize}, 0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
end

function superMegaAwesomeLibrary:_ClearSnowflakes()
    for i = #self._snowflakes, 1, -1 do
        local snowObj = self._snowflakes[i]
        if snowObj and snowObj.instance and snowObj.instance.Parent then
            snowObj.instance:Destroy()
        end
        self._snowflakes[i] = nil
    end
end

local function lerpNumber(fromValue, toValue, alpha)
    return fromValue + (toValue - fromValue) * alpha
end

resolveFirstDefined = function(...)
    for index = 1, select("#", ...) do
        local value = select(index, ...)
        if value ~= nil then
            return value
        end
    end
    return nil
end

local function getSnowSegmentCount(targetWidth, compact)
    local resolvedWidth = math.max(tonumber(targetWidth) or 0, (compact and 72 or 120) * mobileScaleFactor)
    local divisor = math.max((compact and 28 or 24) * mobileScaleFactor, 1)
    return math.clamp(math.floor((resolvedWidth / divisor) + 0.5), compact and 4 or 5, compact and 7 or 9)
end

local function getSnowRenderBlobCount(targetWidth, compact)
    local resolvedWidth = math.max(tonumber(targetWidth) or 0, (compact and 72 or 120) * mobileScaleFactor)
    local divisor = math.max((compact and 58 or 46) * mobileScaleFactor, 1)
    return math.clamp(math.floor((resolvedWidth / divisor) + 0.5), compact and 2 or 3, compact and 4 or 6)
end

local function getSnowRenderDripCount(blobCount, compact)
    local resolvedBlobCount = math.max(math.floor(tonumber(blobCount) or 0), 0)
    if resolvedBlobCount <= 0 then
        return 0
    end
    return math.min(resolvedBlobCount, compact and 1 or 2)
end

function superMegaAwesomeLibrary:_EnsureSnowTargetProfile(entry, targetWidth)
    if type(entry) ~= "table" or not entry.CapContainer or not entry.CapContainer.Parent then
        return 0
    end

    local desiredCount = getSnowSegmentCount(targetWidth, entry.Compact == true)
    local desiredBlobCount = getSnowRenderBlobCount(targetWidth, entry.Compact == true)
    local desiredDripCount = getSnowRenderDripCount(desiredBlobCount, entry.Compact == true)
    entry.SegmentCount = desiredCount
    entry.RenderBlobCount = desiredBlobCount
    entry.RenderDripCount = desiredDripCount
    entry.MassProfile = entry.MassProfile or {}
    entry.DisplayMassProfile = entry.DisplayMassProfile or {}
    entry.SegmentFrames = entry.SegmentFrames or {}
    entry.IcicleFrames = entry.IcicleFrames or {}

    local segmentZIndex = (entry.Overlay and entry.Overlay.ZIndex or 2) + 3
    local icicleZIndex = (entry.Overlay and entry.Overlay.ZIndex or 2) + 2

    for index = 1, desiredCount do
        if entry.MassProfile[index] == nil then
            entry.MassProfile[index] = 0
        end
        if entry.DisplayMassProfile[index] == nil then
            entry.DisplayMassProfile[index] = entry.MassProfile[index]
        end
    end

    for index = 1, desiredBlobCount do
        if not entry.SegmentFrames[index] or not entry.SegmentFrames[index].Parent then
            local segmentFrame = makeThingExist("Frame", {
                Name = "NexusSnowBlob" .. index,
                BackgroundColor3 = Color3.fromRGB(236, 247, 255),
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Position = UDim2.new(0, 0, 0, 0),
                Size = UDim2.new(0, 0, 0, 0),
                Visible = false,
                ZIndex = segmentZIndex,
                Parent = entry.CapContainer
            })
            makeThingExist("UICorner", {
                CornerRadius = UDim.new(1, 0),
                Parent = segmentFrame
            })
            makeThingExist("UIGradient", {
                Rotation = 90,
                Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.fromRGB(245, 250, 255)),
                    ColorSequenceKeypoint.new(1, Color3.fromRGB(186, 224, 255))
                }),
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0.06),
                    NumberSequenceKeypoint.new(0.75, 0.18),
                    NumberSequenceKeypoint.new(1, 0.34)
                }),
                Parent = segmentFrame
            })
            entry.SegmentFrames[index] = segmentFrame
        end
    end

    for index = 1, desiredDripCount do
        if not entry.IcicleFrames[index] or not entry.IcicleFrames[index].Parent then
            local icicleFrame = makeThingExist("Frame", {
                Name = "NexusSnowDrip" .. index,
                BackgroundColor3 = Color3.fromRGB(194, 228, 255),
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                AnchorPoint = Vector2.new(0.5, 0),
                Position = UDim2.new(0, 0, 0, 0),
                Size = UDim2.new(0, 0, 0, 0),
                Visible = false,
                ZIndex = icicleZIndex,
                Parent = entry.CapContainer
            })
            makeThingExist("UICorner", {
                CornerRadius = UDim.new(1, 0),
                Parent = icicleFrame
            })
            makeThingExist("UIGradient", {
                Rotation = 90,
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0.1),
                    NumberSequenceKeypoint.new(0.55, 0.3),
                    NumberSequenceKeypoint.new(1, 1)
                }),
                Parent = icicleFrame
            })
            entry.IcicleFrames[index] = icicleFrame
        end
    end

    for index = #entry.SegmentFrames, desiredBlobCount + 1, -1 do
        if entry.SegmentFrames[index] and entry.SegmentFrames[index].Parent then
            entry.SegmentFrames[index]:Destroy()
        end
        entry.SegmentFrames[index] = nil
    end
    for index = #entry.IcicleFrames, desiredDripCount + 1, -1 do
        if entry.IcicleFrames[index] and entry.IcicleFrames[index].Parent then
            entry.IcicleFrames[index]:Destroy()
        end
        entry.IcicleFrames[index] = nil
    end
    for index = #entry.MassProfile, desiredCount + 1, -1 do
        entry.MassProfile[index] = nil
    end
    for index = #entry.DisplayMassProfile, desiredCount + 1, -1 do
        entry.DisplayMassProfile[index] = nil
    end

    return desiredCount
end

function superMegaAwesomeLibrary:_SpreadSnowMassProfile(entry, dt, preserveDeposits)
    if type(entry) ~= "table" then
        return
    end

    local profile = entry.MassProfile
    local maxPileMass = math.max(tonumber(entry.MaxPileMass) or (entry.Compact and 0.58 or 0.92), 0.12)
    local segmentCount = entry.SegmentCount or (type(profile) == "table" and #profile or 0)
    if type(profile) ~= "table" or segmentCount <= 0 then
        entry.Deposit = math.max((tonumber(entry.Deposit) or 0) - dt * (preserveDeposits and 0.05 or 0.28), 0)
        return
    end

    local nextProfile = table.create and table.create(segmentCount, 0) or {}
    local settleAlpha = math.clamp((tonumber(dt) or 0) * (preserveDeposits and 7.4 or 4.2), 0, 1)
    local meltRate = preserveDeposits and (entry.Compact and 0.012 or 0.009) or (entry.Compact and 0.16 or 0.13)
    local totalMass = 0

    for index = 1, segmentCount do
        local currentMass = profile[index] or 0
        local leftMass = profile[index - 1] or currentMass
        local rightMass = profile[index + 1] or currentMass
        local settledMass = currentMass * 0.58 + leftMass * 0.21 + rightMass * 0.21
        local cooledMass = math.clamp(lerpNumber(currentMass, settledMass, settleAlpha) - ((tonumber(dt) or 0) * meltRate), 0, maxPileMass)
        nextProfile[index] = cooledMass
        totalMass = totalMass + cooledMass
    end

    entry.MassProfile = nextProfile
    entry.DisplayMassProfile = entry.DisplayMassProfile or {}

    local displayAlpha = math.clamp((tonumber(dt) or 0) * (preserveDeposits and 11.5 or 7.2), 0, 1)
    for index = 1, segmentCount do
        local currentDisplayMass = entry.DisplayMassProfile[index]
        if currentDisplayMass == nil then
            currentDisplayMass = nextProfile[index]
        end
        entry.DisplayMassProfile[index] = lerpNumber(currentDisplayMass, nextProfile[index], displayAlpha)
    end

    local averageMass = segmentCount > 0 and (totalMass / segmentCount) or 0
    entry.Deposit = math.clamp(
        lerpNumber(tonumber(entry.Deposit) or 0, averageMass, math.clamp((tonumber(dt) or 0) * 8.5, 0, 1)),
        0,
        maxPileMass * 1.35
    )
end

function superMegaAwesomeLibrary:_InjectSnowMassIntoTarget(entry, normalizedX, amount)
    if type(entry) ~= "table" or not entry.Target or not entry.Target.Parent then
        return
    end

    local segmentCount = self:_EnsureSnowTargetProfile(entry, entry.Target.AbsoluteSize.X)
    if segmentCount <= 0 then
        return
    end

    local centerIndex = math.clamp(math.floor((math.clamp(tonumber(normalizedX) or 0.5, 0, 1) * (segmentCount - 1)) + 1.5), 1, segmentCount)
    local depositAmount = math.clamp(tonumber(amount) or (entry.Compact and 0.085 or 0.072), 0.01, 0.36)
    local pileCap = math.max(tonumber(entry.MaxPileMass) or (entry.Compact and 0.58 or 0.92), 0.12)
    local falloff = {
        [0] = 1,
        [1] = 0.58,
        [2] = 0.22,
    }

    for offset = -2, 2 do
        local segmentIndex = centerIndex + offset
        local segmentWeight = falloff[math.abs(offset)]
        if segmentWeight and entry.MassProfile[segmentIndex] ~= nil then
            entry.MassProfile[segmentIndex] = math.clamp(
                (entry.MassProfile[segmentIndex] or 0) + depositAmount * segmentWeight * (entry.Compact and 0.94 or 1.04),
                0,
                pileCap
            )
        end
    end

    entry.Deposit = math.clamp((tonumber(entry.Deposit) or 0) + depositAmount * 1.65, 0, pileCap * 1.35)
end

function superMegaAwesomeLibrary:_SpawnIceShard(startX, startY, options)
    if not self.snowLayerFrame or not self.snowLayerFrame.Parent then
        return
    end

    options = options or {}
    local shardWidth = math.max(2 * mobileScaleFactor, tonumber(options.Width) or (math.random(4, 8) * mobileScaleFactor))
    local shardHeight = math.max(shardWidth * 1.4, tonumber(options.Height) or (math.random(8, 18) * mobileScaleFactor))
    local shardX = tonumber(startX) or 0
    local shardY = tonumber(startY) or 0
    local shard = makeThingExist("Frame", {
        BackgroundColor3 = Color3.fromRGB(198 + math.random(0, 18), 228 + math.random(0, 18), 255),
        BackgroundTransparency = math.random(16, 30) / 100,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0, shardX, 0, shardY),
        Size = UDim2.new(0, shardWidth, 0, shardHeight),
        Rotation = math.random(-18, 18),
        ZIndex = 12,
        Parent = self.snowLayerFrame
    })
    makeThingExist("UICorner", {
        CornerRadius = UDim.new(1, 0),
        Parent = shard
    })
    makeThingExist("UIGradient", {
        Rotation = 90,
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.12),
            NumberSequenceKeypoint.new(0.4, 0.26),
            NumberSequenceKeypoint.new(1, 1)
        }),
        Parent = shard
    })

    table.insert(self._snowflakes, {
        overlayType = "SnowShard",
        instance = shard,
        xOffset = shardX,
        yOffset = shardY,
        velocityX = tonumber(options.VelocityX) or (math.random(-42, 42) * mobileScaleFactor),
        velocityY = tonumber(options.VelocityY) or (math.random(34, 76) * mobileScaleFactor),
        gravity = tonumber(options.Gravity) or (math.random(180, 260) * mobileScaleFactor),
        drag = tonumber(options.Drag) or 1.8,
        rotationSpeed = tonumber(options.RotationSpeed) or math.random(-110, 110),
        width = shardWidth,
        height = shardHeight,
        baseTransparency = shard.BackgroundTransparency,
        depositAmount = tonumber(options.DepositAmount) or (math.random(16, 26) / 100),
    })
end

function superMegaAwesomeLibrary:_RegisterSnowFrostTarget(target, options)
    if not target or not target:IsA("GuiObject") then
        return nil
    end

    self._snowFrostTargets = self._snowFrostTargets or {}
    local existingEntry = self._snowFrostTargets[target]
    if existingEntry then
        return existingEntry
    end

    options = options or {}
    local overlayZIndex = math.max((target.ZIndex or 1) + 1, 2)
    local overlayFrame = makeThingExist("Frame", {
        Name = "NexusSnowFrostTarget",
        Active = false,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 1, 0),
        ClipsDescendants = true,
        Visible = false,
        ZIndex = overlayZIndex,
        Parent = target
    })
    local targetCorner = target:FindFirstChildOfClass("UICorner")
    if targetCorner then
        makeThingExist("UICorner", {
            CornerRadius = targetCorner.CornerRadius,
            Parent = overlayFrame
        })
    end

    local topFrame = makeThingExist("Frame", {
        BackgroundColor3 = Color3.fromRGB(236, 247, 255),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 0, 0),
        Size = UDim2.new(1, 0, 0, 0),
        ZIndex = overlayZIndex + 1,
        Parent = overlayFrame
    })
    if targetCorner then
        makeThingExist("UICorner", {
            CornerRadius = targetCorner.CornerRadius,
            Parent = topFrame
        })
    end
    makeThingExist("UIGradient", {
        Rotation = 90,
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.02),
            NumberSequenceKeypoint.new(0.28, 0.12),
            NumberSequenceKeypoint.new(0.62, 0.38),
            NumberSequenceKeypoint.new(1, 1)
        }),
        Parent = topFrame
    })

    local glazeFrame = makeThingExist("Frame", {
        BackgroundColor3 = Color3.fromRGB(162, 206, 255),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 0, 0),
        Size = UDim2.new(1, 0, 0, 0),
        ZIndex = overlayZIndex + 2,
        Parent = overlayFrame
    })
    if targetCorner then
        makeThingExist("UICorner", {
            CornerRadius = targetCorner.CornerRadius,
            Parent = glazeFrame
        })
    end
    makeThingExist("UIGradient", {
        Rotation = 90,
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.08),
            NumberSequenceKeypoint.new(0.45, 0.3),
            NumberSequenceKeypoint.new(1, 1)
        }),
        Parent = glazeFrame
    })

    local capContainer = makeThingExist("Frame", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 0, 0),
        Size = UDim2.new(1, 0, 0, 22 * mobileScaleFactor),
        ClipsDescendants = true,
        ZIndex = overlayZIndex + 3,
        Parent = overlayFrame
    })
    if targetCorner then
        makeThingExist("UICorner", {
            CornerRadius = targetCorner.CornerRadius,
            Parent = capContainer
        })
    end

    local entry = {
        Target = target,
        Overlay = overlayFrame,
        Top = topFrame,
        Glaze = glazeFrame,
        CapContainer = capContainer,
        Compact = options.Compact == true,
        Weight = math.clamp(tonumber(options.Weight) or 1, 0.2, 1.4),
        CatchSnow = options.CatchSnow ~= false,
        CatchInsetX = math.max(tonumber(options.CatchInsetX) or (8 * mobileScaleFactor), 0),
        CatchOffsetY = tonumber(options.CatchOffsetY) or 0,
        Deposit = 0,
        CapHeight = 0,
        MaxPileMass = math.max(tonumber(options.MaxPileMass or options.MaxPile) or (options.Compact and 0.58 or 0.92), 0.12),
        Specks = {},
        MaxSpecks = math.floor((options.MaxSpecks or (options.Compact and 4 or 8)) + 0.5),
        SegmentFrames = {},
        IcicleFrames = {},
        MassProfile = {},
        DisplayMassProfile = {},
        SegmentCount = 0,
        RenderBlobCount = 0,
        RenderDripCount = 0,
        LastAbsolutePosition = target.AbsolutePosition,
        LastAbsoluteSize = target.AbsoluteSize,
        MotionAccumulator = 0,
        ProfilePhase = math.random() * math.pi * 2,
        ShardCooldown = 0
    }

    self._snowFrostTargets[target] = entry
    self:_EnsureSnowTargetProfile(entry, target.AbsoluteSize.X)
    self:_UpdateSnowFrostTargets(true)
    return entry
end

function superMegaAwesomeLibrary:_StepSnowFrostTargets(dt)
    if type(self._snowFrostTargets) ~= "table" then
        return
    end

    local resolvedDt = math.max(tonumber(dt) or 0, 0)
    local preserveDeposits = self._overlayPhysicsEnabled and self.isToggledOn and self._uiVisualSettings.Snow and self._overlayMode == "Snow"

    for target, entry in pairs(self._snowFrostTargets) do
        if not target or not target.Parent or type(entry) ~= "table" then
            self._snowFrostTargets[target] = nil
        else
            local isVisible = isNexusUIGuiObjectActuallyVisible(target)
            local currentAbsolutePosition = target.AbsolutePosition
            local currentAbsoluteSize = target.AbsoluteSize
            local previousAbsolutePosition = entry.LastAbsolutePosition or currentAbsolutePosition
            local previousAbsoluteSize = entry.LastAbsoluteSize or currentAbsoluteSize
            local deltaX = currentAbsolutePosition.X - previousAbsolutePosition.X
            local deltaY = currentAbsolutePosition.Y - previousAbsolutePosition.Y
            local deltaSizeX = currentAbsoluteSize.X - previousAbsoluteSize.X
            local deltaSizeY = currentAbsoluteSize.Y - previousAbsoluteSize.Y
            local motionDistance = math.sqrt(deltaX * deltaX + deltaY * deltaY)
            local resizeDistance = math.sqrt(deltaSizeX * deltaSizeX + deltaSizeY * deltaSizeY)
            local allowSurfacePhysics = preserveDeposits and isVisible

            entry.LastAbsolutePosition = currentAbsolutePosition
            entry.LastAbsoluteSize = currentAbsoluteSize
            entry.ShardCooldown = math.max((tonumber(entry.ShardCooldown) or 0) - resolvedDt, 0)

            if allowSurfacePhysics then
                local motionEnergy = motionDistance + resizeDistance * 0.75
                if motionEnergy > 0.18 then
                    entry.MotionAccumulator = (tonumber(entry.MotionAccumulator) or 0) + motionEnergy
                    local threshold = entry.Compact and 5.5 or 7.25
                    if entry.MotionAccumulator >= threshold then
                        local velocityScale = 1 / math.max(resolvedDt, 1 / 120)
                        self:_ShakeSnowOffTarget(entry, math.clamp(entry.MotionAccumulator / (entry.Compact and 26 or 34), 0.08, 0.62), {
                            MotionX = deltaX * velocityScale,
                            MotionY = deltaY * velocityScale,
                            ResizeX = deltaSizeX,
                            ResizeY = deltaSizeY
                        })
                        entry.MotionAccumulator = 0
                    end
                else
                    entry.MotionAccumulator = math.max((tonumber(entry.MotionAccumulator) or 0) - resolvedDt * 12, 0)
                end
            else
                entry.MotionAccumulator = 0
            end

            self:_EnsureSnowTargetProfile(entry, currentAbsoluteSize.X)
            self:_SpreadSnowMassProfile(entry, resolvedDt, allowSurfacePhysics)

            if not allowSurfacePhysics and type(entry.Specks) == "table" and #entry.Specks > 0 then
                local purgeCount = math.max(1, math.floor(#entry.Specks * math.clamp(resolvedDt * 3.5, 0.08, 1)))
                for _ = 1, purgeCount do
                    if #entry.Specks <= 0 then
                        break
                    end
                    local speck = table.remove(entry.Specks, 1)
                    if speck and speck.Parent then
                        speck:Destroy()
                    end
                end
            end
        end
    end
end

function superMegaAwesomeLibrary:_UpdateSnowFrostTargets(instant)
    if self.snowFrostOverlayFrame then
        self.snowFrostOverlayFrame.Visible = false
    end

    if type(self._snowFrostTargets) ~= "table" then
        return
    end

    local globalIntensity = math.clamp(tonumber(self._snowFrostIntensity) or 0, 0, 1)
    local allowSnowFrostTargets = self._overlayPhysicsEnabled and self.isToggledOn and self._uiVisualSettings.Snow and self._overlayMode == "Snow"

    for target, entry in pairs(self._snowFrostTargets) do
        if not target or not target.Parent or type(entry) ~= "table" then
            self._snowFrostTargets[target] = nil
        else
            local targetSize = target.AbsoluteSize
            local targetVisible = isNexusUIGuiObjectActuallyVisible(target)
            local segmentCount = self:_EnsureSnowTargetProfile(entry, targetSize.X)
            local displayProfile = entry.DisplayMassProfile or entry.MassProfile or {}
            local profileAverage = 0
            local profilePeak = 0
            for index = 1, segmentCount do
                local segmentMass = displayProfile[index] or 0
                profileAverage = profileAverage + segmentMass
                if segmentMass > profilePeak then
                    profilePeak = segmentMass
                end
            end
            if segmentCount > 0 then
                profileAverage = profileAverage / segmentCount
            end

            local baselineMass = math.clamp(globalIntensity * (entry.Weight or 1) * (entry.Compact and 0.24 or 0.3), 0, 0.36)
            local localIntensity = math.clamp(baselineMass + profileAverage * 0.92 + (entry.Deposit or 0) * 0.3, 0, 1.28)
            local showTargetFrost = allowSnowFrostTargets and localIntensity > 0.015 and targetVisible and targetSize.X > 0 and targetSize.Y > 0

            if not showTargetFrost then
                if entry.Overlay then
                    entry.Overlay.Visible = false
                end
                if type(entry.SegmentFrames) == "table" then
                    for index = 1, #entry.SegmentFrames do
                        local segmentFrame = entry.SegmentFrames[index]
                        if segmentFrame then
                            segmentFrame.Visible = false
                        end
                    end
                end
                if type(entry.IcicleFrames) == "table" then
                    for index = 1, #entry.IcicleFrames do
                        local icicleFrame = entry.IcicleFrames[index]
                        if icicleFrame then
                            icicleFrame.Visible = false
                        end
                    end
                end
            else
                entry.Overlay.Visible = true

                local compactScale = entry.Compact and 0.78 or 1
                local topHeight = math.max(2, math.floor((1.7 + ((baselineMass + profileAverage * 0.55) * 7.6 * compactScale)) * mobileScaleFactor + 0.5))
                local topTransparency = math.clamp(0.94 - (localIntensity * 0.38), 0.22, 0.95)
                local glazeHeight = math.max(topHeight + math.floor(4 * mobileScaleFactor + 0.5), math.floor(6 * mobileScaleFactor + 0.5))
                local maxIcicleHeight = math.min(
                    math.max(math.floor((baselineMass * 4 + profilePeak * (entry.Compact and 10 or 15)) * mobileScaleFactor + 0.5), math.floor(5 * mobileScaleFactor + 0.5)),
                    math.max(6, math.floor(targetSize.Y * (entry.Compact and 0.24 or 0.36)))
                )
                local renderBlobCount = math.max(entry.RenderBlobCount or #entry.SegmentFrames, 1)
                local segmentWidth = targetSize.X / math.max(segmentCount, 1)
                local renderBlobWidth = targetSize.X / math.max(renderBlobCount, 1)
                local blobInfluenceRadius = math.max(0.16, (1 / math.max(renderBlobCount, 1)) * (entry.Compact and 1.18 or 1.34))
                local renderedPeakHeight = topHeight
                local blobRenderInfo = {}

                if entry.Top then
                    entry.Top.Size = UDim2.new(1, 0, 0, topHeight)
                    entry.Top.BackgroundColor3 = Color3.fromRGB(236, 247, 255)
                    entry.Top.BackgroundTransparency = topTransparency
                end
                if entry.Glaze then
                    entry.Glaze.Size = UDim2.new(1, 0, 0, glazeHeight)
                    entry.Glaze.BackgroundTransparency = math.clamp(0.985 - (localIntensity * 0.58), 0.32, 0.975)
                end

                for index = 1, renderBlobCount do
                    local normalizedX = renderBlobCount == 1 and 0.5 or ((index - 0.5) / renderBlobCount)
                    local ridgeBias = math.sin(normalizedX * math.pi)
                    ridgeBias = ridgeBias * ridgeBias
                    local wave = (math.sin((entry.ProfilePhase or 0) + normalizedX * math.pi * 2.4) + 1) * 0.5
                    local weightedMass = 0
                    local totalWeight = 0
                    local localPeak = 0

                    for profileIndex = 1, segmentCount do
                        local segmentCenter = segmentCount == 1 and 0.5 or ((profileIndex - 0.5) / segmentCount)
                        local distance = math.abs(segmentCenter - normalizedX)
                        local influence = math.max(0, 1 - ((distance / blobInfluenceRadius) ^ 2))
                        if influence > 0 then
                            local segmentMass = displayProfile[profileIndex] or 0
                            weightedMass = weightedMass + segmentMass * influence
                            totalWeight = totalWeight + influence
                            if segmentMass > localPeak then
                                localPeak = segmentMass
                            end
                        end
                    end

                    local blobMass = totalWeight > 0 and (weightedMass / totalWeight) or 0
                    local bandMass = math.clamp(blobMass + baselineMass * (0.94 + ridgeBias * 0.52) + wave * baselineMass * 0.16, 0, 1.3)
                    local segmentHeight = math.max(topHeight, math.floor((2.2 + bandMass * (entry.Compact and 9.5 or 14.5) + ridgeBias * 3.6) * mobileScaleFactor + 0.5))
                    local segmentFrame = entry.SegmentFrames[index]
                    local segmentPixelWidth = math.min(
                        targetSize.X + math.floor(10 * mobileScaleFactor + 0.5),
                        math.max(
                            math.floor(renderBlobWidth * (entry.Compact and 1.55 or 1.85) + 0.5),
                            math.floor(renderBlobWidth + 8 * mobileScaleFactor + 0.5)
                        ) + math.floor(bandMass * renderBlobWidth * (entry.Compact and 0.22 or 0.34) + 0.5)
                    )
                    local segmentCenterX = normalizedX * targetSize.X
                    local segmentX = math.floor(segmentCenterX - segmentPixelWidth * 0.5 + 0.5)
                    renderedPeakHeight = math.max(renderedPeakHeight, segmentHeight)

                    if segmentFrame then
                        segmentFrame.Visible = bandMass > 0.01
                        if segmentFrame.Visible then
                            segmentFrame.Position = UDim2.new(0, segmentX, 0, 0)
                            segmentFrame.Size = UDim2.new(0, segmentPixelWidth, 0, segmentHeight)
                            segmentFrame.BackgroundColor3 = Color3.fromRGB(236, 247, 255):Lerp(
                                Color3.fromRGB(154, 207, 255),
                                math.clamp((bandMass * 0.22) + wave * 0.06, 0.04, 0.32)
                            )
                            segmentFrame.BackgroundTransparency = math.clamp(0.78 - (bandMass * 0.28), 0.14, 0.82)

                            local segmentGradient = segmentFrame:FindFirstChildOfClass("UIGradient")
                            if segmentGradient then
                                segmentGradient.Color = ColorSequence.new({
                                    ColorSequenceKeypoint.new(0, Color3.fromRGB(245, 250, 255)),
                                    ColorSequenceKeypoint.new(0.46, Color3.fromRGB(223, 240, 255)),
                                    ColorSequenceKeypoint.new(1, Color3.fromRGB(172, 215, 255))
                                })
                                segmentGradient.Transparency = NumberSequence.new({
                                    NumberSequenceKeypoint.new(0, math.clamp(0.04 + bandMass * 0.02, 0.04, 0.12)),
                                    NumberSequenceKeypoint.new(0.72, math.clamp(0.12 + bandMass * 0.06, 0.1, 0.3)),
                                    NumberSequenceKeypoint.new(1, math.clamp(0.28 + bandMass * 0.12, 0.22, 0.46))
                                })
                            end

                            blobRenderInfo[#blobRenderInfo + 1] = {
                                Strength = bandMass,
                                Height = segmentHeight,
                                Width = segmentPixelWidth,
                                CenterX = segmentCenterX,
                                Wave = wave,
                                Score = bandMass * (segmentHeight / math.max(1, topHeight))
                            }
                        end
                    end
                end

                table.sort(blobRenderInfo, function(left, right)
                    return (left.Score or 0) > (right.Score or 0)
                end)

                for index = 1, #(entry.IcicleFrames or {}) do
                    local icicleFrame = entry.IcicleFrames[index]
                    local sourceBlob = blobRenderInfo[index]
                    if icicleFrame and sourceBlob and sourceBlob.Strength > 0.16 then
                        local icicleHeight = math.min(
                            math.floor((sourceBlob.Strength * (entry.Compact and 9 or 13) * (0.6 + sourceBlob.Wave * 0.35)) * mobileScaleFactor + 0.5),
                            maxIcicleHeight
                        )
                        if icicleHeight > 0 then
                            local horizontalNudge = (index % 2 == 0 and -1 or 1) * sourceBlob.Width * 0.12
                            icicleFrame.Visible = true
                            icicleFrame.Position = UDim2.new(0, math.floor(sourceBlob.CenterX + horizontalNudge + 0.5), 0, sourceBlob.Height - 1)
                            icicleFrame.Size = UDim2.new(
                                0,
                                math.max(2, math.floor(math.min(segmentWidth * (entry.Compact and 0.42 or 0.36), sourceBlob.Width * 0.16) + 0.5)),
                                0,
                                icicleHeight
                            )
                            icicleFrame.BackgroundColor3 = Color3.fromRGB(194, 228, 255)
                            icicleFrame.BackgroundTransparency = math.clamp(0.68 - sourceBlob.Strength * 0.16, 0.18, 0.72)
                        else
                            icicleFrame.Visible = false
                        end
                    elseif icicleFrame then
                        icicleFrame.Visible = false
                    end
                end

                local capContainerHeight = math.max(
                    renderedPeakHeight + maxIcicleHeight + math.floor(4 * mobileScaleFactor + 0.5),
                    math.floor((entry.Compact and 14 or 18) * mobileScaleFactor + 0.5)
                )
                if entry.CapContainer then
                    entry.CapContainer.Size = UDim2.new(1, 0, 0, capContainerHeight)
                end

                entry.CapHeight = renderedPeakHeight

                if type(entry.Specks) == "table" then
                    local speckTransparency = math.clamp(0.86 - (localIntensity * 0.46), 0.12, 0.82)
                    for index = #entry.Specks, 1, -1 do
                        local speck = entry.Specks[index]
                        if speck and speck.Parent then
                            speck.BackgroundTransparency = speckTransparency
                        else
                            table.remove(entry.Specks, index)
                        end
                    end
                end
            end
        end
    end
end

function superMegaAwesomeLibrary:_FindSnowLandingTarget(localX, previousBottomY, nextBottomY)
    if not self._overlayPhysicsEnabled or type(self._snowFrostTargets) ~= "table" or not self.mainFrameYay or not self.mainFrameYay.Parent then
        return nil, nil
    end

    local mainAbsolutePosition = self.mainFrameYay.AbsolutePosition
    local resolvedX = tonumber(localX) or 0
    local previousY = tonumber(previousBottomY) or 0
    local nextY = tonumber(nextBottomY) or 0
    local bestEntry = nil
    local bestSurfaceY = nil

    for target, entry in pairs(self._snowFrostTargets) do
        if entry
            and entry.CatchSnow ~= false
            and target
            and target.Parent
            and isNexusUIGuiObjectActuallyVisible(target) then
            local targetAbsolutePosition = target.AbsolutePosition
            local targetAbsoluteSize = target.AbsoluteSize
            local localLeft = targetAbsolutePosition.X - mainAbsolutePosition.X
            local localTop = targetAbsolutePosition.Y - mainAbsolutePosition.Y + (entry.CatchOffsetY or 0)
            local insetX = math.min(entry.CatchInsetX or (8 * mobileScaleFactor), math.max(0, (targetAbsoluteSize.X * 0.28)))
            local leftBound = localLeft + insetX
            local rightBound = localLeft + targetAbsoluteSize.X - insetX

            if rightBound > leftBound
                and resolvedX >= leftBound
                and resolvedX <= rightBound
                and previousY <= localTop
                and nextY >= localTop
                and (bestSurfaceY == nil or localTop < bestSurfaceY) then
                bestEntry = entry
                bestSurfaceY = localTop
            end
        end
    end

    return bestEntry, bestSurfaceY
end

function superMegaAwesomeLibrary:_DepositSnowOnTarget(entry, localX, amount)
    if type(entry) ~= "table" or not entry.Target or not entry.Target.Parent or not entry.CapContainer or not entry.CapContainer.Parent then
        return
    end

    local targetSize = entry.Target.AbsoluteSize
    if targetSize.X <= 0 then
        return
    end

    local mainAbsolutePosition = self.mainFrameYay and self.mainFrameYay.AbsolutePosition or Vector2.new(0, 0)
    local targetAbsolutePosition = entry.Target.AbsolutePosition
    local relativeX = math.clamp(
        (tonumber(localX) or 0) - (targetAbsolutePosition.X - mainAbsolutePosition.X),
        4 * mobileScaleFactor,
        math.max(4 * mobileScaleFactor, targetSize.X - 4 * mobileScaleFactor)
    )

    self:_InjectSnowMassIntoTarget(entry, relativeX / math.max(1, targetSize.X), amount)

    if (entry.MaxSpecks or 0) <= 0 then
        return
    end
    if math.random() > (entry.Compact and 0.22 or 0.34) then
        return
    end

    local capHeightPixels = math.max(1, math.floor(((entry.CapHeight or 0) + 2 * mobileScaleFactor) + 0.5))
    local speckWidth = math.max(3 * mobileScaleFactor, (entry.Compact and math.random(5, 9) or math.random(7, 13)) * mobileScaleFactor)
    local speckHeight = math.max(1, math.floor((entry.Compact and math.random(1, 2) or math.random(2, 4)) * mobileScaleFactor + 0.5))
    local speck = makeThingExist("Frame", {
        BackgroundColor3 = Color3.fromRGB(232, 246, 255),
        BackgroundTransparency = 0.22,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0, relativeX + math.random(-3, 3) * mobileScaleFactor, 0, math.random(0, math.max(0, capHeightPixels - speckHeight))),
        Size = UDim2.new(0, speckWidth, 0, speckHeight),
        ZIndex = (entry.Overlay and entry.Overlay.ZIndex or 3) + 4,
        Parent = entry.CapContainer
    })
    makeThingExist("UICorner", {CornerRadius = UDim.new(1, 0), Parent = speck})

    table.insert(entry.Specks, speck)
    while #entry.Specks > (entry.MaxSpecks or 12) do
        local oldestSpeck = table.remove(entry.Specks, 1)
        if oldestSpeck and oldestSpeck.Parent then
            oldestSpeck:Destroy()
        end
    end
end

function superMegaAwesomeLibrary:_ShakeSnowOffTarget(targetOrEntry, strength, options)
    if not self._overlayPhysicsEnabled then
        return
    end

    local entry = targetOrEntry
    if targetOrEntry and typeof(targetOrEntry) == "Instance" then
        entry = self._snowFrostTargets and self._snowFrostTargets[targetOrEntry]
    end
    if type(entry) ~= "table" or not entry.Target or not entry.Target.Parent then
        return
    end

    local segmentCount = self:_EnsureSnowTargetProfile(entry, entry.Target.AbsoluteSize.X)
    local massProfile = entry.MassProfile or {}
    local displayProfile = entry.DisplayMassProfile or {}
    local specks = entry.Specks or {}
    local removalStrength = math.clamp(tonumber(strength) or 0.2, 0.05, 1)
    local totalMass = 0
    for index = 1, segmentCount do
        totalMass = totalMass + (massProfile[index] or 0)
    end
    if #specks <= 0 and totalMass <= 0.02 and (entry.Deposit or 0) <= 0.01 then
        return
    end

    local mainAbsolutePosition = self.mainFrameYay and self.mainFrameYay.AbsolutePosition or Vector2.new(0, 0)
    local targetAbsolutePosition = entry.Target.AbsolutePosition
    local targetLocalTop = targetAbsolutePosition.Y - mainAbsolutePosition.Y + math.max(1, (entry.CapHeight or 0) - math.floor(2 * mobileScaleFactor + 0.5))
    local segmentWidth = segmentCount > 0 and (entry.Target.AbsoluteSize.X / segmentCount) or 0
    local motionX = type(options) == "table" and tonumber(options.MotionX) or 0
    local motionY = type(options) == "table" and tonumber(options.MotionY) or 0
    local removalPasses = math.max(1, math.floor((segmentCount * removalStrength) * (entry.Compact and 0.18 or 0.24) + 0.5))
    local canEmitShards = (tonumber(entry.ShardCooldown) or 0) <= 0

    for _ = 1, removalPasses do
        local pickIndex = nil
        local pickScore = 0
        for index = 1, segmentCount do
            local segmentMass = massProfile[index] or 0
            if segmentMass > 0.01 then
                local score = segmentMass * (0.55 + math.random() * 0.45)
                if score > pickScore then
                    pickScore = score
                    pickIndex = index
                end
            end
        end

        if not pickIndex then
            break
        end

        local segmentMass = massProfile[pickIndex] or 0
        local removedMass = math.min(segmentMass, math.max(0.035, segmentMass * (0.34 + removalStrength * 0.38)))
        massProfile[pickIndex] = math.max(segmentMass - removedMass, 0)
        if displayProfile[pickIndex] ~= nil then
            displayProfile[pickIndex] = math.max(displayProfile[pickIndex] - removedMass * 0.5, massProfile[pickIndex])
        end

        if canEmitShards and segmentWidth > 0 then
            local emitX = (targetAbsolutePosition.X - mainAbsolutePosition.X) + ((pickIndex - 0.5) * segmentWidth)
            local shardCount = removedMass >= 0.12 and 2 or 1
            for shardIndex = 1, shardCount do
                self:_SpawnIceShard(
                    emitX + math.random(-4, 4) * mobileScaleFactor,
                    targetLocalTop + math.random(-1, 2) * mobileScaleFactor,
                    {
                        Width = math.max(2 * mobileScaleFactor, (3 + removedMass * 16 + shardIndex) * mobileScaleFactor * 0.5),
                        Height = math.max(6 * mobileScaleFactor, (6 + removedMass * 28 + shardIndex * 2) * mobileScaleFactor * 0.55),
                        VelocityX = math.clamp(motionX * 0.14 + math.random(-36, 36) * mobileScaleFactor, -150, 150),
                        VelocityY = math.clamp(math.max(28 * mobileScaleFactor, math.abs(motionY) * 0.04) + math.random(18, 44) * mobileScaleFactor, 18, 180),
                        Gravity = math.random(180, 260) * mobileScaleFactor,
                        RotationSpeed = math.random(-140, 140),
                        DepositAmount = removedMass * (entry.Compact and 0.82 or 0.96)
                    }
                )
            end
        end
    end

    local removeCount = math.min(#specks, math.max(1, math.floor(#specks * removalStrength + 0.5)))
    for _ = 1, removeCount do
        if #specks <= 0 then
            break
        end
        local index = math.random(1, #specks)
        local speck = table.remove(specks, index)
        if speck and speck.Parent then
            speck:Destroy()
        end
    end

    if canEmitShards then
        entry.ShardCooldown = entry.Compact and 0.05 or 0.035
    end
    entry.Deposit = math.max((tonumber(entry.Deposit) or 0) - (removalStrength * 0.16), 0)
    self:_UpdateSnowFrostTargets(true)
end

function superMegaAwesomeLibrary:_ShakeVisibleSnowTargets(strength)
    if not self._overlayPhysicsEnabled or type(self._snowFrostTargets) ~= "table" then
        return
    end

    local visibleEntries = {}
    for target, entry in pairs(self._snowFrostTargets) do
        if target
            and entry
            and target.Parent
            and isNexusUIGuiObjectActuallyVisible(target)
            and ((entry.Deposit or 0) > 0.02 or (type(entry.Specks) == "table" and #entry.Specks > 0)) then
            table.insert(visibleEntries, entry)
        end
    end

    if #visibleEntries <= 0 then
        return
    end

    local shakeCount = math.min(#visibleEntries, math.max(1, math.floor(#visibleEntries * math.clamp(tonumber(strength) or 0.18, 0.05, 1) * 0.5 + 0.5)))
    for _ = 1, shakeCount do
        local index = math.random(1, #visibleEntries)
        local entry = table.remove(visibleEntries, index)
        self:_ShakeSnowOffTarget(entry, strength)
        if #visibleEntries <= 0 then
            break
        end
    end
end

function superMegaAwesomeLibrary:Totallyspringedoff(targetOrEntry, strength, options)
    self:_ShakeSnowOffTarget(targetOrEntry, strength, options)
end

function superMegaAwesomeLibrary:_SpawnSnowflake(startX, startY, options)
    if not self.snowLayerFrame or not self.snowLayerFrame.Parent then
        return
    end
    options = options or {}
    local width = self._cachedViewportWidth or 200
    local height = self._cachedViewportHeight or 320
    local size = math.max(4 * mobileScaleFactor, tonumber(options.Size) or (math.random(7, 12) * mobileScaleFactor))
    local resolvedStartX = tonumber(startX)
    if resolvedStartX == nil then
        resolvedStartX = math.random(0, math.max(0, math.floor(math.max(0, width - size) + 0.5)))
    else
        resolvedStartX = math.clamp(resolvedStartX, 0, math.max(0, width - size))
    end
    local resolvedStartY = tonumber(startY)
    if resolvedStartY == nil then
        resolvedStartY = math.random(0, math.max(0, math.floor(10 * mobileScaleFactor + 0.5)))
    else
        resolvedStartY = math.clamp(resolvedStartY, 0, math.max(0, height - size))
    end
    local flakeColor = Color3.fromRGB(224 + math.random(0, 18), 240 + math.random(0, 12), 255)
    local flake = makeThingExist("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.new(0, size, 0, size),
        Position = UDim2.new(0, resolvedStartX, 0, resolvedStartY),
        Rotation = math.random(0, 359),
        ZIndex = 12,
        Parent = self.snowLayerFrame
    })
    local flakeParts = {}
    local armThickness = math.max(1, math.floor(size * 0.14 + 0.5))
    for _, rotation in ipairs({0, 60, -60}) do
        local arm = makeThingExist("Frame", {
            BackgroundColor3 = flakeColor,
            BackgroundTransparency = math.random(10, 24) / 100,
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            Size = UDim2.new(0, armThickness, 0, math.max(3, math.floor(size * 0.94 + 0.5))),
            Rotation = rotation,
            ZIndex = 13,
            Parent = flake
        })
        makeThingExist("UICorner", {CornerRadius = UDim.new(1, 0), Parent = arm})
        table.insert(flakeParts, arm)
    end
    local centerDot = makeThingExist("Frame", {
        BackgroundColor3 = Color3.fromRGB(248, 250, 255),
        BackgroundTransparency = 0.08,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(0, math.max(2, math.floor(size * 0.28 + 0.5)), 0, math.max(2, math.floor(size * 0.28 + 0.5))),
        ZIndex = 14,
        Parent = flake
    })
    makeThingExist("UICorner", {CornerRadius = UDim.new(1, 0), Parent = centerDot})
    table.insert(flakeParts, centerDot)
    local glow = makeThingExist("ImageLabel", {
        BackgroundTransparency = 1,
        Image = "rbxassetid://5028857084",
        ImageColor3 = flakeColor,
        ImageTransparency = 0.88,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(1.4, 0, 1.4, 0),
        ZIndex = 11,
        Parent = flake
    })

    local baseTransparency = math.random(10, 24) / 100
    local fallSpeed = tonumber(options.FallSpeed) or (math.random(24, 38) * mobileScaleFactor)
    for _, part in ipairs(flakeParts) do
        part.BackgroundTransparency = baseTransparency
    end

    table.insert(self._snowflakes, {
        overlayType = "Snow",
        instance = flake,
        parts = flakeParts,
        glow = glow,
        xOffset = resolvedStartX,
        velocityX = tonumber(options.VelocityX) or (math.random(-8, 8) * mobileScaleFactor),
        velocityY = tonumber(options.VelocityY) or fallSpeed,
        airDrag = tonumber(options.AirDrag) or 1.45,
        maxFallSpeed = tonumber(options.MaxFallSpeed) or (fallSpeed * 2.2),
        driftAmount = tonumber(options.DriftAmount) or (math.random(10, 22) * mobileScaleFactor),
        swirlAmount = tonumber(options.SwirlAmount) or (math.random(2, 8) * mobileScaleFactor),
        driftSpeed = tonumber(options.DriftSpeed) or (math.random(4, 10) / 10),
        twinkleSpeed = tonumber(options.TwinkleSpeed) or (math.random(7, 14) / 10),
        baseTransparency = baseTransparency,
        phase = math.random() * math.pi * 2,
        spin = tonumber(options.Spin) or math.random(-8, 8),
        size = size,
        yOffset = flake.Position.Y.Offset,
        depositAmount = tonumber(options.DepositAmount) or (options.StartInside == true and 0.18 or 0.08),
        startInside = options.StartInside == true
    })
end

function superMegaAwesomeLibrary:_SpawnRainDrop()
    if not self.snowLayerFrame or not self.snowLayerFrame.Parent then
        return
    end
    local width = self._cachedViewportWidth or 200
    local height = self._cachedViewportHeight or 320
    local depthScale = math.random(62, 150) / 100
    local length = (math.random(16, 30) * depthScale + 4) * mobileScaleFactor
    local thickness = math.max(1, math.floor((0.8 + depthScale * 0.9) * mobileScaleFactor + 0.5))
    local startY = -length - math.random(6, 28)
    local fallSpeed = (math.random(320, 520) * depthScale) * mobileScaleFactor
    local windSpeed = (math.random(24, 56) * depthScale) * mobileScaleFactor
    local travelHeight = math.max(1, (height - startY) + (8 * mobileScaleFactor))
    local projectedTravelX = (windSpeed / math.max(fallSpeed, 1)) * travelHeight
    local safeMargin = math.max(8 * mobileScaleFactor, length * 0.22)
    local startMinX = safeMargin
    local startMaxX = width - safeMargin - projectedTravelX
    local startX
    if startMaxX >= startMinX then
        startX = math.random(math.floor(startMinX + 0.5), math.floor(startMaxX + 0.5))
    else
        startX = math.clamp((width - projectedTravelX) * 0.5, safeMargin, width - safeMargin)
    end
    local angle = math.deg(math.atan2(fallSpeed, windSpeed)) - 90
    local drop = makeThingExist("Frame", {
        BorderSizePixel = 0,
        BackgroundColor3 = Color3.fromRGB(176 + math.random(0, 26), 208 + math.random(0, 26), 255),
        BackgroundTransparency = math.random(18, 38) / 100,
        Position = UDim2.new(0, startX, 0, startY),
        Size = UDim2.new(0, thickness, 0, length),
        Rotation = angle,
        ZIndex = 11,
        Parent = self.snowLayerFrame
    })
    makeThingExist("UICorner", {CornerRadius = UDim.new(1, 0), Parent = drop})
    makeThingExist("UIGradient", {
        Rotation = 90,
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.18, 0.28),
            NumberSequenceKeypoint.new(0.82, 0.12),
            NumberSequenceKeypoint.new(1, 1)
        }),
        Parent = drop
    })
    table.insert(self._snowflakes, {
        overlayType = "RainDrop",
        instance = drop,
        xOffset = startX,
        yOffset = startY,
        velocityX = windSpeed,
        velocityY = fallSpeed,
        baseWindSpeed = windSpeed,
        angle = angle,
        width = thickness,
        length = length,
        baseTransparency = drop.BackgroundTransparency,
        driftSpeed = math.random(11, 24) / 10,
        windJitter = math.random(2, 7) * mobileScaleFactor,
        stretchPulse = math.random(10, 18) / 10,
        splashChance = 0.8 + math.random() * 0.18,
        phase = math.random() * math.pi * 2,
        impactY = height - safeMargin
    })
end

function superMegaAwesomeLibrary:_SpawnRainSplash(xPosition, yPosition)
    if not self.snowLayerFrame or not self.snowLayerFrame.Parent then
        return
    end
    local splash = makeThingExist("Frame", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.new(0, xPosition, 0, yPosition),
        Size = UDim2.new(0, 28 * mobileScaleFactor, 0, 14 * mobileScaleFactor),
        ZIndex = 11,
        Parent = self.snowLayerFrame
    })
    local splashColor = Color3.fromRGB(194 + math.random(0, 18), 224 + math.random(0, 18), 255)
    local ripple = makeThingExist("Frame", {
        BorderSizePixel = 0,
        BackgroundColor3 = splashColor,
        BackgroundTransparency = 0.28,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 1, -1 * mobileScaleFactor),
        Size = UDim2.new(0, 6 * mobileScaleFactor, 0, math.max(1, math.floor(2 * mobileScaleFactor + 0.5))),
        ZIndex = 12,
        Parent = splash
    })
    makeThingExist("UICorner", {CornerRadius = UDim.new(1, 0), Parent = ripple})
    local leftDroplet = makeThingExist("Frame", {
        BorderSizePixel = 0,
        BackgroundColor3 = splashColor,
        BackgroundTransparency = 0.18,
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.new(0.5, -2 * mobileScaleFactor, 1, -1 * mobileScaleFactor),
        Size = UDim2.new(0, math.max(1, math.floor(2 * mobileScaleFactor + 0.5)), 0, 6 * mobileScaleFactor),
        Rotation = -32,
        ZIndex = 12,
        Parent = splash
    })
    makeThingExist("UICorner", {CornerRadius = UDim.new(1, 0), Parent = leftDroplet})
    local rightDroplet = makeThingExist("Frame", {
        BorderSizePixel = 0,
        BackgroundColor3 = splashColor,
        BackgroundTransparency = 0.18,
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.new(0.5, 2 * mobileScaleFactor, 1, -1 * mobileScaleFactor),
        Size = UDim2.new(0, math.max(1, math.floor(2 * mobileScaleFactor + 0.5)), 0, 6 * mobileScaleFactor),
        Rotation = 32,
        ZIndex = 12,
        Parent = splash
    })
    makeThingExist("UICorner", {CornerRadius = UDim.new(1, 0), Parent = rightDroplet})

    local life = math.random(10, 18) / 100
    table.insert(self._snowflakes, {
        overlayType = "RainSplash",
        instance = splash,
        ripple = ripple,
        leftDroplet = leftDroplet,
        rightDroplet = rightDroplet,
        life = life,
        totalLife = life,
        spread = math.random(8, 16) * mobileScaleFactor,
        rise = math.random(4, 8) * mobileScaleFactor
    })
end

function superMegaAwesomeLibrary:_SpawnStarParticle()
    if not self.snowLayerFrame or not self.snowLayerFrame.Parent then
        return
    end
    local width = self._cachedViewportWidth or 200
    local height = self._cachedViewportHeight or 320
    local size = (math.random(10, 28) / 10) * mobileScaleFactor
    local startX = math.random(0, width)
    local startY = math.random(0, height)
    local star = makeThingExist("ImageLabel", {
        BackgroundTransparency = 1,
        Image = "rbxassetid://3570695787",
        ImageColor3 = Color3.fromRGB(224 + math.random(0, 28), 233 + math.random(0, 20), 255),
        ImageTransparency = math.random(22, 56) / 100,
        Position = UDim2.new(0, startX, 0, startY),
        Size = UDim2.new(0, size, 0, size),
        ZIndex = 10,
        Parent = self.snowLayerFrame
    })
    table.insert(self._snowflakes, {
        overlayType = "Stars",
        instance = star,
        xOffset = startX,
        yOffset = startY,
        velocityX = (math.random(-16, 16) / 10) * mobileScaleFactor,
        velocityY = (math.random(-9, 9) / 10) * mobileScaleFactor,
        baseSize = size,
        driftAmount = math.random(5, 18) * mobileScaleFactor,
        driftLift = math.random(4, 14) * mobileScaleFactor,
        driftSpeed = math.random(3, 10) / 10,
        twinkleSpeed = math.random(7, 18) / 10,
        pulseAmount = (math.random(8, 24) / 100),
        baseTransparency = star.ImageTransparency,
        phase = math.random() * math.pi * 2
    })
end

function superMegaAwesomeLibrary:_SetSnowEnabled(enabled)
    self._uiVisualSettings.Snow = enabled == true
    if self._uiVisualSettings.Snow and self._overlayMode == "None" then
        self:_SetOverlayMode(self._lastActiveOverlayMode or self.config.DefaultOverlayMode or "Snow")
    end
    if self.snowLayerFrame then
        self.snowLayerFrame.Visible = self._uiVisualSettings.Snow and self.isToggledOn and self._overlayMode ~= "None"
    end
    if not self._uiVisualSettings.Snow or not self.isToggledOn or self._overlayMode == "None" then
        self._overlayUpdateAccumulator = 0
        self._snowSpawnAccumulator = 0
        self._snowFrostExposure = 0
        self._snowPhysicsMoveAccumulator = 0
        self:_SetSnowFrostIntensity(0, true)
        self:_ClearSnowflakes()
    end
end

function superMegaAwesomeLibrary:_SetOverlayMode(mode)
    local normalized = string.lower(tostring(mode or "snow"))
    local resolved = "Snow"
    if normalized == "rain" then
        resolved = "Snow"
        if not self._rainOverlayDisabledNotified and not self._isApplyingConfig then
            self._rainOverlayDisabledNotified = true
            self:Notify({
                Title = "Overlay",
                Description = "Rain overlay is disabled for now.",
                Duration = 3
            })
        end
    elseif normalized == "stars" or normalized == "star" then
        resolved = "Stars"
    elseif normalized == "none" or normalized == "off" then
        resolved = "None"
    end
    local changed = self._overlayMode ~= resolved
    self._overlayMode = resolved
    if resolved ~= "None" then
        self._lastActiveOverlayMode = resolved
    end
    if self.uiOverlayModeValueLabel then
        self.uiOverlayModeValueLabel.Text = resolved
    end
    if self.snowLayerFrame then
        self.snowLayerFrame.Visible = self.isToggledOn and self._uiVisualSettings.Snow and resolved ~= "None"
    end
    if changed or resolved == "None" then
        self._overlayUpdateAccumulator = 0
        self._snowSpawnAccumulator = 0
        if resolved ~= "Snow" then
            self._snowFrostExposure = 0
            self._snowPhysicsMoveAccumulator = 0
            self:_SetSnowFrostIntensity(0, true)
        end
        self:_ClearSnowflakes()
    end
end

function superMegaAwesomeLibrary:_SetBackgroundEffectsEnabled(enabled)
    if self.config and self.config.ForceBackgroundEffects == true then
        enabled = true
    end
    self._uiVisualSettings.BackgroundEffects = enabled == true
    if not self._uiVisualSettings.BackgroundEffects then
        self._backgroundFxAccumulator = 0
    end
    if self.mainBackgroundEffectsFrame then
        self.mainBackgroundEffectsFrame.Visible = self._uiVisualSettings.BackgroundEffects and self.isToggledOn
    end
    self:_ApplyBackgroundEffectsOpacity(true)
end

function superMegaAwesomeLibrary:_ApplyBackgroundEffectsOpacity(instant)
    if not self.mainBackgroundEffectsFrame then
        return
    end

    local targetTransparency = 1 - math.clamp(tonumber(self._backgroundOverlayOpacity) or 0.55, 0, 1)
    self.config.BackgroundOverlayOpacity = math.clamp(tonumber(self._backgroundOverlayOpacity) or 0.1, 0, 1)

    if instant then
        self.mainBackgroundEffectsFrame.BackgroundTransparency = targetTransparency
        return
    end

    smoothMoveGoWoosh(self.mainBackgroundEffectsFrame, {
        BackgroundTransparency = targetTransparency
    }, 0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
end

function superMegaAwesomeLibrary:SetBackgroundOverlayOpacity(opacity, skipSliderSync)
    self._backgroundOverlayOpacity = math.clamp(tonumber(opacity) or self._backgroundOverlayOpacity or 0.55, 0, 1)
    self.config.BackgroundOverlayOpacity = self._backgroundOverlayOpacity
    if not skipSliderSync and self.uiBackgroundOpacitySliderRef and type(self.uiBackgroundOpacitySliderRef.Set) == "function" then
        self.uiBackgroundOpacitySliderRef:Set(self._backgroundOverlayOpacity, true)
    end
    self:_ApplyBackgroundEffectsOpacity(false)
end

function superMegaAwesomeLibrary:SetOverlayPhysicsEnabled(enabled, skipNotification)
    self._overlayPhysicsEnabled = enabled == true
    if not self._overlayPhysicsEnabled then
        self._snowPhysicsMoveAccumulator = 0
        self._snowFrostExposure = 0
        if type(self._snowFrostTargets) == "table" then
            for _, entry in pairs(self._snowFrostTargets) do
                if type(entry) == "table" then
                    entry.Deposit = 0
                    if type(entry.MassProfile) == "table" then
                        for index = 1, #entry.MassProfile do
                            entry.MassProfile[index] = 0
                        end
                    end
                    if type(entry.DisplayMassProfile) == "table" then
                        for index = 1, #entry.DisplayMassProfile do
                            entry.DisplayMassProfile[index] = 0
                        end
                    end
                end
            end
        end
        self:_SetSnowFrostIntensity(0, true)
        if self.uiOverlayPhysicsToggleRef and type(self.uiOverlayPhysicsToggleRef.Get) == "function" and self.uiOverlayPhysicsToggleRef:Get() ~= false then
            self.uiOverlayPhysicsToggleRef:Set(false, true)
        end
    else
        if self.uiOverlayPhysicsToggleRef and type(self.uiOverlayPhysicsToggleRef.Get) == "function" and self.uiOverlayPhysicsToggleRef:Get() ~= true then
            self.uiOverlayPhysicsToggleRef:Set(true, true)
        end
        if not skipNotification and not self._isApplyingConfig then
            self:Notify({
                Title = "Overlay Physics",
                Description = "PERFORMANCE INTENSIVE BBG!",
                Duration = 3.2
            })
        end
    end
end

function superMegaAwesomeLibrary:_SetSnowFrostIntensity(intensity, instant)
    local resolvedIntensity = math.clamp(tonumber(intensity) or 0, 0, 1)
    self._snowFrostIntensity = resolvedIntensity

    if self.snowFrostOverlayFrame then
        self.snowFrostOverlayFrame.Visible = false
    end

    self:_UpdateSnowFrostTargets(instant)
end

function superMegaAwesomeLibrary:_SetNameHidden(enabled)
    self._uiVisualSettings.HideName = enabled == true
    local hideName = self._uiVisualSettings.HideName == true

    if self.userNameLabel then
        self.userNameLabel.Visible = not hideName
        if not hideName then
            self.userNameLabel.Text = "@" .. tostring(theOneAndOnlyPlayer.Name)
        end
    end

    if self._espPreviewHeaderTag then
        self._espPreviewHeaderTag.Visible = not hideName
        if not hideName then
            self._espPreviewHeaderTag.Text = "@" .. tostring(theOneAndOnlyPlayer.Name)
        end
    end

    if self._espPreviewPanel then
        self:_UpdateESPPreview(0)
    end
end

function superMegaAwesomeLibrary:_SetTextGradientEnabled(enabled)
    self._uiVisualSettings.TextGradient = enabled == true
    if not self._uiVisualSettings.TextGradient then
        self._gradientAnimationAccumulator = 0
    end
    local accent = self.config.AccentColor
    local gradientSweepSpeed = 0.9
    local animationTime = tonumber(self._textGradientAnimationTime) or 0
    local sweepX = ((animationTime * gradientSweepSpeed) % 2) - 1
    for i = #self._gradientObjects, 1, -1 do
        self._gradientObjects[i] = nil
    end
    for _, label in ipairs(self._gradientLabels) do
        if label and label.Parent then
            local gradientObj = label:FindFirstChild("NexusUITextGradient")
            if self._uiVisualSettings.TextGradient then
                if not gradientObj then
                    gradientObj = makeThingExist("UIGradient", {
                        Name = "NexusUITextGradient",
                        Rotation = 0,
                        Parent = label
                    })
                end
                gradientObj.Rotation = 0
                gradientObj.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, accent:Lerp(Color3.new(1, 1, 1), 0.2)),
                    ColorSequenceKeypoint.new(0.55, Color3.new(1, 1, 1)),
                    ColorSequenceKeypoint.new(1, accent:Lerp(Color3.new(1, 1, 1), 0.35))
                })
                gradientObj.Offset = Vector2.new(sweepX, 0)
                table.insert(self._gradientObjects, gradientObj)
            elseif gradientObj then
                gradientObj:Destroy()
            end
        end
    end
end

function superMegaAwesomeLibrary:_AnimateTextGradients(dt)
    if not self._uiVisualSettings.TextGradient then
        return
    end

    self._gradientAnimationAccumulator = (tonumber(self._gradientAnimationAccumulator) or 0) + (dt or 0)
    if self._gradientAnimationAccumulator < (1 / 30) then
        return
    end
    local resolvedDt = self._gradientAnimationAccumulator
    self._gradientAnimationAccumulator = 0

    local gradientSweepSpeed = 0.9
    self._textGradientAnimationTime = (tonumber(self._textGradientAnimationTime) or 0) + resolvedDt
    local sweepX = ((self._textGradientAnimationTime * gradientSweepSpeed) % 2) - 1
    local animatedOffset = Vector2.new(sweepX, 0)

    for i = #self._gradientObjects, 1, -1 do
        local gradientObj = self._gradientObjects[i]
        if gradientObj and gradientObj.Parent then
            gradientObj.Rotation = 0
            gradientObj.Offset = animatedOffset
        else
            table.remove(self._gradientObjects, i)
        end
    end
end

function superMegaAwesomeLibrary:ApplyFontPreset(index)
    if #self._fontPresets == 0 then
        return
    end
    local normalizedIndex = tonumber(index) or (self._fontPresetIndex + 1)
    if normalizedIndex > #self._fontPresets then
        normalizedIndex = 1
    elseif normalizedIndex < 1 then
        normalizedIndex = #self._fontPresets
    end
    self._fontPresetIndex = normalizedIndex
    local preset = self._fontPresets[self._fontPresetIndex]
    local targetFontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
    if preset.Family then
        local okFont, generatedFont = pcall(function()
            return Font.new(preset.Family, preset.Weight or Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
        end)
        if okFont then
            targetFontFace = generatedFont
        end
    elseif preset.EnumFont then
        pcall(function()
            targetFontFace = Font.fromEnum(preset.EnumFont)
        end)
    end
    if self.screenGuiYay and self.screenGuiYay.Parent then
        for _, obj in ipairs(self.screenGuiYay:GetDescendants()) do
            if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
                local isFontLocked = false
                local okLocked, lockedValue = pcall(function()
                    return obj:GetAttribute("NexusUIFontLock") == true
                end)
                isFontLocked = okLocked and lockedValue == true

                if not isFontLocked then
                    if preset.EnumFont then
                        pcall(function()
                            obj.Font = preset.EnumFont
                        end)
                    end
                    applyNexusUIFont(obj, targetFontFace, preset.EnumFont or defaultNexusUIFontEnum)
                end
            end
        end
    end
    if self.uiSettingsFontValueLabel then
        self.uiSettingsFontValueLabel.Text = preset.Name
    end
    if type(self._refreshSettingsFontSelector) == "function" then
        pcall(self._refreshSettingsFontSelector)
    end
end

function superMegaAwesomeLibrary:_RefreshAccentCore()
    local accent = self.config.AccentColor
    if self.mobileToggleIcon then
        self.mobileToggleIcon.ImageColor3 = accent
    end
    if self.watermarkGlow then
        self.watermarkGlow.ImageColor3 = accent
    end
    if self.watermarkStroke then
        self.watermarkStroke.Color = accent:Lerp(Color3.fromRGB(46, 50, 60), 0.64)
    end
    if self.watermarkNotificationBadge then
        self.watermarkNotificationBadge.BackgroundColor3 = accent
    end
    if self.mainBackgroundAccentGlow then
        self.mainBackgroundAccentGlow.ImageColor3 = accent
    end
    if self.uiAccentPreviewFrame then
        self.uiAccentPreviewFrame.BackgroundColor3 = accent
    end
    if self.uiBackgroundOpacitySliderFill then
        self.uiBackgroundOpacitySliderFill.BackgroundColor3 = accent
    end
    if self.uiSettingsButtonStroke then
        self.uiSettingsButtonStroke.Color = self.uiSettingsOpen and accent:Lerp(Color3.fromRGB(20, 20, 20), 0.45) or Color3.fromRGB(45, 45, 45)
    end
    if self.currentTabYay and self.currentTabYay.buttonFrame then
        self.currentTabYay.buttonFrame.BackgroundColor3 = accent
    end
    self:_SetWatermarkStatus(self._watermarkStatusText or "READY", self._watermarkStatusColor or accent)
    self:_SetDynamicIslandNotificationCount(self._dynamicIslandNotificationCount or 0)
    if self._scrollbarRefreshers then
        for index = #self._scrollbarRefreshers, 1, -1 do
            local refresher = self._scrollbarRefreshers[index]
            local okRefresh, keepRefresher = pcall(refresher)
            if not okRefresh or keepRefresher == false then
                table.remove(self._scrollbarRefreshers, index)
            end
        end
    end
    self:_SetTextGradientEnabled(self._uiVisualSettings.TextGradient)
    self:_RefreshSearchHighlight()
    if type(self._refreshSearchBoxVisuals) == "function" then
        pcall(self._refreshSearchBoxVisuals)
    end
    if type(self._refreshSettingsFontSelector) == "function" then
        pcall(self._refreshSettingsFontSelector)
    end
end

function superMegaAwesomeLibrary:_ApplyBackgroundImage()
    if not self.mainBackgroundBrandImage then
        return
    end

    local backgroundState = self._backgroundImageState or {}
    local resolvedImage = backgroundState.ResolvedImage or ""
    local hasImage = resolvedImage ~= ""

    self.mainBackgroundBrandImage.Image = resolvedImage
    self.mainBackgroundBrandImage.Visible = hasImage
    self.mainBackgroundBrandImage.ImageColor3 = Color3.new(1, 1, 1)
    self.mainBackgroundBrandImage.ImageTransparency = hasImage and self.config.BackgroundImageTransparency or 1
    self.mainBackgroundBrandImage.Position = UDim2.new(0.5, 0, 0.54, 0)
end

function superMegaAwesomeLibrary:_ResolveVideoLayerParent(videoConfig)
    videoConfig = type(videoConfig) == "table" and videoConfig or {}
    if typeof(videoConfig.Parent) == "Instance" then
        return videoConfig.Parent
    end

    local target = string.lower(tostring(videoConfig.Target or videoConfig.Role or "screen"))
    if target == "background" or target == "backgroundfx" or target == "mainbackground" then
        return self.mainBackgroundEffectsFrame or self.mainFrameYay or self.screenGuiYay
    end
    if target == "main" or target == "window" or target == "mainframe" then
        return self.mainFrameYay or self.screenGuiYay
    end
    return self.screenGuiYay
end

function superMegaAwesomeLibrary:_ResolveVideoLayerDefaults(videoConfig)
    videoConfig = type(videoConfig) == "table" and videoConfig or {}
    local target = string.lower(tostring(videoConfig.Target or videoConfig.Role or "screen"))
    local isFullScreenRole = target == "screen" or target == "overlay" or target == "intro" or target == "loading"
    local isBackgroundRole = target == "background" or target == "backgroundfx" or target == "mainbackground"

    local defaults = {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.new(0, 0, 0),
        BackgroundTransparency = 1,
        ImageTransparency = 0,
        ScaleType = Enum.ScaleType.Fit,
        ZIndex = 0
    }

    if isFullScreenRole then
        defaults.AnchorPoint = Vector2.new(0, 0)
        defaults.Position = UDim2.fromScale(0, 0)
        defaults.Size = UDim2.fromScale(1, 1)
        defaults.ZIndex = target == "intro" and 12000 or (target == "loading" and 11500 or 9000)
    elseif isBackgroundRole then
        defaults.ScaleType = Enum.ScaleType.Crop
        defaults.ZIndex = 0
    end

    return defaults
end

function superMegaAwesomeLibrary:_BuildVideoLayerAuth(videoConfig)
    videoConfig = type(videoConfig) == "table" and videoConfig or {}
    local headers = {}

    local function copyHeaders(sourceHeaders)
        if type(sourceHeaders) ~= "table" then
            return
        end
        for key, value in pairs(sourceHeaders) do
            if key ~= nil and value ~= nil then
                headers[tostring(key)] = tostring(value)
            end
        end
    end

    copyHeaders(videoConfig.Headers)
    copyHeaders(videoConfig.AuthHeaders)
    copyHeaders(videoConfig.ApiHeaders)

    local apiKey = videoConfig.ApiKey or videoConfig.AgentKey or videoConfig.AccessKey or videoConfig.Key or self._configuredVideoApiKey
    if apiKey ~= nil and apiKey ~= "" then
        local headerName = tostring(videoConfig.ApiKeyHeader or videoConfig.AuthHeader or "X-API-Key")
        if headers[headerName] == nil then
            headers[headerName] = tostring(apiKey)
        end
    end

    if videoConfig.BearerToken ~= nil and videoConfig.BearerToken ~= "" and headers.Authorization == nil then
        headers.Authorization = "Bearer " .. tostring(videoConfig.BearerToken)
    end

    return headers, apiKey
end

function superMegaAwesomeLibrary:_ShouldUseVideoQueryKey(videoConfig)
    videoConfig = type(videoConfig) == "table" and videoConfig or {}
    return videoConfig.UseQueryKey == true or videoConfig.QueryKey == true or videoConfig.EmbedKeyInUrl == true
end

function superMegaAwesomeLibrary:_ResolveVideoManifestRequest(videoConfig, manifestSource)
    local headers, apiKey = self:_BuildVideoLayerAuth(videoConfig)
    local requestSource = manifestSource
    if type(requestSource) == "string" and self:_ShouldUseVideoQueryKey(videoConfig) then
        requestSource = appendNexusUIQueryValue(requestSource, tostring(videoConfig.QueryKeyName or "api_key"), apiKey)
    end
    return requestSource, headers, apiKey
end

function superMegaAwesomeLibrary:_LoadVideoManifest(manifestSource, headers)
    local okLoad, manifestOrError = loadNexusUIJsonDocument(manifestSource, headers)
    if not okLoad or type(manifestOrError) ~= "table" then
        return false, tostring(manifestOrError or "Failed to load video manifest.")
    end

    local manifest = manifestOrError
    if (manifest.kind ~= "sheet_sequence" and manifest.kind ~= "frame_sequence") or type(manifest.frames) ~= "table" then
        return false, "Video manifest must be kind='sheet_sequence' or kind='frame_sequence' with frames[]."
    end

    return true, manifest
end

function superMegaAwesomeLibrary:_ResolveVideoManifestUrl(manifestSource, assetUrl)
    if type(assetUrl) ~= "string" or assetUrl == "" then
        return ""
    end
    if assetUrl:match("^https?://") or assetUrl:match("^rbxasset") then
        return assetUrl
    end
    if type(manifestSource) == "string" then
        return resolveNexusUIRelativeUrl(manifestSource, assetUrl)
    end
    return assetUrl
end

function superMegaAwesomeLibrary:_ResolveVideoAsset(assetUrl, headers)
    local assetState = resolveNexusUIBackgroundImageSource(assetUrl, headers)
    if type(assetState) ~= "table" or assetState.ResolvedImage == nil or assetState.ResolvedImage == "" then
        return false, nil, tostring((assetState and assetState.Error) or "Failed to resolve video asset.")
    end
    return true, assetState.ResolvedImage, assetState
end

function superMegaAwesomeLibrary:CreateVideoLayer(videoConfig)
    videoConfig = type(videoConfig) == "table" and videoConfig or {}
    local manifestSource = videoConfig.Manifest or videoConfig.ManifestUrl or videoConfig.Source
    if manifestSource == nil then
        return nil, "Video layer requires ManifestUrl, Manifest, or Source."
    end
    local preparedAssets = type(videoConfig._NexusPreparedVideoAssets) == "table" and videoConfig._NexusPreparedVideoAssets or nil
    local manifestRequestSource, authHeaders, apiKey = self:_ResolveVideoManifestRequest(videoConfig, manifestSource)
    if preparedAssets and preparedAssets.ManifestSource ~= nil then
        manifestRequestSource = preparedAssets.ManifestSource
    end
    if preparedAssets and type(preparedAssets.Headers) == "table" then
        authHeaders = preparedAssets.Headers
    end

    local parent = self:_ResolveVideoLayerParent(videoConfig)
    if not parent then
        return nil, "Video layer parent is unavailable."
    end

    local manifest = preparedAssets and preparedAssets.Manifest or nil
    if not manifest then
        local okManifest, manifestOrError = self:_LoadVideoManifest(manifestRequestSource, authHeaders)
        if not okManifest then
            return nil, manifestOrError
        end
        manifest = manifestOrError
    end

    self._videoLayerCounter = (tonumber(self._videoLayerCounter) or 0) + 1
    local defaults = self:_ResolveVideoLayerDefaults(videoConfig)
    local layerName = tostring(videoConfig.Name or videoConfig.Id or ("VideoLayer" .. tostring(self._videoLayerCounter)))
    local zIndex = tonumber(videoConfig.ZIndex) or defaults.ZIndex
    local container = makeThingExist("Frame", {
        Name = layerName,
        AnchorPoint = videoConfig.AnchorPoint or defaults.AnchorPoint,
        Position = videoConfig.Position or defaults.Position,
        Size = videoConfig.Size or defaults.Size,
        BackgroundColor3 = videoConfig.BackgroundColor3 or videoConfig.BackgroundColor or defaults.BackgroundColor3,
        BackgroundTransparency = math.clamp(tonumber(videoConfig.BackgroundTransparency) or defaults.BackgroundTransparency, 0, 1),
        BorderSizePixel = 0,
        ClipsDescendants = videoConfig.ClipsDescendants ~= false,
        Visible = videoConfig.Visible ~= false,
        ZIndex = zIndex,
        Parent = parent
    })

    if videoConfig.CornerRadius then
        makeThingExist("UICorner", {
            CornerRadius = videoConfig.CornerRadius,
            Parent = container
        })
    end

    local imageLabel = makeThingExist("ImageLabel", {
        Name = "VideoImage",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ImageTransparency = math.clamp(tonumber(videoConfig.ImageTransparency) or defaults.ImageTransparency, 0, 1),
        Position = UDim2.fromScale(0, 0),
        Size = UDim2.fromScale(1, 1),
        ScaleType = videoConfig.ScaleType or defaults.ScaleType,
        ZIndex = zIndex + 1,
        Parent = container
    })

    local warmHolder = makeThingExist("Frame", {
        Name = "VideoWarmAssets",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.fromOffset(-10000, -10000),
        Size = UDim2.fromOffset(1, 1),
        ZIndex = zIndex,
        Parent = container
    })

    local controller = {
        Library = self,
        Name = layerName,
        ManifestSource = manifestRequestSource,
        ApiKey = apiKey,
        Headers = authHeaders,
        Manifest = manifest,
        Container = container,
        ImageLabel = imageLabel,
        WarmHolder = warmHolder,
        Frames = {},
        Sheets = {},
        Ready = false,
        IsPlaying = false,
        Loop = videoConfig.Loop ~= false,
        PlaybackRate = math.max(0.01, tonumber(videoConfig.PlaybackRate) or 1),
        TimePosition = 0,
        TotalDuration = 0,
        _frameIndex = 1,
        _destroyed = false
    }

    local function reportStatus(status, detail)
        controller.Status = status
        controller.StatusDetail = detail
        if type(videoConfig.OnStatus) == "function" then
            pcall(videoConfig.OnStatus, controller, status, detail)
        end
    end

    function controller:_HandleCompletion()
        if self._destroyed or self._completionFired then
            return
        end

        self._completionFired = true
        reportStatus("Completed", self.TotalDuration)

        task.defer(function()
            if controller._destroyed then
                return
            end

            if type(videoConfig.OnComplete) == "function" then
                pcall(videoConfig.OnComplete, controller)
            end

            if controller._destroyed then
                return
            end

            if videoConfig.HideOnComplete == true then
                controller:SetVisible(false)
            end

            if videoConfig.DestroyOnComplete == true or videoConfig.AutoDestroy == true then
                controller:Destroy()
            end
        end)
    end

    local function resolveVideoAssetUrl(assetUrl)
        local resolvedUrl = self:_ResolveVideoManifestUrl(manifestRequestSource, assetUrl)
        if self:_ShouldUseVideoQueryKey(videoConfig) then
            resolvedUrl = appendNexusUIQueryValue(resolvedUrl, tostring(videoConfig.QueryKeyName or "api_key"), apiKey)
        end
        return resolvedUrl
    end

    local function resolveVideoAsset(assetUrl)
        local cachedAssets = preparedAssets and preparedAssets.AssetsByUrl
        if type(cachedAssets) == "table" and cachedAssets[assetUrl] then
            local cached = cachedAssets[assetUrl]
            return true, cached.Asset, cached.State
        end
        return self:_ResolveVideoAsset(assetUrl, authHeaders)
    end

    local sheetByIndex = {}
    if manifest.kind == "sheet_sequence" then
        if type(manifest.sheets) ~= "table" or #manifest.sheets == 0 then
            container:Destroy()
            return nil, "Sheet video manifest must include sheets[]."
        end

        for sheetIndex, rawSheet in ipairs(manifest.sheets) do
            reportStatus("CachingSheet", sheetIndex)
            local sheetUrl = resolveVideoAssetUrl(rawSheet.url or rawSheet.file)
            local okAsset, asset, assetStateOrError = resolveVideoAsset(sheetUrl)
            if not okAsset then
                container:Destroy()
                return nil, "Failed to cache sheet #" .. tostring(sheetIndex) .. ": " .. tostring(assetStateOrError)
            end
            local sheet = {
                Index = tonumber(rawSheet.index) or sheetIndex,
                Asset = asset,
                State = assetStateOrError
            }
            table.insert(controller.Sheets, sheet)
            sheetByIndex[sheet.Index] = sheet
        end

        for frameIndex, rawFrame in ipairs(manifest.frames) do
            local sheet = sheetByIndex[tonumber(rawFrame.sheetIndex)]
            if not sheet then
                container:Destroy()
                return nil, "Frame #" .. tostring(frameIndex) .. " references missing sheet " .. tostring(rawFrame.sheetIndex)
            end
            local duration = math.max(1 / 240, tonumber(rawFrame.duration or manifest.frameDuration) or (1 / math.max(1, tonumber(manifest.fps) or 30)))
            controller.TotalDuration = controller.TotalDuration + duration
            controller.Frames[frameIndex] = {
                Asset = sheet.Asset,
                X = tonumber(rawFrame.x) or 0,
                Y = tonumber(rawFrame.y) or 0,
                Width = tonumber(rawFrame.width or manifest.frameWidth) or 0,
                Height = tonumber(rawFrame.height or manifest.frameHeight) or 0,
                Duration = duration,
                Start = controller.TotalDuration - duration
            }
        end
    else
        for frameIndex, rawFrame in ipairs(manifest.frames) do
            reportStatus("CachingFrame", frameIndex)
            local frameUrl = resolveVideoAssetUrl(rawFrame.url or rawFrame.file)
            local okAsset, asset, assetStateOrError = resolveVideoAsset(frameUrl)
            if not okAsset then
                container:Destroy()
                return nil, "Failed to cache frame #" .. tostring(frameIndex) .. ": " .. tostring(assetStateOrError)
            end
            local duration = math.max(1 / 240, tonumber(rawFrame.duration or manifest.frameDuration) or (1 / math.max(1, tonumber(manifest.fps) or 30)))
            controller.TotalDuration = controller.TotalDuration + duration
            controller.Frames[frameIndex] = {
                Asset = asset,
                Duration = duration,
                Start = controller.TotalDuration - duration
            }
        end
    end

    if #controller.Frames == 0 then
        container:Destroy()
        return nil, "Video manifest produced zero frames."
    end

    function controller:_ApplyFrame(frameIndex)
        if self._destroyed then
            return
        end
        local frame = self.Frames[frameIndex]
        if not frame then
            return
        end
        if imageLabel.Image ~= frame.Asset then
            imageLabel.Image = frame.Asset
        end
        if frame.Width and frame.Height then
            imageLabel.ImageRectOffset = Vector2.new(frame.X or 0, frame.Y or 0)
            imageLabel.ImageRectSize = Vector2.new(frame.Width, frame.Height)
        else
            imageLabel.ImageRectOffset = Vector2.new(0, 0)
            imageLabel.ImageRectSize = Vector2.new(0, 0)
        end
        self._frameIndex = frameIndex
    end

    function controller:_Preload()
        if videoConfig.Preload == false then
            return
        end
        if preparedAssets then
            reportStatus("Preloaded", #self.Sheets > 0 and #self.Sheets or #self.Frames)
            return
        end

        reportStatus("Preloading", #self.Sheets > 0 and #self.Sheets or #self.Frames)
        local preloadTargets = {}
        local warmTargets = #self.Sheets > 0 and self.Sheets or self.Frames
        for index, target in ipairs(warmTargets) do
            local warmImage = makeThingExist("ImageLabel", {
                Name = "WarmVideoAsset" .. tostring(index),
                BackgroundTransparency = 1,
                ImageTransparency = 1,
                Image = target.Asset,
                Size = UDim2.fromOffset(1, 1),
                Parent = warmHolder
            })
            target.WarmImage = warmImage
            table.insert(preloadTargets, warmImage)
        end

        local batchSize = math.max(1, tonumber(videoConfig.PreloadBatchSize) or 24)
        local index = 1
        while index <= #preloadTargets do
            local batch = {}
            for batchIndex = index, math.min(#preloadTargets, index + batchSize - 1) do
                table.insert(batch, preloadTargets[batchIndex])
            end
            pcall(function()
                contentProviderIsCool:PreloadAsync(batch)
            end)
            index = index + batchSize
            task.wait()
        end

        if videoConfig.KeepWarmImages == false and warmHolder and warmHolder.Parent then
            warmHolder:Destroy()
            self.WarmHolder = nil
        end
    end

    function controller:Play()
        if not self.Ready or self._destroyed then
            return false
        end
        if not self.Loop and (tonumber(self.TimePosition) or 0) >= self.TotalDuration then
            self.TimePosition = 0
            self:_ApplyFrame(1)
        end
        self._completionFired = false
        self.IsPlaying = true
        return true
    end

    function controller:Pause()
        self.IsPlaying = false
    end

    function controller:Restart()
        self._completionFired = false
        self.TimePosition = 0
        self:_ApplyFrame(1)
        self:Play()
    end

    function controller:Seek(seconds)
        local targetSeconds = math.clamp(tonumber(seconds) or 0, 0, self.TotalDuration)
        self.TimePosition = targetSeconds
        local nextFrameIndex = 1
        for index, frame in ipairs(self.Frames) do
            if targetSeconds >= frame.Start then
                nextFrameIndex = index
            else
                break
            end
        end
        self:_ApplyFrame(nextFrameIndex)
    end

    function controller:SetVisible(visible)
        if self.Container then
            self.Container.Visible = visible == true
        end
    end

    function controller:SetPosition(position)
        if self.Container and typeof(position) == "UDim2" then
            self.Container.Position = position
        end
    end

    function controller:SetSize(size)
        if self.Container and typeof(size) == "UDim2" then
            self.Container.Size = size
        end
    end

    function controller:SetTransparency(transparency)
        if self.Container then
            self.Container.BackgroundTransparency = math.clamp(tonumber(transparency) or self.Container.BackgroundTransparency, 0, 1)
        end
    end

    function controller:SetImageTransparency(transparency)
        if self.ImageLabel then
            self.ImageLabel.ImageTransparency = math.clamp(tonumber(transparency) or self.ImageLabel.ImageTransparency, 0, 1)
        end
    end

    function controller:SetZIndex(newZIndex)
        local resolvedZ = tonumber(newZIndex)
        if not resolvedZ then
            return
        end
        if self.Container then
            self.Container.ZIndex = resolvedZ
        end
        if self.ImageLabel then
            self.ImageLabel.ZIndex = resolvedZ + 1
        end
    end

    function controller:SetPlaybackRate(rate)
        self.PlaybackRate = math.max(0.01, tonumber(rate) or self.PlaybackRate or 1)
    end

    function controller:Destroy()
        self._destroyed = true
        self.IsPlaying = false
        if self.Container and self.Container.Parent then
            self.Container:Destroy()
        end
        self.Container = nil
        self.ImageLabel = nil
        self.WarmHolder = nil
    end

    controller:_Preload()
    controller:_ApplyFrame(1)
    controller.Ready = true
    reportStatus("Ready", #controller.Frames)
    if videoConfig.AutoPlay ~= false then
        controller:Play()
    end

    self._videoLayers[layerName] = controller
    return controller
end

function superMegaAwesomeLibrary:_StepVideoLayers(dt)
    if type(self._videoLayers) ~= "table" then
        return
    end

    for name, layer in pairs(self._videoLayers) do
        if type(layer) ~= "table" or layer._destroyed then
            self._videoLayers[name] = nil
        elseif layer.Ready and layer.IsPlaying then
            local frames = layer.Frames
            local currentFrame = frames[layer._frameIndex or 1]
            layer.TimePosition = (tonumber(layer.TimePosition) or 0) + ((tonumber(dt) or 0) * (tonumber(layer.PlaybackRate) or 1))

            while currentFrame and layer.TimePosition >= (currentFrame.Start + currentFrame.Duration) do
                local nextIndex = (layer._frameIndex or 1) + 1
                if nextIndex > #frames then
                    if layer.Loop then
                        layer.TimePosition = 0
                        nextIndex = 1
                    else
                        layer.TimePosition = layer.TotalDuration
                        layer.IsPlaying = false
                        if type(layer._HandleCompletion) == "function" then
                            layer:_HandleCompletion()
                        end
                        break
                    end
                end
                layer:_ApplyFrame(nextIndex)
                currentFrame = frames[layer._frameIndex or 1]
            end
        end
    end
end

function superMegaAwesomeLibrary:GetVideoLayer(name)
    if type(self._videoLayers) ~= "table" then
        return nil
    end
    return self._videoLayers[tostring(name or "")]
end

function superMegaAwesomeLibrary:DestroyVideoLayer(nameOrLayer)
    local targetName = nil
    local layer = nil
    if type(nameOrLayer) == "table" then
        layer = nameOrLayer
        targetName = layer.Name
    else
        targetName = tostring(nameOrLayer or "")
        layer = self:GetVideoLayer(targetName)
    end
    if layer and type(layer.Destroy) == "function" then
        layer:Destroy()
    end
    if targetName and self._videoLayers then
        self._videoLayers[targetName] = nil
    end
end

function superMegaAwesomeLibrary:SetBackgroundVideo(videoConfig)
    videoConfig = type(videoConfig) == "table" and videoConfig or {}
    videoConfig.Target = videoConfig.Target or "Background"
    videoConfig.Name = videoConfig.Name or "BackgroundVideo"
    videoConfig.ScaleType = videoConfig.ScaleType or Enum.ScaleType.Crop
    videoConfig.ZIndex = videoConfig.ZIndex or 0
    if videoConfig.EnableBackgroundEffects ~= false then
        self:_SetBackgroundEffectsEnabled(true)
    end
    if videoConfig.HideBackgroundImage ~= false and self.mainBackgroundBrandImage then
        self.mainBackgroundBrandImage.Visible = false
    end
    return self:CreateVideoLayer(videoConfig)
end

function superMegaAwesomeLibrary:SetIntroVideo(videoConfig)
    videoConfig = type(videoConfig) == "table" and videoConfig or {}
    videoConfig.Target = videoConfig.Target or "Intro"
    videoConfig.Name = videoConfig.Name or "IntroVideo"
    videoConfig.BackgroundTransparency = videoConfig.BackgroundTransparency
    if videoConfig.BackgroundTransparency == nil then
        videoConfig.BackgroundTransparency = 0
    end
    return self:CreateVideoLayer(videoConfig)
end

function superMegaAwesomeLibrary:SetLoadingVideo(videoConfig)
    videoConfig = type(videoConfig) == "table" and videoConfig or {}
    videoConfig.Target = videoConfig.Target or "Loading"
    videoConfig.Name = videoConfig.Name or "LoadingVideo"
    videoConfig.BackgroundTransparency = videoConfig.BackgroundTransparency
    if videoConfig.BackgroundTransparency == nil then
        videoConfig.BackgroundTransparency = 0
    end
    return self:CreateVideoLayer(videoConfig)
end

function superMegaAwesomeLibrary:_CollectConfiguredVideoLayerConfigs()
    local layers = {}

    local function addLayer(label, config)
        if type(config) == "table" then
            table.insert(layers, {
                Label = label,
                Config = config
            })
        end
    end

    addLayer("BackgroundVideo", self._configuredBackgroundVideo)
    addLayer("IntroVideo", self._configuredIntroVideo)
    addLayer("LoadingVideo", self._configuredLoadingVideo)

    if type(self._configuredVideoLayers) == "table" then
        for key, layerConfig in pairs(self._configuredVideoLayers) do
            if type(layerConfig) == "table" then
                addLayer(tostring(layerConfig.Name or key or "VideoLayer"), layerConfig)
            end
        end
    end

    return layers
end

function superMegaAwesomeLibrary:_PrepareVideoLayerAssets(videoConfig, label)
    videoConfig = type(videoConfig) == "table" and videoConfig or {}
    if videoConfig.PreloadBeforeUI == false or videoConfig.PrepareBeforeUI == false then
        return true
    end
    if type(videoConfig._NexusPreparedVideoAssets) == "table" then
        return true
    end

    local manifestSource = videoConfig.Manifest or videoConfig.ManifestUrl or videoConfig.Source
    if manifestSource == nil then
        return false, "missing manifest source"
    end

    local manifestRequestSource, authHeaders, apiKey = self:_ResolveVideoManifestRequest(videoConfig, manifestSource)
        print("[Nexus UI Video] Preparing " .. tostring(label or videoConfig.Name or "VideoLayer") .. " manifest")

    local okManifest, manifestOrError = self:_LoadVideoManifest(manifestRequestSource, authHeaders)
    if not okManifest then
        return false, manifestOrError
    end

    local manifest = manifestOrError
    local assetsByUrl = {}
    local preloadTargets = {}
    local warmImages = {}

    local function resolveAssetUrl(assetUrl)
        local resolvedUrl = self:_ResolveVideoManifestUrl(manifestRequestSource, assetUrl)
        if self:_ShouldUseVideoQueryKey(videoConfig) then
            resolvedUrl = appendNexusUIQueryValue(resolvedUrl, tostring(videoConfig.QueryKeyName or "api_key"), apiKey)
        end
        return resolvedUrl
    end

    local function prepareAsset(assetUrl, kind, index, total)
        local resolvedUrl = resolveAssetUrl(assetUrl)
        print(string.format("[Nexus UI Video] Caching %s %d/%d for %s", kind, index, total, tostring(label or videoConfig.Name or "VideoLayer")))
        local okAsset, asset, assetStateOrError = self:_ResolveVideoAsset(resolvedUrl, authHeaders)
        if not okAsset then
            return false, assetStateOrError
        end
        assetsByUrl[resolvedUrl] = {
            Asset = asset,
            State = assetStateOrError
        }
        local warmImage = makeThingExist("ImageLabel", {
            Name = "WarmVideoPreload" .. tostring(index),
            BackgroundTransparency = 1,
            ImageTransparency = 1,
            Image = asset,
            Size = UDim2.fromOffset(1, 1)
        })
        table.insert(preloadTargets, warmImage)
        table.insert(warmImages, warmImage)
        return true
    end

    if manifest.kind == "sheet_sequence" then
        if type(manifest.sheets) ~= "table" or #manifest.sheets == 0 then
            return false, "sheet manifest has no sheets"
        end
        for index, sheet in ipairs(manifest.sheets) do
            local okAsset, errAsset = prepareAsset(sheet.url or sheet.file, "sheet", index, #manifest.sheets)
            if not okAsset then
                return false, errAsset
            end
        end
    else
        for index, frame in ipairs(manifest.frames) do
            local okAsset, errAsset = prepareAsset(frame.url or frame.file, "frame", index, #manifest.frames)
            if not okAsset then
                return false, errAsset
            end
        end
    end

    local batchSize = math.max(1, tonumber(videoConfig.PreloadBatchSize) or 24)
    local index = 1
    while index <= #preloadTargets do
        local batch = {}
        for batchIndex = index, math.min(#preloadTargets, index + batchSize - 1) do
            table.insert(batch, preloadTargets[batchIndex])
        end
        print(string.format("[Nexus UI Video] Preloading asset batch %d/%d for %s", math.ceil(index / batchSize), math.ceil(#preloadTargets / batchSize), tostring(label or videoConfig.Name or "VideoLayer")))
        local okPreload, preloadError = pcall(function()
            contentProviderIsCool:PreloadAsync(batch)
        end)
        if not okPreload then
            warn("[Nexus UI Video] PreloadAsync warning: " .. tostring(preloadError))
        end
        index = index + batchSize
        task.wait()
    end

    for _, warmImage in ipairs(warmImages) do
        pcall(function()
            warmImage:Destroy()
        end)
    end

    videoConfig._NexusPreparedVideoAssets = {
        Manifest = manifest,
        ManifestSource = manifestRequestSource,
        Headers = authHeaders,
        ApiKey = apiKey,
        AssetsByUrl = assetsByUrl
    }

    print("[Nexus UI Video] Prepared " .. tostring(label or videoConfig.Name or "VideoLayer"))
    return true
end

function superMegaAwesomeLibrary:_PrepareConfiguredVideoAssets()
    if self._configuredVideoAssetsPrepared then
        return
    end
    self._configuredVideoAssetsPrepared = true

    local layers = self:_CollectConfiguredVideoLayerConfigs()
    if #layers == 0 then
        return
    end

    print("[Nexus UI Video] Preparing " .. tostring(#layers) .. " configured video layer(s) before UI creation")
    for _, layerInfo in ipairs(layers) do
        local okPrepare, errPrepare = pcall(function()
            local okLayer, layerError = self:_PrepareVideoLayerAssets(layerInfo.Config, layerInfo.Label)
            if not okLayer then
                error(layerError, 0)
            end
        end)
        if not okPrepare then
            warn("[Nexus UI Video] Failed to prepare " .. tostring(layerInfo.Label) .. ": " .. tostring(errPrepare))
        end
    end
    print("[Nexus UI Video] Video asset preparation finished; creating UI")
end

function superMegaAwesomeLibrary:_CreateConfiguredVideoLayers()
    if self._configuredVideoLayersCreated then
        return
    end
    self._configuredVideoLayersCreated = true

    if type(self._configuredBackgroundVideo) == "table" then
        pcall(function()
            self:SetBackgroundVideo(self._configuredBackgroundVideo)
        end)
    end
    if type(self._configuredIntroVideo) == "table" then
        pcall(function()
            self:SetIntroVideo(self._configuredIntroVideo)
        end)
    end
    if type(self._configuredLoadingVideo) == "table" then
        pcall(function()
            self:SetLoadingVideo(self._configuredLoadingVideo)
        end)
    end
    if type(self._configuredVideoLayers) == "table" then
        for key, layerConfig in pairs(self._configuredVideoLayers) do
            if type(layerConfig) == "table" then
                if layerConfig.Name == nil and type(key) == "string" then
                    layerConfig.Name = key
                end
                pcall(function()
                    self:CreateVideoLayer(layerConfig)
                end)
            end
        end
    end
end

function superMegaAwesomeLibrary:_ApplyOpenCloseVisuals(instant)
    self:_SetBlurActive(self.isToggledOn, instant)
    if self.backdropDimFrame then
        local targetTransparency = (self.isToggledOn and self._uiVisualSettings.Blur) and 0.55 or 1
        if instant then
            self.backdropDimFrame.BackgroundTransparency = targetTransparency
        else
            smoothMoveGoWoosh(self.backdropDimFrame, {
                BackgroundTransparency = targetTransparency
            }, 0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
        end
    end
    if self.mainBackgroundEffectsFrame then
        self.mainBackgroundEffectsFrame.Visible = self.isToggledOn and self._uiVisualSettings.BackgroundEffects
    end
    self:_ApplyBackgroundEffectsOpacity(instant)
    if not self.isToggledOn or not self._uiVisualSettings.BackgroundEffects then
        self._backgroundFxAccumulator = 0
    end
    if self.snowLayerFrame then
        self.snowLayerFrame.Visible = self.isToggledOn and self._uiVisualSettings.Snow and self._overlayMode ~= "None"
    end
    if not self.isToggledOn or not self._uiVisualSettings.Snow or self._overlayMode == "None" then
        self._overlayUpdateAccumulator = 0
        self._snowSpawnAccumulator = 0
        self._snowFrostExposure = 0
        self._snowPhysicsMoveAccumulator = 0
        self:_SetSnowFrostIntensity(0, true)
        self:_ClearSnowflakes()
    end
    local activeTabName = "READY"
    if self.currentTabYay and self.currentTabYay.displayName then
        activeTabName = self.currentTabYay.displayName
    elseif self.currentTabYay and self.currentTabYay.tabNameForSearch then
        activeTabName = self.currentTabYay.tabNameForSearch
    end
    self:_SetWatermarkStatus(
        activeTabName,
        self.isToggledOn and (self.config.AccentColor or Color3.fromRGB(2, 133, 255)) or Color3.fromRGB(142, 147, 158)
    )
    self:_UpdateESPPreview(0)
end

local function NexusPreviewPullValue(sourceTable, keys)
    if type(sourceTable) ~= "table" then
        return nil
    end
    for _, key in ipairs(keys) do
        local value = sourceTable[key]
        if value ~= nil then
            return value
        end
    end
    return nil
end

local function NexusPreviewToBool(value)
    if type(value) == "boolean" then
        return value
    end
    if type(value) == "number" then
        return value ~= 0
    end
    if type(value) == "string" then
        local normalized = string.lower(value)
        if normalized == "true" or normalized == "on" or normalized == "enabled" or normalized == "yes" or normalized == "1" then
            return true
        end
        if normalized == "false" or normalized == "off" or normalized == "disabled" or normalized == "no" or normalized == "0" then
            return false
        end
    end
    return nil
end

local function NexusPreviewToColor3(value)
    if typeof(value) == "Color3" then
        return value
    end
    if type(value) ~= "table" then
        return nil
    end
    local r = value.r or value.R or value[1]
    local g = value.g or value.G or value[2]
    local b = value.b or value.B or value[3]
    if type(r) ~= "number" or type(g) ~= "number" or type(b) ~= "number" then
        return nil
    end
    if r > 1 or g > 1 or b > 1 then
        r, g, b = r / 255, g / 255, b / 255
    end
    return Color3.new(math.clamp(r, 0, 1), math.clamp(g, 0, 1), math.clamp(b, 0, 1))
end

local NexusPreviewCoreBodyParts = {
    Head = true,
    UpperTorso = true,
    LowerTorso = true,
    Torso = true,
    LeftUpperArm = true,
    LeftLowerArm = true,
    LeftHand = true,
    RightUpperArm = true,
    RightLowerArm = true,
    RightHand = true,
    LeftUpperLeg = true,
    LeftLowerLeg = true,
    LeftFoot = true,
    RightUpperLeg = true,
    RightLowerLeg = true,
    RightFoot = true,
    ["Left Arm"] = true,
    ["Right Arm"] = true,
    ["Left Leg"] = true,
    ["Right Leg"] = true
}

local NexusPreviewBoundingCornerSigns = {
    Vector3.new(-1, -1, -1),
    Vector3.new(-1, -1, 1),
    Vector3.new(-1, 1, -1),
    Vector3.new(-1, 1, 1),
    Vector3.new(1, -1, -1),
    Vector3.new(1, -1, 1),
    Vector3.new(1, 1, -1),
    Vector3.new(1, 1, 1)
}

local function getModelBoundingBoxSafe(model)
    if not model or not model.Parent then
        return nil, nil
    end
    local okBounds, boundsCF, boundsSize = pcall(function()
        return model:GetBoundingBox()
    end)
    if okBounds and typeof(boundsCF) == "CFrame" and typeof(boundsSize) == "Vector3" and boundsSize.Magnitude > 0 then
        return boundsCF, boundsSize
    end
    return nil, nil
end

function superMegaAwesomeLibrary:SetESPPreviewProvider(providerFn)
    if providerFn ~= nil and type(providerFn) ~= "function" then
        return false, "ESP preview provider must be a function or nil."
    end
    self._espPreviewProvider = providerFn
    self._espPreviewResolveAccumulator = 0.2
    return true
end

function superMegaAwesomeLibrary:SetESPPreviewData(previewData)
    if previewData ~= nil and type(previewData) ~= "table" then
        return false, "ESP preview data must be a table or nil."
    end
    self._espPreviewData = previewData
    self._espPreviewResolveAccumulator = 0.2
    return true
end

function superMegaAwesomeLibrary:SetESPPreviewEnabled(enabled)
    self._uiVisualSettings.ESPSelfPreview = enabled == true
    if not self._uiVisualSettings.ESPSelfPreview then
        self._espPreviewWasShowing = false
        self._espPreviewUpdateAccumulator = 0
        self:_DestroyESPPreviewCharacter()
    else
        self:_InvalidateESPPreviewProjection(true)
    end
    self:_UpdateESPPreview(0)
end

function superMegaAwesomeLibrary:_ResolveESPPreviewWalkAnimationId(sourceCharacter)
    if not sourceCharacter then
        return nil
    end
    local animateScript = sourceCharacter:FindFirstChild("Animate")
    if animateScript then
        local preferredFolders = {"walk", "run"}
        for _, folderName in ipairs(preferredFolders) do
            local folder = animateScript:FindFirstChild(folderName)
            if folder then
                local directAnimation = folder:FindFirstChildWhichIsA("Animation")
                if directAnimation and type(directAnimation.AnimationId) == "string" and directAnimation.AnimationId ~= "" then
                    return directAnimation.AnimationId
                end
                for _, child in ipairs(folder:GetDescendants()) do
                    if child:IsA("Animation") and type(child.AnimationId) == "string" and child.AnimationId ~= "" then
                        return child.AnimationId
                    end
                end
            end
        end
        for _, child in ipairs(animateScript:GetDescendants()) do
            if child:IsA("Animation") then
                local childName = string.lower(child.Name or "")
                if (string.find(childName, "walk", 1, true) or string.find(childName, "run", 1, true))
                    and type(child.AnimationId) == "string"
                    and child.AnimationId ~= "" then
                    return child.AnimationId
                end
            end
        end
    end
    return nil
end

function superMegaAwesomeLibrary:_StartESPPreviewWalkAnimation(sourceCharacter)
    if self._espPreviewStaticMode then
        if self._espPreviewWalkTrack then
            pcall(function()
                self._espPreviewWalkTrack:Stop(0.1)
            end)
            pcall(function()
                self._espPreviewWalkTrack:Destroy()
            end)
            self._espPreviewWalkTrack = nil
        end
        self._espPreviewAnimationId = nil
        return
    end
    if not self._espPreviewCharacter or not self._espPreviewCharacter.Parent then
        return
    end
    if self._espPreviewWalkTrack and self._espPreviewWalkTrack.IsPlaying and self._espPreviewAnimationId then
        pcall(function()
            self._espPreviewWalkTrack:AdjustSpeed(0.95)
        end)
        return
    end
    local previewHumanoid = self._espPreviewCharacter:FindFirstChildOfClass("Humanoid")
    if not previewHumanoid then
        return
    end
    local resolvedId = self:_ResolveESPPreviewWalkAnimationId(sourceCharacter)
    if not resolvedId then
        return
    end
    if self._espPreviewWalkTrack and self._espPreviewAnimationId ~= resolvedId then
        pcall(function()
            self._espPreviewWalkTrack:Stop(0.1)
        end)
        pcall(function()
            self._espPreviewWalkTrack:Destroy()
        end)
        self._espPreviewWalkTrack = nil
    end

    local animator = previewHumanoid:FindFirstChildOfClass("Animator")
    if not animator then
        animator = Instance.new("Animator")
        animator.Parent = previewHumanoid
    end
    if not self._espPreviewWalkTrack then
        local walkAnimation = Instance.new("Animation")
        walkAnimation.AnimationId = resolvedId
        local okTrack, track = pcall(function()
            return animator:LoadAnimation(walkAnimation)
        end)
        walkAnimation:Destroy()
        if not okTrack or not track then
            return
        end
        track.Looped = true
        self._espPreviewWalkTrack = track
        self._espPreviewAnimationId = resolvedId
    end
    if self._espPreviewWalkTrack and not self._espPreviewWalkTrack.IsPlaying then
        pcall(function()
            self._espPreviewWalkTrack:Play(0.15, 1, 1)
        end)
    end
    if self._espPreviewWalkTrack then
        pcall(function()
            self._espPreviewWalkTrack:AdjustSpeed(0.95)
        end)
    end
end

function superMegaAwesomeLibrary:_CreateESPPreviewFallbackCharacter()
    local fallbackModel = nil
    local created = false
    local previewUserId, previewImageUrl = resolveAvatar3DUserIdFromRobloxEndpoint(theOneAndOnlyPlayer.UserId)
    self._espPreviewAvatar3DUserId = previewUserId
    self._espPreviewAvatar3DImageUrl = previewImageUrl

    local okCreate = pcall(function()
        fallbackModel = playersAreNoobs:CreateHumanoidModelFromUserId(previewUserId)
    end)
    if not okCreate or not fallbackModel then
        local okDescription, humanoidDescription = pcall(function()
            return playersAreNoobs:GetHumanoidDescriptionFromUserId(previewUserId)
        end)
        if okDescription and humanoidDescription then
            pcall(function()
                fallbackModel = playersAreNoobs:CreateHumanoidModelFromDescription(humanoidDescription, Enum.HumanoidRigType.R15)
                created = true
            end)
        end
    end
    if fallbackModel then
        fallbackModel.Name = "NexusESPSelfPreviewAvatar"
        if created and not fallbackModel:FindFirstChildOfClass("Humanoid") then
            fallbackModel:Destroy()
            return nil
        end
    end
    return fallbackModel
end

function superMegaAwesomeLibrary:_DestroyESPPreviewCharacter()
    if self._espPreviewWalkTrack then
        pcall(function()
            self._espPreviewWalkTrack:Stop(0.1)
        end)
        pcall(function()
            self._espPreviewWalkTrack:Destroy()
        end)
    end
    self._espPreviewWalkTrack = nil
    self._espPreviewAnimationId = nil
    if self._espPreviewHighlight then
        self._espPreviewHighlight.Adornee = nil
        self._espPreviewHighlight.Enabled = false
    end
    self._espPreviewPartDefaults = {}
    self._espPreviewHeadPart = nil
    self._espPreviewRootPart = nil
    self._espPreviewVisualState = nil
    self._espPreviewVisualDirty = false
    self._espPreviewProjectionCache = nil
    self._espPreviewProjectionDirty = true
    if self._espPreviewCharacter and self._espPreviewCharacter.Parent then
        self._espPreviewCharacter:Destroy()
    end
    self._espPreviewCharacter = nil
    self._espPreviewLastCharacter = nil
    self._espPreviewPivotYOffset = -2
end

function superMegaAwesomeLibrary:_EnsureESPPreviewCharacter()
    if not self._espPreviewWorldModel then
        return
    end
    local liveCharacter = theOneAndOnlyPlayer.Character
    if self._espPreviewCharacter and self._espPreviewCharacter.Parent then
        if liveCharacter and self._espPreviewLastCharacter == liveCharacter then
            return
        end
        if not liveCharacter and self._espPreviewLastCharacter == false then
            return
        end
    end
    self:_DestroyESPPreviewCharacter()

    local function cloneFromLiveCharacter()
        if not liveCharacter then
            return nil
        end
        local previousArchivable = liveCharacter.Archivable
        local cloneCharacter = nil
        local clonedOk = pcall(function()
            liveCharacter.Archivable = true
            cloneCharacter = liveCharacter:Clone()
        end)
        pcall(function()
            liveCharacter.Archivable = previousArchivable
        end)
        if not clonedOk then
            return nil
        end
        return cloneCharacter
    end

    local function preparePreviewCharacter(model)
        if not model then
            return false
        end
        self._espPreviewPartDefaults = {}
        local rootPart = model:FindFirstChild("HumanoidRootPart")
            or model:FindFirstChild("UpperTorso")
            or model:FindFirstChild("Torso")
        local corePartCount = 0
        local visibleCorePartCount = 0
        local visiblePartCount = 0
        for _, obj in ipairs(model:GetDescendants()) do
            if obj:IsA("Script") or obj:IsA("LocalScript") then
                obj:Destroy()
            elseif obj:IsA("BasePart") then
                local isRootPart = obj.Name == "HumanoidRootPart"
                local isCoreBodyPart = NexusPreviewCoreBodyParts[obj.Name] == true
                local sanitizedTransparency = math.clamp(tonumber(obj.Transparency) or 0, 0, 1)
                if isRootPart then
                    sanitizedTransparency = 1
                elseif isCoreBodyPart and sanitizedTransparency >= 0.98 then
                    sanitizedTransparency = 0
                end
                self._espPreviewPartDefaults[obj] = {
                    Color = obj.Color,
                    Material = obj.Material,
                    Transparency = sanitizedTransparency
                }
                obj.Transparency = sanitizedTransparency
                pcall(function()
                    obj.LocalTransparencyModifier = 0
                end)
                if isRootPart then
                    pcall(function()
                        obj.LocalTransparencyModifier = 1
                    end)
                end
                obj.CanCollide = false
                pcall(function()
                    obj.CanQuery = false
                end)
                pcall(function()
                    obj.CanTouch = false
                end)
                obj.Massless = true
                obj.CastShadow = false
                if rootPart == nil then
                    rootPart = obj
                end
                obj.Anchored = obj == rootPart

                if sanitizedTransparency < 0.985 and obj.Size.Magnitude > 0.05 then
                    visiblePartCount = visiblePartCount + 1
                end
                if isCoreBodyPart then
                    corePartCount = corePartCount + 1
                    if sanitizedTransparency < 0.985 then
                        visibleCorePartCount = visibleCorePartCount + 1
                    end
                end
            end
        end

        local headPart = model:FindFirstChild("Head")
            or model:FindFirstChild("UpperTorso")
            or model:FindFirstChild("Torso")
            or rootPart

        if corePartCount > 0 and visibleCorePartCount < math.min(4, corePartCount) then
            for part, originalData in pairs(self._espPreviewPartDefaults) do
                if part and part.Parent and originalData and NexusPreviewCoreBodyParts[part.Name] then
                    originalData.Transparency = 0
                    part.Transparency = 0
                end
            end
            visibleCorePartCount = math.max(visibleCorePartCount, math.min(4, corePartCount))
        end

        if visiblePartCount < 6 then
            for _, obj in ipairs(model:GetDescendants()) do
                if obj:IsA("BasePart") and obj.Transparency >= 0.98 and obj.Name ~= "HumanoidRootPart" then
                    local originalData = self._espPreviewPartDefaults[obj]
                    if originalData then
                        originalData.Transparency = 0
                    end
                    obj.Transparency = 0
                end
            end
            visiblePartCount = 6
        end

        self._espPreviewHeadPart = headPart
        self._espPreviewRootPart = rootPart or headPart
        self._espPreviewVisualDirty = true
        self:_InvalidateESPPreviewProjection(true)
        if rootPart then
            pcall(function()
                model.PrimaryPart = rootPart
            end)
        end

        if corePartCount > 0 and corePartCount < 3 then
            return false
        end
        if corePartCount >= 3 and visibleCorePartCount < 3 then
            return false
        end
        return visiblePartCount >= 6
    end

    local previewCharacter = self:_CreateESPPreviewFallbackCharacter()
    local hasReliableAvatar = preparePreviewCharacter(previewCharacter)
    if not hasReliableAvatar and previewCharacter and previewCharacter.Parent == nil then
        previewCharacter:Destroy()
        previewCharacter = nil
    end

    if not previewCharacter then
        previewCharacter = cloneFromLiveCharacter()
        local hasReliableClone = preparePreviewCharacter(previewCharacter)
        if not hasReliableClone and previewCharacter and previewCharacter.Parent == nil then
            previewCharacter:Destroy()
            previewCharacter = nil
        end
    end
    if not previewCharacter then
        return
    end

    previewCharacter.Parent = self._espPreviewWorldModel
    local previewHumanoid = previewCharacter:FindFirstChildOfClass("Humanoid")
    if previewHumanoid then
        previewHumanoid.AutoRotate = false
        previewHumanoid.PlatformStand = false
        pcall(function()
            previewHumanoid.BreakJointsOnDeath = false
        end)
    end
    local previewExtents = Vector3.new(4, 6, 3)
    local okPreviewExtents, calculatedPreviewExtents = pcall(function()
        return previewCharacter:GetExtentsSize()
    end)
    if okPreviewExtents and calculatedPreviewExtents then
        previewExtents = calculatedPreviewExtents
    end
    local pivotYOffset = self._espPreviewStaticMode and 0 or -math.clamp(previewExtents.Y * 0.43, 1.2, 3.2)
    self._espPreviewPivotYOffset = pivotYOffset
    local allowPreviewRotate = self._espPreviewAllowManualRotation == true
    local initialYaw = (self._espPreviewStaticMode and not allowPreviewRotate) and math.rad(180) or (tonumber(self._espPreviewRotationYaw) or tonumber(self._espPreviewRotationTargetYaw) or math.rad(180))
    self._espPreviewRotationYaw = initialYaw
    self._espPreviewRotationTargetYaw = initialYaw
    pcall(function()
        previewCharacter:PivotTo(CFrame.new(0, pivotYOffset, 0) * CFrame.Angles(0, initialYaw, 0))
    end)
    self._espPreviewCharacter = previewCharacter
    self._espPreviewLastCharacter = liveCharacter or false
    if self._espPreviewHighlight then
        self._espPreviewHighlight.Adornee = previewCharacter
    end

    if self._espPreviewCamera then
        if self._espPreviewStaticMode then
            self._espPreviewCamera.FieldOfView = 30
            local boundsCF, boundsSize = getModelBoundingBoxSafe(previewCharacter)
            if boundsCF and boundsSize then
                local boundsCenter = boundsCF.Position
                local viewportSize = self._espPreviewViewport and self._espPreviewViewport.AbsoluteSize or Vector2.new(1, 1)
                local aspectRatio = math.max(0.5, viewportSize.X / math.max(1, viewportSize.Y))
                local verticalHalfFov = math.rad(self._espPreviewCamera.FieldOfView) * 0.5
                local horizontalHalfFov = math.atan(math.tan(verticalHalfFov) * aspectRatio)
                local fitDepthY = (boundsSize.Y * 0.5) / math.max(0.001, math.tan(verticalHalfFov))
                local fitDepthX = (boundsSize.X * 0.5) / math.max(0.001, math.tan(horizontalHalfFov))
                local depth = math.max(fitDepthX, fitDepthY) + boundsSize.Z * 0.92 + 1.25
                depth = math.clamp(depth, 7.2, 16.2)
                local focus = boundsCenter + Vector3.new(0, math.clamp(boundsSize.Y * 0.03, -0.08, 0.25), 0)
                self._espPreviewCamera.CFrame = CFrame.new(focus + Vector3.new(0, math.clamp(boundsSize.Y * 0.03, -0.08, 0.35), depth), focus)
            else
                local fallbackFocus = Vector3.new(0, 0.45, 0)
                self._espPreviewCamera.CFrame = CFrame.new(Vector3.new(0, fallbackFocus.Y, 9.2), fallbackFocus)
            end
        else
            local focus = Vector3.new(0, math.clamp(previewExtents.Y * 0.36, 1.2, 2.45), 0)
            local depth = math.clamp(math.max(6.8, previewExtents.Y * 1.05 + previewExtents.X * 0.65), 6.8, 18)
            self._espPreviewCamera.FieldOfView = 32
            self._espPreviewCamera.CFrame = CFrame.new(Vector3.new(0, focus.Y, depth), focus)
        end
    end
    if not self._espPreviewStaticMode then
        self:_StartESPPreviewWalkAnimation(liveCharacter)
    end
end

function superMegaAwesomeLibrary:_CreateESPPreviewPanel()
    if self._espPreviewPanel and self._espPreviewPanel.Parent then
        return
    end
    if not self.screenGuiYay or not self.screenGuiYay.Parent then
        return
    end

    local panelWidth = 226 * mobileScaleFactor
    local panelHeight = 296 * mobileScaleFactor
    local defaultPanelPosition = UDim2.new(0, 14 * mobileScaleFactor, 0, 66 * mobileScaleFactor)
    if self.mainFrameYay and self.mainFrameYay.Parent then
        local mainPos = self.mainFrameYay.Position
        defaultPanelPosition = UDim2.new(
            mainPos.X.Scale,
            mainPos.X.Offset - panelWidth - 12 * mobileScaleFactor,
            mainPos.Y.Scale,
            mainPos.Y.Offset + 42 * mobileScaleFactor
        )
    end
    local panel = makeThingExist("Frame", {
        Name = "NexusESPSelfPreviewPanel",
        BackgroundColor3 = Color3.fromRGB(14, 14, 16),
        BackgroundTransparency = 0.06,
        BorderSizePixel = 0,
        Position = defaultPanelPosition,
        Size = UDim2.new(0, panelWidth, 0, panelHeight),
        Visible = false,
        ZIndex = 30,
        Parent = self.screenGuiYay
    })
    makeThingExist("UICorner", {CornerRadius = UDim.new(0, 10), Parent = panel})
    makeThingExist("UIStroke", {Color = Color3.fromRGB(40, 40, 44), Thickness = 1.1, Parent = panel})
    makeThingExist("UIGradient", {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(20, 20, 24)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(12, 12, 14))
        }),
        Rotation = 90,
        Parent = panel
    })
    local panelDragHandle = makeThingExist("TextButton", {
        Name = "ESPPreviewDragHandle",
        Text = "",
        AutoButtonColor = false,
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 0, 0, 0),
        Size = UDim2.new(1, 0, 0, 24 * mobileScaleFactor),
        Active = true,
        ZIndex = 36,
        Parent = panel
    })

    makeThingExist("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 10 * mobileScaleFactor, 0, 8 * mobileScaleFactor),
        Size = UDim2.new(0, 110 * mobileScaleFactor, 0, 16 * mobileScaleFactor),
        Text = "ESP Preview",
        TextXAlignment = Enum.TextXAlignment.Left,
        TextColor3 = Color3.fromRGB(240, 240, 240),
        FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal),
        TextSize = 13 * mobileScaleFactor,
        ZIndex = 31,
        Parent = panel
    })

    self._espPreviewHeaderTag = makeThingExist("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0.42, 0, 0, 8 * mobileScaleFactor),
        Size = UDim2.new(0.58, -8 * mobileScaleFactor, 0, 16 * mobileScaleFactor),
        Text = "@" .. tostring(theOneAndOnlyPlayer.Name),
        TextXAlignment = Enum.TextXAlignment.Right,
        TextColor3 = Color3.fromRGB(156, 156, 164),
        FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal),
        TextSize = 12 * mobileScaleFactor,
        TextTruncate = Enum.TextTruncate.AtEnd,
        ZIndex = 31,
        Parent = panel
    })

    local card = makeThingExist("Frame", {
        BackgroundColor3 = Color3.fromRGB(11, 11, 13),
        BorderSizePixel = 0,
        Position = UDim2.new(0, 8 * mobileScaleFactor, 0, 28 * mobileScaleFactor),
        Size = UDim2.new(1, -16 * mobileScaleFactor, 1, -34 * mobileScaleFactor),
        ZIndex = 30,
        Parent = panel
    })
    makeThingExist("UICorner", {CornerRadius = UDim.new(0, 8), Parent = card})
    makeThingExist("UIStroke", {Color = Color3.fromRGB(33, 33, 37), Parent = card})

    local viewport = makeThingExist("ViewportFrame", {
        BackgroundColor3 = Color3.fromRGB(15, 15, 18),
        BackgroundTransparency = 0.08,
        Position = UDim2.new(0, 6 * mobileScaleFactor, 0, 6 * mobileScaleFactor),
        Size = UDim2.new(1, -12 * mobileScaleFactor, 1, -44 * mobileScaleFactor),
        Active = true,
        LightColor = Color3.new(1, 1, 1),
        LightDirection = Vector3.new(-0.34, -1, -0.22),
        Ambient = Color3.fromRGB(122, 122, 130),
        ZIndex = 31,
        Parent = card
    })
    makeThingExist("UICorner", {CornerRadius = UDim.new(0, 7), Parent = viewport})
    local worldModel = makeThingExist("WorldModel", {Parent = viewport})
    local camera = makeThingExist("Camera", {
        CFrame = CFrame.new(Vector3.new(0, 1.4, 7.2), Vector3.new(0, 1.2, 0)),
        Parent = viewport
    })
    viewport.CurrentCamera = camera

    local rotateCapture = makeThingExist("TextButton", {
        Name = "ESPPreviewRotateCapture",
        Text = "",
        AutoButtonColor = false,
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 0, 0, 0),
        Size = UDim2.new(1, 0, 1, 0),
        Active = self._espPreviewAllowManualRotation == true,
        Selectable = false,
        ZIndex = 35,
        Parent = viewport
    })

    self._espPreviewBox = makeThingExist("Frame", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0.18, 0, 0.07, 0),
        Size = UDim2.new(0.64, 0, 0.84, 0),
        Visible = false,
        ZIndex = 33,
        Parent = viewport
    })
    self._espPreviewBoxStroke = makeThingExist("UIStroke", {
        Color = self.config.AccentColor,
        Thickness = 1.5,
        Parent = self._espPreviewBox
    })

    self._espPreviewHealthTrack = makeThingExist("Frame", {
        BackgroundColor3 = Color3.fromRGB(28, 28, 32),
        BorderSizePixel = 0,
        Position = UDim2.new(0.15, 0, 0.07, 0),
        Size = UDim2.new(0, 3 * mobileScaleFactor, 0.84, 0),
        Visible = false,
        ZIndex = 33,
        Parent = viewport
    })
    self._espPreviewHealthFill = makeThingExist("Frame", {
        BackgroundColor3 = Color3.fromRGB(100, 255, 100),
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.new(0, 0, 1, 0),
        Size = UDim2.new(1, 0, 1, 0),
        ZIndex = 34,
        Parent = self._espPreviewHealthTrack
    })

    self._espPreviewDot = makeThingExist("Frame", {
        BackgroundColor3 = self.config.AccentColor,
        BorderSizePixel = 0,
        Position = UDim2.new(0.5, -3 * mobileScaleFactor, 0.27, -3 * mobileScaleFactor),
        Size = UDim2.new(0, 6 * mobileScaleFactor, 0, 6 * mobileScaleFactor),
        Visible = false,
        ZIndex = 34,
        Parent = viewport
    })
    makeThingExist("UICorner", {CornerRadius = UDim.new(1, 0), Parent = self._espPreviewDot})

    self._espPreviewTracer = makeThingExist("Frame", {
        BackgroundColor3 = self.config.AccentColor,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.new(0.5, -1 * mobileScaleFactor, 0.58, 0),
        Size = UDim2.new(0, 2 * mobileScaleFactor, 0.34, 0),
        Visible = false,
        ZIndex = 33,
        Parent = viewport
    })

    self._espPreviewName = makeThingExist("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 0, 0, 1 * mobileScaleFactor),
        Size = UDim2.new(1, 0, 0, 15 * mobileScaleFactor),
        Text = tostring(theOneAndOnlyPlayer.Name),
        TextColor3 = self.config.AccentColor,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextTruncate = Enum.TextTruncate.AtEnd,
        FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal),
        TextSize = 11 * mobileScaleFactor,
        Visible = false,
        ZIndex = 34,
        Parent = viewport
    })

    self._espPreviewDistance = makeThingExist("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 0, 1, -18 * mobileScaleFactor),
        Size = UDim2.new(1, 0, 0, 14 * mobileScaleFactor),
        Text = "0m",
        TextColor3 = Color3.fromRGB(186, 186, 192),
        TextXAlignment = Enum.TextXAlignment.Center,
        FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal),
        TextSize = 11 * mobileScaleFactor,
        Visible = false,
        ZIndex = 34,
        Parent = card
    })

    self._espPreviewItem = makeThingExist("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 0, 1, -32 * mobileScaleFactor),
        Size = UDim2.new(1, 0, 0, 14 * mobileScaleFactor),
        Text = "None",
        TextColor3 = Color3.fromRGB(206, 206, 212),
        TextXAlignment = Enum.TextXAlignment.Center,
        TextTruncate = Enum.TextTruncate.AtEnd,
        FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal),
        TextSize = 11 * mobileScaleFactor,
        Visible = false,
        ZIndex = 34,
        Parent = card
    })

    self._espPreviewHighlight = makeThingExist("Highlight", {
        Enabled = false,
        DepthMode = Enum.HighlightDepthMode.AlwaysOnTop,
        Parent = worldModel
    })

    self._espPreviewPanel = panel
    self._espPreviewViewport = viewport
    self._espPreviewWorldModel = worldModel
    self._espPreviewCamera = camera
    self._espPreviewRotateCapture = rotateCapture
    self:_TrackConnection(viewport:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
        self:_InvalidateESPPreviewProjection(false)
    end))

    if self._espPreviewAllowManualRotation == true then
        local function stopESPPreviewRotate()
            self._espPreviewIsRotating = false
            self._espPreviewRotateInput = nil
        end

        self:_TrackConnection(rotateCapture.InputBegan:Connect(function(input)
            local isMouse = input.UserInputType == Enum.UserInputType.MouseButton1
            local isTouch = input.UserInputType == Enum.UserInputType.Touch
            if not isMouse and not isTouch then
                return
            end
            self._espPreviewIsRotating = true
            self._espPreviewRotateInput = isTouch and input or nil
            self._espPreviewRotateLastX = input.Position.X
        end))

        self:_TrackConnection(rotateCapture.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                stopESPPreviewRotate()
                return
            end
            if input.UserInputType == Enum.UserInputType.Touch and (self._espPreviewRotateInput == nil or input == self._espPreviewRotateInput) then
                stopESPPreviewRotate()
            end
        end))

        self:_TrackConnection(thisInputServiceGoesHard.InputChanged:Connect(function(input)
            if not self._espPreviewIsRotating then
                return
            end
            local isMouseMove = input.UserInputType == Enum.UserInputType.MouseMovement and self._espPreviewRotateInput == nil
            local isTouchMove = input.UserInputType == Enum.UserInputType.Touch and (self._espPreviewRotateInput == nil or input == self._espPreviewRotateInput)
            if not isMouseMove and not isTouchMove then
                return
            end

            local previousX = tonumber(self._espPreviewRotateLastX) or input.Position.X
            local deltaX = input.Position.X - previousX
            self._espPreviewRotateLastX = input.Position.X

            local rotationSensitivity = isMobileUserSadly and 0.02 or 0.015
            self._espPreviewRotationTargetYaw = (tonumber(self._espPreviewRotationTargetYaw) or math.rad(180)) - deltaX * rotationSensitivity
        end))

        self:_TrackConnection(thisInputServiceGoesHard.InputEnded:Connect(function(input)
            if not self._espPreviewIsRotating then
                return
            end
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                stopESPPreviewRotate()
                return
            end
            if input.UserInputType == Enum.UserInputType.Touch and (self._espPreviewRotateInput == nil or input == self._espPreviewRotateInput) then
                stopESPPreviewRotate()
            end
        end))
    else
        self._espPreviewIsRotating = false
        self._espPreviewRotateInput = nil
        self._espPreviewRotateLastX = 0
    end

    makeDraggableCuzWeCan(panel, panelDragHandle, self)
    self:_EnsureESPPreviewCharacter()
    self:_UpdateESPPreview(0)
end

function superMegaAwesomeLibrary:_ResolveESPPreviewState()
    local state = {
        Enabled = true,
        ShowBox = false,
        ShowHealth = false,
        ShowName = false,
        UseDisplayName = false,
        ShowItem = false,
        ShowDistance = false,
        ShowTracers = false,
        ShowDot = false,
        ShowChams = false,
        ShowHighlight = false,
        ChamsTransparency = 0.55,
        HighlightFillTransparency = 0.5,
        HighlightOutlineTransparency = 0,
        Color = self.config.AccentColor,
        Name = tostring(theOneAndOnlyPlayer.Name),
        Item = "None",
        DistanceText = "0m",
        HealthPercent = 1
    }

    local liveCharacter = theOneAndOnlyPlayer.Character
    local liveHumanoid = liveCharacter and liveCharacter:FindFirstChildOfClass("Humanoid")
    if liveHumanoid and liveHumanoid.MaxHealth > 0 then
        state.HealthPercent = math.clamp(liveHumanoid.Health / liveHumanoid.MaxHealth, 0, 1)
    end
    if liveCharacter then
        for _, tool in ipairs(liveCharacter:GetChildren()) do
            if tool:IsA("Tool") then
                state.Item = tool.Name
                break
            end
        end
        local localRoot = liveCharacter:FindFirstChild("HumanoidRootPart")
        local cameraRef = workspace.CurrentCamera
        if localRoot and cameraRef then
            state.DistanceText = string.format("%.0fm", (cameraRef.CFrame.Position - localRoot.Position).Magnitude)
        end
    end

    local function applyStateFromTrackedControls()
        local touched = false
        for flagName, control in pairs(self._trackedControls) do
            if type(control) == "table" and type(control.get) == "function" then
                local okValue, controlValue = pcall(control.get)
                if okValue then
                    local rawFlag = string.lower(tostring(flagName or ""))
                    local compactFlag = rawFlag:gsub("[^%w]", "")
                    local function hasFlagToken(...)
                        local tokens = {...}
                        for _, token in ipairs(tokens) do
                            local rawToken = string.lower(tostring(token))
                            local compactToken = rawToken:gsub("[^%w]", "")
                            if rawToken ~= "" and string.find(rawFlag, rawToken, 1, true) then
                                return true
                            end
                            if compactToken ~= "" and string.find(compactFlag, compactToken, 1, true) then
                                return true
                            end
                        end
                        return false
                    end
                    local boolValue = NexusPreviewToBool(controlValue)
                    if boolValue ~= nil then
                        if hasFlagToken("esp enabled", "espenabled", "esp toggle", "toggle esp", "enable esp") then
                            state.Enabled = boolValue
                            touched = true
                        elseif hasFlagToken("show box", "showbox", "box esp", "boxes") then
                            state.ShowBox = boolValue
                            touched = true
                        elseif hasFlagToken("show health", "health bar", "healthesp", "showhealth") then
                            state.ShowHealth = boolValue
                            touched = true
                        elseif hasFlagToken("show name", "name esp", "nametag", "showname") then
                            state.ShowName = boolValue
                            touched = true
                        elseif hasFlagToken("display name", "usedisplayname") then
                            state.UseDisplayName = boolValue
                            touched = true
                        elseif hasFlagToken("show equipped item", "show item", "show weapon", "item esp", "tool esp") then
                            state.ShowItem = boolValue
                            touched = true
                        elseif hasFlagToken("show distance", "distance esp", "showdistance") then
                            state.ShowDistance = boolValue
                            touched = true
                        elseif hasFlagToken("show tracers", "tracers", "tracer esp") then
                            state.ShowTracers = boolValue
                            touched = true
                        elseif hasFlagToken("show dot", "dot esp", "head dot", "headdot") then
                            state.ShowDot = boolValue
                            touched = true
                        elseif hasFlagToken("chams enabled", "chams", "use chams") then
                            state.ShowChams = boolValue
                            touched = true
                        elseif hasFlagToken("highlight enabled", "use highlight", "highlight") then
                            state.ShowHighlight = boolValue
                            touched = true
                        end
                    elseif typeof(controlValue) == "Color3" then
                        if hasFlagToken("esp color", "visual color", "highlight color", "chams color", "espcolour", "visualcolour") then
                            state.Color = controlValue
                            touched = true
                        end
                    elseif type(controlValue) == "number" then
                        if hasFlagToken("chams transparency", "cham transparency") then
                            state.ChamsTransparency = math.clamp(controlValue, 0, 1)
                            touched = true
                        elseif hasFlagToken("fill transparency", "highlight fill transparency") then
                            state.HighlightFillTransparency = math.clamp(controlValue, 0, 1)
                            touched = true
                        elseif hasFlagToken("outline transparency", "highlight outline transparency") then
                            state.HighlightOutlineTransparency = math.clamp(controlValue, 0, 1)
                            touched = true
                        end
                    end
                end
            end
        end
        return touched
    end

    local function applyStateFrom(sourceTable)
        if type(sourceTable) ~= "table" then
            return false
        end
        local touched = false
        local function setBoolField(targetField, keys)
            local rawValue = NexusPreviewPullValue(sourceTable, keys)
            local boolValue = NexusPreviewToBool(rawValue)
            if boolValue ~= nil then
                state[targetField] = boolValue
                touched = true
            end
        end
        local function setNumberField(targetField, keys, minValue, maxValue)
            local rawValue = NexusPreviewPullValue(sourceTable, keys)
            if type(rawValue) == "number" then
                state[targetField] = math.clamp(rawValue, minValue, maxValue)
                touched = true
            end
        end

        setBoolField("Enabled", {"ESPEnabled", "Enabled", "ESP", "MasterEnabled", "MasterSwitch"})
        setBoolField("ShowBox", {"ShowBox", "Boxes", "Box", "BoxESP"})
        setBoolField("ShowHealth", {"ShowHealth", "Health", "HealthBar", "HealthESP"})
        setBoolField("ShowName", {"ShowName", "Names", "NameESP", "Nametags"})
        setBoolField("UseDisplayName", {"UseDisplayName", "DisplayName", "DisplayNames"})
        setBoolField("ShowItem", {"ShowEquippedItem", "ShowItem", "ItemESP", "ShowWeapon", "ShowTool"})
        setBoolField("ShowDistance", {"ShowDistance", "Distance", "DistanceESP"})
        setBoolField("ShowTracers", {"ShowTracers", "Tracers", "TracerESP"})
        setBoolField("ShowDot", {"ShowDot", "Dot", "DotESP", "HeadDot"})
        setBoolField("ShowChams", {"ChamsEnabled", "Chams", "UseChams", "CharacterMaterial"})
        setBoolField("ShowHighlight", {"HighlightEnabled", "Highlight", "UseHighlight"})

        setNumberField("ChamsTransparency", {"ChamsTransparency", "ChamTransparency", "ChamsAlpha"}, 0, 1)
        setNumberField("HighlightFillTransparency", {"HighlightFillTransparency", "HighlightFillAlpha"}, 0, 1)
        setNumberField("HighlightOutlineTransparency", {"HighlightOutlineTransparency", "HighlightOutlineAlpha"}, 0, 1)

        local colorValue = NexusPreviewToColor3(NexusPreviewPullValue(sourceTable, {
            "VisualColor", "ESPColor", "Color", "Colour", "MainColor", "ChamsColor", "HighlightColor"
        }))
        if colorValue then
            state.Color = colorValue
            touched = true
        end

        local suppliedName = NexusPreviewPullValue(sourceTable, {"Name", "PlayerName", "DisplayName", "NameText"})
        if type(suppliedName) == "string" and suppliedName ~= "" then
            state.Name = suppliedName
            touched = true
        end
        local suppliedItem = NexusPreviewPullValue(sourceTable, {"Item", "ItemName", "Tool", "ToolName", "Weapon", "WeaponName"})
        if type(suppliedItem) == "string" and suppliedItem ~= "" then
            state.Item = suppliedItem
            touched = true
        end
        local suppliedDistanceText = NexusPreviewPullValue(sourceTable, {"DistanceText", "DistanceString", "DistanceLabel"})
        if type(suppliedDistanceText) == "string" and suppliedDistanceText ~= "" then
            state.DistanceText = suppliedDistanceText
            touched = true
        else
            local suppliedDistance = NexusPreviewPullValue(sourceTable, {"Distance", "DistanceValue"})
            if type(suppliedDistance) == "number" then
                state.DistanceText = string.format("%.0fm", suppliedDistance)
                touched = true
            end
        end

        local suppliedHealthPercent = NexusPreviewPullValue(sourceTable, {"HealthPercent", "HPPercent", "HealthRatio"})
        if type(suppliedHealthPercent) == "number" then
            if suppliedHealthPercent > 1 then
                suppliedHealthPercent = suppliedHealthPercent / 100
            end
            state.HealthPercent = math.clamp(suppliedHealthPercent, 0, 1)
            touched = true
        else
            local suppliedHealth = NexusPreviewPullValue(sourceTable, {"Health", "HP"})
            local suppliedMaxHealth = NexusPreviewPullValue(sourceTable, {"MaxHealth", "MaxHP", "HealthMax"})
            if type(suppliedHealth) == "number" and type(suppliedMaxHealth) == "number" and suppliedMaxHealth > 0 then
                state.HealthPercent = math.clamp(suppliedHealth / suppliedMaxHealth, 0, 1)
                touched = true
            end
        end

        return touched
    end

    local appliedTracked = applyStateFromTrackedControls()
    local appliedExternal = false
    if type(self._espPreviewData) == "table" then
        appliedExternal = applyStateFrom(self._espPreviewData) or appliedExternal
    end
    if type(self._espPreviewProvider) == "function" then
        local ok, providerResult = pcall(self._espPreviewProvider, self, state)
        if ok and type(providerResult) == "table" then
            appliedExternal = applyStateFrom(providerResult) or appliedExternal
        end
    end

    if not appliedExternal and not appliedTracked then
        local candidates = {}
        local candidateSet = {}
        local function addCandidate(candidate)
            if type(candidate) ~= "table" then
                return
            end
            if candidateSet[candidate] then
                return
            end
            candidateSet[candidate] = true
            table.insert(candidates, candidate)
        end
        local function addFromEnvironment(env)
            if type(env) ~= "table" then
                return
            end
            addCandidate(env.Settings)
            addCandidate(env.settings)
            addCandidate(env.ESPSettings)
            addCandidate(env.VisualSettings)
            addCandidate(env.Visuals)
            addCandidate(env.ESP)
            addCandidate(env.esp)
            addCandidate(env.Flags)
            addCandidate(env.flags)
            if type(env.Config) == "table" then
                addCandidate(env.Config.Settings)
                addCandidate(env.Config.ESP)
                addCandidate(env.Config.Visuals)
            end
        end
        if type(getgenv) == "function" then
            local okEnv, env = pcall(getgenv)
            if okEnv then
                addFromEnvironment(env)
            end
        end
        addFromEnvironment(_G)

        local knownKeys = {
            "ESPEnabled", "ShowBox", "ShowHealth", "ShowName", "UseDisplayName", "ShowEquippedItem",
            "ShowDistance", "ShowTracers", "ShowDot", "ChamsEnabled", "HighlightEnabled", "VisualColor"
        }
        local bestCandidate = nil
        local bestScore = 0
        for _, candidate in ipairs(candidates) do
            local score = 0
            for _, keyName in ipairs(knownKeys) do
                if candidate[keyName] ~= nil then
                    score = score + 1
                end
            end
            if score > bestScore then
                bestScore = score
                bestCandidate = candidate
            end
        end
        if bestCandidate and bestScore > 0 then
            applyStateFrom(bestCandidate)
        end
    end

    if state.UseDisplayName then
        state.Name = tostring(theOneAndOnlyPlayer.DisplayName or theOneAndOnlyPlayer.Name)
    elseif state.Name == "" or state.Name == nil then
        state.Name = tostring(theOneAndOnlyPlayer.Name)
    end
    return state
end

function superMegaAwesomeLibrary:_ApplyESPPreviewPartVisualState(showChams, previewColor, chamsTransparency)
    local targetShowChams = showChams == true
    local targetChamsTransparency = math.clamp(chamsTransparency or 0.55, 0, 0.92)
    local lastVisualState = self._espPreviewVisualState or {}
    local colorChanged = targetShowChams and lastVisualState.Color ~= previewColor
    local transparencyChanged = targetShowChams and math.abs((lastVisualState.ChamsTransparency or targetChamsTransparency) - targetChamsTransparency) > 0.001

    if not self._espPreviewVisualDirty
        and lastVisualState.ShowChams == targetShowChams
        and not colorChanged
        and not transparencyChanged then
        return
    end

    for part, originalData in pairs(self._espPreviewPartDefaults) do
        if part and part.Parent and originalData then
            local isRootPart = part.Name == "HumanoidRootPart"
            if targetShowChams and not isRootPart then
                if part.Material ~= Enum.Material.ForceField then
                    part.Material = Enum.Material.ForceField
                end
                if part.Color ~= previewColor then
                    part.Color = previewColor
                end
                if math.abs(part.Transparency - targetChamsTransparency) > 0.001 then
                    part.Transparency = targetChamsTransparency
                end
            else
                if part.Material ~= originalData.Material then
                    part.Material = originalData.Material
                end
                if part.Color ~= originalData.Color then
                    part.Color = originalData.Color
                end

                local targetTransparency
                if isRootPart then
                    targetTransparency = 1
                elseif NexusPreviewCoreBodyParts[part.Name] and (originalData.Transparency or 0) >= 0.98 then
                    targetTransparency = 0
                else
                    targetTransparency = originalData.Transparency
                end

                if math.abs(part.Transparency - targetTransparency) > 0.001 then
                    part.Transparency = targetTransparency
                end
            end
        end
    end

    self._espPreviewVisualState = {
        ShowChams = targetShowChams,
        Color = previewColor,
        ChamsTransparency = targetChamsTransparency
    }
    self._espPreviewVisualDirty = false
end

function superMegaAwesomeLibrary:_UpdateESPPreview(dt)
    local shouldShow = self.isToggledOn and self._uiVisualSettings.ESPSelfPreview
    if not shouldShow then
        if self._espPreviewPanel then
            self._espPreviewPanel.Visible = false
        end
        if self._espPreviewWasShowing then
            self._espPreviewWasShowing = false
            self._espPreviewUpdateAccumulator = 0
            self:_DestroyESPPreviewCharacter()
        end
        return
    end

    self._espPreviewWasShowing = true

    if not self._espPreviewPanel or not self._espPreviewPanel.Parent then
        self:_CreateESPPreviewPanel()
    end
    if not self._espPreviewPanel then
        return
    end
    self._espPreviewPanel.Visible = true

    local resolvedDt = tonumber(dt) or 0
    if resolvedDt > 0 then
        self._espPreviewUpdateAccumulator = (tonumber(self._espPreviewUpdateAccumulator) or 0) + resolvedDt
        local updateInterval = isMobileUserSadly and 0.22 or 0.16
        if self._latestFPSValue > 0 then
            if self._latestFPSValue < 40 then
                updateInterval = isMobileUserSadly and 0.28 or 0.22
            elseif self._latestFPSValue < 55 then
                updateInterval = isMobileUserSadly and 0.24 or 0.18
            elseif self._latestFPSValue > 95 then
                updateInterval = isMobileUserSadly and 0.18 or 0.12
            end
        end
        if self._espPreviewUpdateAccumulator < updateInterval then
            return
        end
        resolvedDt = self._espPreviewUpdateAccumulator
        self._espPreviewUpdateAccumulator = 0
    end

    self._espPreviewResolveAccumulator = self._espPreviewResolveAccumulator + resolvedDt
    if not self._espPreviewState or self._espPreviewResolveAccumulator >= 0.3 then
        self._espPreviewState = self:_ResolveESPPreviewState()
        self._espPreviewResolveAccumulator = 0
    end
    local state = self._espPreviewState or self:_ResolveESPPreviewState()
    local previewColor = state.Color or self.config.AccentColor
    local showMaster = state.Enabled ~= false
    local hidePlayerName = self._uiVisualSettings.HideName == true
    local needsProjection = showMaster and (
        state.ShowBox == true
        or state.ShowHealth == true
        or state.ShowName == true
        or state.ShowDot == true
        or state.ShowTracers == true
    )

    self:_EnsureESPPreviewCharacter()
    if self._espPreviewAllowManualRotation == true and self._espPreviewCharacter and self._espPreviewCharacter.Parent then
        local currentYaw = tonumber(self._espPreviewRotationYaw) or math.rad(180)
        local targetYaw = tonumber(self._espPreviewRotationTargetYaw) or currentYaw
        local yawDelta = math.atan2(math.sin(targetYaw - currentYaw), math.cos(targetYaw - currentYaw))
        local yawAlpha = math.clamp((resolvedDt > 0 and resolvedDt or (1 / 60)) * 14, 0.08, 0.58)
        if math.abs(yawDelta) > 0.0004 then
            currentYaw = currentYaw + yawDelta * yawAlpha
            self._espPreviewRotationYaw = currentYaw
            self:_InvalidateESPPreviewProjection(false)
            local pivotYOffset = tonumber(self._espPreviewPivotYOffset) or -2
            pcall(function()
                self._espPreviewCharacter:PivotTo(CFrame.new(0, pivotYOffset, 0) * CFrame.Angles(0, currentYaw, 0))
            end)
        end
    end
    if not self._espPreviewStaticMode and (not self._espPreviewWalkTrack or not self._espPreviewWalkTrack.IsPlaying) then
        self:_StartESPPreviewWalkAnimation(theOneAndOnlyPlayer.Character)
    end
    if self._espPreviewHeaderTag then
        self._espPreviewHeaderTag.Visible = not hidePlayerName
        if not hidePlayerName then
            self._espPreviewHeaderTag.Text = "@" .. tostring(theOneAndOnlyPlayer.Name)
        end
    end
    if not self._espPreviewCharacter then
        if self._espPreviewBox then self._espPreviewBox.Visible = false end
        if self._espPreviewHealthTrack then self._espPreviewHealthTrack.Visible = false end
        if self._espPreviewDot then self._espPreviewDot.Visible = false end
        if self._espPreviewTracer then self._espPreviewTracer.Visible = false end
        if self._espPreviewName then self._espPreviewName.Visible = false end
        if self._espPreviewItem then self._espPreviewItem.Visible = false end
        if self._espPreviewDistance then self._espPreviewDistance.Visible = false end
        if self._espPreviewHighlight then self._espPreviewHighlight.Enabled = false end
        return
    end

    if self._espPreviewBoxStroke then self._espPreviewBoxStroke.Color = previewColor end
    if self._espPreviewDot then self._espPreviewDot.BackgroundColor3 = previewColor end
    if self._espPreviewTracer then self._espPreviewTracer.BackgroundColor3 = previewColor end

    local viewportCamera = self._espPreviewCamera or (self._espPreviewViewport and self._espPreviewViewport.CurrentCamera)
    local viewportSize = self._espPreviewViewport and self._espPreviewViewport.AbsoluteSize or Vector2.new(0, 0)
    local hasProjectedBox = false
    local boxMinX, boxMinY = math.huge, math.huge
    local boxMaxX, boxMaxY = -math.huge, -math.huge
    local headScreenPos = nil
    local rootScreenPos = nil
    local boundsCF = nil
    local boundsSize = nil
    local projectionCache = nil
    local canReuseProjection = false

    if needsProjection and viewportCamera and viewportSize.X > 2 and viewportSize.Y > 2 then
        projectionCache = self._espPreviewProjectionCache
        canReuseProjection = self._espPreviewStaticMode
            and self._espPreviewProjectionDirty ~= true
            and projectionCache ~= nil
            and math.abs((projectionCache.ViewportWidth or 0) - viewportSize.X) < 0.5
            and math.abs((projectionCache.ViewportHeight or 0) - viewportSize.Y) < 0.5

        if canReuseProjection then
            hasProjectedBox = projectionCache.HasProjectedBox == true
            boxMinX = projectionCache.BoxMinX or boxMinX
            boxMinY = projectionCache.BoxMinY or boxMinY
            boxMaxX = projectionCache.BoxMaxX or boxMaxX
            boxMaxY = projectionCache.BoxMaxY or boxMaxY
            if projectionCache.HeadX ~= nil and projectionCache.HeadY ~= nil then
                headScreenPos = Vector2.new(projectionCache.HeadX, projectionCache.HeadY)
            end
            if projectionCache.RootX ~= nil and projectionCache.RootY ~= nil then
                rootScreenPos = Vector2.new(projectionCache.RootX, projectionCache.RootY)
            end
        else
            boundsCF, boundsSize = getModelBoundingBoxSafe(self._espPreviewCharacter)

            if not self._espPreviewStaticMode and boundsCF and boundsSize then
                viewportCamera.FieldOfView = 32
                local boundsCenter = boundsCF.Position
                local verticalFov = math.rad(math.clamp(viewportCamera.FieldOfView, 18, 80))
                local aspectRatio = math.max(0.35, viewportSize.X / viewportSize.Y)
                local horizontalHalfFov = math.atan(math.tan(verticalFov * 0.5) * aspectRatio)
                local fitDepthY = (boundsSize.Y * 0.5) / math.max(0.001, math.tan(verticalFov * 0.5))
                local fitDepthX = (boundsSize.X * 0.5) / math.max(0.001, math.tan(horizontalHalfFov))
                local targetDepth = math.max(fitDepthX, fitDepthY) + boundsSize.Z * 0.85 + 1.35
                targetDepth = math.clamp(targetDepth, 6.8, 19.5)
                local lookTarget = boundsCenter + Vector3.new(0, math.clamp(boundsSize.Y * 0.03, -0.1, 0.45), 0)
                local cameraPos = lookTarget + Vector3.new(0, math.clamp(boundsSize.Y * 0.08, -0.2, 0.6), targetDepth)
                local targetCFrame = CFrame.new(cameraPos, lookTarget)
                local lerpAlpha = math.clamp((resolvedDt > 0 and resolvedDt or (1 / 60)) * 10, 0.12, 0.52)
                viewportCamera.CFrame = viewportCamera.CFrame:Lerp(targetCFrame, lerpAlpha)
            end

            if boundsCF and boundsSize then
                local halfSize = boundsSize * 0.5
                for _, cornerSign in ipairs(NexusPreviewBoundingCornerSigns) do
                    local worldPoint = boundsCF:PointToWorldSpace(Vector3.new(
                        halfSize.X * cornerSign.X,
                        halfSize.Y * cornerSign.Y,
                        halfSize.Z * cornerSign.Z
                    ))
                    local screenPoint = viewportCamera:WorldToViewportPoint(worldPoint)
                    if screenPoint.Z > 0 then
                        hasProjectedBox = true
                        boxMinX = math.min(boxMinX, screenPoint.X)
                        boxMinY = math.min(boxMinY, screenPoint.Y)
                        boxMaxX = math.max(boxMaxX, screenPoint.X)
                        boxMaxY = math.max(boxMaxY, screenPoint.Y)
                    end
                end
            end

            local headPart = self._espPreviewHeadPart
            if headPart and headPart.Parent then
                local headWorld = headPart.Position + Vector3.new(0, math.max(0.12, headPart.Size.Y * 0.3), 0)
                local headPoint = viewportCamera:WorldToViewportPoint(headWorld)
                if headPoint.Z > 0 then
                    headScreenPos = Vector2.new(headPoint.X, headPoint.Y)
                end
            end

            local rootPart = self._espPreviewRootPart
            if rootPart and rootPart.Parent then
                local rootPoint = viewportCamera:WorldToViewportPoint(rootPart.Position)
                if rootPoint.Z > 0 then
                    rootScreenPos = Vector2.new(rootPoint.X, rootPoint.Y)
                end
            end
        end
    end

    if needsProjection and hasProjectedBox then
        boxMinX = math.clamp(boxMinX, 0, viewportSize.X)
        boxMinY = math.clamp(boxMinY, 0, viewportSize.Y)
        boxMaxX = math.clamp(boxMaxX, 0, viewportSize.X)
        boxMaxY = math.clamp(boxMaxY, 0, viewportSize.Y)
        if boxMaxX - boxMinX < 2 or boxMaxY - boxMinY < 2 then
            hasProjectedBox = false
        end
    end

    if needsProjection and not hasProjectedBox and viewportSize.X > 2 and viewportSize.Y > 2 then
        local fallbackWidth = viewportSize.X * 0.44
        local fallbackHeight = viewportSize.Y * 0.78
        boxMinX = (viewportSize.X - fallbackWidth) * 0.5
        boxMaxX = boxMinX + fallbackWidth
        boxMinY = viewportSize.Y * 0.1
        boxMaxY = boxMinY + fallbackHeight
        hasProjectedBox = true
        if not headScreenPos then
            headScreenPos = Vector2.new((boxMinX + boxMaxX) * 0.5, boxMinY + 8 * mobileScaleFactor)
        end
        if not rootScreenPos then
            rootScreenPos = Vector2.new((boxMinX + boxMaxX) * 0.5, boxMaxY)
        end
    end

    if needsProjection and self._espPreviewStaticMode and viewportSize.X > 2 and viewportSize.Y > 2 and not canReuseProjection then
        self._espPreviewProjectionCache = {
            ViewportWidth = viewportSize.X,
            ViewportHeight = viewportSize.Y,
            HasProjectedBox = hasProjectedBox == true,
            BoxMinX = hasProjectedBox and boxMinX or nil,
            BoxMinY = hasProjectedBox and boxMinY or nil,
            BoxMaxX = hasProjectedBox and boxMaxX or nil,
            BoxMaxY = hasProjectedBox and boxMaxY or nil,
            HeadX = headScreenPos and headScreenPos.X or nil,
            HeadY = headScreenPos and headScreenPos.Y or nil,
            RootX = rootScreenPos and rootScreenPos.X or nil,
            RootY = rootScreenPos and rootScreenPos.Y or nil
        }
        self._espPreviewProjectionDirty = false
    end
    if self._espPreviewBox then
        local showBox = showMaster and state.ShowBox == true and hasProjectedBox
        self._espPreviewBox.Visible = showBox
        if showBox then
            self._espPreviewBox.Position = UDim2.new(0, boxMinX, 0, boxMinY)
            self._espPreviewBox.Size = UDim2.new(0, boxMaxX - boxMinX, 0, boxMaxY - boxMinY)
        end
    end
    if self._espPreviewDot then
        local showDot = showMaster and state.ShowDot == true and headScreenPos ~= nil
        self._espPreviewDot.Visible = showDot
        if showDot then
            local dotSize = math.max(5 * mobileScaleFactor, 1)
            self._espPreviewDot.Position = UDim2.new(0, headScreenPos.X - dotSize * 0.5, 0, headScreenPos.Y - dotSize * 0.5)
            self._espPreviewDot.Size = UDim2.new(0, dotSize, 0, dotSize)
        end
    end
    if self._espPreviewTracer then
        local showTracer = showMaster and state.ShowTracers == true and (hasProjectedBox or rootScreenPos ~= nil)
        self._espPreviewTracer.Visible = showTracer
        if showTracer then
            local fromX = viewportSize.X * 0.5
            local fromY = viewportSize.Y - 1
            local toX = rootScreenPos and rootScreenPos.X or (boxMinX + (boxMaxX - boxMinX) * 0.5)
            local toY = rootScreenPos and rootScreenPos.Y or boxMaxY
            local dx = toX - fromX
            local dy = toY - fromY
            local length = math.sqrt(dx * dx + dy * dy)
            if length >= 2 then
                self._espPreviewTracer.Position = UDim2.new(0, fromX, 0, fromY)
                self._espPreviewTracer.Size = UDim2.new(0, 2 * mobileScaleFactor, 0, length)
                self._espPreviewTracer.Rotation = math.deg(math.atan2(dy, dx)) + 90
            else
                self._espPreviewTracer.Visible = false
            end
        end
    end

    if self._espPreviewName then
        local showName = not hidePlayerName and showMaster and state.ShowName == true and (hasProjectedBox or headScreenPos ~= nil)
        self._espPreviewName.Visible = showName
        if not hidePlayerName then
            self._espPreviewName.Text = tostring(state.Name or theOneAndOnlyPlayer.Name)
        end
        self._espPreviewName.TextColor3 = previewColor
        if showName then
            local nameWidth = hasProjectedBox and (boxMaxX - boxMinX + 20 * mobileScaleFactor) or (120 * mobileScaleFactor)
            nameWidth = math.clamp(nameWidth, 70 * mobileScaleFactor, viewportSize.X)
            local centerX = hasProjectedBox and (boxMinX + (boxMaxX - boxMinX) * 0.5) or headScreenPos.X
            local nameX = math.clamp(centerX - nameWidth * 0.5, 0, math.max(0, viewportSize.X - nameWidth))
            local nameY = hasProjectedBox and math.max(0, boxMinY - 16 * mobileScaleFactor) or math.max(0, headScreenPos.Y - 16 * mobileScaleFactor)
            self._espPreviewName.Position = UDim2.new(0, nameX, 0, nameY)
            self._espPreviewName.Size = UDim2.new(0, nameWidth, 0, 14 * mobileScaleFactor)
        end
    end

    if self._espPreviewItem then
        self._espPreviewItem.Visible = state.ShowItem == true and showMaster
        self._espPreviewItem.Text = tostring(state.Item or "None")
        self._espPreviewItem.TextColor3 = previewColor
    end

    if self._espPreviewDistance then
        self._espPreviewDistance.Visible = state.ShowDistance == true and showMaster
        self._espPreviewDistance.Text = tostring(state.DistanceText or "0m")
        self._espPreviewDistance.TextColor3 = previewColor
    end

    if self._espPreviewHealthTrack then
        local showHealth = state.ShowHealth == true and showMaster and hasProjectedBox
        self._espPreviewHealthTrack.Visible = showHealth
        if showHealth and self._espPreviewHealthFill then
            self._espPreviewHealthTrack.Position = UDim2.new(0, math.max(0, boxMinX - 5 * mobileScaleFactor), 0, boxMinY)
            self._espPreviewHealthTrack.Size = UDim2.new(0, 3 * mobileScaleFactor, 0, boxMaxY - boxMinY)
            local hpPercent = math.clamp(tonumber(state.HealthPercent) or 1, 0, 1)
            self._espPreviewHealthFill.Size = UDim2.new(1, 0, hpPercent, 0)
            self._espPreviewHealthFill.BackgroundColor3 = Color3.new(1 - hpPercent, hpPercent, 0)
        end
    end

    self:_ApplyESPPreviewPartVisualState(state.ShowChams == true and showMaster, previewColor, state.ChamsTransparency)

    if self._espPreviewHighlight then
        self._espPreviewHighlight.FillColor = previewColor
        self._espPreviewHighlight.OutlineColor = previewColor
        self._espPreviewHighlight.FillTransparency = math.clamp(state.HighlightFillTransparency or 0.5, 0, 1)
        self._espPreviewHighlight.OutlineTransparency = math.clamp(state.HighlightOutlineTransparency or 0, 0, 1)
        self._espPreviewHighlight.Enabled = state.ShowHighlight == true and state.Enabled ~= false
    end
end

function superMegaAwesomeLibrary:EnableSmoothScrolling(scrollFrame, smoothSpeed)
    if not scrollFrame or self._smoothScrollFrames[scrollFrame] then return end
    if scrollFrame:GetAttribute("NexusDisableSmoothScroll") ~= nil then
        scrollFrame.ScrollingDirection = Enum.ScrollingDirection.Y
        scrollFrame.ElasticBehavior = Enum.ElasticBehavior.Never
        scrollFrame.ScrollBarImageTransparency = 0.1
        return
    end
    self._smoothScrollFrames[scrollFrame] = {
        targetY = scrollFrame.CanvasPosition.Y,
        internal = false,
        speed = smoothSpeed or 34
    }
    scrollFrame.ScrollingDirection = Enum.ScrollingDirection.Y
    scrollFrame.ElasticBehavior = Enum.ElasticBehavior.WhenScrollable
    scrollFrame.ScrollBarImageTransparency = 0.25
    self:_TrackConnection(scrollFrame:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
        local state = self._smoothScrollFrames[scrollFrame]
        if not state or state.internal then return end
        state.targetY = scrollFrame.CanvasPosition.Y
    end))
end

local function ensureNexusUISearchOutline(guiObject)
    if not guiObject or not guiObject:IsA("GuiObject") then
        return nil, nil
    end

    local outlineFrame = guiObject:FindFirstChild("NexusUISearchOutline")
    if not outlineFrame then
        outlineFrame = makeThingExist("Frame", {
            Name = "NexusUISearchOutline",
            Active = false,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Position = UDim2.new(0, 0, 0, 0),
            Size = UDim2.new(1, 0, 1, 0),
            Visible = false,
            ZIndex = (guiObject.ZIndex or 1) + 6,
            Parent = guiObject
        })

        local parentCorner = guiObject:FindFirstChildOfClass("UICorner")
        if parentCorner then
            makeThingExist("UICorner", {
                CornerRadius = parentCorner.CornerRadius,
                Parent = outlineFrame
            })
        else
            makeThingExist("UICorner", {
                CornerRadius = UDim.new(0, 6 * mobileScaleFactor),
                Parent = outlineFrame
            })
        end

        makeThingExist("UIStroke", {
            Color = Color3.new(1, 1, 1),
            Thickness = 1.4,
            Transparency = 1,
            Parent = outlineFrame
        })
    end

    return outlineFrame, outlineFrame:FindFirstChildOfClass("UIStroke")
end

local function setNexusUISearchOutline(guiObject, accentColor, active, strong)
    local outlineFrame, outlineStroke = ensureNexusUISearchOutline(guiObject)
    if not outlineFrame or not outlineStroke then
        return
    end

    if active then
        outlineFrame.Visible = true
        outlineFrame.Position = strong and UDim2.new(0, -2 * mobileScaleFactor, 0, -2 * mobileScaleFactor) or UDim2.new(0, -1 * mobileScaleFactor, 0, -1 * mobileScaleFactor)
        outlineFrame.Size = strong and UDim2.new(1, 4 * mobileScaleFactor, 1, 4 * mobileScaleFactor) or UDim2.new(1, 2 * mobileScaleFactor, 1, 2 * mobileScaleFactor)
        outlineStroke.Color = accentColor:Lerp(Color3.new(1, 1, 1), strong and 0.12 or 0.04)
        outlineStroke.Thickness = strong and (1.8 * mobileScaleFactor) or (1.35 * mobileScaleFactor)
        outlineStroke.Transparency = strong and 0.02 or 0.14
        return
    end

    outlineStroke.Transparency = 1
    outlineFrame.Visible = false
    outlineFrame.Position = UDim2.new(0, 0, 0, 0)
    outlineFrame.Size = UDim2.new(1, 0, 1, 0)
end

function superMegaAwesomeLibrary:_RegisterSearchEntry(entryConfig)
    if type(entryConfig) ~= "table" then
        return nil
    end

    local function copyTerms(source)
        local result = {}
        if type(source) == "table" then
            for _, term in ipairs(source) do
                if normalizeSearchText(term) ~= "" then
                    table.insert(result, tostring(term))
                end
            end
        end
        return result
    end

    local entry = {
        Name = tostring(entryConfig.Name or "Entry"),
        Tab = entryConfig.Tab,
        Group = entryConfig.Group,
        Section = entryConfig.Section,
        AnchorY = tonumber(entryConfig.AnchorY) or 0,
        HighlightFrame = entryConfig.HighlightFrame,
        Priority = tonumber(entryConfig.Priority) or 0,
        PrimaryTerms = copyTerms(entryConfig.PrimaryTerms),
        ContextTerms = copyTerms(entryConfig.ContextTerms),
        DynamicTerms = copyTerms(entryConfig.DynamicTerms)
    }

    function entry:SetDynamicTerms(newTerms)
        self.DynamicTerms = copyTerms(newTerms)
    end

    table.insert(self._searchEntries, entry)
    return entry
end

function superMegaAwesomeLibrary:_ScoreSearchEntry(queryInfo, entry)
    if type(queryInfo) ~= "table" or queryInfo.Normalized == "" or type(entry) ~= "table" then
        return 0, false
    end

    if entry.Group and entry.Group.mainFrame and not entry.Group.mainFrame.Parent then
        return 0, false
    end
    if entry.Tab and entry.Tab.buttonFrame and not entry.Tab.buttonFrame.Parent then
        return 0, false
    end

    local primaryTerms = {}
    if type(entry.PrimaryTerms) == "table" then
        for _, term in ipairs(entry.PrimaryTerms) do
            table.insert(primaryTerms, term)
        end
    end
    if type(entry.DynamicTerms) == "table" then
        for _, term in ipairs(entry.DynamicTerms) do
            table.insert(primaryTerms, term)
        end
    end

    local primaryScore, primaryTokenMatches, primaryMatched = scoreSearchTermList(queryInfo, primaryTerms)
    local contextScore, contextTokenMatches, contextMatched = scoreSearchTermList(queryInfo, entry.ContextTerms)

    local score = 0
    if primaryMatched and primaryScore > 0 then
        score = primaryScore + entry.Priority
        if contextMatched and contextScore > 0 then
            score = score + math.floor(contextScore * 0.18) + 40
        end
    elseif contextMatched and contextScore > 0 then
        score = math.floor(contextScore * 0.72) + math.floor(entry.Priority * 0.25)
    end

    local matchedTokens = math.max(primaryTokenMatches, contextTokenMatches)
    if matchedTokens > 0 then
        score = score + (matchedTokens * 18)
    end

    return math.max(score, 0), score > 0
end

function superMegaAwesomeLibrary:_ClearSearchHighlights()
    local previousEntry = self._activeSearchEntry
    if not previousEntry then
        return
    end

    local accent = self.config.AccentColor or Color3.fromRGB(2, 133, 255)
    local previousGroupFrame = previousEntry.Group and previousEntry.Group.mainFrame or nil
    local previousTabButton = previousEntry.Tab and previousEntry.Tab.buttonFrame or nil
    if previousEntry.Tab and previousEntry.Tab.buttonFrame then
        setNexusUISearchOutline(previousEntry.Tab.buttonFrame, accent, false, false)
    end
    if previousEntry.Group and previousEntry.Group.mainFrame then
        setNexusUISearchOutline(previousEntry.Group.mainFrame, accent, false, true)
    end
    if previousEntry.HighlightFrame
        and previousEntry.HighlightFrame ~= previousGroupFrame
        and previousEntry.HighlightFrame ~= previousTabButton then
        setNexusUISearchOutline(previousEntry.HighlightFrame, accent, false, true)
    end

    self._activeSearchEntry = nil
end

function superMegaAwesomeLibrary:_ApplySearchEntryHighlight(entry)
    self:_ClearSearchHighlights()

    if type(entry) ~= "table" then
        return
    end

    local accent = self.config.AccentColor or Color3.fromRGB(2, 133, 255)
    local groupFrame = entry.Group and entry.Group.mainFrame or nil
    local tabButtonFrame = entry.Tab and entry.Tab.buttonFrame or nil
    if entry.Tab and entry.Tab.buttonFrame then
        setNexusUISearchOutline(entry.Tab.buttonFrame, accent, true, false)
    end
    if entry.Group and entry.Group.mainFrame then
        setNexusUISearchOutline(entry.Group.mainFrame, accent, true, true)
    end
    if entry.HighlightFrame
        and entry.HighlightFrame ~= groupFrame
        and entry.HighlightFrame ~= tabButtonFrame then
        setNexusUISearchOutline(entry.HighlightFrame, accent, true, true)
    end

    self._activeSearchEntry = entry
end

function superMegaAwesomeLibrary:_RefreshSearchHighlight()
    if self._activeSearchEntry then
        self:_ApplySearchEntryHighlight(self._activeSearchEntry)
    end
end

function superMegaAwesomeLibrary:_FocusSearchEntry(entry, instant)
    if type(entry) ~= "table" then
        self:_ClearSearchHighlights()
        return
    end

    self._searchFocusNonce = (self._searchFocusNonce or 0) + 1
    local focusNonce = self._searchFocusNonce

    task.defer(function()
        if self._destroyed or self._searchFocusNonce ~= focusNonce then
            return
        end

        if entry.Tab and self.currentTabYay ~= entry.Tab and type(entry.Tab.Activate) == "function" then
            entry.Tab:Activate()
        end

        if entry.Group and type(entry.Group.SetCollapsed) == "function" and entry.Group.isCollapsed then
            entry.Group._searchAutoExpanded = true
            entry.Group._searchRestoreCollapsed = true
            entry.Group:SetCollapsed(false, instant == true)
        end

        if entry.Tab and type(entry.Tab.FocusSearchEntry) == "function" then
            entry.Tab:FocusSearchEntry(entry, instant == true)
        end

        self:_ApplySearchEntryHighlight(entry)
    end)
end

function superMegaAwesomeLibrary:ApplySearchFilter(rawQuery)
    local queryInfo = buildSearchQueryInfo(rawQuery)
    local query = queryInfo.Normalized
    self._searchQuery = query
    self._searchResultCount = 0

    local firstVisibleTab = nil

    if query == "" then
        self:_ClearSearchHighlights()

        for _, section in ipairs(self.sectionsAreAwesome) do
            if section.containerFrame then
                section.containerFrame.Visible = true
                section.containerFrame.LayoutOrder = section._searchOriginalOrder or 0
            end

            for _, tab in ipairs(section.tabsInSection) do
                tab.isFilteredVisible = true
                tab._searchBestScore = 0
                tab._searchBestEntry = tab._searchHeaderEntry

                if tab.buttonFrame then
                    tab.buttonFrame.Visible = true
                    tab.buttonFrame.LayoutOrder = tab._searchOriginalOrder or 0
                    if tab.defaultButtonSize then
                        tab.buttonFrame.Size = tab.defaultButtonSize
                    end
                end

                if not firstVisibleTab then
                    firstVisibleTab = tab
                end

                for _, group in ipairs(tab.groupsInTab) do
                    group._searchBestScore = 0
                    group._searchBestEntry = group._searchHeaderEntry
                    if group.mainFrame then
                        group.mainFrame.Visible = true
                    end
                    if group._searchAutoExpanded then
                        local restoreCollapsed = group._searchRestoreCollapsed == true
                        group._searchAutoExpanded = nil
                        group._searchRestoreCollapsed = nil
                        if type(group.SetCollapsed) == "function" then
                            group:SetCollapsed(restoreCollapsed, true)
                        end
                    end
                end

                if type(tab.RelayoutGroups) == "function" then
                    tab:RelayoutGroups()
                end
            end
        end

        if self.currentTabYay and self.currentTabYay.isFilteredVisible ~= false then
            -- Keep the current tab active when clearing search if it is still valid.
        elseif firstVisibleTab then
            firstVisibleTab:Activate()
        end

        if type(self._refreshSearchBoxVisuals) == "function" then
            pcall(self._refreshSearchBoxVisuals)
        end
        return
    end

    local bestEntry = nil
    local bestScore = 0

    for _, section in ipairs(self.sectionsAreAwesome) do
        local sectionHasVisibleContent = false
        local sectionBestScore = 0

        for _, tab in ipairs(section.tabsInSection) do
            local tabSelfScore, tabSelfMatched = self:_ScoreSearchEntry(queryInfo, tab._searchHeaderEntry)
            local tabBestScore = tabSelfScore
            local tabBestEntry = tabSelfMatched and tab._searchHeaderEntry or nil
            local tabHasVisibleGroups = false

            for _, group in ipairs(tab.groupsInTab) do
                local groupSelfScore, groupSelfMatched = self:_ScoreSearchEntry(queryInfo, group._searchHeaderEntry)
                local groupBestScore = groupSelfScore
                local groupBestEntry = groupSelfMatched and group._searchHeaderEntry or nil
                local groupHasDirectEntryMatch = false

                for _, entry in ipairs(group.searchEntries or {}) do
                    if entry ~= group._searchHeaderEntry then
                        local entryScore, entryMatched = self:_ScoreSearchEntry(queryInfo, entry)
                        entry._searchScore = entryScore
                        entry._searchMatched = entryMatched
                        if entryMatched and entryScore > 0 then
                            groupHasDirectEntryMatch = true
                            self._searchResultCount = self._searchResultCount + 1
                            if entryScore > groupBestScore then
                                groupBestScore = entryScore
                                groupBestEntry = entry
                            end
                        end
                    end
                end

                local groupVisible = groupHasDirectEntryMatch or groupSelfMatched or tabSelfMatched
                group._searchBestScore = groupBestScore
                group._searchBestEntry = groupBestEntry or group._searchHeaderEntry

                if group.mainFrame then
                    group.mainFrame.Visible = groupVisible
                end

                if groupVisible then
                    tabHasVisibleGroups = true
                    sectionHasVisibleContent = true
                end

                if groupBestScore > tabBestScore then
                    tabBestScore = groupBestScore
                    tabBestEntry = groupBestEntry or group._searchHeaderEntry
                end
            end

            local tabVisible = tabHasVisibleGroups or tabSelfMatched
            tab.isFilteredVisible = tabVisible
            tab._searchBestScore = tabBestScore
            tab._searchBestEntry = tabBestEntry or tab._searchHeaderEntry

            if tab.buttonFrame then
                tab.buttonFrame.Visible = tabVisible
                tab.buttonFrame.LayoutOrder = tabVisible
                    and (-math.floor(tabBestScore * 10) + (tab._searchOriginalOrder or 0))
                    or (1000000 + (tab._searchOriginalOrder or 0))
                if tab.defaultButtonSize then
                    tab.buttonFrame.Size = tabVisible
                        and tab.defaultButtonSize
                        or UDim2.new(tab.defaultButtonSize.X.Scale, tab.defaultButtonSize.X.Offset, tab.defaultButtonSize.Y.Scale, 0)
                end
            end

            if type(tab.RelayoutGroups) == "function" then
                tab:RelayoutGroups()
            end

            if tabVisible and not firstVisibleTab then
                firstVisibleTab = tab
            end
            if tabVisible and tabBestScore > bestScore then
                bestScore = tabBestScore
                bestEntry = tabBestEntry or tab._searchHeaderEntry
            end
            if tabBestScore > sectionBestScore then
                sectionBestScore = tabBestScore
            end
        end

        if section.containerFrame then
            section.containerFrame.Visible = sectionHasVisibleContent
            section.containerFrame.LayoutOrder = sectionHasVisibleContent
                and (-math.floor(sectionBestScore * 10) + (section._searchOriginalOrder or 0))
                or (1000000 + (section._searchOriginalOrder or 0))
        end
    end

    if bestEntry then
        self:_FocusSearchEntry(bestEntry, false)
    else
        self:_ClearSearchHighlights()
        if self.currentTabYay and not self.currentTabYay.isFilteredVisible then
            self.currentTabYay:Deactivate(true)
            self.currentTabYay = nil
        elseif not self.currentTabYay and firstVisibleTab then
            firstVisibleTab:Activate()
        end
    end

    if type(self._refreshSearchBoxVisuals) == "function" then
        pcall(self._refreshSearchBoxVisuals)
    end
end

function superMegaAwesomeLibrary:SaveConfig(fileName)
    if not writefile then
        return false, "writefile API is unavailable in this executor."
    end

    local configName = sanitizeConfigName(fileName)
    local payload = {
        version = 2,
        ui = self.config.Name,
        controls = {},
        visuals = {
            overlayEnabled = self._uiVisualSettings.Snow == true,
            overlayMode = self._overlayMode,
            overlayPhysics = self._overlayPhysicsEnabled == true,
            backgroundEffects = self._uiVisualSettings.BackgroundEffects == true,
            backgroundOverlayOpacity = self._backgroundOverlayOpacity,
            backgroundImageSource = self.config.BackgroundImageSource,
            backgroundImageTransparency = self.config.BackgroundImageTransparency
        }
    }
    
    for flag, control in pairs(self._trackedControls) do
        local ok, value = pcall(control.get)
        if ok then
            payload.controls[flag] = serializeConfigValue(value)
        end
    end

    local encoded = "NXCFG1" .. encodeNexusUIStoredSecret(httpServiceNoCap:JSONEncode(payload), "config:" .. configName)
    local writableCandidates = {}
    local fileOnlyName = getNexusUIConfigFileName(configName)
    local okFolder, folderPath = ensureNexusUIConfigFolder()
    if okFolder then
        table.insert(writableCandidates, folderPath .. "/" .. fileOnlyName)
        table.insert(writableCandidates, folderPath .. "\\" .. fileOnlyName)
    end
    table.insert(writableCandidates, fileOnlyName)

    local visitedPaths = {}
    local lastWriteError = nil
    local savedPath = nil

    for _, candidatePath in ipairs(writableCandidates) do
        if not visitedPaths[candidatePath] then
            visitedPaths[candidatePath] = true
            local okWrite, errWrite = pcall(function()
                writefile(candidatePath, encoded)
            end)

            if okWrite then
                savedPath = candidatePath
                break
            else
                lastWriteError = errWrite
            end
        end
    end

    if not savedPath then
        return false, "Failed to write config file: " .. tostring(lastWriteError)
    end

    self._configPathHints[configName] = savedPath

    return true, savedPath
end

function superMegaAwesomeLibrary:LoadConfig(fileName)
    if not readfile then
        return false, "readfile API is unavailable in this executor."
    end

    local configName = sanitizeConfigName(fileName)
    local path = nil
    local rawConfig = nil
    local readableCandidates = getReadableNexusUIConfigPaths(configName)
    local hintedPath = self._configPathHints and self._configPathHints[configName]

    if type(hintedPath) == "string" and hintedPath ~= "" then
        table.insert(readableCandidates, 1, hintedPath)
    end

    local visitedPaths = {}

    for _, candidatePath in ipairs(readableCandidates) do
        if not visitedPaths[candidatePath] then
            visitedPaths[candidatePath] = true

            local canRead = true
            if isfile then
                local okExists, exists = pcall(function()
                    return isfile(candidatePath)
                end)
                canRead = okExists and exists == true
            end

            if canRead then
                local okRead, fileData = pcall(function()
                    return readfile(candidatePath)
                end)

                if okRead and type(fileData) == "string" then
                    path = candidatePath
                    rawConfig = fileData
                    break
                end
            end
        end
    end
    if not path then
        return false, "Config file not found: " .. getNexusUIConfigFolderPath() .. "/" .. getNexusUIConfigFileName(configName)
    end

    if type(rawConfig) == "string" and rawConfig:sub(1, 6) == "NXCFG1" then
        local decodedConfig = decodeNexusUIStoredSecret(rawConfig:sub(7), "config:" .. configName)
        if type(decodedConfig) == "string" and decodedConfig ~= "" then
            rawConfig = decodedConfig
        end
    end

    local okDecode, data = pcall(function()
        return httpServiceNoCap:JSONDecode(rawConfig)
    end)
    if not okDecode or type(data) ~= "table" or type(data.controls) ~= "table" then
        return false, "Invalid config JSON format."
    end
    
    for flag, rawValue in pairs(data.controls) do
        local control = self._trackedControls[flag]
        if control then
            local decodedValue = deserializeConfigValue(rawValue)
            pcall(control.set, decodedValue)
        end
    end

    if type(data.visuals) == "table" then
        local visuals = data.visuals
        if visuals.overlayEnabled ~= nil then
            self:_SetSnowEnabled(visuals.overlayEnabled == true)
        end
        if visuals.overlayMode ~= nil then
            self:_SetOverlayMode(visuals.overlayMode)
        end
        if visuals.overlayPhysics ~= nil then
            self:SetOverlayPhysicsEnabled(visuals.overlayPhysics == true, true)
        end
        if visuals.backgroundEffects ~= nil then
            self:_SetBackgroundEffectsEnabled(self.config.ForceBackgroundEffects == true or visuals.backgroundEffects == true)
        end
        if visuals.backgroundOverlayOpacity ~= nil then
            self:SetBackgroundOverlayOpacity(visuals.backgroundOverlayOpacity)
        end
        if visuals.backgroundImageTransparency ~= nil then
            self.config.BackgroundImageTransparency = math.clamp(tonumber(visuals.backgroundImageTransparency) or self.config.BackgroundImageTransparency or 0.9, 0, 1)
            self:_ApplyBackgroundImage()
        end
        if visuals.backgroundImageSource ~= nil then
            self:SetBackgroundImage(visuals.backgroundImageSource)
        end
    end

    return true, path
end

function superMegaAwesomeLibrary:CreateUIBecauseWeNeedIt()
    self.screenGuiYay = makeThingExist("ScreenGui", {
        Name = NexusUIScreenGuiName,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        ResetOnSpawn = false,
        IgnoreGuiInset = true
    })
    
    if syn then
        syn.protect_gui(self.screenGuiYay)
        self.screenGuiYay.Parent = coreGuiMoreLikeBoreGui
    elseif gethui then
        self.screenGuiYay.Parent = gethui()
    else
        self.screenGuiYay.Parent = theOneAndOnlyPlayer:WaitForChild("PlayerGui")
    end

    self:_RefreshViewportMetrics()
    self:_TrackConnection(self.screenGuiYay:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
        self:_RefreshViewportMetrics()
        self:_InvalidateESPPreviewProjection(false)
    end))

    self.backdropDimFrame = makeThingExist("Frame", {
        Name = "BackdropDimForBlur",
        BackgroundColor3 = Color3.new(0, 0, 0),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 1, 0),
        ZIndex = 0,
        Parent = self.screenGuiYay
    })

    self.snowLayerFrame = makeThingExist("Frame", {
        Name = "SnowLayerWhenOpen",
        Active = false,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 1, 0),
        ZIndex = 2,
        Visible = false,
        ClipsDescendants = true,
        Parent = self.screenGuiYay
    })
    
    self.dropdownHolderRef = makeThingExist("Frame", {
        Name = "DropdownHolderBecauseDropdownsNeedHomes",
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0),
        ZIndex = 9999,
        Parent = self.screenGuiYay
    })
    
    self:CreateWatermarkBecauseWeCool()
    self:CreateMainFrameYay()
    self:_RefreshViewportMetrics()
    if self.mainFrameYay then
        self:_TrackConnection(self.mainFrameYay:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
            self:_RefreshViewportMetrics()
        end))
    end
    if self._uiVisualSettings.ESPSelfPreview then
        self:_CreateESPPreviewPanel()
    end
    self:CreateNotificationHolderForCoolNotifs()
    self:CreateMobileToggleButton()
    self:ApplyFontPreset(self._fontPresetIndex)
    self:_SetTextGradientEnabled(self._uiVisualSettings.TextGradient)
    self:_SetBackgroundEffectsEnabled(self._uiVisualSettings.BackgroundEffects)
    self:_SetOverlayMode(self._overlayMode)
    self:_CreateConfiguredVideoLayers()
    self:_ApplyOpenCloseVisuals(true)
    
    self:_TrackConnection(thisInputServiceGoesHard.InputBegan:Connect(function(input, gameProcessed)
        if gameProcessed then return end
        if input.KeyCode == self.toggleKeyCode then
            self:ToggleUI()
        end
    end))
    
    self:_TrackConnection(runServiceMoreLikeWalkService.RenderStepped:Connect(function(dt)
        if self._destroyed then return end
        
        local rollingIndex = self._fpsRollingIndex or 1
        local previousDt = self._fpsRollingWindow[rollingIndex] or 0
        if (self._fpsRollingCount or 0) >= self._fpsRollingSize then
            self._fpsRollingTotal = self._fpsRollingTotal - previousDt
        else
            self._fpsRollingCount = (self._fpsRollingCount or 0) + 1
        end
        self._fpsRollingWindow[rollingIndex] = dt
        self._fpsRollingTotal = self._fpsRollingTotal + dt
        rollingIndex = rollingIndex + 1
        if rollingIndex > self._fpsRollingSize then
            rollingIndex = 1
        end
        self._fpsRollingIndex = rollingIndex
        if self._fpsRollingTotal > 0 and (self._fpsRollingCount or 0) > 0 then
            self._latestFPSValue = math.clamp(math.floor(((self._fpsRollingCount or 0) / self._fpsRollingTotal) + 0.5), 1, 360)
        end

        local nowClock = os.clock()
        if not self._autoConfigLoadAttempted then
            if next(self._trackedControls) ~= nil and (nowClock - (self._lastControlRegistration or nowClock)) >= 1.25 then
                self:_TryAutoLoadConfig(false)
            end
        elseif self._autoConfigEnabled then
            self._autoConfigAccumulator = (self._autoConfigAccumulator or 0) + dt
            if self._autoConfigAccumulator >= (self._autoConfigInterval or 1.2) then
                self._autoConfigAccumulator = 0
                self:_TryAutoSaveConfig(false)
            end
        else
            self._autoConfigAccumulator = 0
        end
        
        for scrollingFrame, state in pairs(self._smoothScrollFrames) do
            if not scrollingFrame or not scrollingFrame.Parent then
                self._smoothScrollFrames[scrollingFrame] = nil
            else
                local currentY = scrollingFrame.CanvasPosition.Y
                local goalY = state.targetY
                local diff = goalY - currentY
                if math.abs(diff) > 0.05 then
                    state.internal = true
                    local frameDt = math.clamp(tonumber(dt) or (1 / 60), 1 / 240, 1 / 20)
                    local alpha = math.clamp(1 - math.exp(-(state.speed or 34) * frameDt), 0.16, 1)
                    scrollingFrame.CanvasPosition = Vector2.new(scrollingFrame.CanvasPosition.X, currentY + diff * alpha)
                    state.internal = false
                elseif state.internal then
                    state.internal = false
                end
            end
        end

        if self._uiVisualSettings.ESPSelfPreview or self._espPreviewWasShowing then
            self:_UpdateESPPreview(dt)
        end
        self:_StepRefreshJobs(dt)
        self:_StepVideoLayers(dt)
        self:_UpdateWatermark(dt)
        self:_StepSnowFrostTargets(dt)
        if self.mainFrameYay and self.mainFrameYay.Parent then
            local currentSnowPhysicsPosition = self.mainFrameYay.AbsolutePosition
            local uiField = self._uiGravityField
            if uiField then
                local previousFieldPosition = uiField.Position or currentSnowPhysicsPosition
                local previousFieldVelocity = uiField.Velocity or Vector2.new(0, 0)
                local velocityScale = 1 / math.max(tonumber(dt) or (1 / 60), 1 / 240)
                local resolvedVelocity = Vector2.new(
                    (currentSnowPhysicsPosition.X - previousFieldPosition.X) * velocityScale,
                    (currentSnowPhysicsPosition.Y - previousFieldPosition.Y) * velocityScale
                )
                uiField.Position = currentSnowPhysicsPosition
                uiField.Acceleration = Vector2.new(
                    (resolvedVelocity.X - previousFieldVelocity.X) * velocityScale,
                    (resolvedVelocity.Y - previousFieldVelocity.Y) * velocityScale
                )
                uiField.Velocity = resolvedVelocity
                uiField.Gravity = Vector2.new(0, self._snowGravityConstt or (228 * mobileScaleFactor))
            end
            if self._overlayPhysicsEnabled and self.isToggledOn and self._uiVisualSettings.Snow and self._overlayMode == "Snow" then
                local previousSnowPhysicsPosition = self._lastSnowPhysicsPosition
                if previousSnowPhysicsPosition then
                    local deltaX = currentSnowPhysicsPosition.X - previousSnowPhysicsPosition.X
                    local deltaY = currentSnowPhysicsPosition.Y - previousSnowPhysicsPosition.Y
                    local moveDistance = math.sqrt(deltaX * deltaX + deltaY * deltaY)
                    if moveDistance > 0.35 then
                        self._snowPhysicsMoveAccumulator = (tonumber(self._snowPhysicsMoveAccumulator) or 0) + moveDistance
                        if self._snowPhysicsMoveAccumulator >= 18 then
                            self:_ShakeVisibleSnowTargets(math.clamp(self._snowPhysicsMoveAccumulator / 96, 0.1, 0.28))
                            self._snowPhysicsMoveAccumulator = 0
                        end
                    end
                end
            else
                self._snowPhysicsMoveAccumulator = 0
            end
            self._lastSnowPhysicsPosition = currentSnowPhysicsPosition
        end
        if self._uiVisualSettings.TextGradient and #self._gradientObjects > 0 then
            self:_AnimateTextGradients(dt)
        end

        local currentFps = self._latestFPSValue

        if self.isToggledOn and self._uiVisualSettings.BackgroundEffects and self.mainBackgroundEffectsFrame and self.mainBackgroundEffectsFrame.Visible then
            self._backgroundFxAccumulator = (self._backgroundFxAccumulator or 0) + dt
            local backgroundStep
            if currentFps > 0 and currentFps < 36 then
                backgroundStep = isMobileUserSadly and (1 / 10) or (1 / 14)
            elseif currentFps > 0 and currentFps < 50 then
                backgroundStep = isMobileUserSadly and (1 / 13) or (1 / 18)
            else
                backgroundStep = isMobileUserSadly and (1 / 16) or (1 / 24)
            end
            if self._backgroundFxAccumulator >= backgroundStep then
                local backgroundDt = self._backgroundFxAccumulator
                self._backgroundFxAccumulator = 0
                self._backgroundFxTime = self._backgroundFxTime + backgroundDt
                if self.mainBackgroundGradient then
                    self.mainBackgroundGradient.Rotation = (self.mainBackgroundGradient.Rotation + backgroundDt * 8) % 360
                end
                if self.mainBackgroundAccentGlow then
                    local timeNow = self._backgroundFxTime
                    local xPos = 0.5 + math.sin(timeNow * 0.45) * 0.09
                    local yPos = 0.5 + math.cos(timeNow * 0.63) * 0.06
                    self.mainBackgroundAccentGlow.Position = UDim2.new(xPos, 0, yPos, 0)
                    self.mainBackgroundAccentGlow.ImageTransparency = 0.9 - (math.sin(timeNow * 1.6) + 1) * 0.03
                end
            end
        else
            self._backgroundFxAccumulator = 0
            if self.mainBackgroundBrandImage then
                self.mainBackgroundBrandImage.Position = UDim2.new(0.5, 0, 0.54, 0)
                self.mainBackgroundBrandImage.ImageTransparency = self.mainBackgroundBrandImage.Visible and self.config.BackgroundImageTransparency or 1
            end
        end

        if self.isToggledOn and self._uiVisualSettings.Snow and self.snowLayerFrame and self.snowLayerFrame.Visible and self._overlayMode ~= "None" then
            self._overlayUpdateAccumulator = (self._overlayUpdateAccumulator or 0) + dt
            local overlayStep
            if currentFps > 0 and currentFps < 36 then
                overlayStep = isMobileUserSadly and (1 / 14) or (1 / 18)
            elseif currentFps > 0 and currentFps < 50 then
                overlayStep = isMobileUserSadly and (1 / 18) or (1 / 24)
            else
                overlayStep = isMobileUserSadly and (1 / 24) or (1 / 34)
            end

            if self._overlayUpdateAccumulator >= overlayStep then
                local overlayDt = math.min(self._overlayUpdateAccumulator, 0.12)
                self._overlayUpdateAccumulator = 0

                self._snowSpawnAccumulator = self._snowSpawnAccumulator + overlayDt
                local overlayMode = self._overlayMode
                if overlayMode == "Snow" and self._overlayPhysicsEnabled then
                    self._snowFrostExposure = math.min((tonumber(self._snowFrostExposure) or 0) + overlayDt, 32)
                    self:_SetSnowFrostIntensity(math.clamp(((self._snowFrostExposure or 0) - 10) / 7, 0, 1), false)
                else
                    self._snowFrostExposure = 0
                    self:_SetSnowFrostIntensity(0, false)
                end
                local spawnInterval
                local maxParticles
                if overlayMode == "Stars" then
                    spawnInterval = isMobileUserSadly and 0.038 or 0.022
                    maxParticles = isMobileUserSadly and 72 or 150
                else
                    spawnInterval = isMobileUserSadly and 0.16 or 0.105
                    maxParticles = isMobileUserSadly and 30 or 62
                end

                local overlayQualityScale = self._cachedViewportAreaScale or 1
                if isMobileUserSadly then
                    overlayQualityScale = overlayQualityScale * 0.82
                end
                if currentFps > 0 then
                    if currentFps < 30 then
                        overlayQualityScale = overlayQualityScale * 0.28
                    elseif currentFps < 36 then
                        overlayQualityScale = overlayQualityScale * 0.4
                    elseif currentFps < 45 then
                        overlayQualityScale = overlayQualityScale * 0.55
                    elseif currentFps < 58 then
                        overlayQualityScale = overlayQualityScale * 0.72
                    elseif currentFps > 120 then
                        overlayQualityScale = overlayQualityScale * 1.04
                    end
                end
                overlayQualityScale = math.clamp(overlayQualityScale, isMobileUserSadly and 0.22 or 0.3, 1.08)
                spawnInterval = spawnInterval / math.max(overlayQualityScale, 0.35)
                maxParticles = math.max(overlayMode == "Snow" and 10 or 12, math.floor(maxParticles * overlayQualityScale))
                local maxSpawnBurst
                if overlayMode == "Stars" then
                    maxSpawnBurst = isMobileUserSadly and 2 or 4
                else
                    maxSpawnBurst = isMobileUserSadly and 1 or 2
                end
                self._snowSpawnAccumulator = math.min(self._snowSpawnAccumulator, spawnInterval * maxSpawnBurst)

                local spawnedThisStep = 0
                while self._snowSpawnAccumulator >= spawnInterval and #self._snowflakes < maxParticles and spawnedThisStep < maxSpawnBurst do
                    if overlayMode == "Stars" then
                        self:_SpawnStarParticle()
                    else
                        self:_SpawnSnowflake()
                    end
                    self._snowSpawnAccumulator = self._snowSpawnAccumulator - spawnInterval
                    spawnedThisStep = spawnedThisStep + 1
                end

                local nowTick = os.clock()
                local viewportHeight = self._cachedViewportHeight or 320
                local viewportWidth = self._cachedViewportWidth or 200
                local uiField = self._uiGravityField
                local uiFieldAcceleration = uiField and uiField.Acceleration or Vector2.new(0, 0)
                local gravityConstt = self._snowGravityConstt or (228 * mobileScaleFactor)
                for i = #self._snowflakes, 1, -1 do
                    local flakeData = self._snowflakes[i]
                    local flakeObj = flakeData and flakeData.instance
                    if not flakeObj or not flakeObj.Parent then
                        table.remove(self._snowflakes, i)
                    else
                        local overlayType = flakeData.overlayType or "Snow"
                        if overlayType == "Stars" then
                            flakeData.xOffset = flakeData.xOffset + flakeData.velocityX * overlayDt
                            flakeData.yOffset = flakeData.yOffset + flakeData.velocityY * overlayDt
                            local driftX = math.sin(nowTick * flakeData.driftSpeed + flakeData.phase) * flakeData.driftAmount
                            local driftY = math.cos(nowTick * (flakeData.driftSpeed * 0.72) + flakeData.phase) * flakeData.driftLift
                            local sparkle = (math.sin(nowTick * flakeData.twinkleSpeed + flakeData.phase) + 1) * 0.5
                            local pulse = 1 + (math.sin(nowTick * (flakeData.twinkleSpeed * 0.75) + flakeData.phase) * flakeData.pulseAmount)
                            local sizeNow = math.max(1 * mobileScaleFactor, flakeData.baseSize * (0.82 + pulse * 0.36))
                            local maxX = math.max(0, viewportWidth - sizeNow)
                            local maxY = math.max(0, viewportHeight - sizeNow)
                            local xPos = flakeData.xOffset + driftX
                            local yPos = flakeData.yOffset + driftY
                            if xPos < 0 then
                                flakeData.xOffset = maxX
                                xPos = maxX
                            elseif xPos > maxX then
                                flakeData.xOffset = 0
                                xPos = 0
                            end
                            if yPos < 0 then
                                flakeData.yOffset = maxY
                                yPos = maxY
                            elseif yPos > maxY then
                                flakeData.yOffset = 0
                                yPos = 0
                            end
                            flakeObj.Position = UDim2.new(0, xPos, 0, yPos)
                            flakeObj.Size = UDim2.new(0, sizeNow, 0, sizeNow)
                            flakeObj.ImageTransparency = math.clamp(flakeData.baseTransparency - sparkle * 0.5, 0.01, 0.92)
                        elseif overlayType == "SnowShard" then
                            local previousBottomY = flakeData.yOffset + (flakeData.height or 0)
                            local inertialAccelX = math.clamp(-(uiFieldAcceleration.X or 0) * 0.18, -520, 520)
                            local inertialAccelY = -math.clamp((uiFieldAcceleration.Y or 0) * 0.08, -260, 260)
                            flakeData.velocityX = (flakeData.velocityX or 0) + inertialAccelX * overlayDt
                            flakeData.velocityY = (flakeData.velocityY or 0) + ((flakeData.gravity or gravityConstt) + inertialAccelY) * overlayDt
                            flakeData.velocityX = flakeData.velocityX * math.clamp(1 - ((flakeData.drag or 1.8) * overlayDt), 0.78, 1)
                            flakeData.xOffset = flakeData.xOffset + flakeData.velocityX * overlayDt
                            flakeData.yOffset = flakeData.yOffset + flakeData.velocityY * overlayDt
                            flakeObj.Position = UDim2.new(0, flakeData.xOffset, 0, flakeData.yOffset)
                            flakeObj.Rotation = (flakeObj.Rotation + (flakeData.rotationSpeed or 0) * overlayDt) % 360
                            flakeObj.BackgroundTransparency = math.clamp((flakeData.baseTransparency or 0.18) + math.abs(flakeData.velocityX or 0) * 0.0005, 0.06, 0.7)

                            local landingEntry = nil
                            if self._overlayPhysicsEnabled then
                                landingEntry = self:_FindSnowLandingTarget(
                                    flakeData.xOffset + ((flakeData.width or 0) * 0.5),
                                    previousBottomY,
                                    flakeData.yOffset + (flakeData.height or 0)
                                )
                            end

                            if self._overlayPhysicsEnabled and landingEntry then
                                self:_DepositSnowOnTarget(landingEntry, flakeData.xOffset + ((flakeData.width or 0) * 0.5), flakeData.depositAmount or 0.18)
                                flakeObj:Destroy()
                                table.remove(self._snowflakes, i)
                            elseif flakeData.yOffset >= (viewportHeight + 24 * mobileScaleFactor) or flakeData.xOffset <= -(flakeData.width or 0) - 32 or flakeData.xOffset >= (viewportWidth + 32) then
                                flakeObj:Destroy()
                                table.remove(self._snowflakes, i)
                            end
                        else
                            local previousBottomY = flakeData.yOffset + (flakeData.size or 0)
                            local ambientDriftX = math.sin(nowTick * flakeData.driftSpeed + flakeData.phase) * flakeData.driftAmount
                            local ambientSwirlX = math.cos(nowTick * (flakeData.driftSpeed * 0.58) + flakeData.phase) * flakeData.swirlAmount
                            local inertialAccelX = math.clamp(-(uiFieldAcceleration.X or 0) * 0.22, -420, 420)
                            local inertialAccelY = gravityConstt - math.clamp((uiFieldAcceleration.Y or 0) * 0.1, -220, 220)
                            flakeData.velocityX = lerpNumber(flakeData.velocityX or 0, ambientDriftX + ambientSwirlX, math.clamp((flakeData.airDrag or 1.4) * overlayDt, 0, 1))
                            flakeData.velocityX = flakeData.velocityX + inertialAccelX * overlayDt
                            flakeData.velocityY = math.min((flakeData.velocityY or 0) + inertialAccelY * overlayDt, flakeData.maxFallSpeed or (gravityConstt * 1.45))
                            flakeData.xOffset = flakeData.xOffset + flakeData.velocityX * overlayDt
                            flakeData.yOffset = flakeData.yOffset + flakeData.velocityY * overlayDt
                            local twinkle = (math.sin(nowTick * flakeData.twinkleSpeed + flakeData.phase) + 1) * 0.5
                            local sizeNow = math.max(4 * mobileScaleFactor, flakeData.size * (0.94 + twinkle * 0.14))
                            local flakeTransparency = math.clamp(flakeData.baseTransparency + twinkle * 0.12, 0.04, 0.52)
                            local maxSnowX = math.max(0, viewportWidth - sizeNow)
                            local bottomLimitY = math.max(0, viewportHeight - sizeNow)
                            if flakeData.xOffset < 0 then
                                flakeData.xOffset = 0
                                flakeData.velocityX = -(flakeData.velocityX or 0) * 0.25
                            elseif flakeData.xOffset > maxSnowX then
                                flakeData.xOffset = maxSnowX
                                flakeData.velocityX = -(flakeData.velocityX or 0) * 0.25
                            end
                            local xPos = math.clamp(flakeData.xOffset, 0, maxSnowX)
                            local renderY = math.clamp(flakeData.yOffset, 0, bottomLimitY)
                            flakeObj.Position = UDim2.new(0, xPos, 0, renderY)
                            flakeObj.Rotation = (flakeObj.Rotation + flakeData.spin * overlayDt) % 360
                            flakeObj.Size = UDim2.new(0, sizeNow, 0, sizeNow)
                            if type(flakeData.parts) == "table" then
                                for _, part in ipairs(flakeData.parts) do
                                    if part and part.Parent then
                                        part.BackgroundTransparency = flakeTransparency
                                    end
                                end
                            end
                            if flakeData.glow and flakeData.glow.Parent then
                                flakeData.glow.ImageTransparency = math.clamp(0.9 - (twinkle * 0.12), 0.72, 0.94)
                            end
                            local flakeCenterX = xPos + sizeNow * 0.5
                            local landingEntry = nil
                            if self._overlayPhysicsEnabled then
                                landingEntry = self:_FindSnowLandingTarget(
                                    flakeCenterX,
                                    previousBottomY,
                                    flakeData.yOffset + sizeNow
                                )
                            end
                            if self._overlayPhysicsEnabled and landingEntry then
                                self:_DepositSnowOnTarget(landingEntry, flakeCenterX, flakeData.depositAmount)
                                flakeObj:Destroy()
                                table.remove(self._snowflakes, i)
                            elseif flakeData.yOffset >= bottomLimitY then
                                flakeObj:Destroy()
                                table.remove(self._snowflakes, i)
                            end
                        end
                    end
                end
            end
        else
            self._overlayUpdateAccumulator = 0
            self._snowFrostExposure = 0
            self:_SetSnowFrostIntensity(0, false)
        end
    end))
end

function superMegaAwesomeLibrary:ToggleUI()
    self.isToggledOn = not self.isToggledOn
    local openPosition = self._mainFrameOpenPosition or UDim2.new(0.5, -392 * mobileScaleFactor, 0.5, -262 * mobileScaleFactor)
    local closedPosition = self._mainFrameClosedPosition or UDim2.new(0.5, openPosition.X.Offset, 1.5, 0)
    smoothMoveGoWoosh(self.mainFrameYay, {
        Position = self.isToggledOn and openPosition or closedPosition
    }, 0.4, Enum.EasingStyle.Quint, self.isToggledOn and Enum.EasingDirection.Out or Enum.EasingDirection.In)
    self:_ApplyOpenCloseVisuals(false)
end

function superMegaAwesomeLibrary:SetToggleButtonVisible(visible)
    self.toggleButtonVisible = visible
    if self.mobileToggleFrame then
        self.mobileToggleFrame.Visible = visible
    end
end

function superMegaAwesomeLibrary:SetToggleKey(keyCode)
    self.toggleKeyCode = keyCode
end

function superMegaAwesomeLibrary:SetUserCustomizationEnabled(enabled)
    self._allowUserCustomization = enabled == true
    if self.uiSettingsButtonFrame then
        self.uiSettingsButtonFrame.Visible = self._allowUserCustomization
        self.uiSettingsButtonFrame.Active = self._allowUserCustomization
    end
    if self.uiSettingsPanelFrame then
        if not self._allowUserCustomization then
            self.uiSettingsOpen = false
            if type(self._closeSettingsFontSelector) == "function" then
                pcall(self._closeSettingsFontSelector, true)
            end
            self.uiSettingsPanelFrame.Visible = false
            self.uiSettingsPanelFrame.Size = UDim2.new(0, 185 * mobileScaleFactor, 0, 0)
        end
    end
end

function superMegaAwesomeLibrary:CreateMobileToggleButton()
    if self.config.DynamicIslandClickable == true then
        self.mobileToggleFrame = nil
        self.mobileToggleIcon = nil
        return
    end

    local buttonSize = 48 * mobileScaleFactor
    local resolvedLogo = self._dynamicIslandLogoState and self._dynamicIslandLogoState.ResolvedImage or ""
    
    self.mobileToggleFrame = makeThingExist("Frame", {
        Name = "MobileToggleButton",
        BackgroundColor3 = Color3.fromRGB(16, 16, 16),
        Position = UDim2.new(0.5, -buttonSize/2, 0, 10),
        BorderColor3 = Color3.new(),
        BorderSizePixel = 0,
        Size = UDim2.new(0, buttonSize, 0, buttonSize),
        Visible = self.toggleButtonVisible == true,
        Parent = self.screenGuiYay
    })
    
    makeThingExist("UICorner", {
        CornerRadius = UDim.new(0, 10),
        Parent = self.mobileToggleFrame
    })
    
    local mobileStroke = makeThingExist("UIStroke", {
        Color = Color3.fromRGB(40, 40, 40),
        Thickness = 1.5,
        Parent = self.mobileToggleFrame
    })
    
    makeThingExist("UIGradient", {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(150, 150, 150)),
            ColorSequenceKeypoint.new(1, Color3.new(1, 1, 1))
        }),
        Rotation = 45,
        Parent = mobileStroke
    })
    
    self.mobileToggleIcon = makeThingExist("ImageLabel", {
        Name = "ToggleIcon",
        BackgroundTransparency = 1,
        Image = resolvedLogo,
        ImageColor3 = self.config.AccentColor,
        Position = UDim2.new(0.5, 0, 0.5, 0),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.new(0, 28 * mobileScaleFactor, 0, 28 * mobileScaleFactor),
        Visible = resolvedLogo ~= "",
        Parent = self.mobileToggleFrame
    })
    
    local glowEffect = makeThingExist("ImageLabel", {
        Name = "GlowEffect",
        BackgroundTransparency = 1,
        Image = "rbxassetid://5028857084",
        ImageColor3 = self.config.AccentColor,
        ImageTransparency = 0.7,
        Position = UDim2.new(0.5, 0, 0.5, 0),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.new(1.8, 0, 1.8, 0),
        ZIndex = 0,
        Parent = self.mobileToggleFrame
    })
    
    local mobileToggleBtn = makeThingExist("TextButton", {
        Name = "ClickButton",
        Text = "",
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0),
        Parent = self.mobileToggleFrame
    })
    
    mobileToggleBtn.MouseButton1Click:Connect(function()
        self:ToggleUI()
        
        smoothMoveGoWoosh(self.mobileToggleIcon, {Size = UDim2.new(0, 24 * mobileScaleFactor, 0, 24 * mobileScaleFactor)}, 0.1)
        task.delay(0.1, function()
            smoothMoveGoWoosh(self.mobileToggleIcon, {Size = UDim2.new(0, 28 * mobileScaleFactor, 0, 28 * mobileScaleFactor)}, 0.15, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        end)
    end)
    
    mobileToggleBtn.MouseEnter:Connect(function()
        smoothMoveGoWoosh(self.mobileToggleFrame, {BackgroundColor3 = Color3.fromRGB(24, 24, 24)}, 0.2)
        smoothMoveGoWoosh(glowEffect, {ImageTransparency = 0.5}, 0.2)
    end)
    
    mobileToggleBtn.MouseLeave:Connect(function()
        smoothMoveGoWoosh(self.mobileToggleFrame, {BackgroundColor3 = Color3.fromRGB(16, 16, 16)}, 0.2)
        smoothMoveGoWoosh(glowEffect, {ImageTransparency = 0.7}, 0.2)
    end)
    
    makeDraggableCuzWeCan(self.mobileToggleFrame, nil, self)
end

function superMegaAwesomeLibrary:CreateWatermarkBecauseWeCool()
    local titleText = tostring(self.config.DynamicIslandTitle or self.config.Name or "NEXUS")
    local metaText = "00:00:00 | 60 FPS"
    local statusText = tostring(self._watermarkStatusText or "READY")
    local islandHeight = 44 * mobileScaleFactor
    local islandRadius = math.floor(islandHeight * 0.5 + 0.5)
    local function computeIslandWidth(metaValue, statusValue)
        local titleWidth = howWideIsThisText(titleText, 12 * mobileScaleFactor, Enum.Font.GothamBold)
        local metaWidth = howWideIsThisText(metaValue, 11 * mobileScaleFactor, Enum.Font.Code)
        local statusWidth = howWideIsThisText(statusValue, 11 * mobileScaleFactor, Enum.Font.Code)
        return math.clamp(
            math.max(
                286 * mobileScaleFactor,
                104 * mobileScaleFactor + math.max(titleWidth, metaWidth) + statusWidth + (90 * mobileScaleFactor)
            ),
            286 * mobileScaleFactor,
            432 * mobileScaleFactor
        )
    end
    local initialWidth = computeIslandWidth(metaText, statusText)
    local resolvedLogo = self._dynamicIslandLogoState and self._dynamicIslandLogoState.ResolvedImage or ""

    self.watermarkFrame = makeThingExist("Frame", {
        Name = "NexusDynamicIsland",
        AnchorPoint = Vector2.new(0.5, 0),
        BackgroundColor3 = Color3.fromRGB(10, 11, 14),
        Position = UDim2.new(0.5, 0, 0, 7),
        BorderSizePixel = 0,
        Size = UDim2.new(0, initialWidth, 0, islandHeight),
        Parent = self.screenGuiYay
    })

    makeThingExist("UICorner", {CornerRadius = UDim.new(0, islandRadius), Parent = self.watermarkFrame})
    self.watermarkScale = makeThingExist("UIScale", {Scale = 1, Parent = self.watermarkFrame})
    self.watermarkStroke = makeThingExist("UIStroke", {
        Color = self.config.AccentColor:Lerp(Color3.fromRGB(46, 50, 60), 0.64),
        Transparency = 0.16,
        Thickness = 1.15,
        Parent = self.watermarkFrame
    })
    makeThingExist("UIGradient", {
        Rotation = 12,
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(20, 22, 28)),
            ColorSequenceKeypoint.new(0.46, Color3.fromRGB(9, 11, 15)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(18, 22, 30))
        }),
        Parent = self.watermarkFrame
    })
    self.watermarkGlow = makeThingExist("ImageLabel", {
        BackgroundTransparency = 1,
        Image = "rbxassetid://5028857084",
        ImageColor3 = self.config.AccentColor,
        ImageTransparency = 0.9,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(1.9, 0, 2.2, 0),
        ZIndex = 0,
        Parent = self.watermarkFrame
    })

    self.watermarkPulseDot = makeThingExist("Frame", {
        BackgroundColor3 = self._watermarkStatusColor or self.config.AccentColor,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 13 * mobileScaleFactor, 0.5, -3 * mobileScaleFactor),
        Size = UDim2.new(0, 6 * mobileScaleFactor, 0, 6 * mobileScaleFactor),
        ZIndex = 2,
        Parent = self.watermarkFrame
    })
    makeThingExist("UICorner", {CornerRadius = UDim.new(1, 0), Parent = self.watermarkPulseDot})

    self.watermarkLogoImage = makeThingExist("ImageLabel", {
        Image = resolvedLogo,
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 24 * mobileScaleFactor, 0.5, -9 * mobileScaleFactor),
        Size = UDim2.new(0, 18 * mobileScaleFactor, 0, 18 * mobileScaleFactor),
        ScaleType = Enum.ScaleType.Fit,
        Visible = resolvedLogo ~= "",
        ZIndex = 2,
        Parent = self.watermarkFrame
    })

    self.watermarkTitleLabel = makeThingExist("TextLabel", {
        FontFace = Font.new(defaultNexusUIFontFamily, Enum.FontWeight.Bold),
        TextColor3 = Color3.fromRGB(242, 246, 255),
        Text = titleText,
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 50 * mobileScaleFactor, 0, 5 * mobileScaleFactor),
        TextSize = 12 * mobileScaleFactor,
        Size = UDim2.new(1, -162 * mobileScaleFactor, 0, 14 * mobileScaleFactor),
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        ZIndex = 2,
        Parent = self.watermarkFrame
    })
    table.insert(self._gradientLabels, self.watermarkTitleLabel)

    self.watermarkMetaLabel = makeThingExist("TextLabel", {
        Font = Enum.Font.Code,
        TextColor3 = Color3.fromRGB(155, 162, 176),
        Text = metaText,
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 50 * mobileScaleFactor, 0, 21 * mobileScaleFactor),
        TextSize = 11 * mobileScaleFactor,
        Size = UDim2.new(1, -162 * mobileScaleFactor, 0, 14 * mobileScaleFactor),
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        ZIndex = 2,
        Parent = self.watermarkFrame
    })
    self.watermarkTextLabel = self.watermarkMetaLabel

    self.watermarkStatusFrame = makeThingExist("Frame", {
        AnchorPoint = Vector2.new(1, 0.5),
        BackgroundColor3 = (self._watermarkStatusColor or self.config.AccentColor):Lerp(Color3.fromRGB(9, 9, 10), 0.72),
        BorderSizePixel = 0,
        Position = UDim2.new(1, -10 * mobileScaleFactor, 0.5, 0),
        Size = UDim2.new(0, 88 * mobileScaleFactor, 0, 24 * mobileScaleFactor),
        ZIndex = 2,
        Parent = self.watermarkFrame
    })
    makeThingExist("UICorner", {CornerRadius = UDim.new(0, 12), Parent = self.watermarkStatusFrame})
    makeThingExist("UIStroke", {
        Color = self._watermarkStatusColor or self.config.AccentColor,
        Transparency = 0.3,
        Thickness = 1,
        Parent = self.watermarkStatusFrame
    })

    self.watermarkStatusLabel = makeThingExist("TextLabel", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundTransparency = 1,
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(1, -12 * mobileScaleFactor, 1, 0),
        Text = statusText,
        Font = Enum.Font.Code,
        TextColor3 = self._watermarkStatusColor or self.config.AccentColor,
        TextSize = 11 * mobileScaleFactor,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextTruncate = Enum.TextTruncate.AtEnd,
        ZIndex = 3,
        Parent = self.watermarkStatusFrame
    })

    self.watermarkNotificationBadge = makeThingExist("Frame", {
        AnchorPoint = Vector2.new(1, 0),
        BackgroundColor3 = self.config.AccentColor,
        BorderSizePixel = 0,
        Position = UDim2.new(1, -6 * mobileScaleFactor, 0, -4 * mobileScaleFactor),
        Size = UDim2.new(0, 20 * mobileScaleFactor, 0, 20 * mobileScaleFactor),
        Visible = false,
        ZIndex = 5,
        Parent = self.watermarkFrame
    })
    makeThingExist("UICorner", {CornerRadius = UDim.new(1, 0), Parent = self.watermarkNotificationBadge})
    makeThingExist("UIStroke", {
        Color = Color3.fromRGB(12, 13, 16),
        Thickness = 1,
        Parent = self.watermarkNotificationBadge
    })
    self.watermarkNotificationBadgeLabel = makeThingExist("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0.5, 0, 0.5, 0),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.new(1, -4 * mobileScaleFactor, 1, 0),
        Text = "0",
        FontFace = Font.new(defaultNexusUIFontFamily, Enum.FontWeight.Bold),
        TextColor3 = Color3.fromRGB(248, 250, 255),
        TextSize = 10 * mobileScaleFactor,
        ZIndex = 6,
        Parent = self.watermarkNotificationBadge
    })

    self.watermarkClickButton = makeThingExist("TextButton", {
        Name = "DynamicIslandButton",
        Text = "",
        AutoButtonColor = false,
        BackgroundTransparency = 1,
        Active = self.config.DynamicIslandClickable == true,
        Size = UDim2.new(1, 0, 1, 0),
        ZIndex = 4,
        Parent = self.watermarkFrame
    })
    if self.config.DynamicIslandClickable == true then
        self.watermarkClickButton.MouseButton1Click:Connect(function()
            if self._destroyed then
                return
            end
            self:ToggleUI()
            if self.watermarkScale and self.watermarkScale.Parent then
                self.watermarkScale.Scale = 0.97
                smoothMoveGoWoosh(self.watermarkScale, {Scale = 1}, 0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
            end
        end)
        self.watermarkClickButton.MouseEnter:Connect(function()
            if self.watermarkStroke and self.watermarkStroke.Parent then
                smoothMoveGoWoosh(self.watermarkStroke, {
                    Color = self.config.AccentColor:Lerp(Color3.fromRGB(68, 76, 92), 0.48)
                }, 0.16)
            end
            if self.watermarkGlow and self.watermarkGlow.Parent then
                smoothMoveGoWoosh(self.watermarkGlow, {ImageTransparency = 0.84}, 0.16)
            end
        end)
        self.watermarkClickButton.MouseLeave:Connect(function()
            if self.watermarkStroke and self.watermarkStroke.Parent then
                smoothMoveGoWoosh(self.watermarkStroke, {
                    Color = self.config.AccentColor:Lerp(Color3.fromRGB(46, 50, 60), 0.64)
                }, 0.18)
            end
            if self.watermarkGlow and self.watermarkGlow.Parent then
                smoothMoveGoWoosh(self.watermarkGlow, {ImageTransparency = 0.9}, 0.18)
            end
        end)
    end

    self._watermarkLastWidth = initialWidth
    self:_SetWatermarkStatus(statusText, self._watermarkStatusColor or self.config.AccentColor)
    self:_SetDynamicIslandNotificationCount(self._dynamicIslandNotificationCount or 0)
    self:_RefreshNotificationHolderPosition()
    makeDraggableCuzWeCan(self.watermarkFrame, self.watermarkClickButton or self.watermarkFrame, self)
end

function superMegaAwesomeLibrary:_UpdateWatermark(dt)
    if not (self.watermarkFrame and self.watermarkFrame.Parent and self.watermarkMetaLabel and self.watermarkMetaLabel.Parent) then
        return
    end

    local islandHeight = 44 * mobileScaleFactor
    self._watermarkUpdateAccumulator = (self._watermarkUpdateAccumulator or 0) + (tonumber(dt) or 0)
    if self._watermarkUpdateAccumulator < 0.45 then
        return
    end
    self._watermarkUpdateAccumulator = 0

    local timeNow = os.date("%H:%M:%S")
    local fpsCount = self._latestFPSValue > 0 and self._latestFPSValue or 0
    local metaText = timeNow .. " | " .. fpsCount .. " FPS"
    if self.watermarkMetaLabel.Text ~= metaText then
        self.watermarkMetaLabel.Text = metaText
    end

    local titleText = tostring(self.config.DynamicIslandTitle or self.config.Name or "NEXUS")
    if self.watermarkTitleLabel and self.watermarkTitleLabel.Parent and self.watermarkTitleLabel.Text ~= titleText then
        self.watermarkTitleLabel.Text = titleText
    end

    if self.watermarkLogoImage and self.watermarkLogoImage.Parent then
        local resolvedLogo = self._dynamicIslandLogoState and self._dynamicIslandLogoState.ResolvedImage or ""
        self.watermarkLogoImage.Image = resolvedLogo
        self.watermarkLogoImage.Visible = resolvedLogo ~= ""
    end

    local statusText = tostring(self._watermarkStatusText or "READY")
    local titleWidth = howWideIsThisText(titleText, 12 * mobileScaleFactor, Enum.Font.GothamBold)
    local metaWidth = howWideIsThisText(metaText, 11 * mobileScaleFactor, Enum.Font.Code)
    local statusWidth = howWideIsThisText(statusText, 11 * mobileScaleFactor, Enum.Font.Code)
    local newWidth = math.clamp(
        math.max(
            286 * mobileScaleFactor,
            104 * mobileScaleFactor + math.max(titleWidth, metaWidth) + statusWidth + (90 * mobileScaleFactor)
        ),
        286 * mobileScaleFactor,
        432 * mobileScaleFactor
    )

    if math.abs(newWidth - (self._watermarkLastWidth or 0)) > 1 then
        self._watermarkLastWidth = newWidth
        smoothMoveGoWoosh(self.watermarkFrame, {Size = UDim2.new(0, newWidth, 0, islandHeight)}, 0.18)
    end

    self:_RefreshNotificationHolderPosition()
end

function superMegaAwesomeLibrary:CreateMainFrameYay()
    local frameWidth = 880 * mobileScaleFactor
    local frameHeight = 560 * mobileScaleFactor
    local allowUserCustomization = self._allowUserCustomization ~= false
    local headerLeftPadding = 10 * mobileScaleFactor
    local headerAvatarBaseX = 160 * mobileScaleFactor
    local headerAvatarSize = 30 * mobileScaleFactor
    local headerAvatarGap = 10 * mobileScaleFactor
    local searchWidth = 214 * mobileScaleFactor
    local searchRightPadding = 12 * mobileScaleFactor
    local contentStartX = 198 * mobileScaleFactor
    local contentRightPadding = 7 * mobileScaleFactor
    local sectionScrollHeight = 441 * mobileScaleFactor
    local contentHeight = 461 * mobileScaleFactor
    self._mainFrameOpenPosition = UDim2.new(0.5, -frameWidth/2, 0.5, -frameHeight/2)
    self._mainFrameClosedPosition = UDim2.new(0.5, -frameWidth/2, 1.5, 0)
    
    self.mainFrameYay = makeThingExist("Frame", {
        Name = "MainFrameIsAwesome",
        BackgroundColor3 = Color3.fromRGB(16, 16, 16),
        Position = self._mainFrameOpenPosition,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        Size = UDim2.new(0, frameWidth, 0, frameHeight),
        Parent = self.screenGuiYay
    })
    
    makeThingExist("UICorner", {CornerRadius = UDim.new(0, 10), Parent = self.mainFrameYay})

    self.mainBackgroundEffectsFrame = makeThingExist("Frame", {
        Name = "MainBackgroundEffects",
        BackgroundColor3 = Color3.fromRGB(18, 18, 18),
        BackgroundTransparency = 1 - math.clamp(tonumber(self._backgroundOverlayOpacity) or 0.1, 0, 1),
        Size = UDim2.new(1, 0, 1, 0),
        ClipsDescendants = true,
        ZIndex = 0,
        Visible = self.isToggledOn and self._uiVisualSettings.BackgroundEffects == true,
        Parent = self.mainFrameYay
    })
    makeThingExist("UICorner", {CornerRadius = UDim.new(0, 10), Parent = self.mainBackgroundEffectsFrame})
    self.mainBackgroundGradient = makeThingExist("UIGradient", {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(10, 10, 10)),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(18, 18, 18)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(12, 12, 12))
        }),
        Rotation = 210,
        Parent = self.mainBackgroundEffectsFrame
    })
    self.mainBackgroundBrandImage = makeThingExist("ImageLabel", {
        Name = "BrandBackgroundImage",
        BackgroundTransparency = 1,
        Image = self.config.BackgroundImage,
        ImageColor3 = Color3.new(1, 1, 1),
        ImageTransparency = self.config.BackgroundImageTransparency,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.54, 0),
        Size = UDim2.new(0, math.floor(frameWidth * 0.74), 0, math.floor(frameHeight * 0.74)),
        ScaleType = Enum.ScaleType.Fit,
        ZIndex = 0,
        Parent = self.mainBackgroundEffectsFrame
    })
    self:_ApplyBackgroundImage()
    self.mainBackgroundAccentGlow = makeThingExist("ImageLabel", {
        Name = "AccentGlow",
        BackgroundTransparency = 1,
        Image = "rbxassetid://5028857084",
        ImageColor3 = self.config.AccentColor,
        ImageTransparency = 0.9,
        Size = UDim2.new(1.8, 0, 1.8, 0),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        AnchorPoint = Vector2.new(0.5, 0.5),
        ZIndex = 0,
        Parent = self.mainBackgroundEffectsFrame
    })

    if self.snowLayerFrame then
        self.snowLayerFrame.Size = UDim2.new(1, 0, 1, 0)
        self.snowLayerFrame.Position = UDim2.new(0, 0, 0, 0)
        self.snowLayerFrame.ZIndex = 0
        self.snowLayerFrame.Parent = self.mainFrameYay
    end

    self.snowFrostOverlayFrame = makeThingExist("Frame", {
        Name = "SnowFrostOverlay",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 1, 0),
        Visible = false,
        ZIndex = 7,
        Parent = self.mainFrameYay
    })
    self.snowFrostHazeFrame = makeThingExist("Frame", {
        BackgroundColor3 = Color3.fromRGB(220, 233, 255),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 1, 0),
        ZIndex = 7,
        Parent = self.snowFrostOverlayFrame
    })
    self.snowFrostTopFrame = makeThingExist("Frame", {
        BackgroundColor3 = Color3.fromRGB(243, 247, 255),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 0),
        ZIndex = 8,
        Parent = self.snowFrostOverlayFrame
    })
    makeThingExist("UIGradient", {
        Rotation = 90,
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.08),
            NumberSequenceKeypoint.new(1, 1)
        }),
        Parent = self.snowFrostTopFrame
    })
    self.snowFrostLeftFrame = makeThingExist("Frame", {
        BackgroundColor3 = Color3.fromRGB(225, 236, 255),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 0, 0),
        Size = UDim2.new(0, 0, 1, 0),
        ZIndex = 8,
        Parent = self.snowFrostOverlayFrame
    })
    makeThingExist("UIGradient", {
        Rotation = 0,
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.14),
            NumberSequenceKeypoint.new(1, 1)
        }),
        Parent = self.snowFrostLeftFrame
    })
    self.snowFrostRightFrame = makeThingExist("Frame", {
        BackgroundColor3 = Color3.fromRGB(225, 236, 255),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, 0, 0, 0),
        Size = UDim2.new(0, 0, 1, 0),
        ZIndex = 8,
        Parent = self.snowFrostOverlayFrame
    })
    makeThingExist("UIGradient", {
        Rotation = 180,
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.14),
            NumberSequenceKeypoint.new(1, 1)
        }),
        Parent = self.snowFrostRightFrame
    })
    self.snowFrostCornerLeft = makeThingExist("ImageLabel", {
        BackgroundTransparency = 1,
        Image = "rbxassetid://5028857084",
        ImageColor3 = Color3.fromRGB(234, 242, 255),
        ImageTransparency = 1,
        Position = UDim2.new(0, -10 * mobileScaleFactor, 0, -18 * mobileScaleFactor),
        Size = UDim2.new(0, 90 * mobileScaleFactor, 0, 58 * mobileScaleFactor),
        ZIndex = 8,
        Parent = self.snowFrostOverlayFrame
    })
    self.snowFrostCornerRight = makeThingExist("ImageLabel", {
        BackgroundTransparency = 1,
        Image = "rbxassetid://5028857084",
        ImageColor3 = Color3.fromRGB(234, 242, 255),
        ImageTransparency = 1,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, 10 * mobileScaleFactor, 0, -18 * mobileScaleFactor),
        Size = UDim2.new(0, 90 * mobileScaleFactor, 0, 58 * mobileScaleFactor),
        ZIndex = 8,
        Parent = self.snowFrostOverlayFrame
    })
    self:_SetSnowFrostIntensity(0, true)
    
    self.dragBarThing = makeThingExist("Frame", {
        BackgroundTransparency = 1, Position = UDim2.new(0, 0, 0, 0),
        Size = UDim2.new(1, 0, 0, 65 * mobileScaleFactor), Parent = self.mainFrameYay
    })
    
    makeDraggableCuzWeCan(self.mainFrameYay, self.dragBarThing, self)
    
    local hubNameWidth = howWideIsThisText(self.config.Name, 22 * mobileScaleFactor, Enum.Font.SourceSansSemibold)
    local gearButtonSize = allowUserCustomization and (28 * mobileScaleFactor) or 0
    local searchGearGap = allowUserCustomization and (8 * mobileScaleFactor) or 0
    local searchX = frameWidth - searchWidth - gearButtonSize - searchGearGap - searchRightPadding
    local avatarX = math.min(
        searchX - headerAvatarSize - 18 * mobileScaleFactor,
        math.max(headerAvatarBaseX, headerLeftPadding + hubNameWidth + headerAvatarGap)
    )
    local headerNameMaxWidth = math.max(110 * mobileScaleFactor, avatarX - headerLeftPadding - headerAvatarGap)
    local avatarRight = avatarX + headerAvatarSize
    local tabHeaderX = math.max(201 * mobileScaleFactor, avatarRight + 18 * mobileScaleFactor)
    local separatorWidth = math.max(156 * mobileScaleFactor, avatarRight - 19 * mobileScaleFactor)
    local contentWidth = frameWidth - contentStartX - contentRightPadding
    
    self.hubNameLabel = makeThingExist("TextLabel", {
        FontFace = Font.new(defaultNexusUIFontFamily, Enum.FontWeight.Bold),
        TextColor3 = Color3.new(1, 1, 1), Text = self.config.Name, BackgroundTransparency = 1,
        Position = UDim2.new(0, headerLeftPadding, 0, 10 * mobileScaleFactor), TextSize = 22 * mobileScaleFactor,
        Size = UDim2.new(0, headerNameMaxWidth, 0, 30 * mobileScaleFactor),
        TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left, Parent = self.mainFrameYay
    })
    table.insert(self._gradientLabels, self.hubNameLabel)
    
    local playerName = "@" .. theOneAndOnlyPlayer.Name
    self.userNameLabel = makeThingExist("TextLabel", {
        FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold),
        TextColor3 = Color3.fromRGB(46, 46, 46), Text = playerName, BackgroundTransparency = 1,
        Position = UDim2.new(0, headerLeftPadding, 0, 34 * mobileScaleFactor), TextSize = 14 * mobileScaleFactor,
        Size = UDim2.new(0, 120 * mobileScaleFactor, 0, 18 * mobileScaleFactor),
        TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
        Parent = self.mainFrameYay
    })
    self:_SetNameHidden(self._uiVisualSettings.HideName)
    
    self.playerAvatarImg = makeThingExist("ImageLabel", {
        Image = getPlayerAvatarCuzTheyreBeautiful(theOneAndOnlyPlayer.UserId), BackgroundTransparency = 1,
        Position = UDim2.new(0, avatarX, 0, 17 * mobileScaleFactor),
        Size = UDim2.new(0, headerAvatarSize, 0, headerAvatarSize), Parent = self.mainFrameYay
    })
    makeThingExist("UICorner", {CornerRadius = UDim.new(1, 0), Parent = self.playerAvatarImg})
    
    self.lineSeperator = makeThingExist("Frame", {
        BackgroundColor3 = Color3.fromRGB(36, 36, 36),
        Position = UDim2.new(0, 19, 0, 64 * mobileScaleFactor),
        Size = UDim2.new(0, separatorWidth, 0, 1), Parent = self.mainFrameYay
    })
    
    self.tabNameLabel = makeThingExist("TextLabel", {
        FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold),
        TextColor3 = Color3.new(1, 1, 1), Text = "tab name", BackgroundTransparency = 1,
        Position = UDim2.new(0, tabHeaderX, 0, 14 * mobileScaleFactor),
        TextSize = 17 * mobileScaleFactor, Size = UDim2.new(0, 78, 0, 20 * mobileScaleFactor),
        TextXAlignment = Enum.TextXAlignment.Left, Parent = self.mainFrameYay
    })
    table.insert(self._gradientLabels, self.tabNameLabel)
    
    self.tabDescriptionLabel = makeThingExist("TextLabel", {
        FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold),
        TextColor3 = Color3.fromRGB(46, 46, 46), Text = "tab description", BackgroundTransparency = 1,
        Position = UDim2.new(0, tabHeaderX, 0, 34 * mobileScaleFactor),
        TextSize = 14 * mobileScaleFactor, Size = UDim2.new(0, 200, 0, 18 * mobileScaleFactor),
        TextXAlignment = Enum.TextXAlignment.Left, Parent = self.mainFrameYay
    })

    self.searchFrame = makeThingExist("Frame", {
        BackgroundColor3 = Color3.fromRGB(22, 22, 22),
        Position = UDim2.new(0, searchX, 0, 16 * mobileScaleFactor),
        Size = UDim2.new(0, searchWidth, 0, 28 * mobileScaleFactor),
        Parent = self.mainFrameYay
    })
    makeThingExist("UICorner", {CornerRadius = UDim.new(1, 0), Parent = self.searchFrame})
    self.searchFrameStroke = makeThingExist("UIStroke", {Color = Color3.fromRGB(38, 38, 38), Parent = self.searchFrame})
    self:_RegisterSnowFrostTarget(self.searchFrame, {
        Compact = true,
        Weight = 0.52,
        CatchInsetX = 14 * mobileScaleFactor
    })
    self.searchIconImage = makeThingExist("ImageLabel", {
        Image = "rbxassetid://10734943674",
        ImageColor3 = Color3.fromRGB(120, 120, 120),
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 8, 0.5, -7 * mobileScaleFactor),
        Size = UDim2.new(0, 14 * mobileScaleFactor, 0, 14 * mobileScaleFactor),
        ZIndex = 4,
        Parent = self.searchFrame
    })
    self.searchBox = makeThingExist("TextBox", {
        FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold),
        Text = "",
        PlaceholderText = "Search controls, tabs, groups...",
        PlaceholderColor3 = Color3.fromRGB(80, 80, 80),
        TextColor3 = Color3.fromRGB(210, 210, 210),
        TextSize = 13 * mobileScaleFactor,
        BackgroundTransparency = 1,
        ClearTextOnFocus = false,
        Position = UDim2.new(0, 28 * mobileScaleFactor, 0, 0),
        Size = UDim2.new(1, -34 * mobileScaleFactor, 1, 0),
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 4,
        Parent = self.searchFrame
    })
    local searchBoxFocused = false
    self._refreshSearchBoxVisuals = function()
        local hasQuery = normalizeSearchText(self._searchQuery) ~= ""
        local accent = self.config.AccentColor or Color3.fromRGB(2, 133, 255)
        local targetStrokeColor = searchBoxFocused and accent:Lerp(Color3.new(1, 1, 1), 0.14)
            or (hasQuery and accent:Lerp(Color3.fromRGB(32, 32, 32), 0.34) or Color3.fromRGB(38, 38, 38))
        local targetFrameColor = searchBoxFocused and Color3.fromRGB(28, 28, 30)
            or (hasQuery and Color3.fromRGB(26, 26, 28) or Color3.fromRGB(22, 22, 22))
        local targetIconColor = searchBoxFocused and accent:Lerp(Color3.new(1, 1, 1), 0.1)
            or (hasQuery and accent:Lerp(Color3.fromRGB(104, 104, 112), 0.25) or Color3.fromRGB(120, 120, 120))

        if self.searchFrame then
            smoothMoveGoWoosh(self.searchFrame, {BackgroundColor3 = targetFrameColor}, 0.16, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
        end
        if self.searchFrameStroke then
            smoothMoveGoWoosh(self.searchFrameStroke, {Color = targetStrokeColor}, 0.16, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
        end
        if self.searchIconImage then
            smoothMoveGoWoosh(self.searchIconImage, {ImageColor3 = targetIconColor}, 0.16, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
        end
    end
    self:_TrackConnection(self.searchBox.Focused:Connect(function()
        searchBoxFocused = true
        if type(self._refreshSearchBoxVisuals) == "function" then
            self._refreshSearchBoxVisuals()
        end
    end))
    self:_TrackConnection(self.searchBox.FocusLost:Connect(function()
        searchBoxFocused = false
        if type(self._refreshSearchBoxVisuals) == "function" then
            self._refreshSearchBoxVisuals()
        end
    end))
    self:_TrackConnection(self.searchBox:GetPropertyChangedSignal("Text"):Connect(function()
        self:ApplySearchFilter(self.searchBox.Text)
    end))
    if type(self._refreshSearchBoxVisuals) == "function" then
        self._refreshSearchBoxVisuals()
    end
    
    self.sectionHolderScroll = makeThingExist("ScrollingFrame", {
        BackgroundTransparency = 1, Position = UDim2.new(0, 17, 0, 75 * mobileScaleFactor),
        Size = UDim2.new(0, 162 * mobileScaleFactor, 0, sectionScrollHeight),
        ScrollBarThickness = 0, CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y, ClipsDescendants = true, Parent = self.mainFrameYay
    })
    attachNexusUIScrollbar(self, self.sectionHolderScroll, self.mainFrameYay, {
        TrackWidth = 7 * mobileScaleFactor,
        ThumbWidth = 3 * mobileScaleFactor,
        EdgeInset = 3 * mobileScaleFactor,
        VerticalInset = 5 * mobileScaleFactor,
        ZIndex = 6
    })
    
    makeThingExist("UIPadding", {PaddingLeft = UDim.new(0, 2), PaddingRight = UDim.new(0, 2), PaddingTop = UDim.new(0, 2), Parent = self.sectionHolderScroll})
    self.sectionLayoutThing = makeThingExist("UIListLayout", {Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder, Parent = self.sectionHolderScroll})
    
    self.contentHolderFrame = makeThingExist("Frame", {
        BackgroundTransparency = 1, Position = UDim2.new(0, contentStartX, 0, 62 * mobileScaleFactor),
        Size = UDim2.new(0, contentWidth, 0, contentHeight),
        ClipsDescendants = true, Parent = self.mainFrameYay
    })

    self.uiSettingsButtonFrame = makeThingExist("ImageButton", {
        BackgroundColor3 = Color3.fromRGB(20, 20, 20),
        Position = UDim2.new(1, -36 * mobileScaleFactor, 0, 16 * mobileScaleFactor),
        Size = UDim2.new(0, 28 * mobileScaleFactor, 0, 28 * mobileScaleFactor),
        BorderSizePixel = 0,
        ZIndex = 10,
        Parent = self.mainFrameYay
    })
    makeThingExist("UICorner", {CornerRadius = UDim.new(1, 0), Parent = self.uiSettingsButtonFrame})
    self.uiSettingsButtonStroke = makeThingExist("UIStroke", {Color = Color3.fromRGB(45, 45, 45), Parent = self.uiSettingsButtonFrame})
    self:_RegisterSnowFrostTarget(self.uiSettingsButtonFrame, {
        Compact = true,
        Weight = 0.48,
        CatchInsetX = 8 * mobileScaleFactor,
        MaxSpecks = 6
    })

    self.uiSettingsGearIcon = makeThingExist("ImageLabel", {
        Image = "rbxassetid://6031280882",
        BackgroundTransparency = 1,
        Position = UDim2.new(0.5, -7 * mobileScaleFactor, 0.5, -7 * mobileScaleFactor),
        Size = UDim2.new(0, 14 * mobileScaleFactor, 0, 14 * mobileScaleFactor),
        ImageColor3 = Color3.fromRGB(165, 165, 165),
        ZIndex = 13,
        Parent = self.uiSettingsButtonFrame
    })
    local settingsToggleButton = makeThingExist("TextButton", {
        Text = "",
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0),
        ZIndex = 14,
        Parent = self.uiSettingsButtonFrame
    })

    self.uiSettingsPanelFrame = makeThingExist("Frame", {
        BackgroundColor3 = Color3.fromRGB(15, 15, 15),
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -46 * mobileScaleFactor, 0, 50 * mobileScaleFactor),
        Size = UDim2.new(0, 185 * mobileScaleFactor, 0, 0),
        ClipsDescendants = true,
        Visible = false,
        ZIndex = 15,
        Parent = self.mainFrameYay
    })
    makeThingExist("UICorner", {CornerRadius = UDim.new(0, 8), Parent = self.uiSettingsPanelFrame})
    makeThingExist("UIStroke", {Color = Color3.fromRGB(44, 44, 44), Parent = self.uiSettingsPanelFrame})
    self:_RegisterSnowFrostTarget(self.uiSettingsPanelFrame, {
        Compact = false,
        Weight = 0.7,
        CatchInsetX = 14 * mobileScaleFactor
    })

    self.uiSettingsOpen = false

    local settingsHoverInfoFrame = makeThingExist("Frame", {
        BackgroundColor3 = Color3.fromRGB(22, 22, 24),
        BorderSizePixel = 0,
        Position = UDim2.new(0, 10, 1, -34 * mobileScaleFactor),
        Size = UDim2.new(1, -20, 0, 24 * mobileScaleFactor),
        Visible = false,
        ZIndex = 19,
        Parent = self.uiSettingsPanelFrame
    })
    makeThingExist("UICorner", {CornerRadius = UDim.new(0, 6), Parent = settingsHoverInfoFrame})
    makeThingExist("UIStroke", {Color = Color3.fromRGB(40, 40, 44), Parent = settingsHoverInfoFrame})
    local settingsHoverInfoLabel = makeThingExist("TextLabel", {
        FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium),
        Text = "",
        TextColor3 = Color3.fromRGB(182, 182, 188),
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 8 * mobileScaleFactor, 0, 0),
        Size = UDim2.new(1, -16 * mobileScaleFactor, 1, 0),
        TextSize = 10.8 * mobileScaleFactor,
        TextWrapped = true,
        TextYAlignment = Enum.TextYAlignment.Center,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = settingsHoverInfoFrame
    })

    local function showSettingsHoverInfo(message)
        if type(message) ~= "string" or message == "" then
            settingsHoverInfoFrame.Visible = false
            settingsHoverInfoLabel.Text = ""
            return
        end
        settingsHoverInfoLabel.Text = message
        settingsHoverInfoFrame.Visible = true
    end

    local function bindSettingsHoverInfo(trigger, message)
        if not trigger or type(message) ~= "string" or message == "" then
            return
        end
        self:_TrackConnection(trigger.MouseEnter:Connect(function()
            showSettingsHoverInfo(message)
        end))
        self:_TrackConnection(trigger.MouseLeave:Connect(function()
            showSettingsHoverInfo(nil)
        end))
    end

    makeThingExist("TextLabel", {
        FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold),
        Text = "UI Tweaks",
        TextColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 10, 0, 8 * mobileScaleFactor),
        Size = UDim2.new(0.7, 0, 0, 16 * mobileScaleFactor),
        TextSize = 13 * mobileScaleFactor,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = self.uiSettingsPanelFrame
    })

    self.uiAccentPreviewFrame = makeThingExist("Frame", {
        BackgroundColor3 = self.config.AccentColor,
        Position = UDim2.new(1, -22 * mobileScaleFactor, 0, 11 * mobileScaleFactor),
        Size = UDim2.new(0, 10 * mobileScaleFactor, 0, 10 * mobileScaleFactor),
        Parent = self.uiSettingsPanelFrame
    })
    makeThingExist("UICorner", {CornerRadius = UDim.new(1, 0), Parent = self.uiAccentPreviewFrame})

    local rowY = 30 * mobileScaleFactor
    local rowStep = 24 * mobileScaleFactor
    local function createSettingsToggle(labelText, initial, callback, options)
        options = options or {}
        local rowFrame = makeThingExist("Frame", {
            BackgroundTransparency = 1,
            Position = UDim2.new(0, 10, 0, rowY),
            Size = UDim2.new(1, -20, 0, 20 * mobileScaleFactor),
            Parent = self.uiSettingsPanelFrame
        })
        local badgeOffset = 0
        if type(options.BadgeText) == "string" and options.BadgeText ~= "" then
            local badgeWidth = math.max(34 * mobileScaleFactor, math.floor((howWideIsThisText(options.BadgeText, 9.5 * mobileScaleFactor, Enum.Font.GothamSemibold) + 10 * mobileScaleFactor) + 0.5))
            local badgeFrame = makeThingExist("Frame", {
                BackgroundColor3 = options.BadgeColor or Color3.fromRGB(88, 67, 22),
                BorderSizePixel = 0,
                Position = UDim2.new(0, 0, 0.5, -6 * mobileScaleFactor),
                Size = UDim2.new(0, badgeWidth, 0, 12 * mobileScaleFactor),
                Parent = rowFrame
            })
            makeThingExist("UICorner", {CornerRadius = UDim.new(1, 0), Parent = badgeFrame})
            makeThingExist("TextLabel", {
                FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold),
                Text = options.BadgeText,
                TextColor3 = options.BadgeTextColor or Color3.fromRGB(255, 221, 130),
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 1, 0),
                TextSize = 9.5 * mobileScaleFactor,
                Parent = badgeFrame
            })
            badgeOffset = badgeWidth + 6 * mobileScaleFactor
            bindSettingsHoverInfo(badgeFrame, options.InfoText)
        end

        local label = makeThingExist("TextLabel", {
            FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold),
            Text = labelText,
            TextColor3 = options.LabelColor or Color3.fromRGB(150, 150, 150),
            BackgroundTransparency = 1,
            Position = UDim2.new(0, badgeOffset, 0, 0),
            Size = UDim2.new(1, -(46 * mobileScaleFactor + badgeOffset + (options.InfoText and (14 * mobileScaleFactor) or 0)), 1, 0),
            TextSize = options.TextSize or (12 * mobileScaleFactor),
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            Parent = rowFrame
        })
        bindSettingsHoverInfo(label, options.InfoText)
        bindSettingsHoverInfo(rowFrame, options.InfoText)

        if options.InfoText then
            local infoBadge = makeThingExist("TextLabel", {
                FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold),
                Text = "i",
                TextColor3 = Color3.fromRGB(205, 205, 214),
                BackgroundColor3 = Color3.fromRGB(38, 38, 42),
                BorderSizePixel = 0,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(1, -48 * mobileScaleFactor, 0.5, 0),
                Size = UDim2.new(0, 12 * mobileScaleFactor, 0, 12 * mobileScaleFactor),
                TextSize = 9 * mobileScaleFactor,
                Parent = rowFrame
            })
            makeThingExist("UICorner", {CornerRadius = UDim.new(1, 0), Parent = infoBadge})
            bindSettingsHoverInfo(infoBadge, options.InfoText)
        end
        local switchFrame = makeThingExist("Frame", {
            BackgroundColor3 = initial and self.config.AccentColor or Color3.fromRGB(33, 33, 33),
            Position = UDim2.new(1, -34 * mobileScaleFactor, 0.5, -8 * mobileScaleFactor),
            Size = UDim2.new(0, 34 * mobileScaleFactor, 0, 16 * mobileScaleFactor),
            Parent = rowFrame
        })
        makeThingExist("UICorner", {CornerRadius = UDim.new(1, 0), Parent = switchFrame})
        self:_RegisterSnowFrostTarget(switchFrame, {
            Compact = true,
            Weight = 0.34,
            CatchInsetX = 4 * mobileScaleFactor,
            MaxSpecks = 4
        })
        local knob = makeThingExist("Frame", {
            BackgroundColor3 = initial and Color3.new(1, 1, 1) or Color3.fromRGB(95, 95, 95),
            Position = initial and UDim2.new(0.5, 0, 0.5, -6 * mobileScaleFactor) or UDim2.new(0, 2 * mobileScaleFactor, 0.5, -6 * mobileScaleFactor),
            Size = UDim2.new(0, 12 * mobileScaleFactor, 0, 12 * mobileScaleFactor),
            Parent = switchFrame
        })
        makeThingExist("UICorner", {CornerRadius = UDim.new(1, 0), Parent = knob})

        local state = initial == true
        local function setState(nextState, skipCallback)
            state = nextState == true
            smoothMoveGoWoosh(switchFrame, {BackgroundColor3 = state and self.config.AccentColor or Color3.fromRGB(33, 33, 33)}, 0.16)
            smoothMoveGoWoosh(knob, {
                Position = state and UDim2.new(0.5, 0, 0.5, -6 * mobileScaleFactor) or UDim2.new(0, 2 * mobileScaleFactor, 0.5, -6 * mobileScaleFactor),
                BackgroundColor3 = state and Color3.new(1, 1, 1) or Color3.fromRGB(95, 95, 95)
            }, 0.16, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
            self:_ShakeSnowOffTarget(switchFrame, 0.14)
            if not skipCallback then
                callback(state)
            end
        end

        local toggleButton = makeThingExist("TextButton", {
            Text = "",
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 1, 0),
            Parent = rowFrame
        })
        toggleButton.MouseButton1Click:Connect(function()
            setState(not state, false)
        end)

        rowY = rowY + rowStep
        return {
            Set = setState,
            Get = function()
                return state
            end
        }
    end

    local function createSettingsSlider(labelText, minValue, maxValue, initialValue, callback, formatter)
        minValue = tonumber(minValue) or 0
        maxValue = tonumber(maxValue) or 1
        if maxValue < minValue then
            minValue, maxValue = maxValue, minValue
        end

        local sliderValue = math.clamp(tonumber(initialValue) or minValue, minValue, maxValue)
        local rowFrame = makeThingExist("Frame", {
            BackgroundTransparency = 1,
            Position = UDim2.new(0, 10, 0, rowY),
            Size = UDim2.new(1, -20, 0, 34 * mobileScaleFactor),
            Parent = self.uiSettingsPanelFrame
        })
        makeThingExist("TextLabel", {
            FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold),
            Text = labelText,
            TextColor3 = Color3.fromRGB(150, 150, 150),
            BackgroundTransparency = 1,
            Size = UDim2.new(0.62, 0, 0, 14 * mobileScaleFactor),
            TextSize = 12 * mobileScaleFactor,
            TextXAlignment = Enum.TextXAlignment.Left,
            Parent = rowFrame
        })

        local valueLabel = makeThingExist("TextLabel", {
            FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold),
            Text = "",
            TextColor3 = Color3.fromRGB(194, 194, 194),
            BackgroundTransparency = 1,
            Position = UDim2.new(0.62, 0, 0, 0),
            Size = UDim2.new(0.38, 0, 0, 14 * mobileScaleFactor),
            TextSize = 11.5 * mobileScaleFactor,
            TextXAlignment = Enum.TextXAlignment.Right,
            Parent = rowFrame
        })

        local trackFrame = makeThingExist("Frame", {
            BackgroundColor3 = Color3.fromRGB(35, 35, 39),
            BorderSizePixel = 0,
            Position = UDim2.new(0, 0, 0, 21 * mobileScaleFactor),
            Size = UDim2.new(1, 0, 0, 6 * mobileScaleFactor),
            Parent = rowFrame
        })
        makeThingExist("UICorner", {CornerRadius = UDim.new(1, 0), Parent = trackFrame})
        self:_RegisterSnowFrostTarget(trackFrame, {
            Compact = true,
            Weight = 0.38,
            CatchInsetX = 6 * mobileScaleFactor,
            MaxSpecks = 5
        })

        local fillFrame = makeThingExist("Frame", {
            BackgroundColor3 = self.config.AccentColor,
            BorderSizePixel = 0,
            Size = UDim2.new(0, 0, 1, 0),
            Parent = trackFrame
        })
        makeThingExist("UICorner", {CornerRadius = UDim.new(1, 0), Parent = fillFrame})

        local knobFrame = makeThingExist("Frame", {
            BackgroundColor3 = Color3.fromRGB(244, 244, 248),
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0, 0, 0.5, 0),
            Size = UDim2.new(0, 8 * mobileScaleFactor, 0, 14 * mobileScaleFactor),
            Parent = trackFrame
        })
        makeThingExist("UICorner", {CornerRadius = UDim.new(0, 2 * mobileScaleFactor), Parent = knobFrame})

        local sliderButton = makeThingExist("TextButton", {
            Text = "",
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 1, 0),
            Parent = rowFrame
        })

        local function getFormattedValue(value)
            if type(formatter) == "function" then
                return tostring(formatter(value))
            end
            return tostring(math.floor(value * 100 + 0.5)) .. "%"
        end

        local function updateSliderVisuals(animate)
            local ratio = maxValue > minValue and math.clamp((sliderValue - minValue) / (maxValue - minValue), 0, 1) or 0
            local absoluteWidth = math.max(1, trackFrame.AbsoluteSize.X)
            local knobMargin = math.min(4 * mobileScaleFactor, absoluteWidth * 0.5)
            local knobOffset = math.clamp(ratio * absoluteWidth, knobMargin, math.max(knobMargin, absoluteWidth - knobMargin))
            local fillSize = UDim2.new(ratio, 0, 1, 0)
            local knobPosition = UDim2.new(0, knobOffset, 0.5, 0)

            valueLabel.Text = getFormattedValue(sliderValue)
            if animate then
                smoothMoveGoWoosh(fillFrame, {Size = fillSize}, 0.12)
                smoothMoveGoWoosh(knobFrame, {Position = knobPosition}, 0.12, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
            else
                fillFrame.Size = fillSize
                knobFrame.Position = knobPosition
            end
        end

        local function setSliderValue(newValue, skipCallback, instant)
            sliderValue = math.clamp(tonumber(newValue) or minValue, minValue, maxValue)
            updateSliderVisuals(instant ~= true)
            self:_ShakeSnowOffTarget(trackFrame, instant == true and 0.08 or 0.12)
            if not skipCallback then
                callback(sliderValue)
            end
        end

        local isDragging = false
        local activeTouchInput = nil
        local function setFromInput(inputObject, instant)
            if not inputObject then
                return
            end
            local absoluteX = trackFrame.AbsolutePosition.X
            local absoluteWidth = math.max(1, trackFrame.AbsoluteSize.X)
            local ratio = math.clamp((inputObject.Position.X - absoluteX) / absoluteWidth, 0, 1)
            setSliderValue(minValue + ((maxValue - minValue) * ratio), false, instant)
        end

        self:_TrackConnection(sliderButton.InputBegan:Connect(function(inputObject)
            local isMouse = inputObject.UserInputType == Enum.UserInputType.MouseButton1
            local isTouch = inputObject.UserInputType == Enum.UserInputType.Touch
            if not isMouse and not isTouch then
                return
            end
            isDragging = true
            activeTouchInput = isTouch and inputObject or nil
            setFromInput(inputObject, true)
        end))
        self:_TrackConnection(thisInputServiceGoesHard.InputChanged:Connect(function(inputObject)
            if not isDragging then
                return
            end
            local isMouseMove = inputObject.UserInputType == Enum.UserInputType.MouseMovement and activeTouchInput == nil
            local isTouchMove = inputObject.UserInputType == Enum.UserInputType.Touch and (activeTouchInput == nil or inputObject == activeTouchInput)
            if isMouseMove or isTouchMove then
                setFromInput(inputObject, true)
            end
        end))
        self:_TrackConnection(thisInputServiceGoesHard.InputEnded:Connect(function(inputObject)
            if inputObject.UserInputType == Enum.UserInputType.MouseButton1 then
                isDragging = false
                activeTouchInput = nil
            elseif inputObject.UserInputType == Enum.UserInputType.Touch and (activeTouchInput == nil or inputObject == activeTouchInput) then
                isDragging = false
                activeTouchInput = nil
            end
        end))

        updateSliderVisuals(false)
        rowY = rowY + 38 * mobileScaleFactor
        return {
            Set = function(value, skipCallback)
                setSliderValue(value, skipCallback == true, true)
            end,
            Get = function()
                return sliderValue
            end,
            Fill = fillFrame
        }
    end

    local blurToggleRef = createSettingsToggle("Blur Background", self._uiVisualSettings.Blur, function(enabled)
        self._uiVisualSettings.Blur = enabled
        self:_ApplyOpenCloseVisuals(false)
    end)
    local overlayToggleRef = createSettingsToggle("Overlay FX", self._uiVisualSettings.Snow, function(enabled)
        self:_SetSnowEnabled(enabled)
    end)
    local overlayPhysicsToggleRef = createSettingsToggle("Overlay Physics", self._overlayPhysicsEnabled, function(enabled)
        self:SetOverlayPhysicsEnabled(enabled, false)
    end, {
        BadgeText = "HEAVY",
        BadgeColor = Color3.fromRGB(42, 62, 92),
        BadgeTextColor = Color3.fromRGB(202, 231, 255),
        InfoText = "PERFORMANCE INTENSIVE. Uses per-surface snow layering, collision deposits, and inertia from UI motion.",
        LabelColor = Color3.fromRGB(182, 208, 232)
    })
    self.uiOverlayPhysicsToggleRef = overlayPhysicsToggleRef
    local bgFxToggleRef = createSettingsToggle("Background FX", self._uiVisualSettings.BackgroundEffects, function(enabled)
        self:_SetBackgroundEffectsEnabled(enabled)
    end)
    local backgroundOpacitySliderRef = createSettingsSlider("Background Opacity", 0, 1, self._backgroundOverlayOpacity, function(value)
        self:SetBackgroundOverlayOpacity(value, true)
    end)
    self.uiBackgroundOpacitySliderRef = backgroundOpacitySliderRef
    self.uiBackgroundOpacitySliderFill = backgroundOpacitySliderRef.Fill
    local gradientToggleRef = createSettingsToggle("Text Gradient", self._uiVisualSettings.TextGradient, function(enabled)
        self:_SetTextGradientEnabled(enabled)
    end)
    local espPreviewToggleRef = createSettingsToggle("ESP Preview", self._uiVisualSettings.ESPSelfPreview, function(enabled)
        self:SetESPPreviewEnabled(enabled)
    end)
    local hideNameToggleRef = createSettingsToggle("Hide Name", self._uiVisualSettings.HideName, function(enabled)
        self:_SetNameHidden(enabled)
    end)
    local autoSaveToggleRef = nil
    if self.config.ShowAutoSaveToggle ~= false then
        autoSaveToggleRef = createSettingsToggle("Auto Save Config", self._autoConfigEnabled, function(enabled)
            self._autoConfigEnabled = enabled == true
            if self._autoConfigEnabled then
                self._autoConfigLoadAttempted = false
                self._autoConfigAccumulator = self._autoConfigInterval or 1.2
                self:_TryAutoSaveConfig(true)
            else
                self._autoConfigAccumulator = 0
            end
        end)
    end

    self.uiSettingsToggleRefs = {blurToggleRef, overlayToggleRef, overlayPhysicsToggleRef, bgFxToggleRef, gradientToggleRef, espPreviewToggleRef, hideNameToggleRef}
    if autoSaveToggleRef then
        table.insert(self.uiSettingsToggleRefs, autoSaveToggleRef)
    end

    local overlayRow = makeThingExist("Frame", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 10, 0, rowY + 2 * mobileScaleFactor),
        Size = UDim2.new(1, -20, 0, 20 * mobileScaleFactor),
        Parent = self.uiSettingsPanelFrame
    })
    makeThingExist("TextLabel", {
        FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold),
        Text = "Overlay",
        TextColor3 = Color3.fromRGB(150, 150, 150),
        BackgroundTransparency = 1,
        Size = UDim2.new(0, 52 * mobileScaleFactor, 1, 0),
        TextSize = 12 * mobileScaleFactor,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = overlayRow
    })

    local overlayPickerFrame = makeThingExist("Frame", {
        BackgroundColor3 = Color3.fromRGB(29, 29, 29),
        Position = UDim2.new(1, -84 * mobileScaleFactor, 0, 0),
        Size = UDim2.new(0, 84 * mobileScaleFactor, 1, 0),
        Parent = overlayRow
    })
    makeThingExist("UICorner", {CornerRadius = UDim.new(1, 0), Parent = overlayPickerFrame})
    makeThingExist("UIStroke", {Color = Color3.fromRGB(44, 44, 44), Parent = overlayPickerFrame})

    self.uiOverlayModeValueLabel = makeThingExist("TextLabel", {
        FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold),
        Text = self._overlayMode,
        TextColor3 = Color3.fromRGB(210, 210, 210),
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 8 * mobileScaleFactor, 0, 0),
        Size = UDim2.new(1, -24 * mobileScaleFactor, 1, 0),
        TextSize = 11.5 * mobileScaleFactor,
        TextTruncate = Enum.TextTruncate.AtEnd,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = overlayPickerFrame
    })

    local overlayArrowImage = makeThingExist("ImageLabel", {
        Image = "rbxassetid://111626678408582",
        ImageColor3 = Color3.fromRGB(132, 132, 132),
        BackgroundTransparency = 1,
        Position = UDim2.new(1, -18 * mobileScaleFactor, 0.5, -6 * mobileScaleFactor),
        Size = UDim2.new(0, 12 * mobileScaleFactor, 0, 12 * mobileScaleFactor),
        Parent = overlayPickerFrame
    })

    local overlayDropdownWidth = 102 * mobileScaleFactor
    local overlayDropdownRowHeight = 21 * mobileScaleFactor
    local overlayDropdownFrame = makeThingExist("Frame", {
        BackgroundColor3 = Color3.fromRGB(16, 16, 16),
        Size = UDim2.new(0, overlayDropdownWidth, 0, 0),
        ClipsDescendants = true,
        Visible = false,
        ZIndex = 9999,
        Parent = self.dropdownHolderRef
    })
    makeThingExist("UICorner", {CornerRadius = UDim.new(0, 7), Parent = overlayDropdownFrame})
    makeThingExist("UIStroke", {Color = Color3.fromRGB(42, 42, 42), Parent = overlayDropdownFrame})

    local overlayDropdownContainer = makeThingExist("Frame", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 4 * mobileScaleFactor, 0, 4 * mobileScaleFactor),
        Size = UDim2.new(1, -8 * mobileScaleFactor, 0, 0),
        ZIndex = 10000,
        Parent = overlayDropdownFrame
    })

    local overlayDropdownOpen = false
    local overlayDropdownPositionConn = nil
    local overlayDropdownOutsideConn = nil

    local function updateOverlayDropdownPosition()
        local pickerAbsPos = overlayPickerFrame.AbsolutePosition
        local pickerAbsSize = overlayPickerFrame.AbsoluteSize
        overlayDropdownFrame.Position = UDim2.new(0, pickerAbsPos.X + pickerAbsSize.X - overlayDropdownWidth, 0, pickerAbsPos.Y + pickerAbsSize.Y + 5)
    end

    local function closeOverlayDropdown(isInstant)
        overlayDropdownOpen = false
        if overlayDropdownPositionConn then
            overlayDropdownPositionConn()
            overlayDropdownPositionConn = nil
        end
        if overlayDropdownOutsideConn then
            overlayDropdownOutsideConn:Disconnect()
            overlayDropdownOutsideConn = nil
        end
        smoothMoveGoWoosh(overlayArrowImage, {Rotation = 0}, 0.16)
        smoothMoveGoWoosh(overlayPickerFrame, {BackgroundColor3 = Color3.fromRGB(29, 29, 29)}, 0.16)
        if isInstant then
            overlayDropdownFrame.Size = UDim2.new(0, overlayDropdownWidth, 0, 0)
            overlayDropdownFrame.Visible = false
            return
        end
        smoothMoveGoWoosh(overlayDropdownFrame, {Size = UDim2.new(0, overlayDropdownWidth, 0, 0)}, 0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
        task.delay(0.18, function()
            if overlayDropdownFrame and overlayDropdownFrame.Parent and not overlayDropdownOpen then
                overlayDropdownFrame.Visible = false
            end
        end)
    end

    local rebuildOverlayDropdownOptions
    rebuildOverlayDropdownOptions = function()
        for _, child in ipairs(overlayDropdownContainer:GetChildren()) do
            if child:IsA("Frame") or child:IsA("TextButton") then
                child:Destroy()
            end
        end
        local optionY = 0
        for _, modeName in ipairs(self._overlayModes) do
            local isSelected = modeName == self._overlayMode
            local optionFrame = makeThingExist("Frame", {
                BackgroundColor3 = isSelected and Color3.fromRGB(33, 33, 33) or Color3.fromRGB(23, 23, 23),
                Position = UDim2.new(0, 0, 0, optionY),
                Size = UDim2.new(1, 0, 0, overlayDropdownRowHeight - 2 * mobileScaleFactor),
                ZIndex = 10001,
                Parent = overlayDropdownContainer
            })
            makeThingExist("UICorner", {CornerRadius = UDim.new(0, 5), Parent = optionFrame})
            local optionLabel = makeThingExist("TextLabel", {
                FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold),
                Text = modeName,
                TextColor3 = isSelected and Color3.new(1, 1, 1) or Color3.fromRGB(138, 138, 138),
                BackgroundTransparency = 1,
                Size = UDim2.new(1, -8 * mobileScaleFactor, 1, 0),
                Position = UDim2.new(0, 8 * mobileScaleFactor, 0, 0),
                TextXAlignment = Enum.TextXAlignment.Left,
                TextSize = 11.5 * mobileScaleFactor,
                ZIndex = 10002,
                Parent = optionFrame
            })
            local optionButton = makeThingExist("TextButton", {
                Text = "",
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 1, 0),
                ZIndex = 10003,
                Parent = optionFrame
            })
            optionButton.MouseButton1Click:Connect(function()
                self:_SetOverlayMode(modeName)
                self.uiOverlayModeValueLabel.Text = self._overlayMode
                rebuildOverlayDropdownOptions()
                closeOverlayDropdown(false)
            end)
            optionButton.MouseEnter:Connect(function()
                if self._overlayMode ~= modeName then
                    smoothMoveGoWoosh(optionFrame, {BackgroundColor3 = Color3.fromRGB(30, 30, 30)}, 0.12)
                    smoothMoveGoWoosh(optionLabel, {TextColor3 = Color3.fromRGB(188, 188, 188)}, 0.12)
                end
            end)
            optionButton.MouseLeave:Connect(function()
                if self._overlayMode ~= modeName then
                    smoothMoveGoWoosh(optionFrame, {BackgroundColor3 = Color3.fromRGB(23, 23, 23)}, 0.12)
                    smoothMoveGoWoosh(optionLabel, {TextColor3 = Color3.fromRGB(138, 138, 138)}, 0.12)
                end
            end)
            optionY = optionY + overlayDropdownRowHeight
        end
        overlayDropdownContainer.Size = UDim2.new(1, -8 * mobileScaleFactor, 0, optionY)
    end

    local function openOverlayDropdown()
        overlayDropdownOpen = true
        rebuildOverlayDropdownOptions()
        updateOverlayDropdownPosition()
        overlayDropdownFrame.Visible = true
        smoothMoveGoWoosh(overlayDropdownFrame, {Size = UDim2.new(0, overlayDropdownWidth, 0, #self._overlayModes * overlayDropdownRowHeight + 8 * mobileScaleFactor)}, 0.2)
        smoothMoveGoWoosh(overlayArrowImage, {Rotation = 180}, 0.16)
        smoothMoveGoWoosh(overlayPickerFrame, {BackgroundColor3 = Color3.fromRGB(35, 35, 35)}, 0.16)
        if overlayDropdownPositionConn then
            overlayDropdownPositionConn()
            overlayDropdownPositionConn = nil
        end
        overlayDropdownPositionConn = startFloatingPositionTracker(self, overlayPickerFrame, function()
            if overlayDropdownOpen then
                updateOverlayDropdownPosition()
            end
        end)
        if overlayDropdownOutsideConn then
            overlayDropdownOutsideConn:Disconnect()
            overlayDropdownOutsideConn = nil
        end
        overlayDropdownOutsideConn = self:_TrackConnection(thisInputServiceGoesHard.InputBegan:Connect(function(input)
            if not overlayDropdownOpen then
                return
            end
            local isClick = input.UserInputType == Enum.UserInputType.MouseButton1
                or input.UserInputType == Enum.UserInputType.MouseButton2
                or input.UserInputType == Enum.UserInputType.Touch
            if not isClick then
                return
            end
            local clickPos = input.Position
            local menuPos = overlayDropdownFrame.AbsolutePosition
            local menuSize = overlayDropdownFrame.AbsoluteSize
            local pickerPos = overlayPickerFrame.AbsolutePosition
            local pickerSize = overlayPickerFrame.AbsoluteSize
            local insideMenu = clickPos.X >= menuPos.X and clickPos.X <= menuPos.X + menuSize.X and clickPos.Y >= menuPos.Y and clickPos.Y <= menuPos.Y + menuSize.Y
            local insidePicker = clickPos.X >= pickerPos.X and clickPos.X <= pickerPos.X + pickerSize.X and clickPos.Y >= pickerPos.Y and clickPos.Y <= pickerPos.Y + pickerSize.Y
            if not insideMenu and not insidePicker then
                closeOverlayDropdown(false)
            end
        end))
    end

    local overlayPickerButton = makeThingExist("TextButton", {
        Text = "",
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0),
        Parent = overlayPickerFrame
    })
    overlayPickerButton.MouseButton1Click:Connect(function()
        if overlayDropdownOpen then
            closeOverlayDropdown(false)
        else
            openOverlayDropdown()
        end
    end)
    overlayPickerButton.MouseEnter:Connect(function()
        if not overlayDropdownOpen then
            smoothMoveGoWoosh(overlayPickerFrame, {BackgroundColor3 = Color3.fromRGB(35, 35, 35)}, 0.12)
        end
    end)
    overlayPickerButton.MouseLeave:Connect(function()
        if not overlayDropdownOpen then
            smoothMoveGoWoosh(overlayPickerFrame, {BackgroundColor3 = Color3.fromRGB(29, 29, 29)}, 0.12)
        end
    end)

    rowY = rowY + rowStep

    local fontRowHeight = 22 * mobileScaleFactor
    local fontRow = makeThingExist("Frame", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 10, 0, rowY + 2 * mobileScaleFactor),
        Size = UDim2.new(1, -20, 0, fontRowHeight),
        Parent = self.uiSettingsPanelFrame
    })
    makeThingExist("TextLabel", {
        FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold),
        Text = "Font",
        TextColor3 = Color3.fromRGB(150, 150, 150),
        BackgroundTransparency = 1,
        Size = UDim2.new(0, 34 * mobileScaleFactor, 1, 0),
        TextSize = 12 * mobileScaleFactor,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = fontRow
    })

    local function getSettingsFontDescriptor(preset)
        if type(preset) ~= "table" then
            return Font.fromEnum(defaultNexusUIFontEnum)
        end
        if preset.Family then
            return Font.new(
                preset.Family,
                preset.Weight or Enum.FontWeight.SemiBold,
                preset.Style or Enum.FontStyle.Normal
            )
        end
        return Font.fromEnum(preset.EnumFont or defaultNexusUIFontEnum)
    end

    local function markFontPreviewLabel(label)
        if label then
            pcall(function()
                label:SetAttribute("NexusUIFontLock", true)
            end)
        end
    end

    local function applyFontPreviewLabel(label, preset)
        if not label then
            return
        end
        markFontPreviewLabel(label)
        applyNexusUIFont(label, getSettingsFontDescriptor(preset), preset and preset.EnumFont or defaultNexusUIFontEnum)
    end

    local fontPickerFrame = makeThingExist("Frame", {
        BackgroundColor3 = Color3.fromRGB(29, 29, 31),
        BorderSizePixel = 0,
        Position = UDim2.new(0, 38 * mobileScaleFactor, 0, 0),
        Size = UDim2.new(1, -38 * mobileScaleFactor, 1, 0),
        Parent = fontRow
    })
    makeThingExist("UICorner", {CornerRadius = UDim.new(1, 0), Parent = fontPickerFrame})
    local fontPickerStroke = makeThingExist("UIStroke", {
        Color = Color3.fromRGB(44, 44, 48),
        Parent = fontPickerFrame
    })
    self.uiSettingsFontValueLabel = makeThingExist("TextLabel", {
        FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold),
        Text = self._fontPresets[self._fontPresetIndex].Name,
        TextColor3 = Color3.fromRGB(214, 214, 220),
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 10 * mobileScaleFactor, 0, 0),
        Size = UDim2.new(1, -42 * mobileScaleFactor, 1, 0),
        TextSize = 11.6 * mobileScaleFactor,
        TextTruncate = Enum.TextTruncate.AtEnd,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = fontPickerFrame
    })
    local fontArrowImage = makeThingExist("ImageLabel", {
        Image = "rbxassetid://111626678408582",
        ImageColor3 = Color3.fromRGB(138, 138, 142),
        BackgroundTransparency = 1,
        Position = UDim2.new(1, -20 * mobileScaleFactor, 0.5, -6 * mobileScaleFactor),
        Size = UDim2.new(0, 12 * mobileScaleFactor, 0, 12 * mobileScaleFactor),
        Parent = fontPickerFrame
    })
    local fontPickerButton = makeThingExist("TextButton", {
        Text = "",
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0),
        Parent = fontPickerFrame
    })
    bindSettingsHoverInfo(fontPickerFrame, "Search and switch between all bundled font presets.")

    local fontDropdownWidth = math.max(188 * mobileScaleFactor, 170)
    local fontDropdownSearchHeight = 26 * mobileScaleFactor
    local fontDropdownRowHeight = 30 * mobileScaleFactor
    local fontDropdownVisibleRows = isMobileUserSadly and 5 or 7
    local fontDropdownFrame = makeThingExist("Frame", {
        BackgroundColor3 = Color3.fromRGB(14, 14, 16),
        BorderSizePixel = 0,
        Size = UDim2.new(0, fontDropdownWidth, 0, 0),
        ClipsDescendants = true,
        Visible = false,
        ZIndex = 9999,
        Parent = self.dropdownHolderRef
    })
    makeThingExist("UICorner", {CornerRadius = UDim.new(0, 8), Parent = fontDropdownFrame})
    makeThingExist("UIStroke", {Color = Color3.fromRGB(44, 44, 48), Parent = fontDropdownFrame})

    local fontSearchFrame = makeThingExist("Frame", {
        BackgroundColor3 = Color3.fromRGB(20, 20, 22),
        BorderSizePixel = 0,
        Position = UDim2.new(0, 8 * mobileScaleFactor, 0, 8 * mobileScaleFactor),
        Size = UDim2.new(1, -16 * mobileScaleFactor, 0, fontDropdownSearchHeight),
        ZIndex = 10000,
        Parent = fontDropdownFrame
    })
    makeThingExist("UICorner", {CornerRadius = UDim.new(1, 0), Parent = fontSearchFrame})
    makeThingExist("UIStroke", {Color = Color3.fromRGB(36, 36, 40), Parent = fontSearchFrame})
    local fontSearchBox = makeThingExist("TextBox", {
        FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold),
        Text = "",
        PlaceholderText = "Search fonts...",
        PlaceholderColor3 = Color3.fromRGB(96, 96, 102),
        TextColor3 = Color3.fromRGB(228, 228, 232),
        TextSize = 11.4 * mobileScaleFactor,
        BackgroundTransparency = 1,
        ClearTextOnFocus = false,
        Position = UDim2.new(0, 10 * mobileScaleFactor, 0, 0),
        Size = UDim2.new(1, -20 * mobileScaleFactor, 1, 0),
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 10001,
        Parent = fontSearchFrame
    })

    local fontOptionScroll = makeThingExist("ScrollingFrame", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 8 * mobileScaleFactor, 0, 8 * mobileScaleFactor + fontDropdownSearchHeight + 6 * mobileScaleFactor),
        Size = UDim2.new(1, -16 * mobileScaleFactor, 1, -(fontDropdownSearchHeight + 22 * mobileScaleFactor)),
        ScrollBarThickness = 0,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        ZIndex = 10000,
        Parent = fontDropdownFrame
    })
    attachNexusUIScrollbar(self, fontOptionScroll, fontDropdownFrame, {
        TrackWidth = 6 * mobileScaleFactor,
        ThumbWidth = 3 * mobileScaleFactor,
        EdgeInset = 2 * mobileScaleFactor,
        VerticalInset = 10 * mobileScaleFactor,
        IdleThumbHeight = 42 * mobileScaleFactor,
        ZIndex = 10003
    })

    local fontDropdownOpen = false
    local fontDropdownTargetHeight = fontDropdownSearchHeight + 16 * mobileScaleFactor + fontDropdownRowHeight
    local fontDropdownPositionConn = nil
    local fontDropdownOutsideConn = nil

    local function updateFontPickerVisual(isOpen)
        local openState = isOpen == true
        springMoveGoBoing(fontPickerFrame, {
            BackgroundColor3 = openState and Color3.fromRGB(36, 36, 40) or Color3.fromRGB(29, 29, 31)
        }, 0.86, 5.8)
        springMoveGoBoing(fontPickerStroke, {
            Color = openState and self.config.AccentColor:Lerp(Color3.fromRGB(26, 26, 28), 0.28) or Color3.fromRGB(44, 44, 48)
        }, 0.9, 6.2)
        springMoveGoBoing(fontArrowImage, {
            Rotation = openState and 180 or 0,
            ImageColor3 = openState and Color3.fromRGB(224, 224, 228) or Color3.fromRGB(138, 138, 142)
        }, 0.9, 6.2)
    end

    local function updateFontDropdownPosition()
        local pickerAbsolutePosition = fontPickerFrame.AbsolutePosition
        local pickerAbsoluteSize = fontPickerFrame.AbsoluteSize
        fontDropdownFrame.Position = UDim2.new(
            0,
            pickerAbsolutePosition.X + pickerAbsoluteSize.X - fontDropdownWidth,
            0,
            pickerAbsolutePosition.Y + pickerAbsoluteSize.Y + 6 * mobileScaleFactor
        )
    end

    local rebuildFontDropdownOptions
    local closeFontDropdown
    rebuildFontDropdownOptions = function()
        for _, child in ipairs(fontOptionScroll:GetChildren()) do
            if child:IsA("GuiObject") then
                child:Destroy()
            end
        end

        local query = normalizeSearchText(fontSearchBox.Text)
        local optionY = 0
        local visibleCount = 0

        for presetIndex, preset in ipairs(self._fontPresets) do
            local presetName = tostring(preset.Name or ("Font " .. tostring(presetIndex)))
            if query == "" or string.find(normalizeSearchText(presetName), query, 1, true) ~= nil then
                visibleCount = visibleCount + 1

                local isSelected = presetIndex == self._fontPresetIndex
                local baseBackground = isSelected
                    and self.config.AccentColor:Lerp(Color3.fromRGB(16, 16, 18), 0.4)
                    or Color3.fromRGB(24, 24, 26)
                local baseTextColor = isSelected and Color3.new(1, 1, 1) or Color3.fromRGB(196, 196, 202)
                local sampleTextColor = isSelected and Color3.fromRGB(244, 244, 248) or Color3.fromRGB(142, 142, 148)

                local optionFrame = makeThingExist("Frame", {
                    BackgroundColor3 = baseBackground,
                    BorderSizePixel = 0,
                    Position = UDim2.new(0, 0, 0, optionY),
                    Size = UDim2.new(1, -2 * mobileScaleFactor, 0, fontDropdownRowHeight - 3 * mobileScaleFactor),
                    ZIndex = 10001,
                    Parent = fontOptionScroll
                })
                makeThingExist("UICorner", {CornerRadius = UDim.new(0, 6), Parent = optionFrame})

                local optionNameLabel = makeThingExist("TextLabel", {
                    FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold),
                    Text = presetName,
                    TextColor3 = baseTextColor,
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 10 * mobileScaleFactor, 0, 3 * mobileScaleFactor),
                    Size = UDim2.new(1, -58 * mobileScaleFactor, 0, 12 * mobileScaleFactor),
                    TextSize = 11 * mobileScaleFactor,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    ZIndex = 10002,
                    Parent = optionFrame
                })
                local optionSampleLabel = makeThingExist("TextLabel", {
                    FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium),
                    Text = "Aa Bb 123",
                    TextColor3 = sampleTextColor,
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 10 * mobileScaleFactor, 0, 14 * mobileScaleFactor),
                    Size = UDim2.new(1, -58 * mobileScaleFactor, 0, 10 * mobileScaleFactor),
                    TextSize = 9.8 * mobileScaleFactor,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    ZIndex = 10002,
                    Parent = optionFrame
                })
                applyFontPreviewLabel(optionNameLabel, preset)
                applyFontPreviewLabel(optionSampleLabel, preset)

                local selectedBadge = makeThingExist("TextLabel", {
                    FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold),
                    Text = isSelected and "ON" or "",
                    TextColor3 = Color3.fromRGB(248, 248, 250),
                    BackgroundColor3 = isSelected
                        and self.config.AccentColor:Lerp(Color3.fromRGB(18, 18, 18), 0.15)
                        or Color3.fromRGB(0, 0, 0),
                    BackgroundTransparency = isSelected and 0 or 1,
                    AnchorPoint = Vector2.new(1, 0.5),
                    Position = UDim2.new(1, -8 * mobileScaleFactor, 0.5, 0),
                    Size = UDim2.new(0, 28 * mobileScaleFactor, 0, 14 * mobileScaleFactor),
                    TextSize = 8.6 * mobileScaleFactor,
                    ZIndex = 10003,
                    Parent = optionFrame
                })
                makeThingExist("UICorner", {CornerRadius = UDim.new(1, 0), Parent = selectedBadge})
                markFontPreviewLabel(selectedBadge)

                local optionButton = makeThingExist("TextButton", {
                    Text = "",
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 1, 0),
                    ZIndex = 10004,
                    Parent = optionFrame
                })

                optionButton.MouseButton1Click:Connect(function()
                    self:ApplyFontPreset(presetIndex)
                    closeFontDropdown(false)
                end)

                optionButton.MouseEnter:Connect(function()
                    if presetIndex ~= self._fontPresetIndex then
                        springMoveGoBoing(optionFrame, {
                            BackgroundColor3 = Color3.fromRGB(32, 32, 35)
                        }, 0.82, 6.4)
                        springMoveGoBoing(optionNameLabel, {
                            TextColor3 = Color3.fromRGB(228, 228, 232)
                        }, 0.85, 6.4)
                        springMoveGoBoing(optionSampleLabel, {
                            TextColor3 = Color3.fromRGB(190, 190, 196)
                        }, 0.85, 6.4)
                    end
                end)

                optionButton.MouseLeave:Connect(function()
                    if presetIndex ~= self._fontPresetIndex then
                        springMoveGoBoing(optionFrame, {
                            BackgroundColor3 = Color3.fromRGB(24, 24, 26)
                        }, 0.82, 6.4)
                        springMoveGoBoing(optionNameLabel, {
                            TextColor3 = Color3.fromRGB(196, 196, 202)
                        }, 0.85, 6.4)
                        springMoveGoBoing(optionSampleLabel, {
                            TextColor3 = Color3.fromRGB(142, 142, 148)
                        }, 0.85, 6.4)
                    end
                end)

                optionY = optionY + fontDropdownRowHeight
            end
        end

        if visibleCount == 0 then
            local emptyLabel = makeThingExist("TextLabel", {
                FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold),
                Text = "No fonts found",
                TextColor3 = Color3.fromRGB(142, 142, 148),
                BackgroundTransparency = 1,
                Position = UDim2.new(0, 0, 0, 8 * mobileScaleFactor),
                Size = UDim2.new(1, 0, 0, 18 * mobileScaleFactor),
                TextSize = 11 * mobileScaleFactor,
                ZIndex = 10002,
                Parent = fontOptionScroll
            })
            optionY = (18 * mobileScaleFactor) + 16 * mobileScaleFactor
        end

        fontOptionScroll.CanvasSize = UDim2.new(0, 0, 0, optionY)
        local resolvedVisibleRows = math.clamp(visibleCount, 1, fontDropdownVisibleRows)
        local optionHeight = resolvedVisibleRows * fontDropdownRowHeight
        fontDropdownTargetHeight = fontDropdownSearchHeight + optionHeight + 24 * mobileScaleFactor

        if fontDropdownOpen then
            springMoveGoBoing(fontDropdownFrame, {
                Size = UDim2.new(0, fontDropdownWidth, 0, fontDropdownTargetHeight)
            }, 0.84, 6)
        end
    end

    self._refreshSettingsFontSelector = function()
        local activePreset = self._fontPresets[self._fontPresetIndex]
        if self.uiSettingsFontValueLabel then
            self.uiSettingsFontValueLabel.Text = activePreset and activePreset.Name or "Unknown"
        end
        updateFontPickerVisual(fontDropdownOpen)
        if fontDropdownOpen then
            rebuildFontDropdownOptions()
        end
    end

    closeFontDropdown = function(isInstant)
        fontDropdownOpen = false
        updateFontPickerVisual(false)
        if fontDropdownPositionConn then
            fontDropdownPositionConn()
            fontDropdownPositionConn = nil
        end
        if fontDropdownOutsideConn then
            fontDropdownOutsideConn:Disconnect()
            fontDropdownOutsideConn = nil
        end
        if isInstant then
            fontDropdownFrame.Size = UDim2.new(0, fontDropdownWidth, 0, 0)
            fontDropdownFrame.Visible = false
            return
        end
        springMoveGoBoing(fontDropdownFrame, {
            Size = UDim2.new(0, fontDropdownWidth, 0, 0)
        }, 0.84, 6)
        task.spawn(function()
            spr.springend(fontDropdownFrame, "Size")
            if fontDropdownFrame and fontDropdownFrame.Parent and not fontDropdownOpen then
                fontDropdownFrame.Visible = false
            end
        end)
    end
    self._closeSettingsFontSelector = closeFontDropdown

    local function openFontDropdown()
        fontDropdownOpen = true
        fontSearchBox.Text = ""
        rebuildFontDropdownOptions()
        updateFontDropdownPosition()
        fontDropdownFrame.Visible = true
        updateFontPickerVisual(true)
        springMoveGoBoing(fontDropdownFrame, {
            Size = UDim2.new(0, fontDropdownWidth, 0, fontDropdownTargetHeight)
        }, 0.84, 6)

        if fontDropdownPositionConn then
            fontDropdownPositionConn()
            fontDropdownPositionConn = nil
        end
        fontDropdownPositionConn = startFloatingPositionTracker(self, fontPickerFrame, function()
            if fontDropdownOpen then
                updateFontDropdownPosition()
            end
        end)

        if fontDropdownOutsideConn then
            fontDropdownOutsideConn:Disconnect()
            fontDropdownOutsideConn = nil
        end
        fontDropdownOutsideConn = self:_TrackConnection(thisInputServiceGoesHard.InputBegan:Connect(function(input)
            if not fontDropdownOpen then
                return
            end
            local isClick = input.UserInputType == Enum.UserInputType.MouseButton1
                or input.UserInputType == Enum.UserInputType.MouseButton2
                or input.UserInputType == Enum.UserInputType.Touch
            if not isClick then
                return
            end
            local clickPosition = input.Position
            local menuPosition = fontDropdownFrame.AbsolutePosition
            local menuSize = fontDropdownFrame.AbsoluteSize
            local pickerPosition = fontPickerFrame.AbsolutePosition
            local pickerSize = fontPickerFrame.AbsoluteSize
            local insideMenu = clickPosition.X >= menuPosition.X and clickPosition.X <= menuPosition.X + menuSize.X
                and clickPosition.Y >= menuPosition.Y and clickPosition.Y <= menuPosition.Y + menuSize.Y
            local insidePicker = clickPosition.X >= pickerPosition.X and clickPosition.X <= pickerPosition.X + pickerSize.X
                and clickPosition.Y >= pickerPosition.Y and clickPosition.Y <= pickerPosition.Y + pickerSize.Y
            if not insideMenu and not insidePicker then
                closeFontDropdown(false)
            end
        end))
    end

    fontSearchBox.Focused:Connect(function()
        springMoveGoBoing(fontSearchFrame, {
            BackgroundColor3 = Color3.fromRGB(26, 26, 30)
        }, 0.88, 6.2)
    end)
    fontSearchBox.FocusLost:Connect(function()
        springMoveGoBoing(fontSearchFrame, {
            BackgroundColor3 = Color3.fromRGB(20, 20, 22)
        }, 0.88, 6.2)
    end)
    self:_TrackConnection(fontSearchBox:GetPropertyChangedSignal("Text"):Connect(function()
        if fontDropdownOpen then
            rebuildFontDropdownOptions()
        end
    end))

    fontPickerButton.MouseButton1Click:Connect(function()
        if fontDropdownOpen then
            closeFontDropdown(false)
        else
            openFontDropdown()
        end
    end)
    fontPickerButton.MouseEnter:Connect(function()
        if not fontDropdownOpen then
            springMoveGoBoing(fontPickerFrame, {
                BackgroundColor3 = Color3.fromRGB(34, 34, 37)
            }, 0.86, 5.8)
            springMoveGoBoing(fontPickerStroke, {
                Color = Color3.fromRGB(56, 56, 60)
            }, 0.9, 6.2)
        end
    end)
    fontPickerButton.MouseLeave:Connect(function()
        if not fontDropdownOpen then
            updateFontPickerVisual(false)
        end
    end)

    local accentRowY = rowY + fontRowHeight + 12 * mobileScaleFactor
    makeThingExist("TextLabel", {
        FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold),
        Text = "Accent",
        TextColor3 = Color3.fromRGB(150, 150, 150),
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 10, 0, accentRowY),
        Size = UDim2.new(0, 46 * mobileScaleFactor, 0, 16 * mobileScaleFactor),
        TextSize = 12 * mobileScaleFactor,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = self.uiSettingsPanelFrame
    })
    local accentColors = {
        Color3.fromRGB(2, 133, 255),
        Color3.fromRGB(48, 196, 122),
        Color3.fromRGB(237, 88, 88),
        Color3.fromRGB(255, 169, 64),
        Color3.fromRGB(185, 108, 255)
    }
    for index, color in ipairs(accentColors) do
        local swatch = makeThingExist("Frame", {
            BackgroundColor3 = color,
            Position = UDim2.new(0, (58 + (index - 1) * 22) * mobileScaleFactor, 0, accentRowY - 1 * mobileScaleFactor),
            Size = UDim2.new(0, 16 * mobileScaleFactor, 0, 16 * mobileScaleFactor),
            Parent = self.uiSettingsPanelFrame
        })
        makeThingExist("UICorner", {CornerRadius = UDim.new(1, 0), Parent = swatch})
        local swatchClick = makeThingExist("TextButton", {
            Text = "",
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 1, 0),
            Parent = swatch
        })
        swatchClick.MouseButton1Click:Connect(function()
            self:SetAccentColor(color)
            blurToggleRef:Set(self._uiVisualSettings.Blur, true)
            overlayToggleRef:Set(self._uiVisualSettings.Snow, true)
            bgFxToggleRef:Set(self._uiVisualSettings.BackgroundEffects, true)
            gradientToggleRef:Set(self._uiVisualSettings.TextGradient, true)
        end)
    end

    local settingsPanelExpandedHeight = math.max(324 * mobileScaleFactor, accentRowY + 72 * mobileScaleFactor)

    task.defer(function()
        if not (self.uiSettingsPanelFrame and self.uiSettingsPanelFrame.Parent) then
            return
        end
        local baseZ = self.uiSettingsPanelFrame.ZIndex
        for _, d in ipairs(self.uiSettingsPanelFrame:GetDescendants()) do
            if d:IsA("GuiObject") then
                d.ZIndex = math.max(d.ZIndex, baseZ + 1)
            end
        end
    end)

    local function setSettingsPanelOpen(openState)
        self.uiSettingsOpen = openState == true
        if self.uiSettingsOpen then
            self.uiSettingsPanelFrame.Visible = true
            smoothMoveGoWoosh(self.uiSettingsPanelFrame, {Size = UDim2.new(0, 185 * mobileScaleFactor, 0, settingsPanelExpandedHeight)}, 0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
            smoothMoveGoWoosh(self.uiSettingsButtonFrame, {BackgroundColor3 = Color3.fromRGB(30, 30, 30)}, 0.2)
            smoothMoveGoWoosh(self.uiSettingsButtonStroke, {Color = self.config.AccentColor:Lerp(Color3.fromRGB(20, 20, 20), 0.45)}, 0.2)
        else
            closeFontDropdown(true)
            smoothMoveGoWoosh(self.uiSettingsPanelFrame, {Size = UDim2.new(0, 185 * mobileScaleFactor, 0, 0)}, 0.16)
            smoothMoveGoWoosh(self.uiSettingsButtonFrame, {BackgroundColor3 = Color3.fromRGB(20, 20, 20)}, 0.2)
            smoothMoveGoWoosh(self.uiSettingsButtonStroke, {Color = Color3.fromRGB(45, 45, 45)}, 0.2)
            task.delay(0.16, function()
                if not self.uiSettingsOpen then
                    self.uiSettingsPanelFrame.Visible = false
                end
            end)
        end
    end

    settingsToggleButton.MouseButton1Click:Connect(function()
        if self.uiSettingsGearIcon then
            local nextRotation = (tonumber(self.uiSettingsGearIcon.Rotation) or 0) + 180
            smoothMoveGoWoosh(self.uiSettingsGearIcon, {Rotation = nextRotation}, 0.24, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
            task.delay(0.24, function()
                if self.uiSettingsGearIcon and self.uiSettingsGearIcon.Parent then
                    self.uiSettingsGearIcon.Rotation = nextRotation % 360
                end
            end)
        end
        setSettingsPanelOpen(not self.uiSettingsOpen)
    end)
    settingsToggleButton.MouseEnter:Connect(function()
        smoothMoveGoWoosh(self.uiSettingsButtonFrame, {BackgroundColor3 = Color3.fromRGB(28, 28, 28)}, 0.15)
    end)
    settingsToggleButton.MouseLeave:Connect(function()
        if not self.uiSettingsOpen then
            smoothMoveGoWoosh(self.uiSettingsButtonFrame, {BackgroundColor3 = Color3.fromRGB(20, 20, 20)}, 0.15)
        end
    end)
    if not allowUserCustomization then
        self:SetUserCustomizationEnabled(false)
    end
end

function superMegaAwesomeLibrary:CreateNotificationHolderForCoolNotifs()
    if self._notificationAnchorTracker then
        pcall(self._notificationAnchorTracker)
        self._notificationAnchorTracker = nil
    end

    self.notificationHolderFrame = makeThingExist("Frame", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0.5, 0, 0, math.floor(68 * mobileScaleFactor + 0.5)),
        AnchorPoint = Vector2.new(0.5, 0),
        Size = UDim2.new(0, 392 * mobileScaleFactor, 0, 360 * mobileScaleFactor),
        ZIndex = 40,
        Parent = self.screenGuiYay
    })
    makeThingExist("UIListLayout", {
        Padding = UDim.new(0, 10 * mobileScaleFactor),
        SortOrder = Enum.SortOrder.LayoutOrder,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        VerticalAlignment = Enum.VerticalAlignment.Top,
        Parent = self.notificationHolderFrame
    })
    self:_RefreshNotificationHolderPosition()
    if self.watermarkFrame and self.watermarkFrame.Parent then
        self._notificationAnchorTracker = startFloatingPositionTracker(self, self.watermarkFrame, function()
            self:_RefreshNotificationHolderPosition()
        end)
        if self._notificationAnchorTracker then
            self:_TrackConnection(self._notificationAnchorTracker)
        end
    end
end

function superMegaAwesomeLibrary:Notify(config)
    config = config or {}
    config.Title = tostring(config.Title or "Notification")
    config.Description = tostring(config.Description or "")
    config.Duration = tonumber(config.Duration) or 3
    config.Duration = math.max(0.8, config.Duration)
    local defaultNotificationIcon = self._notificationLogoState and self._notificationLogoState.ResolvedImage or self._dynamicIslandLogoState and self._dynamicIslandLogoState.ResolvedImage or ""
    if config.Icon == nil or config.Icon == "" or config.Icon == "rbxassetid://10747361219" then
        config.Icon = defaultNotificationIcon
    end

    if self._destroyed or self._isApplyingConfig then
        return nil
    end

    if not (self.notificationHolderFrame and self.notificationHolderFrame.Parent) then
        self:CreateNotificationHolderForCoolNotifs()
    end
    self:_RefreshNotificationHolderPosition()

    local notificationKey = config.Title .. "\31" .. config.Description
    local nowClock = os.clock()
    local lastNotificationAt = self._notificationTimestamps[notificationKey]
    if lastNotificationAt and (nowClock - lastNotificationAt) < 0.85 then
        return nil
    end
    self._notificationTimestamps[notificationKey] = nowClock
    
    local hasDescription = normalizeSearchText(config.Description) ~= ""
    local titleBounds = textServiceBeLikeText:GetTextSize(
        config.Title,
        15 * mobileScaleFactor,
        Enum.Font.GothamSemibold,
        Vector2.new(232 * mobileScaleFactor, math.huge)
    )
    local descBounds = Vector2.new(0, 0)
    if hasDescription then
        descBounds = textServiceBeLikeText:GetTextSize(
            config.Description,
            12.5 * mobileScaleFactor,
            Enum.Font.GothamSemibold,
            Vector2.new(238 * mobileScaleFactor, math.huge)
        )
    end

    local notifWidth = math.max(
        246 * mobileScaleFactor,
        math.min(388 * mobileScaleFactor, math.max(titleBounds.X, descBounds.X) + 112 * mobileScaleFactor)
    )
    local notifHeight = hasDescription and (78 * mobileScaleFactor) or (64 * mobileScaleFactor)
    local cornerRadius = math.max(20 * mobileScaleFactor, math.floor(notifHeight * 0.5 + 0.5))

    local notificationMount = makeThingExist("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.new(0, notifWidth, 0, notifHeight),
        ClipsDescendants = false,
        ZIndex = 41,
        Parent = self.notificationHolderFrame
    })

    local notificationFrame = makeThingExist("Frame", {
        BackgroundColor3 = Color3.fromRGB(8, 9, 12),
        Position = UDim2.new(0, 0, 0, -14 * mobileScaleFactor),
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 0.12,
        ClipsDescendants = true,
        Parent = notificationMount
    })
    makeThingExist("UICorner", {CornerRadius = UDim.new(0, cornerRadius), Parent = notificationFrame})
    local notificationStroke = makeThingExist("UIStroke", {
        Color = self.config.AccentColor:Lerp(Color3.fromRGB(26, 28, 34), 0.74),
        Thickness = 1,
        Parent = notificationFrame
    })
    makeThingExist("UIGradient", {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, self.config.AccentColor:Lerp(Color3.fromRGB(18, 20, 26), 0.78)),
            ColorSequenceKeypoint.new(0.28, Color3.fromRGB(12, 13, 18)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(8, 9, 12))
        }),
        Rotation = 0,
        Parent = notificationFrame
    })
    local uiScaleRef = makeThingExist("UIScale", {Scale = 0.92, Parent = notificationFrame})

    local sheenOverlay = makeThingExist("Frame", {
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BackgroundTransparency = 0.965,
        Position = UDim2.new(0, 4 * mobileScaleFactor, 0, 3 * mobileScaleFactor),
        Size = UDim2.new(1, -8 * mobileScaleFactor, 0, math.max(12 * mobileScaleFactor, notifHeight * 0.42)),
        BorderSizePixel = 0,
        ZIndex = 1,
        Parent = notificationFrame
    })
    makeThingExist("UICorner", {CornerRadius = UDim.new(0, cornerRadius), Parent = sheenOverlay})
    makeThingExist("UIGradient", {
        Rotation = 90,
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.04),
            NumberSequenceKeypoint.new(0.55, 0.72),
            NumberSequenceKeypoint.new(1, 1)
        }),
        Parent = sheenOverlay
    })

    local glowEffect = makeThingExist("ImageLabel", {
        Name = "NotifGlow",
        BackgroundTransparency = 1,
        Image = "rbxassetid://5028857084",
        ImageColor3 = self.config.AccentColor,
        ImageTransparency = 0.9,
        Position = UDim2.new(0, 32 * mobileScaleFactor, 0.5, 0),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.new(0, notifHeight * 1.8, 0, notifHeight * 1.8),
        ZIndex = 0,
        Parent = notificationFrame
    })

    local accentBlend = makeThingExist("Frame", {
        BackgroundColor3 = self.config.AccentColor,
        BackgroundTransparency = 0.76,
        Position = UDim2.new(0, 8 * mobileScaleFactor, 0.5, 0),
        AnchorPoint = Vector2.new(0, 0.5),
        Size = UDim2.new(0, 52 * mobileScaleFactor, 1, -14 * mobileScaleFactor),
        BorderSizePixel = 0,
        ZIndex = 1,
        Parent = notificationFrame
    })
    makeThingExist("UICorner", {CornerRadius = UDim.new(1, 0), Parent = accentBlend})
    makeThingExist("UIGradient", {
        Rotation = 0,
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.12),
            NumberSequenceKeypoint.new(0.45, 0.55),
            NumberSequenceKeypoint.new(1, 1)
        }),
        Parent = accentBlend
    })

    local iconHolder = makeThingExist("Frame", {
        BackgroundColor3 = self.config.AccentColor:Lerp(Color3.fromRGB(18, 20, 24), 0.72),
        Position = UDim2.new(0, 14 * mobileScaleFactor, 0.5, 0),
        AnchorPoint = Vector2.new(0, 0.5),
        Size = UDim2.new(0, 34 * mobileScaleFactor, 0, 34 * mobileScaleFactor),
        BorderSizePixel = 0,
        ZIndex = 2,
        Parent = notificationFrame
    })
    makeThingExist("UICorner", {CornerRadius = UDim.new(1, 0), Parent = iconHolder})
    makeThingExist("UIStroke", {
        Color = self.config.AccentColor:Lerp(Color3.fromRGB(18, 18, 18), 0.34),
        Thickness = 1,
        Parent = iconHolder
    })

    local notifImageLabel = makeThingExist("ImageLabel", {
        Image = config.Icon,
        BackgroundTransparency = 1,
        Position = UDim2.new(0.5, 0, 0.5, 0),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.new(0, 18 * mobileScaleFactor, 0, 18 * mobileScaleFactor),
        ImageTransparency = 1,
        ZIndex = 3,
        Parent = iconHolder
    })

    local textStartX = 60 * mobileScaleFactor
    local notifTitle = makeThingExist("TextLabel", {
        FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold),
        TextColor3 = Color3.fromRGB(248, 248, 252),
        Text = config.Title,
        BackgroundTransparency = 1,
        Position = hasDescription and UDim2.new(0, textStartX, 0, 10 * mobileScaleFactor) or UDim2.new(0, textStartX, 0.5, -10 * mobileScaleFactor),
        TextSize = 14.5 * mobileScaleFactor,
        Size = UDim2.new(1, -textStartX - 18 * mobileScaleFactor, 0, 18 * mobileScaleFactor),
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        TextTransparency = 1,
        ZIndex = 2,
        Parent = notificationFrame
    })

    local notifDescription = nil
    if hasDescription then
        notifDescription = makeThingExist("TextLabel", {
            FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold),
            TextColor3 = Color3.fromRGB(176, 178, 184),
            Text = config.Description,
            BackgroundTransparency = 1,
            Position = UDim2.new(0, textStartX, 0, 31 * mobileScaleFactor),
            TextSize = 12.5 * mobileScaleFactor,
            Size = UDim2.new(1, -textStartX - 18 * mobileScaleFactor, 0, 15 * mobileScaleFactor),
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            TextTransparency = 1,
            ZIndex = 2,
            Parent = notificationFrame
        })
    end

    local progressTrack = makeThingExist("Frame", {
        BackgroundColor3 = Color3.fromRGB(30, 31, 36),
        BackgroundTransparency = 0.28,
        Position = UDim2.new(0, textStartX, 1, -11 * mobileScaleFactor),
        Size = UDim2.new(1, -textStartX - 18 * mobileScaleFactor, 0, 4 * mobileScaleFactor),
        BorderSizePixel = 0,
        ZIndex = 2,
        Parent = notificationFrame
    })
    makeThingExist("UICorner", {CornerRadius = UDim.new(1, 0), Parent = progressTrack})

    local progressFill = makeThingExist("Frame", {
        BackgroundColor3 = self.config.AccentColor,
        Size = UDim2.new(1, 0, 1, 0),
        BorderSizePixel = 0,
        ZIndex = 3,
        Parent = progressTrack
    })
    makeThingExist("UICorner", {CornerRadius = UDim.new(1, 0), Parent = progressFill})

    local progressTween = oMgThisTweenServiceIsSoCool:Create(
        progressFill,
        TweenInfo.new(config.Duration, Enum.EasingStyle.Linear, Enum.EasingDirection.Out),
        {Size = UDim2.new(0, 0, 1, 0)}
    )

    table.insert(self.notificationsAreCool, notificationMount)
    self:_SetDynamicIslandNotificationCount(#self.notificationsAreCool)
    while #self.notificationsAreCool > 5 do
        local oldestNotification = table.remove(self.notificationsAreCool, 1)
        if oldestNotification and oldestNotification.Parent then
            oldestNotification:Destroy()
        end
    end
    self:_SetDynamicIslandNotificationCount(#self.notificationsAreCool)

    task.defer(function()
        if not notificationMount or not notificationMount.Parent or not notificationFrame or not notificationFrame.Parent then return end
        smoothMoveGoWoosh(notificationFrame, {Position = UDim2.new(0, 0, 0, 0), BackgroundTransparency = 0.04}, 0.44, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        smoothMoveGoWoosh(uiScaleRef, {Scale = 1}, 0.44, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        smoothMoveGoWoosh(glowEffect, {ImageTransparency = 0.84}, 0.3)
        smoothMoveGoWoosh(accentBlend, {BackgroundTransparency = 0.72}, 0.3)
        smoothMoveGoWoosh(notificationStroke, {Color = self.config.AccentColor:Lerp(Color3.fromRGB(24, 24, 28), 0.72)}, 0.3)
        smoothMoveGoWoosh(notifImageLabel, {ImageTransparency = 0}, 0.24)
        smoothMoveGoWoosh(notifTitle, {TextTransparency = 0}, 0.24)
        if notifDescription then
            smoothMoveGoWoosh(notifDescription, {TextTransparency = 0}, 0.24)
        end
        progressTween:Play()
    end)

    task.delay(config.Duration, function()
        if notificationMount and notificationMount.Parent and notificationFrame and notificationFrame.Parent then
            progressTween:Cancel()
            smoothMoveGoWoosh(glowEffect, {ImageTransparency = 1}, 0.2)
            smoothMoveGoWoosh(accentBlend, {BackgroundTransparency = 1}, 0.2)
            smoothMoveGoWoosh(notifImageLabel, {ImageTransparency = 1}, 0.2)
            smoothMoveGoWoosh(notifTitle, {TextTransparency = 1}, 0.2)
            if notifDescription then
                smoothMoveGoWoosh(notifDescription, {TextTransparency = 1}, 0.2)
            end
            smoothMoveGoWoosh(notificationFrame, {Position = UDim2.new(0, 0, 0, -18 * mobileScaleFactor), BackgroundTransparency = 1}, 0.34, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
            smoothMoveGoWoosh(uiScaleRef, {Scale = 0.9}, 0.34, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
            task.wait(0.4)
            if notificationMount and notificationMount.Parent then
                notificationMount:Destroy()
            end
        end
        for index = #self.notificationsAreCool, 1, -1 do
            if self.notificationsAreCool[index] == notificationMount then
                table.remove(self.notificationsAreCool, index)
                break
            end
        end
        self:_SetDynamicIslandNotificationCount(#self.notificationsAreCool)
    end)
    return notificationMount
end

function superMegaAwesomeLibrary:CreateSection(config)
    config = config or {}
    config.Name = config.Name or "Section"
    config.Icon = config.Icon or "rbxassetid://98092584632154"
    
    local sectionObj = {}
    sectionObj.tabsInSection = {}
    sectionObj.isExpanded = true
    sectionObj.Library = self
    sectionObj.searchTerms = {config.Name}
    sectionObj._searchOriginalOrder = #self.sectionsAreAwesome + 1
    
    sectionObj.containerFrame = makeThingExist("Frame", {
        BackgroundTransparency = 1, Size = UDim2.new(0, 160 * mobileScaleFactor, 0, 34 * mobileScaleFactor),
        ClipsDescendants = true, Parent = self.sectionHolderScroll
    })
    
    sectionObj.mainFrame = makeThingExist("Frame", {
        BackgroundColor3 = Color3.fromRGB(18, 18, 18), Position = UDim2.new(0, 1, 0, 2),
        Size = UDim2.new(0, 158 * mobileScaleFactor, 0, 30 * mobileScaleFactor), Parent = sectionObj.containerFrame
    })
    
    local strokeThing = makeThingExist("UIStroke", {Color = Color3.fromRGB(33, 33, 33), Parent = sectionObj.mainFrame})
    makeThingExist("UIGradient", {
        Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1,1,1)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(150,150,150)), ColorSequenceKeypoint.new(1, Color3.new(1,1,1))}),
        Rotation = 260, Parent = strokeThing
    })
    makeThingExist("UICorner", {CornerRadius = UDim.new(0, 7), Parent = sectionObj.mainFrame})
    
    makeThingExist("ImageLabel", {
        Image = config.Icon, BackgroundTransparency = 1,
        Position = UDim2.new(0, 10, 0.5, -7.5 * mobileScaleFactor),
        Size = UDim2.new(0, 15 * mobileScaleFactor, 0, 15 * mobileScaleFactor), ZIndex = 4, Parent = sectionObj.mainFrame
    })
    
    makeThingExist("TextLabel", {
        FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold),
        TextColor3 = Color3.new(1, 1, 1), Text = config.Name, BackgroundTransparency = 1,
        Position = UDim2.new(0, 33, 0.5, -9 * mobileScaleFactor), TextSize = 15.5 * mobileScaleFactor,
        Size = UDim2.new(0, 84, 0, 18 * mobileScaleFactor), TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 4,
        Parent = sectionObj.mainFrame
    })
    
    local expandButtonImg = makeThingExist("ImageButton", {
        Image = "rbxassetid://111626678408582", BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(1, -18 * mobileScaleFactor, 0, 15 * mobileScaleFactor),
        Size = UDim2.new(0, 15 * mobileScaleFactor, 0, 15 * mobileScaleFactor), ZIndex = 5, Parent = sectionObj.mainFrame
    })

    self:_RegisterSnowFrostTarget(sectionObj.mainFrame, {
        Compact = true,
        Weight = 0.55,
        CatchInsetX = 10 * mobileScaleFactor
    })
    
    sectionObj.tabHolderFrame = makeThingExist("Frame", {
        BackgroundTransparency = 1, Position = UDim2.new(0, 10, 0, 40 * mobileScaleFactor),
        Size = UDim2.new(0, 148 * mobileScaleFactor, 0, 0), ClipsDescendants = true, Parent = sectionObj.containerFrame
    })
    
    sectionObj.tabLayoutThing = makeThingExist("UIListLayout", {Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder, Parent = sectionObj.tabHolderFrame})
    
    local function updateContainerSizeYay()
        local tabsHeight = sectionObj.tabLayoutThing.AbsoluteContentSize.Y
        sectionObj.tabHolderFrame.Size = UDim2.new(0, 148 * mobileScaleFactor, 0, tabsHeight)
        if sectionObj.isExpanded then
            smoothMoveGoWoosh(sectionObj.containerFrame, {Size = UDim2.new(0, 160 * mobileScaleFactor, 0, 34 * mobileScaleFactor + tabsHeight + 10)}, 0.25)
        end
    end
    
    self:_TrackConnection(sectionObj.tabLayoutThing:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(updateContainerSizeYay))
    
    self:_TrackConnection(expandButtonImg.MouseButton1Click:Connect(function()
        sectionObj.isExpanded = not sectionObj.isExpanded
        sectionObj.Library:_ShakeSnowOffTarget(sectionObj.mainFrame, 0.24)
        smoothMoveGoWoosh(expandButtonImg, {Rotation = sectionObj.isExpanded and 0 or -90}, 0.25)
        if sectionObj.isExpanded then
            local tabsHeight = sectionObj.tabLayoutThing.AbsoluteContentSize.Y
            smoothMoveGoWoosh(sectionObj.containerFrame, {Size = UDim2.new(0, 160 * mobileScaleFactor, 0, 34 * mobileScaleFactor + tabsHeight + 10)}, 0.25)
        else
            smoothMoveGoWoosh(sectionObj.containerFrame, {Size = UDim2.new(0, 160 * mobileScaleFactor, 0, 34 * mobileScaleFactor)}, 0.25)
        end
    end))

    function sectionObj:AddTab(tabConfig)
        tabConfig = tabConfig or {}
        tabConfig.Name = tabConfig.Name or "Tab"
        tabConfig.Description = tabConfig.Description or "Tab description"
        tabConfig.Icon = tabConfig.Icon or "rbxassetid://94219370057308"
        
        local tabObj = {}
        tabObj.displayName = tabConfig.Name
        tabObj.tabNameForSearch = tabConfig.Name
        tabObj.searchTerms = {tabConfig.Name, tabConfig.Description}
        tabObj.groupsInTab = {}
        tabObj.groupPositions = {Left = 0, Right = 0}
        tabObj.isActive = false
        tabObj.Library = sectionObj.Library
        tabObj.sectionRef = sectionObj
        tabObj.defaultButtonSize = UDim2.new(0, 140 * mobileScaleFactor, 0, 31 * mobileScaleFactor)
        tabObj._searchOriginalOrder = #sectionObj.tabsInSection + 1
        tabObj._searchBestScore = 0
        tabObj._searchBestEntry = nil
        
        tabObj.buttonFrame = makeThingExist("Frame", {
            BackgroundColor3 = sectionObj.Library.config.AccentColor, BackgroundTransparency = 1,
            Size = tabObj.defaultButtonSize, ClipsDescendants = true, Parent = sectionObj.tabHolderFrame
        })
        tabObj._searchHeaderEntry = sectionObj.Library:_RegisterSearchEntry({
            Name = tabConfig.Name,
            Tab = tabObj,
            Section = sectionObj,
            AnchorY = 0,
            HighlightFrame = tabObj.buttonFrame,
            PrimaryTerms = {tabConfig.Name, tabConfig.Description},
            ContextTerms = {config.Name},
            Priority = 72
        })
        makeThingExist("UICorner", {CornerRadius = UDim.new(0, 7), Parent = tabObj.buttonFrame})
        sectionObj.Library:_RegisterSnowFrostTarget(tabObj.buttonFrame, {
            Compact = true,
            Weight = 0.58,
            CatchInsetX = 12 * mobileScaleFactor
        })
        
        tabObj.iconImg = makeThingExist("ImageLabel", {
            ImageColor3 = Color3.fromRGB(89, 89, 89), Image = tabConfig.Icon, BackgroundTransparency = 1,
            Position = UDim2.new(0, 10, 0.5, -7.5 * mobileScaleFactor),
            Size = UDim2.new(0, 15 * mobileScaleFactor, 0, 15 * mobileScaleFactor), ZIndex = 4, Parent = tabObj.buttonFrame
        })
        
        tabObj.nameLabel = makeThingExist("TextLabel", {
            FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold),
            TextColor3 = Color3.fromRGB(89, 89, 89), Text = tabConfig.Name, BackgroundTransparency = 1,
            Position = UDim2.new(0, 30, 0.5, -8.5 * mobileScaleFactor), TextSize = 13.8 * mobileScaleFactor,
            Size = UDim2.new(0, 108 * mobileScaleFactor, 0, 17 * mobileScaleFactor),
            TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 4,
            ClipsDescendants = true, Parent = tabObj.buttonFrame
        })
        
        local tabClickButton = makeThingExist("TextButton", {Text = "", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0), Parent = tabObj.buttonFrame})
        
        tabObj.contentScroll = makeThingExist("ScrollingFrame", {
            BackgroundTransparency = 1, Position = UDim2.new(0, 4, 0, 4),
            Size = UDim2.new(1, -8, 1, -8), ScrollBarThickness = 0,
            CanvasSize = UDim2.new(0, 540 * mobileScaleFactor, 0, 0), Visible = false,
            Parent = sectionObj.Library.contentHolderFrame
        })
        attachNexusUIScrollbar(sectionObj.Library, tabObj.contentScroll, sectionObj.Library.contentHolderFrame, {
            TrackWidth = 7 * mobileScaleFactor,
            ThumbWidth = 3 * mobileScaleFactor,
            EdgeInset = 2 * mobileScaleFactor,
            VerticalInset = 4 * mobileScaleFactor,
            IdleThumbHeight = 46 * mobileScaleFactor,
            ZIndex = 6
        })
        --sectionObj.Library:EnableSmoothScrolling(tabObj.contentScroll, 38)
        
        tabObj.leftColumnFrame = makeThingExist("Frame", {BackgroundTransparency = 1, Size = UDim2.new(0, 262 * mobileScaleFactor, 0, 1000), Parent = tabObj.contentScroll})
        tabObj.rightColumnFrame = makeThingExist("Frame", {BackgroundTransparency = 1, Position = UDim2.new(0, 272 * mobileScaleFactor, 0, 0), Size = UDim2.new(0, 262 * mobileScaleFactor, 0, 1000), Parent = tabObj.contentScroll})
        
        local groupSpacingY = 15 * mobileScaleFactor
        local function relayoutGroupsYay()
            local orderedGroups = {}
            for _, group in ipairs(tabObj.groupsInTab) do
                table.insert(orderedGroups, group)
            end

            if normalizeSearchText(tabObj.Library._searchQuery) ~= "" then
                table.sort(orderedGroups, function(a, b)
                    local aVisible = a.mainFrame and a.mainFrame.Visible ~= false
                    local bVisible = b.mainFrame and b.mainFrame.Visible ~= false
                    if aVisible ~= bVisible then
                        return aVisible
                    end

                    local aScore = tonumber(a._searchBestScore) or -1
                    local bScore = tonumber(b._searchBestScore) or -1
                    if aScore ~= bScore then
                        return aScore > bScore
                    end

                    return (a._searchOriginalOrder or 0) < (b._searchOriginalOrder or 0)
                end)
            end

            local sideOffsets = {Left = 0, Right = 0}
            for _, group in ipairs(orderedGroups) do
                if group.mainFrame and group.mainFrame.Parent then
                    local side = group.side == "Right" and "Right" or "Left"
                    local nextY = sideOffsets[side]
                    group.mainFrame.Position = UDim2.new(0, 1, 0, nextY + 1)
                    sideOffsets[side] = nextY + group.mainFrame.Size.Y.Offset + groupSpacingY
                end
            end
            tabObj.groupPositions.Left = sideOffsets.Left
            tabObj.groupPositions.Right = sideOffsets.Right
            local maxHeight = math.max(sideOffsets.Left, sideOffsets.Right)
            tabObj.contentScroll.CanvasSize = UDim2.new(0, 540 * mobileScaleFactor, 0, maxHeight)
        end
        tabObj.RelayoutGroups = relayoutGroupsYay
        
        function tabObj:Activate()
            if tabObj.isActive then
                return
            end
            local previousTab = sectionObj.Library.currentTabYay
            if previousTab and previousTab ~= tabObj then
                previousTab:Deactivate(true)
            end
            sectionObj.Library.currentTabYay = tabObj
            tabObj.isActive = true
            tabObj.contentScroll.Position = UDim2.new(0, 14 * mobileScaleFactor, 0, 4)
            tabObj.contentScroll.Visible = true
            smoothMoveGoWoosh(tabObj.contentScroll, {Position = UDim2.new(0, 4, 0, 4)}, 0.26, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
            smoothMoveGoWoosh(tabObj.buttonFrame, {BackgroundTransparency = 0}, 0.22)
            smoothMoveGoWoosh(tabObj.iconImg, {ImageColor3 = Color3.new(1, 1, 1)}, 0.22)
            smoothMoveGoWoosh(tabObj.nameLabel, {TextColor3 = Color3.new(1, 1, 1)}, 0.22)
            sectionObj.Library.tabNameLabel.Text = tabConfig.Name
            sectionObj.Library.tabDescriptionLabel.Text = tabConfig.Description
            if sectionObj.Library.isToggledOn then
                sectionObj.Library:_SetWatermarkStatus(tabConfig.Name, sectionObj.Library.config.AccentColor)
            end
        end
        
        function tabObj:Deactivate(skipAnimation)
            tabObj.isActive = false
            for _, group in ipairs(tabObj.groupsInTab) do
                for _, element in ipairs(group.elementsInGroup) do
                    if type(element) == "table" and type(element.Close) == "function" then
                        pcall(function()
                            element:Close()
                        end)
                    end
                end
            end
            if skipAnimation then
                tabObj.contentScroll.Visible = false
                tabObj.contentScroll.Position = UDim2.new(0, 4, 0, 4)
            else
                smoothMoveGoWoosh(tabObj.contentScroll, {Position = UDim2.new(0, -8 * mobileScaleFactor, 0, 4)}, 0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
                task.delay(0.18, function()
                    if not tabObj.isActive and tabObj.contentScroll and tabObj.contentScroll.Parent then
                        tabObj.contentScroll.Visible = false
                        tabObj.contentScroll.Position = UDim2.new(0, 4, 0, 4)
                    end
                end)
            end
            smoothMoveGoWoosh(tabObj.buttonFrame, {BackgroundTransparency = 1}, 0.18)
            smoothMoveGoWoosh(tabObj.iconImg, {ImageColor3 = Color3.fromRGB(89, 89, 89)}, 0.18)
            smoothMoveGoWoosh(tabObj.nameLabel, {TextColor3 = Color3.fromRGB(89, 89, 89)}, 0.18)
        end

        function tabObj:FocusSearchEntry(entry, instant)
            if not tabObj.contentScroll or not tabObj.contentScroll.Parent then
                return
            end

            local targetY = 0
            if type(entry) == "table" and entry.Group and entry.Group.mainFrame and entry.Group.mainFrame.Parent then
                targetY = math.max(0, entry.Group.mainFrame.Position.Y.Offset + math.max(0, (tonumber(entry.AnchorY) or 0) - (18 * mobileScaleFactor)))
            end

            local canvasHeight = math.max(tabObj.contentScroll.CanvasSize.Y.Offset, 0)
            local viewportHeight = math.max(tabObj.contentScroll.AbsoluteSize.Y, 0)
            targetY = math.clamp(targetY, 0, math.max(0, canvasHeight - viewportHeight))

            if instant then
                tabObj.contentScroll.CanvasPosition = Vector2.new(0, targetY)
                return
            end

            local okTween = pcall(function()
                smoothMoveGoWoosh(tabObj.contentScroll, {
                    CanvasPosition = Vector2.new(0, targetY)
                }, 0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
            end)
            if not okTween then
                tabObj.contentScroll.CanvasPosition = Vector2.new(0, targetY)
            end
        end
        
        tabClickButton.MouseButton1Click:Connect(function() if not tabObj.isActive then tabObj:Activate() end end)
        tabClickButton.MouseEnter:Connect(function()
            if not tabObj.isActive then
                smoothMoveGoWoosh(tabObj.nameLabel, {TextColor3 = Color3.fromRGB(150, 150, 150)}, 0.2)
                smoothMoveGoWoosh(tabObj.iconImg, {ImageColor3 = Color3.fromRGB(150, 150, 150)}, 0.2)
            end
        end)
        tabClickButton.MouseLeave:Connect(function()
            if not tabObj.isActive then
                smoothMoveGoWoosh(tabObj.nameLabel, {TextColor3 = Color3.fromRGB(89, 89, 89)}, 0.2)
                smoothMoveGoWoosh(tabObj.iconImg, {ImageColor3 = Color3.fromRGB(89, 89, 89)}, 0.2)
            end
        end)

        function tabObj:AddGroup(groupConfig)
            groupConfig = groupConfig or {}
            groupConfig.Name = groupConfig.Name or "Group"
            groupConfig.Side = groupConfig.Side or "Left"
            groupConfig.Icon = groupConfig.Icon or "rbxassetid://10723427199"
            if string.lower(tostring(groupConfig.Side)) == "right" then
                groupConfig.Side = "Right"
            else
                groupConfig.Side = "Left"
            end
            
            local groupObj = {}
            groupObj.groupNameForSearch = groupConfig.Name
            groupObj.searchTerms = {groupConfig.Name}
            groupObj.searchEntries = {}
            groupObj.elementsInGroup = {}
            groupObj.Library = tabObj.Library
            groupObj.side = groupConfig.Side
            groupObj.elementYPos = 38 * mobileScaleFactor
            groupObj._searchOriginalOrder = #tabObj.groupsInTab + 1
            groupObj._searchBestScore = 0
            groupObj._searchBestEntry = nil
            local function createAutoFlag(elementName)
                return tostring(tabObj.tabNameForSearch) .. "." .. tostring(groupObj.groupNameForSearch) .. "." .. tostring(elementName or "Value")
            end
            local function addSearchTerm(term)
                local normalized = normalizeSearchText(term)
                if normalized ~= "" then
                    table.insert(groupObj.searchTerms, tostring(term))
                end
            end
            local function registerSearchEntry(entryName, anchorY, highlightFrame, primaryTerms, dynamicTerms, priority)
                local entry = groupObj.Library:_RegisterSearchEntry({
                    Name = entryName,
                    Group = groupObj,
                    Tab = tabObj,
                    Section = sectionObj,
                    AnchorY = anchorY,
                    HighlightFrame = highlightFrame,
                    PrimaryTerms = primaryTerms,
                    ContextTerms = {groupConfig.Name, tabConfig.Name, config.Name},
                    DynamicTerms = dynamicTerms,
                    Priority = priority
                })
                if entry then
                    table.insert(groupObj.searchEntries, entry)
                end
                return entry
            end
            
            local parentColumn = groupObj.side == "Left" and tabObj.leftColumnFrame or tabObj.rightColumnFrame
            local groupWidth = 262 * mobileScaleFactor
            local collapsedGroupHeight = 34 * mobileScaleFactor
            local collapseArrowSize = 17 * mobileScaleFactor
            
            groupObj.mainFrame = makeThingExist("Frame", {
                BackgroundColor3 = Color3.fromRGB(18, 18, 18), Position = UDim2.new(0, 1, 0, 1),
                Size = UDim2.new(0, groupWidth, 0, collapsedGroupHeight),
                ClipsDescendants = true, Parent = parentColumn
            })
            groupObj.Library:_RegisterSnowFrostTarget(groupObj.mainFrame, {
                Compact = false,
                Weight = 1,
                CatchInsetX = 16 * mobileScaleFactor
            })
            
            local groupStrokeThing = makeThingExist("UIStroke", {Color = Color3.fromRGB(33, 33, 33), Parent = groupObj.mainFrame})
            makeThingExist("UIGradient", {
                Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1,1,1)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(150,150,150)), ColorSequenceKeypoint.new(1, Color3.new(1,1,1))}),
                Rotation = 260, Parent = groupStrokeThing
            })
            makeThingExist("UICorner", {CornerRadius = UDim.new(0, 11), Parent = groupObj.mainFrame})
            
            groupObj.headerIconImage = makeThingExist("ImageLabel", {
                Image = groupConfig.Icon, BackgroundTransparency = 1, Position = UDim2.new(0, 10, 0, 10 * mobileScaleFactor),
                Size = UDim2.new(0, 17 * mobileScaleFactor, 0, 17 * mobileScaleFactor), ZIndex = 4, Parent = groupObj.mainFrame
            })
            
            groupObj.headerTitleLabel = makeThingExist("TextLabel", {
                FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold),
                TextColor3 = Color3.new(1, 1, 1), Text = groupConfig.Name, BackgroundTransparency = 1,
                Position = UDim2.new(0, 33, 0, 8 * mobileScaleFactor), TextSize = 15.6 * mobileScaleFactor,
                Size = UDim2.new(0, math.max(90 * mobileScaleFactor, groupWidth - 66 * mobileScaleFactor), 0, 16 * mobileScaleFactor), TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 4, Parent = groupObj.mainFrame
            })
            groupObj._searchHeaderEntry = registerSearchEntry(groupConfig.Name, 0, groupObj.mainFrame, {
                groupConfig.Name
            }, {
                groupConfig.Side
            }, 54)
            groupObj._searchBestEntry = groupObj._searchHeaderEntry

            groupObj.collapsedHeight = collapsedGroupHeight
            groupObj.expandedHeight = groupObj.collapsedHeight
            groupObj.isCollapsed = groupConfig.Collapsed == true
            groupObj._collapseTween = nil

            groupObj.collapseArrowButton = makeThingExist("ImageButton", {
                Image = "rbxassetid://111626678408582",
                BackgroundTransparency = 1,
                ImageColor3 = Color3.fromRGB(128, 128, 128),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(1, -18 * mobileScaleFactor, 0, 17 * mobileScaleFactor),
                Size = UDim2.new(0, 15 * mobileScaleFactor, 0, 15 * mobileScaleFactor),
                Rotation = groupObj.isCollapsed and -90 or 0,
                ZIndex = 5,
                Parent = groupObj.mainFrame
            })
            local collapseButtonHovered = false

            local function applyGroupContentVisibility()
                if not groupObj.mainFrame or not groupObj.mainFrame.Parent then
                    return
                end
                local contentVisible = not groupObj.isCollapsed
                for _, child in ipairs(groupObj.mainFrame:GetChildren()) do
                    if child:IsA("GuiObject")
                        and child ~= groupObj.headerIconImage
                        and child ~= groupObj.headerTitleLabel
                        and child ~= groupObj.collapseArrowButton then
                        child.Visible = contentVisible
                    end
                end
            end

            local function updateCollapseButtonVisuals(instant)
                local targetColor = collapseButtonHovered and Color3.fromRGB(186, 186, 186) or Color3.fromRGB(128, 128, 128)
                local targetRotation = groupObj.isCollapsed and -90 or 0

                if instant then
                    groupObj.collapseArrowButton.ImageColor3 = targetColor
                    groupObj.collapseArrowButton.Rotation = targetRotation
                    return
                end

                smoothMoveGoWoosh(groupObj.collapseArrowButton, {
                    ImageColor3 = targetColor,
                    Rotation = targetRotation
                }, 0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
            end
            
            local function updateGroupSizeYay()
                groupObj.expandedHeight = math.max(groupObj.collapsedHeight, groupObj.elementYPos + 12 * mobileScaleFactor)
                local newHeight = groupObj.isCollapsed and groupObj.collapsedHeight or groupObj.expandedHeight
                groupObj.mainFrame.Size = UDim2.new(0, groupWidth, 0, newHeight)
                relayoutGroupsYay()
            end
            groupObj.Library:_TrackConnection(groupObj.mainFrame:GetPropertyChangedSignal("Size"):Connect(relayoutGroupsYay))

            function groupObj:SetCollapsed(collapsed, instant)
                local previousCollapsedState = groupObj.isCollapsed
                groupObj.isCollapsed = collapsed == true
                groupObj.expandedHeight = math.max(groupObj.collapsedHeight, groupObj.elementYPos + 12 * mobileScaleFactor)
                if previousCollapsedState ~= groupObj.isCollapsed then
                    groupObj.Library:_ShakeSnowOffTarget(groupObj.mainFrame, groupObj.isCollapsed and 0.32 or 0.22)
                end
                if groupObj.isCollapsed then
                    for _, element in ipairs(groupObj.elementsInGroup) do
                        if type(element) == "table" and type(element.Close) == "function" then
                            pcall(function()
                                element:Close()
                            end)
                        end
                    end
                end
                applyGroupContentVisibility()

                local targetHeight = groupObj.isCollapsed and groupObj.collapsedHeight or groupObj.expandedHeight
                local targetSize = UDim2.new(0, groupWidth, 0, targetHeight)
                updateCollapseButtonVisuals(instant)
                if groupObj._collapseTween then
                    pcall(function()
                        groupObj._collapseTween:Cancel()
                    end)
                    groupObj._collapseTween = nil
                end
                if instant then
                    groupObj.mainFrame.Size = targetSize
                    relayoutGroupsYay()
                else
                    local expectedCollapsedState = groupObj.isCollapsed
                    groupObj._collapseTween = smoothMoveGoWoosh(groupObj.mainFrame, {
                        Size = targetSize
                    }, 0.24, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
                    relayoutGroupsYay()
                    task.delay(0.24, function()
                        if groupObj.mainFrame and groupObj.mainFrame.Parent and groupObj.isCollapsed == expectedCollapsedState then
                            groupObj.mainFrame.Size = targetSize
                            relayoutGroupsYay()
                        end
                    end)
                end
            end

            function groupObj:Collapse()
                self:SetCollapsed(true, false)
            end

            function groupObj:Expand()
                self:SetCollapsed(false, false)
            end

            groupObj.collapseArrowButton.MouseButton1Click:Connect(function()
                groupObj:SetCollapsed(not groupObj.isCollapsed, false)
            end)
            groupObj.collapseArrowButton.MouseEnter:Connect(function()
                collapseButtonHovered = true
                updateCollapseButtonVisuals(false)
            end)
            groupObj.collapseArrowButton.MouseLeave:Connect(function()
                collapseButtonHovered = false
                updateCollapseButtonVisuals(false)
            end)
            updateCollapseButtonVisuals(true)

            function groupObj:AddToggle(toggleConfig)
                toggleConfig = toggleConfig or {}
                toggleConfig.Name = toggleConfig.Name or "Toggle"
                toggleConfig.Default = toggleConfig.Default or false
                toggleConfig.Callback = toggleConfig.Callback or function() end
                toggleConfig.Flag = toggleConfig.Flag or createAutoFlag(toggleConfig.Name)
                addSearchTerm(toggleConfig.Name)
                
                local toggleObj = {}
                toggleObj.value = toggleConfig.Default
                local yPosition = groupObj.elementYPos
                
                toggleObj.labelText = makeThingExist("TextLabel", {
                    FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold),
                    TextColor3 = Color3.fromRGB(124, 124, 124), Text = toggleConfig.Name, BackgroundTransparency = 1,
                    Position = UDim2.new(0, 10, 0, yPosition), TextSize = 14.6 * mobileScaleFactor,
                    Size = UDim2.new(0, 195 * mobileScaleFactor, 0, 20 * mobileScaleFactor),
                    TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
                    Parent = groupObj.mainFrame
                })
                
                toggleObj.switchFrame = makeThingExist("Frame", {
                    BackgroundColor3 = toggleObj.value and groupObj.Library.config.AccentColor or Color3.fromRGB(32, 32, 32),
                    Position = UDim2.new(1, -44 * mobileScaleFactor, 0, yPosition),
                    Size = UDim2.new(0, 36 * mobileScaleFactor, 0, 22 * mobileScaleFactor), Parent = groupObj.mainFrame
                })
                makeThingExist("UICorner", {CornerRadius = UDim.new(1, 0), Parent = toggleObj.switchFrame})
                groupObj.Library:_RegisterSnowFrostTarget(toggleObj.switchFrame, {
                    Compact = true,
                    Weight = 0.44,
                    CatchInsetX = 4 * mobileScaleFactor,
                    MaxSpecks = 1,
                    MaxPile = 0.34
                })
                
                toggleObj.circleFrame = makeThingExist("Frame", {
                    BackgroundColor3 = toggleObj.value and Color3.new(1, 1, 1) or Color3.fromRGB(75, 75, 75),
                    Position = toggleObj.value and UDim2.new(0.462, 0, 0.143, 0) or UDim2.new(0.0104, 0, 0.143, 0),
                    Size = UDim2.new(0, 16 * mobileScaleFactor, 0, 16 * mobileScaleFactor), Parent = toggleObj.switchFrame
                })
                makeThingExist("UICorner", {CornerRadius = UDim.new(1, 0), Parent = toggleObj.circleFrame})
                
                local toggleClickButton = makeThingExist("TextButton", {Text = "", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0), Parent = toggleObj.switchFrame})
                local toggleSearchEntry = registerSearchEntry(toggleConfig.Name, yPosition, toggleObj.switchFrame, {
                    toggleConfig.Name,
                    toggleConfig.Flag,
                    "toggle",
                    "switch",
                    "boolean"
                }, {
                    toggleObj.value and "enabled" or "disabled"
                }, 148)
                
                function toggleObj:Set(value, silent)
                    toggleObj.value = value == true
                    if toggleSearchEntry then
                        toggleSearchEntry:SetDynamicTerms({
                            toggleObj.value and "enabled" or "disabled"
                        })
                    end
                    if toggleObj.value then
                        smoothMoveGoWoosh(toggleObj.switchFrame, {BackgroundColor3 = groupObj.Library.config.AccentColor}, 0.2)
                        smoothMoveGoWoosh(toggleObj.circleFrame, {Position = UDim2.new(0.462, 0, 0.143, 0), BackgroundColor3 = Color3.new(1, 1, 1)}, 0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
                    else
                        smoothMoveGoWoosh(toggleObj.switchFrame, {BackgroundColor3 = Color3.fromRGB(32, 32, 32)}, 0.2)
                        smoothMoveGoWoosh(toggleObj.circleFrame, {Position = UDim2.new(0.0104, 0, 0.143, 0), BackgroundColor3 = Color3.fromRGB(75, 75, 75)}, 0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
                    end
                    groupObj.Library:_ShakeSnowOffTarget(toggleObj.switchFrame, 0.16)
                    if not silent then
                        toggleConfig.Callback(toggleObj.value)
                    end
                end

                function toggleObj:Get()
                    return toggleObj.value
                end
                
                toggleClickButton.MouseButton1Click:Connect(function() toggleObj:Set(not toggleObj.value, false) end)
                groupObj.Library:RegisterControl(toggleConfig.Flag, function()
                    return toggleObj:Get()
                end, function(value)
                    toggleObj:Set(value == true, true)
                end)
                
                groupObj.elementYPos = groupObj.elementYPos + 28 * mobileScaleFactor
                updateGroupSizeYay()
                table.insert(groupObj.elementsInGroup, toggleObj)
                return toggleObj
            end

            function groupObj:AddSlider(sliderConfig)
                sliderConfig = sliderConfig or {}
                sliderConfig.Name = sliderConfig.Name or "Slider"
                sliderConfig.Min = tonumber(sliderConfig.Min) or 0
                sliderConfig.Max = tonumber(sliderConfig.Max) or 100
                if sliderConfig.Max < sliderConfig.Min then
                    sliderConfig.Min, sliderConfig.Max = sliderConfig.Max, sliderConfig.Min
                end
                sliderConfig.Default = tonumber(sliderConfig.Default)
                if sliderConfig.Default == nil then
                    sliderConfig.Default = sliderConfig.Min
                end
                sliderConfig.Increment = math.abs(tonumber(sliderConfig.Increment) or 1)
                if sliderConfig.Increment < 1e-6 then
                    sliderConfig.Increment = 1
                end
                sliderConfig.Suffix = tostring(sliderConfig.Suffix or "")
                sliderConfig.ShowMax = sliderConfig.ShowMax == true
                sliderConfig.Callback = sliderConfig.Callback or function() end
                sliderConfig.Flag = sliderConfig.Flag or createAutoFlag(sliderConfig.Name)
                addSearchTerm(sliderConfig.Name)
                
                local sliderPrecision = resolveSliderPrecision(sliderConfig.Min, sliderConfig.Max, sliderConfig.Increment, sliderConfig.Default)
                local sliderRange = sliderConfig.Max - sliderConfig.Min
                local function getSliderPercentage(value)
                    if sliderRange <= 0 then
                        return 0
                    end
                    return math.clamp((value - sliderConfig.Min) / sliderRange, 0, 1)
                end
                local function formatDisplayValue(value)
                    local text = formatSliderValue(value, sliderPrecision) .. sliderConfig.Suffix
                    if sliderConfig.ShowMax then
                        return text .. " / " .. formatSliderValue(sliderConfig.Max, sliderPrecision) .. sliderConfig.Suffix
                    end
                    return text
                end
                
                local sliderObj = {}
                sliderObj.value = normalizeSliderValue(sliderConfig.Default, sliderConfig.Min, sliderConfig.Max, sliderConfig.Increment, sliderPrecision)
                local yPosition = groupObj.elementYPos
                local sliderWidth = 240 * mobileScaleFactor
                local valueLabelWidth = 72 * mobileScaleFactor
                local sliderHitHeight = 20 * mobileScaleFactor
                local sliderTrackHeight = 8 * mobileScaleFactor
                local sliderKnobWidth = 9 * mobileScaleFactor
                local sliderKnobHeight = 18 * mobileScaleFactor
                local sliderKnobHalfWidth = sliderKnobWidth * 0.5
                
                sliderObj.labelText = makeThingExist("TextLabel", {
                    FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold),
                    TextColor3 = Color3.fromRGB(118, 118, 130), Text = sliderConfig.Name, BackgroundTransparency = 1,
                    Position = UDim2.new(0, 10, 0, yPosition), TextSize = 14.2 * mobileScaleFactor,
                    Size = UDim2.new(0, sliderWidth - valueLabelWidth - 10 * mobileScaleFactor, 0, 19 * mobileScaleFactor),
                    TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
                    Parent = groupObj.mainFrame
                })
                
                sliderObj.backgroundFrame = makeThingExist("Frame", {
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 10, 0, yPosition + 20 * mobileScaleFactor),
                    Size = UDim2.new(0, sliderWidth, 0, sliderHitHeight),
                    Parent = groupObj.mainFrame
                })

                sliderObj.trackFrame = makeThingExist("Frame", {
                    BackgroundColor3 = Color3.fromRGB(43, 43, 51),
                    BorderSizePixel = 0,
                    Position = UDim2.new(0, 0, 0.5, -sliderTrackHeight * 0.5),
                    Size = UDim2.new(0, sliderWidth, 0, sliderTrackHeight),
                    Parent = sliderObj.backgroundFrame
                })
                makeThingExist("UICorner", {CornerRadius = UDim.new(1, 0), Parent = sliderObj.trackFrame})
                groupObj.Library:_RegisterSnowFrostTarget(sliderObj.trackFrame, {
                    Compact = true,
                    Weight = 0.42,
                    CatchInsetX = 6 * mobileScaleFactor,
                    MaxSpecks = 2,
                    MaxPile = 0.38
                })

                local percentage = getSliderPercentage(sliderObj.value)
                sliderObj.fillFrame = makeThingExist("Frame", {
                    BackgroundColor3 = groupObj.Library.config.AccentColor,
                    BorderSizePixel = 0,
                    Size = UDim2.new(0, sliderWidth * percentage, 1, 0),
                    Parent = sliderObj.trackFrame
                })
                makeThingExist("UICorner", {CornerRadius = UDim.new(1, 0), Parent = sliderObj.fillFrame})

                sliderObj.knobFrame = makeThingExist("Frame", {
                    BackgroundColor3 = Color3.fromRGB(244, 244, 248),
                    BorderSizePixel = 0,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.new(0, math.clamp(sliderWidth * percentage, sliderKnobHalfWidth, sliderWidth - sliderKnobHalfWidth), 0.5, 0),
                    Size = UDim2.new(0, sliderKnobWidth, 0, sliderKnobHeight),
                    ZIndex = 2,
                    Parent = sliderObj.backgroundFrame
                })
                makeThingExist("UICorner", {CornerRadius = UDim.new(0, 2 * mobileScaleFactor), Parent = sliderObj.knobFrame})
                makeThingExist("UIStroke", {
                    Color = Color3.fromRGB(196, 196, 204),
                    Thickness = 1,
                    Parent = sliderObj.knobFrame
                })
                
                sliderObj.valueLabelText = makeThingExist("TextLabel", {
                    FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold),
                    TextColor3 = Color3.fromRGB(184, 184, 194), Text = formatDisplayValue(sliderObj.value),
                    BackgroundTransparency = 1, Position = UDim2.new(1, -valueLabelWidth - 10 * mobileScaleFactor, 0, yPosition),
                    TextSize = 14.2 * mobileScaleFactor, Size = UDim2.new(0, valueLabelWidth, 0, 19 * mobileScaleFactor),
                    TextXAlignment = Enum.TextXAlignment.Right, Parent = groupObj.mainFrame
                })
                
                local sliderClickButton = makeThingExist("TextButton", {Text = "", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0), Parent = sliderObj.backgroundFrame})
                local sliderSearchEntry = registerSearchEntry(sliderConfig.Name, yPosition, sliderObj.trackFrame, {
                    sliderConfig.Name,
                    sliderConfig.Flag,
                    "slider",
                    tostring(sliderConfig.Min),
                    tostring(sliderConfig.Max),
                    sliderConfig.Suffix
                }, {
                    formatDisplayValue(sliderObj.value)
                }, 150)

                local function updateSliderVisuals(animate)
                    local currentPercentage = getSliderPercentage(sliderObj.value)
                    local fillTarget = {Size = UDim2.new(0, sliderWidth * currentPercentage, 1, 0)}
                    local knobTarget = {
                        Position = UDim2.new(0, math.clamp(sliderWidth * currentPercentage, sliderKnobHalfWidth, sliderWidth - sliderKnobHalfWidth), 0.5, 0)
                    }
                    if animate then
                        smoothMoveGoWoosh(sliderObj.fillFrame, fillTarget, 0.12)
                        smoothMoveGoWoosh(sliderObj.knobFrame, knobTarget, 0.12, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
                    else
                        sliderObj.fillFrame.Size = fillTarget.Size
                        sliderObj.knobFrame.Position = knobTarget.Position
                    end
                    sliderObj.valueLabelText.Text = formatDisplayValue(sliderObj.value)
                end

                function sliderObj:Set(value, instant, silent)
                    value = normalizeSliderValue(value, sliderConfig.Min, sliderConfig.Max, sliderConfig.Increment, sliderPrecision)
                    sliderObj.value = value
                    if sliderSearchEntry then
                        sliderSearchEntry:SetDynamicTerms({
                            formatDisplayValue(sliderObj.value)
                        })
                    end
                    updateSliderVisuals(instant ~= true)
                    groupObj.Library:_ShakeSnowOffTarget(sliderObj.trackFrame, instant == true and 0.08 or 0.12)
                    if not silent then
                        sliderConfig.Callback(value)
                    end
                end

                function sliderObj:Get()
                    return sliderObj.value
                end
                
                local isDraggingSlider = false
                local activeSliderInput = nil
                local function setSliderFromInput(input, instant)
                    if not input then
                        return
                    end
                    local percentageNow = math.clamp((input.Position.X - sliderObj.backgroundFrame.AbsolutePosition.X) / math.max(1, sliderObj.backgroundFrame.AbsoluteSize.X), 0, 1)
                    local value = sliderConfig.Min + sliderRange * percentageNow
                    sliderObj:Set(value, instant, false)
                end
                sliderClickButton.InputBegan:Connect(function(input)
                    local isMouse = input.UserInputType == Enum.UserInputType.MouseButton1
                    local isTouch = input.UserInputType == Enum.UserInputType.Touch
                    if not isMouse and not isTouch then
                        return
                    end
                    isDraggingSlider = true
                    activeSliderInput = isTouch and input or nil
                    setSliderFromInput(input, true)
                end)
                groupObj.Library:_TrackConnection(thisInputServiceGoesHard.InputEnded:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 or (input.UserInputType == Enum.UserInputType.Touch and (activeSliderInput == nil or input == activeSliderInput)) then
                        isDraggingSlider = false
                        activeSliderInput = nil
                    end
                end))
                groupObj.Library:_TrackConnection(thisInputServiceGoesHard.InputChanged:Connect(function(input)
                    if isDraggingSlider and (input.UserInputType == Enum.UserInputType.MouseMovement or (input.UserInputType == Enum.UserInputType.Touch and (activeSliderInput == nil or input == activeSliderInput))) then
                        setSliderFromInput(input, true)
                    end
                end))

                updateSliderVisuals(false)
                groupObj.Library:RegisterControl(sliderConfig.Flag, function()
                    return sliderObj:Get()
                end, function(value)
                    sliderObj:Set(tonumber(value) or sliderConfig.Min, true, true)
                end)
                groupObj.elementYPos = groupObj.elementYPos + 44 * mobileScaleFactor
                updateGroupSizeYay()
                table.insert(groupObj.elementsInGroup, sliderObj)
                return sliderObj
            end

            function groupObj:AddButton(buttonConfig)
                buttonConfig = buttonConfig or {}
                buttonConfig.Name = buttonConfig.Name or "Button"
                buttonConfig.Icon = buttonConfig.Icon
                buttonConfig.Locked = buttonConfig.Locked or false
                buttonConfig.Callback = buttonConfig.Callback or function() end
                addSearchTerm(buttonConfig.Name)
                
                local buttonObj = {}
                buttonObj.isLocked = buttonConfig.Locked
                local yPosition = groupObj.elementYPos
                local buttonWidth = 238 * mobileScaleFactor
                
                buttonObj.mainFrame = makeThingExist("Frame", {
                    BackgroundColor3 = buttonObj.isLocked and Color3.fromRGB(24, 24, 24) or Color3.fromRGB(32, 32, 32),
                    Position = UDim2.new(0, 10, 0, yPosition),
                    Size = UDim2.new(0, buttonWidth, 0, 28 * mobileScaleFactor), Parent = groupObj.mainFrame
                })
                makeThingExist("UICorner", {CornerRadius = UDim.new(0, 6), Parent = buttonObj.mainFrame})
                groupObj.Library:_RegisterSnowFrostTarget(buttonObj.mainFrame, {
                    Compact = true,
                    Weight = 0.28,
                    CatchInsetX = 7 * mobileScaleFactor,
                    MaxSpecks = 1,
                    MaxPile = 0.4
                })
                
                local buttonStrokeThing = makeThingExist("UIStroke", {Color = buttonObj.isLocked and Color3.fromRGB(32, 32, 32) or Color3.fromRGB(48, 48, 48), Parent = buttonObj.mainFrame})
                makeThingExist("UIGradient", {
                    Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1,1,1)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(150,150,150)), ColorSequenceKeypoint.new(1, Color3.new(1,1,1))}),
                    Rotation = 260, Parent = buttonStrokeThing
                })
                
                local textXPos = 8
                if buttonConfig.Icon then
                    makeThingExist("ImageLabel", {
                        ImageColor3 = buttonObj.isLocked and Color3.fromRGB(50, 50, 50) or Color3.fromRGB(125, 125, 125),
                        Image = buttonConfig.Icon, BackgroundTransparency = 1,
                        Position = UDim2.new(0, 8, 0.5, -8 * mobileScaleFactor),
                        Size = UDim2.new(0, 16 * mobileScaleFactor, 0, 16 * mobileScaleFactor), Parent = buttonObj.mainFrame
                    })
                    textXPos = 30
                end
                
                buttonObj.labelText = makeThingExist("TextLabel", {
                    FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold),
                    TextColor3 = buttonObj.isLocked and Color3.fromRGB(46, 46, 46) or Color3.fromRGB(120, 120, 120),
                    Text = buttonConfig.Name .. (buttonObj.isLocked and " (locked)" or ""), BackgroundTransparency = 1,
                    Position = UDim2.new(0, textXPos * mobileScaleFactor, 0, 0), TextSize = 14 * mobileScaleFactor,
                    Size = UDim2.new(1, -textXPos * mobileScaleFactor - 10, 1, 0),
                    TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
                    Parent = buttonObj.mainFrame
                })
                
                local buttonClickButton = makeThingExist("TextButton", {Text = "", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0), Parent = buttonObj.mainFrame})
                registerSearchEntry(buttonConfig.Name, yPosition, buttonObj.mainFrame, {
                    buttonConfig.Name,
                    "button",
                    "action",
                    buttonObj.isLocked and "locked" or "click"
                }, nil, 136)
                buttonClickButton.MouseButton1Click:Connect(function()
                    if not buttonObj.isLocked then
                        groupObj.Library:_ShakeSnowOffTarget(buttonObj.mainFrame, 0.16)
                        buttonConfig.Callback()
                    end
                end)
                buttonClickButton.MouseEnter:Connect(function() if not buttonObj.isLocked then smoothMoveGoWoosh(buttonObj.mainFrame, {BackgroundColor3 = Color3.fromRGB(40, 40, 40)}, 0.2) end end)
                buttonClickButton.MouseLeave:Connect(function() if not buttonObj.isLocked then smoothMoveGoWoosh(buttonObj.mainFrame, {BackgroundColor3 = Color3.fromRGB(32, 32, 32)}, 0.2) end end)
                
                groupObj.elementYPos = groupObj.elementYPos + 35 * mobileScaleFactor
                updateGroupSizeYay()
                table.insert(groupObj.elementsInGroup, buttonObj)
                return buttonObj
            end

            function groupObj:AddKeybind(keybindConfig)
                keybindConfig = keybindConfig or {}
                keybindConfig.Name = keybindConfig.Name or "Keybind"
                keybindConfig.Default = keybindConfig.Default or Enum.KeyCode.Unknown
                keybindConfig.Callback = keybindConfig.Callback or function() end
                keybindConfig.ChangedCallback = keybindConfig.ChangedCallback or function() end
                keybindConfig.ModeChangedCallback = keybindConfig.ModeChangedCallback or function() end
                keybindConfig.Mode = tostring(keybindConfig.Mode or "Toggle")
                keybindConfig.Flag = keybindConfig.Flag or createAutoFlag(keybindConfig.Name)
                keybindConfig.ModeFlag = keybindConfig.ModeFlag or createAutoFlag(keybindConfig.Name .. ".Mode")
                addSearchTerm(keybindConfig.Name)
                addSearchTerm("hold")
                addSearchTerm("toggle")
                
                local keybindObj = {}
                keybindObj.value = keybindConfig.Default
                keybindObj.mode = string.lower(keybindConfig.Mode) == "hold" and "Hold" or "Toggle"
                keybindObj.isListening = false
                keybindObj.holdActive = false
                local yPosition = groupObj.elementYPos
                
                keybindObj.labelText = makeThingExist("TextLabel", {
                    FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold),
                    TextColor3 = Color3.fromRGB(124, 124, 124), Text = keybindConfig.Name, BackgroundTransparency = 1,
                    Position = UDim2.new(0, 10, 0, yPosition), TextSize = 14.6 * mobileScaleFactor,
                    Size = UDim2.new(0, 145 * mobileScaleFactor, 0, 20 * mobileScaleFactor),
                    TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
                    Parent = groupObj.mainFrame
                })
                
                local function normalizeMode(modeValue)
                    return string.lower(tostring(modeValue or "toggle")) == "hold" and "Hold" or "Toggle"
                end
                
                local function getKeyText()
                    return keybindObj.value == Enum.KeyCode.Unknown and "None" or keybindObj.value.Name
                end
                
                local keyText = getKeyText()
                local keyWidth = math.max(48 * mobileScaleFactor, howWideIsThisText(keyText, 12 * mobileScaleFactor) + 30 * mobileScaleFactor)
                
                keybindObj.buttonFrame = makeThingExist("Frame", {
                    BackgroundColor3 = Color3.fromRGB(32, 32, 32), Position = UDim2.new(1, -keyWidth - 10, 0, yPosition),
                    Size = UDim2.new(0, keyWidth, 0, 22 * mobileScaleFactor), Active = true, Parent = groupObj.mainFrame
                })
                makeThingExist("UICorner", {CornerRadius = UDim.new(1, 0), Parent = keybindObj.buttonFrame})
                groupObj.Library:_RegisterSnowFrostTarget(keybindObj.buttonFrame, {
                    Compact = true,
                    Weight = 0.34,
                    CatchInsetX = 6 * mobileScaleFactor,
                    MaxSpecks = 1,
                    MaxPile = 0.42
                })
                
                local keybindStrokeThing = makeThingExist("UIStroke", {Color = Color3.fromRGB(40, 40, 40), Parent = keybindObj.buttonFrame})
                makeThingExist("UIGradient", {
                    Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.new(1,1,1)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(150,150,150)), ColorSequenceKeypoint.new(1, Color3.new(1,1,1))}),
                    Rotation = 260, Parent = keybindStrokeThing
                })
                
                keybindObj.keyLabelText = makeThingExist("TextLabel", {
                    FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold),
                    TextColor3 = Color3.fromRGB(113, 113, 113), Text = keyText, BackgroundTransparency = 1,
                    Position = UDim2.new(0, 2, 0, 0), TextSize = 12.8 * mobileScaleFactor,
                    Size = UDim2.new(1, -24 * mobileScaleFactor, 1, 0), TextXAlignment = Enum.TextXAlignment.Left,
                    Parent = keybindObj.buttonFrame
                })
                makeThingExist("UIPadding", {PaddingLeft = UDim.new(0, 2), Parent = keybindObj.keyLabelText})
                
                keybindObj.keyboardIconImg = makeThingExist("ImageLabel", {
                    ImageColor3 = Color3.fromRGB(76, 76, 76), Image = "rbxassetid://10723416765", BackgroundTransparency = 1,
                    Position = UDim2.new(1, -18 * mobileScaleFactor, 0.5, -7.5 * mobileScaleFactor),
                    Size = UDim2.new(0, 15 * mobileScaleFactor, 0, 15 * mobileScaleFactor), Parent = keybindObj.buttonFrame
                })
                
                local keybindClickButton = makeThingExist("TextButton", {Text = "", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0), Active = true, Parent = keybindObj.buttonFrame})
                local keybindSearchEntry = registerSearchEntry(keybindConfig.Name, yPosition, keybindObj.buttonFrame, {
                    keybindConfig.Name,
                    keybindConfig.Flag,
                    keybindConfig.ModeFlag,
                    "keybind",
                    "hotkey",
                    "bind",
                    "hold",
                    "toggle"
                }, {
                    getKeyText(),
                    keybindObj.mode
                }, 154)
                local function refreshKeybindSearchEntry()
                    if keybindSearchEntry then
                        keybindSearchEntry:SetDynamicTerms({
                            getKeyText(),
                            keybindObj.mode
                        })
                    end
                end
                
                local modeMenuWidth = 120 * mobileScaleFactor
                local modeMenuHeight = 78 * mobileScaleFactor
                local modeMenuPositionConn = nil
                local modeMenuOutsideConn = nil
                keybindObj.isModeMenuOpen = false
                
                keybindObj.modeMenuFrame = makeThingExist("Frame", {
                    BackgroundColor3 = Color3.fromRGB(16, 16, 16),
                    Size = UDim2.new(0, modeMenuWidth, 0, 0),
                    ClipsDescendants = true,
                    Visible = false,
                    ZIndex = 9999,
                    Parent = groupObj.Library.dropdownHolderRef
                })
                makeThingExist("UICorner", {CornerRadius = UDim.new(0, 7), Parent = keybindObj.modeMenuFrame})
                makeThingExist("UIStroke", {Color = Color3.fromRGB(40, 40, 40), Parent = keybindObj.modeMenuFrame})
                
                makeThingExist("TextLabel", {
                    FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold),
                    Text = "Keybind Mode",
                    TextColor3 = Color3.new(1, 1, 1),
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 8, 0, 5 * mobileScaleFactor),
                    Size = UDim2.new(1, -16, 0, 16 * mobileScaleFactor),
                    TextSize = 12 * mobileScaleFactor,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    ZIndex = 10000,
                    Parent = keybindObj.modeMenuFrame
                })
                
                local toggleModeFrame = makeThingExist("Frame", {
                    BackgroundColor3 = Color3.fromRGB(28, 28, 28),
                    Position = UDim2.new(0, 8, 0, 26 * mobileScaleFactor),
                    Size = UDim2.new(1, -16, 0, 20 * mobileScaleFactor),
                    ZIndex = 10000,
                    Parent = keybindObj.modeMenuFrame
                })
                makeThingExist("UICorner", {CornerRadius = UDim.new(0, 5), Parent = toggleModeFrame})
                
                local toggleModeLabel = makeThingExist("TextLabel", {
                    FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold),
                    Text = "Toggle",
                    TextColor3 = Color3.fromRGB(124, 124, 124),
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 1, 0),
                    TextSize = 12 * mobileScaleFactor,
                    ZIndex = 10001,
                    Parent = toggleModeFrame
                })
                
                local holdModeFrame = makeThingExist("Frame", {
                    BackgroundColor3 = Color3.fromRGB(28, 28, 28),
                    Position = UDim2.new(0, 8, 0, 50 * mobileScaleFactor),
                    Size = UDim2.new(1, -16, 0, 20 * mobileScaleFactor),
                    ZIndex = 10000,
                    Parent = keybindObj.modeMenuFrame
                })
                makeThingExist("UICorner", {CornerRadius = UDim.new(0, 5), Parent = holdModeFrame})
                
                local holdModeLabel = makeThingExist("TextLabel", {
                    FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold),
                    Text = "Hold",
                    TextColor3 = Color3.fromRGB(124, 124, 124),
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 1, 0),
                    TextSize = 12 * mobileScaleFactor,
                    ZIndex = 10001,
                    Parent = holdModeFrame
                })
                
                local toggleModeClickButton = makeThingExist("TextButton", {
                    Text = "",
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 1, 0),
                    ZIndex = 10002,
                    Parent = toggleModeFrame
                })
                
                local holdModeClickButton = makeThingExist("TextButton", {
                    Text = "",
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 1, 0),
                    ZIndex = 10002,
                    Parent = holdModeFrame
                })
                
                local function updateKeybindSizeYay(text)
                    local newWidth = math.max(48 * mobileScaleFactor, howWideIsThisText(text, 12 * mobileScaleFactor) + 30 * mobileScaleFactor)
                    smoothMoveGoWoosh(keybindObj.buttonFrame, {Size = UDim2.new(0, newWidth, 0, 22 * mobileScaleFactor), Position = UDim2.new(1, -newWidth - 10, 0, yPosition)}, 0.15)
                end
                
                local function updateModeVisuals()
                    local selectedBg = groupObj.Library.config.AccentColor:Lerp(Color3.fromRGB(16, 16, 16), 0.45)
                    local idleBg = Color3.fromRGB(28, 28, 28)
                    local selectedText = Color3.new(1, 1, 1)
                    local idleText = Color3.fromRGB(124, 124, 124)
                    local isToggleSelected = keybindObj.mode == "Toggle"
                    
                    smoothMoveGoWoosh(toggleModeFrame, {BackgroundColor3 = isToggleSelected and selectedBg or idleBg}, 0.12)
                    smoothMoveGoWoosh(toggleModeLabel, {TextColor3 = isToggleSelected and selectedText or idleText}, 0.12)
                    smoothMoveGoWoosh(holdModeFrame, {BackgroundColor3 = isToggleSelected and idleBg or selectedBg}, 0.12)
                    smoothMoveGoWoosh(holdModeLabel, {TextColor3 = isToggleSelected and idleText or selectedText}, 0.12)
                end
                
                local function updateModeMenuPositionYay()
                    local buttonAbsPos = keybindObj.buttonFrame.AbsolutePosition
                    local buttonAbsSize = keybindObj.buttonFrame.AbsoluteSize
                    keybindObj.modeMenuFrame.Position = UDim2.new(0, buttonAbsPos.X + buttonAbsSize.X - modeMenuWidth, 0, buttonAbsPos.Y + buttonAbsSize.Y + 5)
                end
                
                local function closeModeMenu(isInstant)
                    keybindObj.isModeMenuOpen = false
                    if modeMenuPositionConn then
                        modeMenuPositionConn()
                        modeMenuPositionConn = nil
                    end
                    if modeMenuOutsideConn then
                        modeMenuOutsideConn:Disconnect()
                        modeMenuOutsideConn = nil
                    end
                    if isInstant then
                        keybindObj.modeMenuFrame.Size = UDim2.new(0, modeMenuWidth, 0, 0)
                        keybindObj.modeMenuFrame.Visible = false
                        return
                    end
                    smoothMoveGoWoosh(keybindObj.modeMenuFrame, {Size = UDim2.new(0, modeMenuWidth, 0, 0)}, 0.18, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
                    task.delay(0.18, function()
                        if keybindObj.modeMenuFrame and keybindObj.modeMenuFrame.Parent and not keybindObj.isModeMenuOpen then
                            keybindObj.modeMenuFrame.Visible = false
                        end
                    end)
                end
                
                local function openModeMenu()
                    if keybindObj.isListening then return end
                    keybindObj.isModeMenuOpen = true
                    updateModeVisuals()
                    updateModeMenuPositionYay()
                    keybindObj.modeMenuFrame.Visible = true
                    smoothMoveGoWoosh(keybindObj.modeMenuFrame, {Size = UDim2.new(0, modeMenuWidth, 0, modeMenuHeight)}, 0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
                    
                    if modeMenuPositionConn then modeMenuPositionConn() end
                    modeMenuPositionConn = startFloatingPositionTracker(groupObj.Library, keybindObj.buttonFrame, function()
                        if keybindObj.isModeMenuOpen then
                            updateModeMenuPositionYay()
                        end
                    end)
                    
                    if modeMenuOutsideConn then modeMenuOutsideConn:Disconnect() end
                    modeMenuOutsideConn = groupObj.Library:_TrackConnection(thisInputServiceGoesHard.InputBegan:Connect(function(input)
                        if not keybindObj.isModeMenuOpen then return end
                        local isPress = input.UserInputType == Enum.UserInputType.MouseButton1
                            or input.UserInputType == Enum.UserInputType.MouseButton2
                            or input.UserInputType == Enum.UserInputType.Touch
                        if not isPress then return end
                        
                        local mousePos = input.Position
                        local menuPos = keybindObj.modeMenuFrame.AbsolutePosition
                        local menuSize = keybindObj.modeMenuFrame.AbsoluteSize
                        local buttonPos = keybindObj.buttonFrame.AbsolutePosition
                        local buttonSize = keybindObj.buttonFrame.AbsoluteSize
                        
                        local insideMenu = mousePos.X >= menuPos.X and mousePos.X <= (menuPos.X + menuSize.X)
                            and mousePos.Y >= menuPos.Y and mousePos.Y <= (menuPos.Y + menuSize.Y)
                        local insideButton = mousePos.X >= buttonPos.X and mousePos.X <= (buttonPos.X + buttonSize.X)
                            and mousePos.Y >= buttonPos.Y and mousePos.Y <= (buttonPos.Y + buttonSize.Y)
                        
                        if not insideMenu and not insideButton then
                            closeModeMenu(false)
                        end
                    end))
                end
                
                local function toggleModeMenu()
                    if keybindObj.isModeMenuOpen then
                        closeModeMenu(false)
                    else
                        openModeMenu()
                    end
                end
                
                local function setMode(modeValue, silent)
                    local newMode = normalizeMode(modeValue)
                    if newMode == keybindObj.mode then
                        updateModeVisuals()
                        return
                    end
                    if keybindObj.holdActive then
                        keybindObj.holdActive = false
                        keybindConfig.Callback(false)
                    end
                    keybindObj.mode = newMode
                    refreshKeybindSearchEntry()
                    updateModeVisuals()
                    if not silent then
                        groupObj.Library:_ShakeSnowOffTarget(keybindObj.buttonFrame, 0.1)
                    end
                    if not silent then
                        keybindConfig.ModeChangedCallback(newMode)
                    end
                    if not silent then
                        groupObj.Library:Notify({
                            Title = keybindConfig.Name .. " mode updated",
                            Description = "Now using " .. newMode .. " input",
                            Duration = 2.2,
                            Icon = "rbxassetid://6031075938"
                        })
                    end
                end
                
                function keybindObj:Set(key, silent)
                    if keybindObj.holdActive then
                        keybindObj.holdActive = false
                        keybindConfig.Callback(false)
                    end
                    keybindObj.value = key
                    local newKeyText = getKeyText()
                    keybindObj.keyLabelText.Text = newKeyText
                    refreshKeybindSearchEntry()
                    updateKeybindSizeYay(newKeyText)
                    if not silent then
                        groupObj.Library:_ShakeSnowOffTarget(keybindObj.buttonFrame, 0.12)
                    end
                    if not silent then
                        keybindConfig.ChangedCallback(key)
                    end
                end

                function keybindObj:Get()
                    return keybindObj.value
                end
                
                function keybindObj:SetMode(modeValue, silent)
                    setMode(modeValue, silent)
                end
                
                function keybindObj:GetMode()
                    return keybindObj.mode
                end
                
                function keybindObj:Close()
                    keybindObj.isListening = false
                    if keybindObj.holdActive then
                        keybindObj.holdActive = false
                        keybindConfig.Callback(false)
                    end
                    closeModeMenu(true)
                end
                
                keybindClickButton.MouseButton1Click:Connect(function()
                    closeModeMenu(true)
                    keybindObj.isListening = true
                    keybindObj.keyLabelText.Text = "..."
                    updateKeybindSizeYay("...")
                    groupObj.Library:_ShakeSnowOffTarget(keybindObj.buttonFrame, 0.08)
                    smoothMoveGoWoosh(keybindObj.buttonFrame, {BackgroundColor3 = Color3.fromRGB(48, 48, 48)}, 0.2)
                end)
                
                local modeMenuToggleDebounceAt = 0
                local function toggleModeMenuFromRightClick()
                    if keybindObj.isListening then
                        return
                    end
                    local now = os.clock()
                    if now - modeMenuToggleDebounceAt < 0.12 then
                        return
                    end
                    modeMenuToggleDebounceAt = now
                    toggleModeMenu()
                end
                
                keybindClickButton.MouseButton2Click:Connect(toggleModeMenuFromRightClick)
                keybindClickButton.InputBegan:Connect(function(input)
                    if input.UserInputType ~= Enum.UserInputType.MouseButton2 then
                        return
                    end
                    toggleModeMenuFromRightClick()
                end)
                
                toggleModeClickButton.MouseButton1Click:Connect(function()
                    setMode("Toggle", false)
                    closeModeMenu(false)
                end)
                
                holdModeClickButton.MouseButton1Click:Connect(function()
                    setMode("Hold", false)
                    closeModeMenu(false)
                end)
                
                groupObj.Library:_TrackConnection(thisInputServiceGoesHard.InputBegan:Connect(function(input, gameProcessed)
                    if keybindObj.isListening then
                        if input.UserInputType == Enum.UserInputType.Keyboard then
                            keybindObj.isListening = false
                            local pickedKey = input.KeyCode
                            if pickedKey == Enum.KeyCode.Backspace or pickedKey == Enum.KeyCode.Delete then
                                pickedKey = Enum.KeyCode.Unknown
                            end
                            keybindObj:Set(pickedKey, false)
                            smoothMoveGoWoosh(keybindObj.buttonFrame, {BackgroundColor3 = Color3.fromRGB(32, 32, 32)}, 0.2)
                        end
                    elseif not gameProcessed and input.UserInputType == Enum.UserInputType.Keyboard then
                        if input.KeyCode == keybindObj.value and keybindObj.value ~= Enum.KeyCode.Unknown then
                            if keybindObj.mode == "Hold" then
                                if not keybindObj.holdActive then
                                    keybindObj.holdActive = true
                                    keybindConfig.Callback(true)
                                end
                            else
                                keybindConfig.Callback()
                            end
                        end
                    end
                end))
                
                groupObj.Library:_TrackConnection(thisInputServiceGoesHard.InputEnded:Connect(function(input)
                    if keybindObj.mode == "Hold" and keybindObj.holdActive and input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == keybindObj.value then
                        keybindObj.holdActive = false
                        keybindConfig.Callback(false)
                    end
                end))
                
                keybindClickButton.MouseEnter:Connect(function()
                    if not keybindObj.isListening then smoothMoveGoWoosh(keybindObj.buttonFrame, {BackgroundColor3 = Color3.fromRGB(48, 48, 48)}, 0.2) end
                end)
                keybindClickButton.MouseLeave:Connect(function()
                    if not keybindObj.isListening then smoothMoveGoWoosh(keybindObj.buttonFrame, {BackgroundColor3 = Color3.fromRGB(32, 32, 32)}, 0.2) end
                end)
                
                toggleModeClickButton.MouseEnter:Connect(function()
                    if keybindObj.mode ~= "Toggle" then
                        smoothMoveGoWoosh(toggleModeFrame, {BackgroundColor3 = Color3.fromRGB(42, 42, 42)}, 0.12)
                    end
                end)
                toggleModeClickButton.MouseLeave:Connect(function()
                    updateModeVisuals()
                end)
                holdModeClickButton.MouseEnter:Connect(function()
                    if keybindObj.mode ~= "Hold" then
                        smoothMoveGoWoosh(holdModeFrame, {BackgroundColor3 = Color3.fromRGB(42, 42, 42)}, 0.12)
                    end
                end)
                holdModeClickButton.MouseLeave:Connect(function()
                    updateModeVisuals()
                end)
                
                groupObj.Library:RegisterControl(keybindConfig.Flag, function()
                    return keybindObj:Get()
                end, function(value)
                    if typeof(value) == "EnumItem" and value.EnumType == Enum.KeyCode then
                        keybindObj:Set(value, true)
                    end
                end)
                groupObj.Library:RegisterControl(keybindConfig.ModeFlag, function()
                    return keybindObj:GetMode()
                end, function(value)
                    keybindObj:SetMode(value, true)
                end)
                
                groupObj.elementYPos = groupObj.elementYPos + 28 * mobileScaleFactor
                updateGroupSizeYay()
                table.insert(groupObj.elementsInGroup, keybindObj)
                return keybindObj
            end

            function groupObj:AddKeybindToggle(keybindToggleConfig)
                keybindToggleConfig = keybindToggleConfig or {}
                keybindToggleConfig.Name = keybindToggleConfig.Name or "Keybind Toggle"
                keybindToggleConfig.Default = keybindToggleConfig.Default or Enum.KeyCode.Unknown
                keybindToggleConfig.ToggleDefault = keybindToggleConfig.ToggleDefault or false
                keybindToggleConfig.Callback = keybindToggleConfig.Callback or function() end
                keybindToggleConfig.ToggleCallback = keybindToggleConfig.ToggleCallback or function() end
                keybindToggleConfig.ChangedCallback = keybindToggleConfig.ChangedCallback or function() end
                keybindToggleConfig.Flag = keybindToggleConfig.Flag or createAutoFlag(keybindToggleConfig.Name .. ".Key")
                keybindToggleConfig.ToggleFlag = keybindToggleConfig.ToggleFlag or createAutoFlag(keybindToggleConfig.Name .. ".Enabled")
                addSearchTerm(keybindToggleConfig.Name)
                
                local keybindToggleObj = {}
                keybindToggleObj.keyValue = keybindToggleConfig.Default
                keybindToggleObj.toggleValue = keybindToggleConfig.ToggleDefault
                keybindToggleObj.isListening = false
                local yPosition = groupObj.elementYPos
                
                keybindToggleObj.labelText = makeThingExist("TextLabel", {
                    FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold),
                    TextColor3 = Color3.fromRGB(124, 124, 124), Text = keybindToggleConfig.Name, BackgroundTransparency = 1,
                    Position = UDim2.new(0, 10, 0, yPosition), TextSize = 14.6 * mobileScaleFactor,
                    Size = UDim2.new(0, 115 * mobileScaleFactor, 0, 20 * mobileScaleFactor),
                    TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
                    Parent = groupObj.mainFrame
                })
                
                local keyText = keybindToggleObj.keyValue == Enum.KeyCode.Unknown and "None" or keybindToggleObj.keyValue.Name
                local keyWidth = math.max(48 * mobileScaleFactor, howWideIsThisText(keyText, 12 * mobileScaleFactor) + 30 * mobileScaleFactor)
                
                keybindToggleObj.keybindButtonFrame = makeThingExist("Frame", {
                    BackgroundColor3 = Color3.fromRGB(32, 32, 32), Position = UDim2.new(1, -keyWidth - 10, 0, yPosition),
                    Size = UDim2.new(0, keyWidth, 0, 22 * mobileScaleFactor), Parent = groupObj.mainFrame
                })
                makeThingExist("UICorner", {CornerRadius = UDim.new(1, 0), Parent = keybindToggleObj.keybindButtonFrame})
                groupObj.Library:_RegisterSnowFrostTarget(keybindToggleObj.keybindButtonFrame, {
                    Compact = true,
                    Weight = 0.32,
                    CatchInsetX = 6 * mobileScaleFactor,
                    MaxSpecks = 1,
                    MaxPile = 0.38
                })
                
                local keybindStrokeThing = makeThingExist("UIStroke", {Color = Color3.fromRGB(40, 40, 40), Parent = keybindToggleObj.keybindButtonFrame})
                
                keybindToggleObj.keyLabelText = makeThingExist("TextLabel", {
                    FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold),
                    TextColor3 = Color3.fromRGB(113, 113, 113), Text = keyText, BackgroundTransparency = 1,
                    Position = UDim2.new(0, 6, 0, 0), TextSize = 12.8 * mobileScaleFactor,
                    Size = UDim2.new(1, -24 * mobileScaleFactor, 1, 0), TextXAlignment = Enum.TextXAlignment.Left,
                    Parent = keybindToggleObj.keybindButtonFrame
                })
                
                keybindToggleObj.keyboardIconImg = makeThingExist("ImageLabel", {
                    ImageColor3 = Color3.fromRGB(76, 76, 76), Image = "rbxassetid://10723416765", BackgroundTransparency = 1,
                    Position = UDim2.new(1, -18 * mobileScaleFactor, 0.5, -7.5 * mobileScaleFactor),
                    Size = UDim2.new(0, 15 * mobileScaleFactor, 0, 15 * mobileScaleFactor), Parent = keybindToggleObj.keybindButtonFrame
                })
                
                keybindToggleObj.toggleSwitchFrame = makeThingExist("Frame", {
                    BackgroundColor3 = keybindToggleObj.toggleValue and groupObj.Library.config.AccentColor or Color3.fromRGB(32, 32, 32),
                    Position = UDim2.new(1, -keyWidth - 48 * mobileScaleFactor, 0, yPosition),
                    Size = UDim2.new(0, 36 * mobileScaleFactor, 0, 22 * mobileScaleFactor), Parent = groupObj.mainFrame
                })
                makeThingExist("UICorner", {CornerRadius = UDim.new(1, 0), Parent = keybindToggleObj.toggleSwitchFrame})
                groupObj.Library:_RegisterSnowFrostTarget(keybindToggleObj.toggleSwitchFrame, {
                    Compact = true,
                    Weight = 0.34,
                    CatchInsetX = 4 * mobileScaleFactor,
                    MaxSpecks = 1,
                    MaxPile = 0.34
                })
                
                keybindToggleObj.toggleCircleFrame = makeThingExist("Frame", {
                    BackgroundColor3 = keybindToggleObj.toggleValue and Color3.new(1, 1, 1) or Color3.fromRGB(75, 75, 75),
                    Position = keybindToggleObj.toggleValue and UDim2.new(0.462, 0, 0.143, 0) or UDim2.new(0.0104, 0, 0.143, 0),
                    Size = UDim2.new(0, 16 * mobileScaleFactor, 0, 16 * mobileScaleFactor), Parent = keybindToggleObj.toggleSwitchFrame
                })
                makeThingExist("UICorner", {CornerRadius = UDim.new(1, 0), Parent = keybindToggleObj.toggleCircleFrame})
                
                local toggleClickButton = makeThingExist("TextButton", {Text = "", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0), Parent = keybindToggleObj.toggleSwitchFrame})
                local keybindClickButton = makeThingExist("TextButton", {Text = "", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0), Parent = keybindToggleObj.keybindButtonFrame})
                local keybindToggleSearchEntry = registerSearchEntry(keybindToggleConfig.Name, yPosition, keybindToggleObj.keybindButtonFrame, {
                    keybindToggleConfig.Name,
                    keybindToggleConfig.Flag,
                    keybindToggleConfig.ToggleFlag,
                    "keybind",
                    "toggle",
                    "bind"
                }, {
                    keyText,
                    keybindToggleObj.toggleValue and "enabled" or "disabled"
                }, 152)
                local function refreshKeybindToggleSearchEntry()
                    if keybindToggleSearchEntry then
                        keybindToggleSearchEntry:SetDynamicTerms({
                            keybindToggleObj.keyValue == Enum.KeyCode.Unknown and "None" or keybindToggleObj.keyValue.Name,
                            keybindToggleObj.toggleValue and "enabled" or "disabled"
                        })
                    end
                end
                
                function keybindToggleObj:SetToggle(value, silent)
                    keybindToggleObj.toggleValue = value == true
                    refreshKeybindToggleSearchEntry()
                    if value then
                        smoothMoveGoWoosh(keybindToggleObj.toggleSwitchFrame, {BackgroundColor3 = groupObj.Library.config.AccentColor}, 0.2)
                        smoothMoveGoWoosh(keybindToggleObj.toggleCircleFrame, {Position = UDim2.new(0.462, 0, 0.143, 0), BackgroundColor3 = Color3.new(1, 1, 1)}, 0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
                    else
                        smoothMoveGoWoosh(keybindToggleObj.toggleSwitchFrame, {BackgroundColor3 = Color3.fromRGB(32, 32, 32)}, 0.2)
                        smoothMoveGoWoosh(keybindToggleObj.toggleCircleFrame, {Position = UDim2.new(0.0104, 0, 0.143, 0), BackgroundColor3 = Color3.fromRGB(75, 75, 75)}, 0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
                    end
                    if not silent then
                        groupObj.Library:_ShakeSnowOffTarget(keybindToggleObj.toggleSwitchFrame, 0.14)
                    end
                    if not silent then
                        keybindToggleConfig.ToggleCallback(keybindToggleObj.toggleValue)
                    end
                end
                
                local function updateKeybindSizeYay(text)
                    local newWidth = math.max(48 * mobileScaleFactor, howWideIsThisText(text, 12 * mobileScaleFactor) + 30 * mobileScaleFactor)
                    smoothMoveGoWoosh(keybindToggleObj.keybindButtonFrame, {Size = UDim2.new(0, newWidth, 0, 22 * mobileScaleFactor), Position = UDim2.new(1, -newWidth - 10, 0, yPosition)}, 0.15)
                    smoothMoveGoWoosh(keybindToggleObj.toggleSwitchFrame, {Position = UDim2.new(1, -newWidth - 48 * mobileScaleFactor, 0, yPosition)}, 0.15)
                end
                
                function keybindToggleObj:SetKey(key, silent)
                    keybindToggleObj.keyValue = key
                    local keyText = key == Enum.KeyCode.Unknown and "None" or key.Name
                    keybindToggleObj.keyLabelText.Text = keyText
                    refreshKeybindToggleSearchEntry()
                    updateKeybindSizeYay(keyText)
                    if not silent then
                        groupObj.Library:_ShakeSnowOffTarget(keybindToggleObj.keybindButtonFrame, 0.12)
                    end
                    if not silent then
                        keybindToggleConfig.ChangedCallback(key)
                    end
                end

                function keybindToggleObj:GetKey()
                    return keybindToggleObj.keyValue
                end

                function keybindToggleObj:GetToggle()
                    return keybindToggleObj.toggleValue
                end
                
                toggleClickButton.MouseButton1Click:Connect(function() keybindToggleObj:SetToggle(not keybindToggleObj.toggleValue, false) end)
                keybindClickButton.MouseButton1Click:Connect(function()
                    keybindToggleObj.isListening = true
                    keybindToggleObj.keyLabelText.Text = "..."
                    updateKeybindSizeYay("...")
                    groupObj.Library:_ShakeSnowOffTarget(keybindToggleObj.keybindButtonFrame, 0.08)
                    smoothMoveGoWoosh(keybindToggleObj.keybindButtonFrame, {BackgroundColor3 = Color3.fromRGB(48, 48, 48)}, 0.2)
                end)
                
                groupObj.Library:_TrackConnection(thisInputServiceGoesHard.InputBegan:Connect(function(input, gameProcessed)
                    if keybindToggleObj.isListening then
                        if input.UserInputType == Enum.UserInputType.Keyboard then
                            keybindToggleObj.isListening = false
                            keybindToggleObj:SetKey(input.KeyCode, false)
                            smoothMoveGoWoosh(keybindToggleObj.keybindButtonFrame, {BackgroundColor3 = Color3.fromRGB(32, 32, 32)}, 0.2)
                        end
                    elseif not gameProcessed and input.UserInputType == Enum.UserInputType.Keyboard then
                        if input.KeyCode == keybindToggleObj.keyValue and keybindToggleObj.toggleValue then
                            keybindToggleConfig.Callback()
                        end
                    end
                end))
                
                keybindClickButton.MouseEnter:Connect(function() if not keybindToggleObj.isListening then smoothMoveGoWoosh(keybindToggleObj.keybindButtonFrame, {BackgroundColor3 = Color3.fromRGB(48, 48, 48)}, 0.2) end end)
                keybindClickButton.MouseLeave:Connect(function() if not keybindToggleObj.isListening then smoothMoveGoWoosh(keybindToggleObj.keybindButtonFrame, {BackgroundColor3 = Color3.fromRGB(32, 32, 32)}, 0.2) end end)
                
                groupObj.Library:RegisterControl(keybindToggleConfig.Flag, function()
                    return keybindToggleObj:GetKey()
                end, function(value)
                    if typeof(value) == "EnumItem" and value.EnumType == Enum.KeyCode then
                        keybindToggleObj:SetKey(value, true)
                    end
                end)
                groupObj.Library:RegisterControl(keybindToggleConfig.ToggleFlag, function()
                    return keybindToggleObj:GetToggle()
                end, function(value)
                    keybindToggleObj:SetToggle(value == true, true)
                end)
                groupObj.elementYPos = groupObj.elementYPos + 31 * mobileScaleFactor
                updateGroupSizeYay()
                table.insert(groupObj.elementsInGroup, keybindToggleObj)
                return keybindToggleObj
            end

            function groupObj:AddDropdown(dropdownConfig)
                dropdownConfig = dropdownConfig or {}
                dropdownConfig.Name = dropdownConfig.Name or "Dropdown"
                dropdownConfig.Options = dropdownConfig.Options or {"Option 1", "Option 2", "Option 3"}
                dropdownConfig.OptionsProvider = dropdownConfig.OptionsProvider or dropdownConfig.GetOptions
                local dropdownHasProvider = type(dropdownConfig.OptionsProvider) == "function"
                if dropdownConfig.AutoRefresh == nil then
                    dropdownConfig.AutoRefresh = dropdownHasProvider
                else
                    dropdownConfig.AutoRefresh = dropdownConfig.AutoRefresh == true
                end
                dropdownConfig.RefreshInterval = math.max(tonumber(dropdownConfig.RefreshInterval) or 0.85, 0.35)
                dropdownConfig.Callback = dropdownConfig.Callback or function() end
                dropdownConfig.Flag = dropdownConfig.Flag or createAutoFlag(dropdownConfig.Name)
                local dropdownOptionsSource = dropdownConfig.Options
                if type(dropdownConfig.OptionsProvider) == "function" then
                    local ok, providedOptions = pcall(dropdownConfig.OptionsProvider)
                    if ok and type(providedOptions) == "table" then
                        dropdownOptionsSource = providedOptions
                    end
                end
                dropdownConfig.Options = normalizeDropdownOptions(dropdownOptionsSource)
                dropdownConfig.Default = dropdownConfig.Default or dropdownConfig.Options[1] or "None"
                if not table.find(dropdownConfig.Options, dropdownConfig.Default) then
                    dropdownConfig.Default = dropdownConfig.Options[1] or "None"
                end
                addSearchTerm(dropdownConfig.Name)
                for _, option in ipairs(dropdownConfig.Options) do
                    addSearchTerm(tostring(option))
                end
                
                local dropdownObj = {}
                dropdownObj.value = dropdownConfig.Default
                dropdownObj.isOpen = false
                dropdownObj._optionsSignature = getDropdownOptionsSignature(dropdownOptionsSource)
                if dropdownObj._optionsSignature == "0" then
                    dropdownObj._optionsSignature = getDropdownOptionsSignature(dropdownConfig.Options)
                end
                local yPosition = groupObj.elementYPos
                local displayText = tostring(dropdownObj.value or "None")
                local buttonWidth = 94 * mobileScaleFactor
                local dropdownPopupWidth = math.max(144 * mobileScaleFactor, buttonWidth + 38 * mobileScaleFactor)
                local dropdownOptionRowHeight = 22 * mobileScaleFactor
                
                dropdownObj.labelText = makeThingExist("TextLabel", {
                    FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold),
                    TextColor3 = Color3.fromRGB(124, 124, 124), Text = dropdownConfig.Name, BackgroundTransparency = 1,
                    Position = UDim2.new(0, 10, 0, yPosition), TextSize = 13.8 * mobileScaleFactor,
                    Size = UDim2.new(0, 130 * mobileScaleFactor, 0, 20 * mobileScaleFactor),
                    TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = groupObj.mainFrame
                })
                
                dropdownObj.buttonFrame = makeThingExist("Frame", {
                    BackgroundColor3 = Color3.fromRGB(32, 32, 32), Position = UDim2.new(1, -buttonWidth - 10, 0, yPosition),
                    Size = UDim2.new(0, buttonWidth, 0, 23 * mobileScaleFactor), Parent = groupObj.mainFrame
                })
                makeThingExist("UICorner", {CornerRadius = UDim.new(1, 0), Parent = dropdownObj.buttonFrame})
                groupObj.Library:_RegisterSnowFrostTarget(dropdownObj.buttonFrame, {
                    Compact = true,
                    Weight = 0.3,
                    CatchInsetX = 6 * mobileScaleFactor,
                    MaxSpecks = 1,
                    MaxPile = 0.4
                })
                
                local dropdownStrokeThing = makeThingExist("UIStroke", {Color = Color3.fromRGB(44, 44, 44), Parent = dropdownObj.buttonFrame})
                
                dropdownObj.selectedLabelText = makeThingExist("TextLabel", {
                    FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold),
                    TextColor3 = Color3.fromRGB(84, 84, 84), Text = displayText, BackgroundTransparency = 1,
                    Position = UDim2.new(0, 8, 0, 0), TextSize = 12.8 * mobileScaleFactor,
                    Size = UDim2.new(1, -28 * mobileScaleFactor, 1, 0), TextXAlignment = Enum.TextXAlignment.Left,
                    TextTruncate = Enum.TextTruncate.AtEnd, Parent = dropdownObj.buttonFrame
                })
                
                dropdownObj.arrowImg = makeThingExist("ImageLabel", {
                    ImageColor3 = Color3.fromRGB(80, 80, 80), Image = "rbxassetid://111626678408582", BackgroundTransparency = 1,
                    Position = UDim2.new(1, -20 * mobileScaleFactor, 0.5, -7.5 * mobileScaleFactor),
                    Size = UDim2.new(0, 15 * mobileScaleFactor, 0, 15 * mobileScaleFactor), Parent = dropdownObj.buttonFrame
                })
                
                dropdownObj.optionHolderFrame = makeThingExist("Frame", {
                    BackgroundColor3 = Color3.fromRGB(16, 16, 16), Size = UDim2.new(0, dropdownPopupWidth, 0, 0),
                    ClipsDescendants = true, Visible = false, ZIndex = 9999, Parent = groupObj.Library.dropdownHolderRef
                })
                makeThingExist("UICorner", {CornerRadius = UDim.new(0, 8), Parent = dropdownObj.optionHolderFrame})
                makeThingExist("UIStroke", {Color = Color3.fromRGB(40, 40, 40), Parent = dropdownObj.optionHolderFrame})
                makeThingExist("UIGradient", {
                    Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, Color3.fromRGB(20, 20, 20)),
                        ColorSequenceKeypoint.new(1, Color3.fromRGB(13, 13, 13))
                    }),
                    Rotation = 90,
                    Parent = dropdownObj.optionHolderFrame
                })
                
                makeThingExist("TextLabel", {
                    FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold),
                    TextColor3 = Color3.new(1, 1, 1), Text = dropdownConfig.Name, BackgroundTransparency = 1,
                    Position = UDim2.new(0, 12, 0, 8 * mobileScaleFactor), TextSize = 14 * mobileScaleFactor,
                    Size = UDim2.new(1, -44 * mobileScaleFactor, 0, 20 * mobileScaleFactor), TextXAlignment = Enum.TextXAlignment.Left,
                    TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 10000, Parent = dropdownObj.optionHolderFrame
                })

                local dropdownCloseButton = makeThingExist("TextButton", {
                    FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold),
                    Text = "X", TextColor3 = Color3.fromRGB(170, 170, 170), TextSize = 14 * mobileScaleFactor,
                    BackgroundColor3 = Color3.fromRGB(24, 24, 24), AutoButtonColor = false,
                    Position = UDim2.new(1, -25 * mobileScaleFactor, 0, 5 * mobileScaleFactor),
                    Size = UDim2.new(0, 18 * mobileScaleFactor, 0, 18 * mobileScaleFactor),
                    ZIndex = 10002, Parent = dropdownObj.optionHolderFrame
                })
                makeThingExist("UICorner", {CornerRadius = UDim.new(1, 0), Parent = dropdownCloseButton})
                
                dropdownObj.optionScrollFrame = makeThingExist("ScrollingFrame", {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Position = UDim2.new(0, 0, 0, 30 * mobileScaleFactor),
                    Size = UDim2.new(1, 0, 1, -35 * mobileScaleFactor), ScrollBarThickness = 0,
                    ScrollBarImageColor3 = Color3.fromRGB(80, 80, 80), CanvasSize = UDim2.new(0, 0, 0, 0),
                    ZIndex = 10000, Parent = dropdownObj.optionHolderFrame
                })
                attachNexusUIScrollbar(groupObj.Library, dropdownObj.optionScrollFrame, dropdownObj.optionHolderFrame, {
                    TrackWidth = 7 * mobileScaleFactor,
                    ThumbWidth = 3 * mobileScaleFactor,
                    EdgeInset = 2 * mobileScaleFactor,
                    VerticalInset = 4 * mobileScaleFactor,
                    ZIndex = 10002
                })
                dropdownObj.optionScrollFrame:SetAttribute("NexusDisableSmoothScroll", true)
                --groupObj.Library:EnableSmoothScrolling(dropdownObj.optionScrollFrame, 22)
                
                dropdownObj.optionContainerFrame = makeThingExist("Frame", {
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 8 * mobileScaleFactor, 0, 2 * mobileScaleFactor),
                    Size = UDim2.new(1, -16 * mobileScaleFactor, 0, 0),
                    ZIndex = 10000, Parent = dropdownObj.optionScrollFrame
                })
                
                local maxDropdownHeight = 200 * mobileScaleFactor
                local dropdownPositionUpdateConn = nil
                local dropdownOutsideConn = nil

                local function closeDropdown(isInstant)
                    dropdownObj.isOpen = false
                    if dropdownPositionUpdateConn then
                        dropdownPositionUpdateConn()
                        dropdownPositionUpdateConn = nil
                    end
                    if dropdownOutsideConn then
                        dropdownOutsideConn:Disconnect()
                        dropdownOutsideConn = nil
                    end
                    if isInstant then
                        dropdownObj.optionHolderFrame.Size = UDim2.new(0, dropdownPopupWidth, 0, 0)
                        dropdownObj.optionHolderFrame.Visible = false
                        dropdownObj.arrowImg.Rotation = 0
                        dropdownObj.buttonFrame.BackgroundColor3 = Color3.fromRGB(32, 32, 32)
                        dropdownStrokeThing.Color = Color3.fromRGB(44, 44, 44)
                        return
                    end
                    smoothMoveGoWoosh(dropdownObj.optionHolderFrame, {Size = UDim2.new(0, dropdownPopupWidth, 0, 0)}, 0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
                    smoothMoveGoWoosh(dropdownObj.arrowImg, {Rotation = 0}, 0.2)
                    smoothMoveGoWoosh(dropdownObj.buttonFrame, {BackgroundColor3 = Color3.fromRGB(32, 32, 32)}, 0.18)
                    smoothMoveGoWoosh(dropdownStrokeThing, {Color = Color3.fromRGB(44, 44, 44)}, 0.18)
                    task.delay(0.22, function()
                        if dropdownObj.optionHolderFrame.Parent and not dropdownObj.isOpen then
                            dropdownObj.optionHolderFrame.Visible = false
                        end
                    end)
                end

                dropdownCloseButton.MouseButton1Click:Connect(function()
                    closeDropdown(false)
                end)
                dropdownCloseButton.MouseEnter:Connect(function()
                    smoothMoveGoWoosh(dropdownCloseButton, {BackgroundColor3 = Color3.fromRGB(44, 44, 44), TextColor3 = Color3.fromRGB(220, 220, 220)}, 0.12)
                end)
                dropdownCloseButton.MouseLeave:Connect(function()
                    smoothMoveGoWoosh(dropdownCloseButton, {BackgroundColor3 = Color3.fromRGB(24, 24, 24), TextColor3 = Color3.fromRGB(138, 138, 138)}, 0.12)
                end)
                
                local refreshDropdownSearchEntry
                local function createOptionsYay()
                    for _, child in pairs(dropdownObj.optionContainerFrame:GetChildren()) do
                        if child:IsA("Frame") or child:IsA("TextLabel") or child:IsA("TextButton") then child:Destroy() end
                    end
                    local optY = 0
                    for _, option in ipairs(dropdownConfig.Options) do
                        local isSelected = dropdownObj.value == option
                        local optionFrame = makeThingExist("Frame", {
                            BackgroundColor3 = isSelected and groupObj.Library.config.AccentColor:Lerp(Color3.fromRGB(16, 16, 16), 0.52) or Color3.fromRGB(22, 22, 22),
                            Position = UDim2.new(0, 0, 0, optY),
                            Size = UDim2.new(1, 0, 0, dropdownOptionRowHeight - 2 * mobileScaleFactor),
                            ZIndex = 10001,
                            Parent = dropdownObj.optionContainerFrame
                        })
                        makeThingExist("UICorner", {CornerRadius = UDim.new(0, 6), Parent = optionFrame})
                        local optionLabelText = makeThingExist("TextLabel", {
                            FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold),
                            TextColor3 = isSelected and Color3.new(1, 1, 1) or Color3.fromRGB(124, 124, 124),
                            Text = tostring(option), BackgroundTransparency = 1, Position = UDim2.new(0, 10 * mobileScaleFactor, 0, 0),
                            TextSize = 13.2 * mobileScaleFactor, Size = UDim2.new(1, -20 * mobileScaleFactor, 1, 0),
                            TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
                            ZIndex = 10002, Parent = optionFrame
                        })
                        local optionClickButton = makeThingExist("TextButton", {
                            Text = "", BackgroundTransparency = 1,
                            Size = UDim2.new(1, 0, 1, 0), ZIndex = 10003, Parent = optionFrame
                        })
                        optionClickButton.MouseButton1Click:Connect(function()
                            dropdownObj.value = option
                            closeDropdown(false)
                            local optionText = tostring(option)
                            dropdownObj.selectedLabelText.Text = optionText
                            refreshDropdownSearchEntry()
                            smoothMoveGoWoosh(dropdownObj.buttonFrame, {
                                Size = UDim2.new(0, buttonWidth, 0, 23 * mobileScaleFactor),
                                Position = UDim2.new(1, -buttonWidth - 10, 0, yPosition)
                            }, 0.15)
                            createOptionsYay()
                            groupObj.Library:_ShakeSnowOffTarget(dropdownObj.buttonFrame, 0.12)
                            dropdownConfig.Callback(option)
                        end)
                        optionClickButton.MouseEnter:Connect(function()
                            if dropdownObj.value ~= option then
                                smoothMoveGoWoosh(optionFrame, {BackgroundColor3 = Color3.fromRGB(30, 30, 30)}, 0.12)
                                smoothMoveGoWoosh(optionLabelText, {TextColor3 = Color3.fromRGB(186, 186, 186)}, 0.12)
                            end
                        end)
                        optionClickButton.MouseLeave:Connect(function()
                            if dropdownObj.value ~= option then
                                smoothMoveGoWoosh(optionFrame, {BackgroundColor3 = Color3.fromRGB(22, 22, 22)}, 0.12)
                                smoothMoveGoWoosh(optionLabelText, {TextColor3 = Color3.fromRGB(124, 124, 124)}, 0.12)
                            end
                        end)
                        optY = optY + dropdownOptionRowHeight
                    end
                    dropdownObj.optionContainerFrame.Size = UDim2.new(1, -16 * mobileScaleFactor, 0, optY)
                    dropdownObj.optionScrollFrame.CanvasSize = UDim2.new(0, 0, 0, optY)
                end
                createOptionsYay()
                
                local dropdownClickButton = makeThingExist("TextButton", {Text = "", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0), Parent = dropdownObj.buttonFrame})
                local dropdownSearchEntry = registerSearchEntry(dropdownConfig.Name, yPosition, dropdownObj.buttonFrame, {
                    dropdownConfig.Name,
                    dropdownConfig.Flag,
                    "dropdown",
                    "select",
                    "option"
                }, nil, 152)
                refreshDropdownSearchEntry = function()
                    if not dropdownSearchEntry then
                        return
                    end
                    local dynamicTerms = {
                        tostring(dropdownObj.value or "None")
                    }
                    for _, option in ipairs(dropdownConfig.Options) do
                        table.insert(dynamicTerms, tostring(option))
                    end
                    dropdownSearchEntry:SetDynamicTerms(dynamicTerms)
                end
                refreshDropdownSearchEntry()
                
                local function updateDropdownPositionYay()
                    local buttonAbsPos = dropdownObj.buttonFrame.AbsolutePosition
                    local buttonAbsSize = dropdownObj.buttonFrame.AbsoluteSize
                    dropdownObj.optionHolderFrame.Position = UDim2.new(0, buttonAbsPos.X, 0, buttonAbsPos.Y + buttonAbsSize.Y + 5)
                end
                
                dropdownClickButton.MouseButton1Click:Connect(function()
                    dropdownObj.isOpen = not dropdownObj.isOpen
                    groupObj.Library:_ShakeSnowOffTarget(dropdownObj.buttonFrame, dropdownObj.isOpen and 0.08 or 0.06)
                    if dropdownObj.isOpen then
                        updateDropdownPositionYay()
                        dropdownObj.optionHolderFrame.Visible = true
                        local contentHeight = (35 * mobileScaleFactor) + (#dropdownConfig.Options * dropdownOptionRowHeight)
                        local height = math.min(contentHeight, maxDropdownHeight)
                        smoothMoveGoWoosh(dropdownObj.optionHolderFrame, {Size = UDim2.new(0, dropdownPopupWidth, 0, height)}, 0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
                        smoothMoveGoWoosh(dropdownObj.arrowImg, {Rotation = 180}, 0.24, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
                        smoothMoveGoWoosh(dropdownObj.buttonFrame, {BackgroundColor3 = Color3.fromRGB(48, 48, 48)}, 0.18)
                        smoothMoveGoWoosh(dropdownStrokeThing, {Color = Color3.fromRGB(83, 83, 83)}, 0.18)
                        if dropdownPositionUpdateConn then dropdownPositionUpdateConn() end
                        dropdownPositionUpdateConn = startFloatingPositionTracker(groupObj.Library, dropdownObj.buttonFrame, function()
                            if dropdownObj.isOpen then
                                updateDropdownPositionYay()
                            end
                        end)
                        if dropdownOutsideConn then
                            dropdownOutsideConn:Disconnect()
                            dropdownOutsideConn = nil
                        end
                        dropdownOutsideConn = groupObj.Library:_TrackConnection(thisInputServiceGoesHard.InputBegan:Connect(function(input)
                            if not dropdownObj.isOpen then
                                return
                            end
                            local isPress = input.UserInputType == Enum.UserInputType.MouseButton1
                                or input.UserInputType == Enum.UserInputType.MouseButton2
                                or input.UserInputType == Enum.UserInputType.Touch
                            if not isPress then
                                return
                            end

                            local clickPosition = input.Position
                            local menuPosition = dropdownObj.optionHolderFrame.AbsolutePosition
                            local menuSize = dropdownObj.optionHolderFrame.AbsoluteSize
                            local buttonPosition = dropdownObj.buttonFrame.AbsolutePosition
                            local buttonSize = dropdownObj.buttonFrame.AbsoluteSize

                            local insideMenu = clickPosition.X >= menuPosition.X and clickPosition.X <= (menuPosition.X + menuSize.X)
                                and clickPosition.Y >= menuPosition.Y and clickPosition.Y <= (menuPosition.Y + menuSize.Y)
                            local insideButton = clickPosition.X >= buttonPosition.X and clickPosition.X <= (buttonPosition.X + buttonSize.X)
                                and clickPosition.Y >= buttonPosition.Y and clickPosition.Y <= (buttonPosition.Y + buttonSize.Y)

                            if not insideMenu and not insideButton then
                                closeDropdown(false)
                            end
                        end))
                    else
                        closeDropdown(false)
                    end
                end)
                
                dropdownClickButton.MouseEnter:Connect(function()
                    smoothMoveGoWoosh(dropdownObj.buttonFrame, {BackgroundColor3 = Color3.fromRGB(48, 48, 48)}, 0.2)
                    smoothMoveGoWoosh(dropdownStrokeThing, {Color = Color3.fromRGB(83, 83, 83)}, 0.2)
                end)
                dropdownClickButton.MouseLeave:Connect(function()
                    if not dropdownObj.isOpen then
                        smoothMoveGoWoosh(dropdownObj.buttonFrame, {BackgroundColor3 = Color3.fromRGB(32, 32, 32)}, 0.2)
                        smoothMoveGoWoosh(dropdownStrokeThing, {Color = Color3.fromRGB(44, 44, 44)}, 0.2)
                    end
                end)
                
                function dropdownObj:Set(value, silent)
                    if value == nil then return end
                    dropdownObj.value = value
                    local displayValue = tostring(value)
                    dropdownObj.selectedLabelText.Text = displayValue
                    refreshDropdownSearchEntry()
                    dropdownObj.buttonFrame.Size = UDim2.new(0, buttonWidth, 0, 23 * mobileScaleFactor)
                    dropdownObj.buttonFrame.Position = UDim2.new(1, -buttonWidth - 10, 0, yPosition)
                    createOptionsYay()
                    if not silent then
                        groupObj.Library:_ShakeSnowOffTarget(dropdownObj.buttonFrame, 0.1)
                    end
                    if not silent then
                        dropdownConfig.Callback(value)
                    end
                end

                function dropdownObj:Get()
                    return dropdownObj.value
                end
                
                function dropdownObj:UpdateOptions(newOptions)
                    if type(newOptions) ~= "table" then
                        return
                    end
                    dropdownOptionsSource = newOptions
                    dropdownObj._optionsSignature = getDropdownOptionsSignature(newOptions)
                    dropdownConfig.Options = normalizeDropdownOptions(newOptions)
                    for _, option in ipairs(dropdownConfig.Options) do
                        addSearchTerm(tostring(option))
                    end
                    if not table.find(dropdownConfig.Options, dropdownObj.value) then
                        dropdownObj.value = dropdownConfig.Options[1] or "None"
                    end
                    local displayValue = tostring(dropdownObj.value or "None")
                    dropdownObj.selectedLabelText.Text = displayValue
                    refreshDropdownSearchEntry()
                    dropdownObj.buttonFrame.Size = UDim2.new(0, buttonWidth, 0, 23 * mobileScaleFactor)
                    dropdownObj.buttonFrame.Position = UDim2.new(1, -buttonWidth - 10, 0, yPosition)
                    createOptionsYay()
                    if groupObj.Library._searchQuery ~= "" then
                        groupObj.Library:ApplySearchFilter(groupObj.Library._searchQuery)
                    end
                end

                if dropdownConfig.AutoRefresh then
                    groupObj.Library:_RegisterRefreshJob(dropdownConfig.RefreshInterval, function()
                        return not groupObj.Library._destroyed and dropdownObj.buttonFrame and dropdownObj.buttonFrame.Parent
                    end, function()
                        local latestOptions = dropdownOptionsSource
                        if type(dropdownConfig.OptionsProvider) == "function" then
                            local ok, providedOptions = pcall(dropdownConfig.OptionsProvider)
                            if ok and type(providedOptions) == "table" then
                                latestOptions = providedOptions
                            end
                        end
                        local latestSignature = getDropdownOptionsSignature(latestOptions)
                        if latestSignature ~= dropdownObj._optionsSignature then
                            dropdownObj:UpdateOptions(latestOptions)
                        end
                        return true
                    end)
                end

                function dropdownObj:Close()
                    closeDropdown(true)
                end
                groupObj.Library:RegisterControl(dropdownConfig.Flag, function()
                    return dropdownObj:Get()
                end, function(value)
                    if value ~= nil then
                        dropdownObj:Set(value, true)
                    end
                end)
                
                groupObj.elementYPos = groupObj.elementYPos + 28 * mobileScaleFactor
                updateGroupSizeYay()
                table.insert(groupObj.elementsInGroup, dropdownObj)
                return dropdownObj
            end

            function groupObj:AddMultiDropdown(multiDropdownConfig)
                multiDropdownConfig = multiDropdownConfig or {}
                multiDropdownConfig.Name = multiDropdownConfig.Name or "Multi Dropdown"
                multiDropdownConfig.Options = multiDropdownConfig.Options or {"Option 1", "Option 2", "Option 3"}
                multiDropdownConfig.OptionsProvider = multiDropdownConfig.OptionsProvider or multiDropdownConfig.GetOptions
                local multiDropdownHasProvider = type(multiDropdownConfig.OptionsProvider) == "function"
                if multiDropdownConfig.AutoRefresh == nil then
                    multiDropdownConfig.AutoRefresh = multiDropdownHasProvider
                else
                    multiDropdownConfig.AutoRefresh = multiDropdownConfig.AutoRefresh == true
                end
                multiDropdownConfig.RefreshInterval = math.max(tonumber(multiDropdownConfig.RefreshInterval) or 0.85, 0.35)
                multiDropdownConfig.Default = multiDropdownConfig.Default or {}
                multiDropdownConfig.Callback = multiDropdownConfig.Callback or function() end
                multiDropdownConfig.Flag = multiDropdownConfig.Flag or createAutoFlag(multiDropdownConfig.Name)
                local multiDropdownOptionsSource = multiDropdownConfig.Options
                if type(multiDropdownConfig.OptionsProvider) == "function" then
                    local ok, providedOptions = pcall(multiDropdownConfig.OptionsProvider)
                    if ok and type(providedOptions) == "table" then
                        multiDropdownOptionsSource = providedOptions
                    end
                end
                multiDropdownConfig.Options = normalizeDropdownOptions(multiDropdownOptionsSource)
                addSearchTerm(multiDropdownConfig.Name)
                for _, option in ipairs(multiDropdownConfig.Options) do
                    addSearchTerm(tostring(option))
                end
                
                local multiDropdownObj = {}
                multiDropdownObj.selectedValues = {}
                for _, v in ipairs(multiDropdownConfig.Default) do
                    if table.find(multiDropdownConfig.Options, v) then
                        multiDropdownObj.selectedValues[v] = true
                    end
                end
                multiDropdownObj.isOpen = false
                multiDropdownObj._optionsSignature = getDropdownOptionsSignature(multiDropdownOptionsSource)
                if multiDropdownObj._optionsSignature == "0" then
                    multiDropdownObj._optionsSignature = getDropdownOptionsSignature(multiDropdownConfig.Options)
                end
                local yPosition = groupObj.elementYPos
                
                multiDropdownObj.labelText = makeThingExist("TextLabel", {
                    FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold),
                    TextColor3 = Color3.fromRGB(124, 124, 124), Text = multiDropdownConfig.Name, BackgroundTransparency = 1,
                    Position = UDim2.new(0, 10, 0, yPosition), TextSize = 14 * mobileScaleFactor,
                    Size = UDim2.new(0, 100 * mobileScaleFactor, 0, 20 * mobileScaleFactor),
                    TextXAlignment = Enum.TextXAlignment.Left, Parent = groupObj.mainFrame
                })
                
                local function getDisplayText()
                    local selected = {}
                    for option, isSelected in pairs(multiDropdownObj.selectedValues) do
                        if isSelected then table.insert(selected, option) end
                    end
                    table.sort(selected, function(a, b)
                        return tostring(a) < tostring(b)
                    end)
                    if #selected == 0 then return "None"
                    elseif #selected == 1 then return selected[1]
                    elseif #selected <= 2 then return table.concat(selected, ", ")
                    else return #selected .. " selected" end
                end
                
                local function getSelectedArray()
                    local arr = {}
                    for option, isSelected in pairs(multiDropdownObj.selectedValues) do
                        if isSelected then table.insert(arr, option) end
                    end
                    table.sort(arr, function(a, b)
                        return tostring(a) < tostring(b)
                    end)
                    return arr
                end
                
                local displayText = getDisplayText()
                local buttonWidth = 94 * mobileScaleFactor
                
                multiDropdownObj.buttonFrame = makeThingExist("Frame", {
                    BackgroundColor3 = Color3.fromRGB(32, 32, 32), Position = UDim2.new(1, -buttonWidth - 10, 0, yPosition),
                    Size = UDim2.new(0, buttonWidth, 0, 21 * mobileScaleFactor), Parent = groupObj.mainFrame
                })
                makeThingExist("UICorner", {CornerRadius = UDim.new(1, 0), Parent = multiDropdownObj.buttonFrame})
                groupObj.Library:_RegisterSnowFrostTarget(multiDropdownObj.buttonFrame, {
                    Compact = true,
                    Weight = 0.3,
                    CatchInsetX = 6 * mobileScaleFactor,
                    MaxSpecks = 1,
                    MaxPile = 0.4
                })
                
                local dropdownStrokeThing = makeThingExist("UIStroke", {Color = Color3.fromRGB(44, 44, 44), Parent = multiDropdownObj.buttonFrame})
                
                multiDropdownObj.selectedLabelText = makeThingExist("TextLabel", {
                    FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold),
                    TextColor3 = Color3.fromRGB(84, 84, 84), Text = displayText, BackgroundTransparency = 1,
                    Position = UDim2.new(0, 8, 0, 0), TextSize = 12 * mobileScaleFactor,
                    Size = UDim2.new(1, -28 * mobileScaleFactor, 1, 0), TextXAlignment = Enum.TextXAlignment.Left,
                    TextTruncate = Enum.TextTruncate.AtEnd, Parent = multiDropdownObj.buttonFrame
                })
                
                multiDropdownObj.arrowImg = makeThingExist("ImageLabel", {
                    ImageColor3 = Color3.fromRGB(80, 80, 80), Image = "rbxassetid://111626678408582", BackgroundTransparency = 1,
                    Position = UDim2.new(1, -20 * mobileScaleFactor, 0.5, -7 * mobileScaleFactor),
                    Size = UDim2.new(0, 14 * mobileScaleFactor, 0, 14 * mobileScaleFactor), Parent = multiDropdownObj.buttonFrame
                })
                
                multiDropdownObj.optionHolderFrame = makeThingExist("Frame", {
                    BackgroundColor3 = Color3.fromRGB(16, 16, 16), Size = UDim2.new(0, 160 * mobileScaleFactor, 0, 0),
                    ClipsDescendants = true, Visible = false, ZIndex = 9999, Parent = groupObj.Library.dropdownHolderRef
                })
                makeThingExist("UICorner", {CornerRadius = UDim.new(0, 6), Parent = multiDropdownObj.optionHolderFrame})
                makeThingExist("UIStroke", {Color = Color3.fromRGB(40, 40, 40), Parent = multiDropdownObj.optionHolderFrame})
                
                makeThingExist("TextLabel", {
                    FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold),
                    TextColor3 = Color3.new(1, 1, 1), Text = multiDropdownConfig.Name, BackgroundTransparency = 1,
                    Position = UDim2.new(0, 12, 0, 8 * mobileScaleFactor), TextSize = 14 * mobileScaleFactor,
                    Size = UDim2.new(1, -44 * mobileScaleFactor, 0, 20 * mobileScaleFactor), TextXAlignment = Enum.TextXAlignment.Left,
                    TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 10000, Parent = multiDropdownObj.optionHolderFrame
                })

                local multiDropdownCloseButton = makeThingExist("TextButton", {
                    FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold),
                    Text = "X", TextColor3 = Color3.fromRGB(170, 170, 170), TextSize = 14 * mobileScaleFactor,
                    BackgroundColor3 = Color3.fromRGB(24, 24, 24), AutoButtonColor = false,
                    Position = UDim2.new(1, -25 * mobileScaleFactor, 0, 5 * mobileScaleFactor),
                    Size = UDim2.new(0, 18 * mobileScaleFactor, 0, 18 * mobileScaleFactor),
                    ZIndex = 10002, Parent = multiDropdownObj.optionHolderFrame
                })
                makeThingExist("UICorner", {CornerRadius = UDim.new(1, 0), Parent = multiDropdownCloseButton})
                
                multiDropdownObj.optionScrollFrame = makeThingExist("ScrollingFrame", {
                    BackgroundTransparency = 1, Position = UDim2.new(0, 0, 0, 30 * mobileScaleFactor),
                    Size = UDim2.new(1, 0, 1, -35 * mobileScaleFactor), ScrollBarThickness = 0,
                    ScrollBarImageColor3 = Color3.fromRGB(80, 80, 80), CanvasSize = UDim2.new(0, 0, 0, 0),
                    ZIndex = 10000, Parent = multiDropdownObj.optionHolderFrame
                })
                attachNexusUIScrollbar(groupObj.Library, multiDropdownObj.optionScrollFrame, multiDropdownObj.optionHolderFrame, {
                    TrackWidth = 7 * mobileScaleFactor,
                    ThumbWidth = 3 * mobileScaleFactor,
                    EdgeInset = 2 * mobileScaleFactor,
                    VerticalInset = 4 * mobileScaleFactor,
                    ZIndex = 10002
                })
                multiDropdownObj.optionScrollFrame:SetAttribute("NexusDisableSmoothScroll", true)
                --groupObj.Library:EnableSmoothScrolling(multiDropdownObj.optionScrollFrame, 22)
                
                multiDropdownObj.optionContainerFrame = makeThingExist("Frame", {
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 8 * mobileScaleFactor, 0, 2 * mobileScaleFactor),
                    Size = UDim2.new(1, -16 * mobileScaleFactor, 0, 0),
                    ZIndex = 10000, Parent = multiDropdownObj.optionScrollFrame
                })
                
                local maxMultiDropdownHeight = 220 * mobileScaleFactor
                local multiDropdownPositionConn = nil

                local function closeMultiDropdown(isInstant)
                    multiDropdownObj.isOpen = false
                    if multiDropdownPositionConn then
                        multiDropdownPositionConn()
                        multiDropdownPositionConn = nil
                    end
                    if isInstant then
                        multiDropdownObj.optionHolderFrame.Size = UDim2.new(0, 160 * mobileScaleFactor, 0, 0)
                        multiDropdownObj.optionHolderFrame.Visible = false
                        multiDropdownObj.arrowImg.Rotation = 0
                        multiDropdownObj.buttonFrame.BackgroundColor3 = Color3.fromRGB(32, 32, 32)
                        dropdownStrokeThing.Color = Color3.fromRGB(44, 44, 44)
                        return
                    end
                    smoothMoveGoWoosh(multiDropdownObj.optionHolderFrame, {Size = UDim2.new(0, 160 * mobileScaleFactor, 0, 0)}, 0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
                    smoothMoveGoWoosh(multiDropdownObj.arrowImg, {Rotation = 0}, 0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
                    smoothMoveGoWoosh(multiDropdownObj.buttonFrame, {BackgroundColor3 = Color3.fromRGB(32, 32, 32)}, 0.18)
                    smoothMoveGoWoosh(dropdownStrokeThing, {Color = Color3.fromRGB(44, 44, 44)}, 0.18)
                    task.delay(0.22, function()
                        if multiDropdownObj.optionHolderFrame.Parent and not multiDropdownObj.isOpen then
                            multiDropdownObj.optionHolderFrame.Visible = false
                        end
                    end)
                end

                multiDropdownCloseButton.MouseButton1Click:Connect(function()
                    closeMultiDropdown(false)
                end)
                multiDropdownCloseButton.MouseEnter:Connect(function()
                    smoothMoveGoWoosh(multiDropdownCloseButton, {BackgroundColor3 = Color3.fromRGB(44, 44, 44), TextColor3 = Color3.fromRGB(220, 220, 220)}, 0.12)
                end)
                multiDropdownCloseButton.MouseLeave:Connect(function()
                    smoothMoveGoWoosh(multiDropdownCloseButton, {BackgroundColor3 = Color3.fromRGB(24, 24, 24), TextColor3 = Color3.fromRGB(138, 138, 138)}, 0.12)
                end)

                local refreshMultiDropdownSearchEntry
                local function createMultiOptionsYay()
                    for _, child in pairs(multiDropdownObj.optionContainerFrame:GetChildren()) do
                        if child:IsA("Frame") or child:IsA("TextButton") then child:Destroy() end
                    end
                    local optY = 0
                    for _, option in ipairs(multiDropdownConfig.Options) do
                        local isSelected = multiDropdownObj.selectedValues[option] == true
                        
                        local optionFrame = makeThingExist("Frame", {
                            BackgroundTransparency = 1, Position = UDim2.new(0, 0, 0, optY),
                            Size = UDim2.new(1, 0, 0, 22 * mobileScaleFactor), ZIndex = 10001,
                            Parent = multiDropdownObj.optionContainerFrame
                        })
                        
                        local checkboxFrame = makeThingExist("Frame", {
                            BackgroundColor3 = isSelected and groupObj.Library.config.AccentColor or Color3.fromRGB(32, 32, 32),
                            Position = UDim2.new(0, 12, 0.5, -8 * mobileScaleFactor),
                            Size = UDim2.new(0, 16 * mobileScaleFactor, 0, 16 * mobileScaleFactor),
                            ZIndex = 10002, Parent = optionFrame
                        })
                        makeThingExist("UICorner", {CornerRadius = UDim.new(0, 4), Parent = checkboxFrame})
                        
                        local checkmarkImg = makeThingExist("ImageLabel", {
                            Image = "rbxassetid://10709790644", ImageColor3 = Color3.new(1, 1, 1),
                            ImageTransparency = isSelected and 0 or 1, BackgroundTransparency = 1,
                            Position = UDim2.new(0.5, 0, 0.5, 0), AnchorPoint = Vector2.new(0.5, 0.5),
                            Size = UDim2.new(0, 12 * mobileScaleFactor, 0, 12 * mobileScaleFactor),
                            ZIndex = 10003, Parent = checkboxFrame
                        })
                        
                        local optionLabelText = makeThingExist("TextLabel", {
                            FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold),
                            TextColor3 = isSelected and groupObj.Library.config.AccentColor or Color3.fromRGB(124, 124, 124),
                            Text = tostring(option), BackgroundTransparency = 1, Position = UDim2.new(0, 34, 0, 0),
                            TextSize = 14 * mobileScaleFactor, Size = UDim2.new(1, -46, 1, 0),
                            TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 10002, Parent = optionFrame
                        })
                        
                        local optionClickButton = makeThingExist("TextButton", {
                            Text = "", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0),
                            ZIndex = 10004, Parent = optionFrame
                        })
                        
                        optionClickButton.MouseButton1Click:Connect(function()
                            multiDropdownObj.selectedValues[option] = not multiDropdownObj.selectedValues[option]
                            local nowSelected = multiDropdownObj.selectedValues[option]
                            
                            smoothMoveGoWoosh(checkboxFrame, {BackgroundColor3 = nowSelected and groupObj.Library.config.AccentColor or Color3.fromRGB(32, 32, 32)}, 0.15)
                            smoothMoveGoWoosh(checkmarkImg, {ImageTransparency = nowSelected and 0 or 1}, 0.15)
                            smoothMoveGoWoosh(optionLabelText, {TextColor3 = nowSelected and groupObj.Library.config.AccentColor or Color3.fromRGB(124, 124, 124)}, 0.15)
                            
                            local newDisplayText = getDisplayText()
                            multiDropdownObj.selectedLabelText.Text = newDisplayText
                            refreshMultiDropdownSearchEntry()
                            
                            groupObj.Library:_ShakeSnowOffTarget(multiDropdownObj.buttonFrame, 0.1)
                            multiDropdownConfig.Callback(getSelectedArray())
                        end)
                        
                        optionClickButton.MouseEnter:Connect(function()
                            if not multiDropdownObj.selectedValues[option] then
                                smoothMoveGoWoosh(optionLabelText, {TextColor3 = Color3.fromRGB(180, 180, 180)}, 0.15)
                                smoothMoveGoWoosh(checkboxFrame, {BackgroundColor3 = Color3.fromRGB(48, 48, 48)}, 0.15)
                            end
                        end)
                        optionClickButton.MouseLeave:Connect(function()
                            if not multiDropdownObj.selectedValues[option] then
                                smoothMoveGoWoosh(optionLabelText, {TextColor3 = Color3.fromRGB(124, 124, 124)}, 0.15)
                                smoothMoveGoWoosh(checkboxFrame, {BackgroundColor3 = Color3.fromRGB(32, 32, 32)}, 0.15)
                            end
                        end)
                        
                        optY = optY + 24 * mobileScaleFactor
                    end
                    multiDropdownObj.optionContainerFrame.Size = UDim2.new(1, -16 * mobileScaleFactor, 0, optY)
                    multiDropdownObj.optionScrollFrame.CanvasSize = UDim2.new(0, 0, 0, optY)
                end
                createMultiOptionsYay()
                
                local dropdownClickButton = makeThingExist("TextButton", {Text = "", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0), Parent = multiDropdownObj.buttonFrame})
                local multiDropdownSearchEntry = registerSearchEntry(multiDropdownConfig.Name, yPosition, multiDropdownObj.buttonFrame, {
                    multiDropdownConfig.Name,
                    multiDropdownConfig.Flag,
                    "multi dropdown",
                    "multiselect",
                    "multi select",
                    "option"
                }, nil, 152)
                refreshMultiDropdownSearchEntry = function()
                    if not multiDropdownSearchEntry then
                        return
                    end
                    local dynamicTerms = {
                        getDisplayText()
                    }
                    for _, option in ipairs(multiDropdownConfig.Options) do
                        table.insert(dynamicTerms, tostring(option))
                    end
                    for _, selectedValue in ipairs(getSelectedArray()) do
                        table.insert(dynamicTerms, tostring(selectedValue))
                    end
                    multiDropdownSearchEntry:SetDynamicTerms(dynamicTerms)
                end
                refreshMultiDropdownSearchEntry()
                
                local function updateDropdownPositionYay()
                    local buttonAbsPos = multiDropdownObj.buttonFrame.AbsolutePosition
                    local buttonAbsSize = multiDropdownObj.buttonFrame.AbsoluteSize
                    multiDropdownObj.optionHolderFrame.Position = UDim2.new(0, buttonAbsPos.X, 0, buttonAbsPos.Y + buttonAbsSize.Y + 5)
                end
                
                dropdownClickButton.MouseButton1Click:Connect(function()
                    multiDropdownObj.isOpen = not multiDropdownObj.isOpen
                    groupObj.Library:_ShakeSnowOffTarget(multiDropdownObj.buttonFrame, multiDropdownObj.isOpen and 0.08 or 0.06)
                    if multiDropdownObj.isOpen then
                        updateDropdownPositionYay()
                        multiDropdownObj.optionHolderFrame.Visible = true
                        local contentHeight = (38 + (#multiDropdownConfig.Options * 24)) * mobileScaleFactor
                        local height = math.min(contentHeight, maxMultiDropdownHeight)
                        smoothMoveGoWoosh(multiDropdownObj.optionHolderFrame, {Size = UDim2.new(0, 160 * mobileScaleFactor, 0, height)}, 0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
                        smoothMoveGoWoosh(multiDropdownObj.arrowImg, {Rotation = 180}, 0.24, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
                        if multiDropdownPositionConn then multiDropdownPositionConn() end
                        multiDropdownPositionConn = startFloatingPositionTracker(groupObj.Library, multiDropdownObj.buttonFrame, function()
                            if multiDropdownObj.isOpen then
                                updateDropdownPositionYay()
                            end
                        end)
                    else
                        closeMultiDropdown(false)
                    end
                end)
                
                dropdownClickButton.MouseEnter:Connect(function()
                    smoothMoveGoWoosh(multiDropdownObj.buttonFrame, {BackgroundColor3 = Color3.fromRGB(48, 48, 48)}, 0.2)
                    smoothMoveGoWoosh(dropdownStrokeThing, {Color = Color3.fromRGB(83, 83, 83)}, 0.2)
                end)
                dropdownClickButton.MouseLeave:Connect(function()
                    if not multiDropdownObj.isOpen then
                        smoothMoveGoWoosh(multiDropdownObj.buttonFrame, {BackgroundColor3 = Color3.fromRGB(32, 32, 32)}, 0.2)
                        smoothMoveGoWoosh(dropdownStrokeThing, {Color = Color3.fromRGB(44, 44, 44)}, 0.2)
                    end
                end)
                
                function multiDropdownObj:Set(values, silent)
                    if type(values) ~= "table" then
                        values = {}
                    end
                    multiDropdownObj.selectedValues = {}
                    for _, v in ipairs(values) do
                        if table.find(multiDropdownConfig.Options, v) then
                            multiDropdownObj.selectedValues[v] = true
                        end
                    end
                    local newDisplayText = getDisplayText()
                    multiDropdownObj.selectedLabelText.Text = newDisplayText
                    refreshMultiDropdownSearchEntry()
                    multiDropdownObj.buttonFrame.Size = UDim2.new(0, buttonWidth, 0, 21 * mobileScaleFactor)
                    multiDropdownObj.buttonFrame.Position = UDim2.new(1, -buttonWidth - 10, 0, yPosition)
                    createMultiOptionsYay()
                    if not silent then
                        groupObj.Library:_ShakeSnowOffTarget(multiDropdownObj.buttonFrame, 0.1)
                    end
                    if not silent then
                        multiDropdownConfig.Callback(getSelectedArray())
                    end
                end
                
                function multiDropdownObj:UpdateOptions(newOptions)
                    if type(newOptions) ~= "table" then
                        return
                    end
                    multiDropdownOptionsSource = newOptions
                    multiDropdownObj._optionsSignature = getDropdownOptionsSignature(newOptions)
                    multiDropdownConfig.Options = normalizeDropdownOptions(newOptions)
                    for _, option in ipairs(multiDropdownConfig.Options) do
                        addSearchTerm(tostring(option))
                    end
                    local filteredSelectedValues = {}
                    for option, isSelected in pairs(multiDropdownObj.selectedValues) do
                        if isSelected and table.find(multiDropdownConfig.Options, option) then
                            filteredSelectedValues[option] = true
                        end
                    end
                    multiDropdownObj.selectedValues = filteredSelectedValues
                    local newDisplayText = getDisplayText()
                    multiDropdownObj.selectedLabelText.Text = newDisplayText
                    refreshMultiDropdownSearchEntry()
                    multiDropdownObj.buttonFrame.Size = UDim2.new(0, buttonWidth, 0, 21 * mobileScaleFactor)
                    multiDropdownObj.buttonFrame.Position = UDim2.new(1, -buttonWidth - 10, 0, yPosition)
                    createMultiOptionsYay()
                    if groupObj.Library._searchQuery ~= "" then
                        groupObj.Library:ApplySearchFilter(groupObj.Library._searchQuery)
                    end
                end

                if multiDropdownConfig.AutoRefresh then
                    groupObj.Library:_RegisterRefreshJob(multiDropdownConfig.RefreshInterval, function()
                        return not groupObj.Library._destroyed and multiDropdownObj.buttonFrame and multiDropdownObj.buttonFrame.Parent
                    end, function()
                        local latestOptions = multiDropdownOptionsSource
                        if type(multiDropdownConfig.OptionsProvider) == "function" then
                            local ok, providedOptions = pcall(multiDropdownConfig.OptionsProvider)
                            if ok and type(providedOptions) == "table" then
                                latestOptions = providedOptions
                            end
                        end
                        local latestSignature = getDropdownOptionsSignature(latestOptions)
                        if latestSignature ~= multiDropdownObj._optionsSignature then
                            multiDropdownObj:UpdateOptions(latestOptions)
                        end
                        return true
                    end)
                end
                
                function multiDropdownObj:Get() return getSelectedArray() end

                function multiDropdownObj:Close()
                    closeMultiDropdown(true)
                end
                groupObj.Library:RegisterControl(multiDropdownConfig.Flag, function()
                    return multiDropdownObj:Get()
                end, function(value)
                    if type(value) == "table" then
                        multiDropdownObj:Set(value, true)
                    end
                end)

                groupObj.elementYPos = groupObj.elementYPos + 31 * mobileScaleFactor
                updateGroupSizeYay()
                table.insert(groupObj.elementsInGroup, multiDropdownObj)
                return multiDropdownObj
            end

            function groupObj:AddDivider()
                local yPosition = groupObj.elementYPos
                local dividerFrame = makeThingExist("Frame", {
                    BackgroundColor3 = Color3.fromRGB(36, 36, 36),
                    Position = UDim2.new(0, 10, 0, yPosition + 4 * mobileScaleFactor),
                    Size = UDim2.new(0.92, 0, 0, 1), Parent = groupObj.mainFrame
                })
                makeThingExist("UIGradient", {
                    Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(108, 108, 108)), ColorSequenceKeypoint.new(0.514, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, Color3.fromRGB(108, 108, 108))}),
                    Parent = dividerFrame
                })
                groupObj.elementYPos = groupObj.elementYPos + 12 * mobileScaleFactor
                updateGroupSizeYay()
                return dividerFrame
            end
            
            function groupObj:AddLabel(labelConfig)
                labelConfig = labelConfig or {}
                labelConfig.Text = labelConfig.Text or "Label"
                labelConfig.Wrap = labelConfig.Wrap == true
                addSearchTerm(labelConfig.Text)
                local yPosition = groupObj.elementYPos
                local labelMaxWidth = 238 * mobileScaleFactor
                local labelTextSize = 14 * mobileScaleFactor
                local measuredBounds = textServiceBeLikeText:GetTextSize(
                    tostring(labelConfig.Text),
                    labelTextSize,
                    Enum.Font.GothamSemibold,
                    Vector2.new(labelMaxWidth, labelConfig.Wrap and math.huge or (labelTextSize + 4))
                )
                local labelHeight = labelConfig.Wrap and math.max(20 * mobileScaleFactor, measuredBounds.Y) or (20 * mobileScaleFactor)
                local labelText = makeThingExist("TextLabel", {
                    FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold),
                    TextColor3 = Color3.fromRGB(124, 124, 124), Text = labelConfig.Text, BackgroundTransparency = 1,
                    Position = UDim2.new(0, 10, 0, yPosition), TextSize = labelTextSize,
                    Size = UDim2.new(0, labelMaxWidth, 0, labelHeight), TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Top, TextWrapped = labelConfig.Wrap,
                    TextTruncate = labelConfig.Wrap and Enum.TextTruncate.None or Enum.TextTruncate.AtEnd,
                    ClipsDescendants = true,
                    Parent = groupObj.mainFrame
                })
                registerSearchEntry(labelConfig.Text, yPosition, groupObj.mainFrame, {
                    labelConfig.Text,
                    "label",
                    "info",
                    "text"
                }, nil, 90)
                groupObj.elementYPos = groupObj.elementYPos + labelHeight + 6 * mobileScaleFactor
                updateGroupSizeYay()
                return labelText
            end
            
            function groupObj:AddTextInput(textInputConfig)
                textInputConfig = textInputConfig or {}
                textInputConfig.Name = textInputConfig.Name or "Input"
                textInputConfig.Placeholder = textInputConfig.Placeholder or "Enter text..."
                textInputConfig.Default = tostring(textInputConfig.Default or "")
                textInputConfig.Callback = textInputConfig.Callback or function() end
                textInputConfig.Flag = textInputConfig.Flag or createAutoFlag(textInputConfig.Name)
                addSearchTerm(textInputConfig.Name)
                addSearchTerm(textInputConfig.Placeholder)
                
                local textInputObj = {}
                textInputObj.value = textInputConfig.Default
                textInputObj.Flag = textInputConfig.Flag
                textInputObj.Name = textInputConfig.Name
                local yPosition = groupObj.elementYPos
                
                textInputObj.labelText = makeThingExist("TextLabel", {
                    FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold),
                    TextColor3 = Color3.fromRGB(124, 124, 124), Text = textInputConfig.Name, BackgroundTransparency = 1,
                    Position = UDim2.new(0, 10, 0, yPosition), TextSize = 14.6 * mobileScaleFactor,
                    Size = UDim2.new(0, 80 * mobileScaleFactor, 0, 20 * mobileScaleFactor),
                    TextXAlignment = Enum.TextXAlignment.Left, Parent = groupObj.mainFrame
                })
                
                textInputObj.inputFrame = makeThingExist("Frame", {
                    BackgroundColor3 = Color3.fromRGB(32, 32, 32),
                    Position = UDim2.new(0, 10, 0, yPosition + 23 * mobileScaleFactor),
                    Size = UDim2.new(0, 240 * mobileScaleFactor, 0, 28 * mobileScaleFactor),
                    Parent = groupObj.mainFrame
                })
                makeThingExist("UICorner", {CornerRadius = UDim.new(0, 6), Parent = textInputObj.inputFrame})
                groupObj.Library:_RegisterSnowFrostTarget(textInputObj.inputFrame, {
                    Compact = true,
                    Weight = 0.28,
                    CatchInsetX = 7 * mobileScaleFactor,
                    MaxSpecks = 1,
                    MaxPile = 0.34
                })
                makeThingExist("UIStroke", {Color = Color3.fromRGB(44, 44, 44), Parent = textInputObj.inputFrame})
                
                textInputObj.textBox = makeThingExist("TextBox", {
                    FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold),
                    PlaceholderText = textInputConfig.Placeholder,
                    PlaceholderColor3 = Color3.fromRGB(80, 80, 80),
                    Text = textInputConfig.Default,
                    TextColor3 = Color3.fromRGB(200, 200, 200),
                    TextSize = 13.8 * mobileScaleFactor,
                    BackgroundTransparency = 1,
                    ClearTextOnFocus = false,
                    Position = UDim2.new(0, 8, 0, 0),
                    Size = UDim2.new(1, -16, 1, 0),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Parent = textInputObj.inputFrame
                })
                local textInputSearchEntry = registerSearchEntry(textInputConfig.Name, yPosition, textInputObj.inputFrame, {
                    textInputConfig.Name,
                    textInputConfig.Flag,
                    textInputConfig.Placeholder,
                    "textbox",
                    "text input",
                    "input"
                }, {
                    textInputObj.value
                }, 146)
                local function refreshTextInputSearchEntry()
                    if textInputSearchEntry then
                        textInputSearchEntry:SetDynamicTerms({
                            textInputObj.value
                        })
                    end
                end
                
                textInputObj.textBox.Focused:Connect(function()
                    groupObj.Library:_ShakeSnowOffTarget(textInputObj.inputFrame, 0.06)
                    smoothMoveGoWoosh(textInputObj.inputFrame, {BackgroundColor3 = Color3.fromRGB(40, 40, 40)}, 0.2)
                end)
                
                textInputObj.textBox.FocusLost:Connect(function(enterPressed)
                    groupObj.Library:_ShakeSnowOffTarget(textInputObj.inputFrame, enterPressed and 0.1 or 0.06)
                    smoothMoveGoWoosh(textInputObj.inputFrame, {BackgroundColor3 = Color3.fromRGB(32, 32, 32)}, 0.2)
                    textInputObj.value = textInputObj.textBox.Text
                    refreshTextInputSearchEntry()
                    textInputConfig.Callback(textInputObj.value, enterPressed)
                end)
                
                function textInputObj:Set(text)
                    local asString = tostring(text or "")
                    textInputObj.value = asString
                    textInputObj.textBox.Text = asString
                    refreshTextInputSearchEntry()
                end
                
                function textInputObj:Get()
                    return textInputObj.value
                end

                function textInputObj:GetValue()
                    return textInputObj:Get()
                end

                function textInputObj:SetValue(text, silent)
                    textInputObj:Set(tostring(text or ""))
                    if not silent then
                        textInputConfig.Callback(textInputObj.value, false)
                    end
                end

                function textInputObj:ResetValue()
                    textInputObj:Set(textInputConfig.Default)
                end

                groupObj.Library:RegisterControl(textInputConfig.Flag, function()
                    return textInputObj:Get()
                end, function(value)
                    textInputObj:Set(tostring(value or ""))
                end)
                
                groupObj.elementYPos = groupObj.elementYPos + 58 * mobileScaleFactor
                updateGroupSizeYay()
                table.insert(groupObj.elementsInGroup, textInputObj)
                return textInputObj
            end

            function groupObj:AddTextbox(textboxConfig)
                textboxConfig = textboxConfig or {}

                local primaryCallback = textboxConfig.Callback
                if type(primaryCallback) ~= "function" then
                    primaryCallback = textboxConfig.Function
                end
                if type(primaryCallback) ~= "function" then
                    primaryCallback = function() end
                end

                local changedCallback = textboxConfig.ChangedCallback or textboxConfig.OnChanged
                local signalCallback = textboxConfig.OnPressed or textboxConfig.Signal
                local enterOnly = textboxConfig.EnterOnly == true
                local defaultText = tostring(textboxConfig.Default or textboxConfig.Value or "")

                local function fireTextboxCallbacks(value, enterPressed)
                    if enterOnly and not enterPressed then
                        return
                    end
                    primaryCallback(value, enterPressed)
                    if type(changedCallback) == "function" then
                        changedCallback(value, enterPressed)
                    end
                    if type(signalCallback) == "function" then
                        signalCallback(value, enterPressed)
                    end
                end

                local function fireTextboxCallbacksForced(value, enterPressed)
                    primaryCallback(value, enterPressed)
                    if type(changedCallback) == "function" then
                        changedCallback(value, enterPressed)
                    end
                    if type(signalCallback) == "function" then
                        signalCallback(value, enterPressed)
                    end
                end

                local textInputObj = groupObj:AddTextInput({
                    Name = textboxConfig.Name or textboxConfig.Title or textboxConfig.Text or "Textbox",
                    Placeholder = textboxConfig.Placeholder or textboxConfig.PlaceholderText or textboxConfig.Hint or "Enter text...",
                    Default = defaultText,
                    Callback = fireTextboxCallbacks,
                    Flag = textboxConfig.Flag or textboxConfig.ConfigId
                })

                textInputObj.Title = textboxConfig.Title or textboxConfig.Text or textboxConfig.Name or "Textbox"
                textInputObj.ConfigId = tostring(textboxConfig.ConfigId or textInputObj.Flag or textInputObj.Title)
                textInputObj.Box = textInputObj.textBox

                local baseSetValue = textInputObj.SetValue
                function textInputObj:SetValue(text, silent)
                    baseSetValue(self, text, true)
                    if not silent then
                        fireTextboxCallbacksForced(self:Get(), false)
                    end
                end

                return textInputObj
            end

            function groupObj:AddTextBox(textboxConfig)
                return groupObj:AddTextbox(textboxConfig)
            end
            
            function groupObj:AddColorPicker(colorPickerConfig)
                colorPickerConfig = colorPickerConfig or {}
                colorPickerConfig.Name = colorPickerConfig.Name or "Color"
                colorPickerConfig.Default = colorPickerConfig.Default or Color3.fromRGB(255, 100, 150)
                colorPickerConfig.Callback = colorPickerConfig.Callback or function() end
                colorPickerConfig.Flag = colorPickerConfig.Flag or createAutoFlag(colorPickerConfig.Name)
                addSearchTerm(colorPickerConfig.Name)
                
                local colorPickerObj = {}
                colorPickerObj.value = colorPickerConfig.Default
                colorPickerObj.isOpen = false
                local yPosition = groupObj.elementYPos
                
                local function rgbToHsv(color)
                    local r, g, b = color.R, color.G, color.B
                    local max, min = math.max(r, g, b), math.min(r, g, b)
                    local h, s, v = 0, 0, max
                    local d = max - min
                    s = max == 0 and 0 or d / max
                    if max ~= min then
                        if max == r then h = (g - b) / d + (g < b and 6 or 0)
                        elseif max == g then h = (b - r) / d + 2
                        elseif max == b then h = (r - g) / d + 4 end
                        h = h / 6
                    end
                    return h, s, v
                end
                local function colorToSearchText(color)
                    return string.format(
                        "%d %d %d",
                        math.floor((color.R or 0) * 255 + 0.5),
                        math.floor((color.G or 0) * 255 + 0.5),
                        math.floor((color.B or 0) * 255 + 0.5)
                    )
                end
                
                local currentH, currentS, currentV = rgbToHsv(colorPickerConfig.Default)
                
                colorPickerObj.labelText = makeThingExist("TextLabel", {
                    FontFace = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.SemiBold),
                    TextColor3 = Color3.fromRGB(124, 124, 124), Text = colorPickerConfig.Name, BackgroundTransparency = 1,
                    Position = UDim2.new(0, 10, 0, yPosition), TextSize = 14 * mobileScaleFactor,
                    Size = UDim2.new(0, 100 * mobileScaleFactor, 0, 20 * mobileScaleFactor),
                    TextXAlignment = Enum.TextXAlignment.Left, Parent = groupObj.mainFrame
                })
                
                colorPickerObj.colorPreview = makeThingExist("Frame", {
                    BackgroundColor3 = colorPickerObj.value,
                    Position = UDim2.new(1, -40 * mobileScaleFactor, 0, yPosition),
                    Size = UDim2.new(0, 30 * mobileScaleFactor, 0, 20 * mobileScaleFactor),
                    Parent = groupObj.mainFrame
                })
                makeThingExist("UICorner", {CornerRadius = UDim.new(0, 6), Parent = colorPickerObj.colorPreview})
                groupObj.Library:_RegisterSnowFrostTarget(colorPickerObj.colorPreview, {
                    Compact = true,
                    Weight = 0.22,
                    CatchInsetX = 4 * mobileScaleFactor,
                    MaxSpecks = 0,
                    MaxPile = 0.26
                })
                makeThingExist("UIStroke", {Color = Color3.fromRGB(60, 60, 60), Parent = colorPickerObj.colorPreview})
                local colorPickerSearchEntry = registerSearchEntry(colorPickerConfig.Name, yPosition, colorPickerObj.colorPreview, {
                    colorPickerConfig.Name,
                    colorPickerConfig.Flag,
                    "color",
                    "colour",
                    "picker",
                    "rgb"
                }, {
                    colorToSearchText(colorPickerObj.value)
                }, 144)
                local function refreshColorPickerSearchEntry()
                    if colorPickerSearchEntry then
                        colorPickerSearchEntry:SetDynamicTerms({
                            colorToSearchText(colorPickerObj.value)
                        })
                    end
                end
                
                colorPickerObj.pickerHolder = makeThingExist("Frame", {
                    BackgroundColor3 = Color3.fromRGB(24, 24, 24),
                    Size = UDim2.new(0, 200 * mobileScaleFactor, 0, 0),
                    ClipsDescendants = true, Visible = false, ZIndex = 9999,
                    Parent = groupObj.Library.dropdownHolderRef
                })
                makeThingExist("UICorner", {CornerRadius = UDim.new(0, 8), Parent = colorPickerObj.pickerHolder})
                makeThingExist("UIStroke", {Color = Color3.fromRGB(50, 50, 50), Parent = colorPickerObj.pickerHolder})
                
                colorPickerObj.svBox = makeThingExist("Frame", {
                    BackgroundColor3 = Color3.fromHSV(currentH, 1, 1),
                    Position = UDim2.new(0, 10, 0, 10),
                    Size = UDim2.new(1, -20, 0, 100 * mobileScaleFactor),
                    ZIndex = 10000, Parent = colorPickerObj.pickerHolder
                })
                makeThingExist("UICorner", {CornerRadius = UDim.new(0, 6), Parent = colorPickerObj.svBox})
                
                makeThingExist("UIGradient", {
                    Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)),
                        ColorSequenceKeypoint.new(1, Color3.new(1, 1, 1))
                    }),
                    Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 0),
                        NumberSequenceKeypoint.new(1, 1)
                    }), Parent = colorPickerObj.svBox
                })
                
                local valueOverlay = makeThingExist("Frame", {
                    BackgroundColor3 = Color3.new(0, 0, 0),
                    Size = UDim2.new(1, 0, 1, 0), ZIndex = 10001, Parent = colorPickerObj.svBox
                })
                makeThingExist("UICorner", {CornerRadius = UDim.new(0, 6), Parent = valueOverlay})
                makeThingExist("UIGradient", {
                    Color = ColorSequence.new(Color3.new(0, 0, 0)),
                    Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 1),
                        NumberSequenceKeypoint.new(1, 0)
                    }),
                    Rotation = 90, Parent = valueOverlay
                })
                
                colorPickerObj.svCursor = makeThingExist("Frame", {
                    BackgroundTransparency = 1,
                    Position = UDim2.new(currentS, -6, 1 - currentV, -6),
                    Size = UDim2.new(0, 12, 0, 12), ZIndex = 10003, Parent = colorPickerObj.svBox
                })
                makeThingExist("UICorner", {CornerRadius = UDim.new(1, 0), Parent = colorPickerObj.svCursor})
                makeThingExist("UIStroke", {Color = Color3.new(1, 1, 1), Thickness = 2, Parent = colorPickerObj.svCursor})
                
                colorPickerObj.hueSlider = makeThingExist("Frame", {
                    BackgroundColor3 = Color3.new(1, 1, 1),
                    Position = UDim2.new(0, 10, 0, 120 * mobileScaleFactor),
                    Size = UDim2.new(1, -20, 0, 14 * mobileScaleFactor),
                    ZIndex = 10000, Parent = colorPickerObj.pickerHolder
                })
                makeThingExist("UICorner", {CornerRadius = UDim.new(1, 0), Parent = colorPickerObj.hueSlider})
                makeThingExist("UIGradient", {
                    Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, Color3.fromHSV(0, 1, 1)),
                        ColorSequenceKeypoint.new(0.167, Color3.fromHSV(0.167, 1, 1)),
                        ColorSequenceKeypoint.new(0.333, Color3.fromHSV(0.333, 1, 1)),
                        ColorSequenceKeypoint.new(0.5, Color3.fromHSV(0.5, 1, 1)),
                        ColorSequenceKeypoint.new(0.667, Color3.fromHSV(0.667, 1, 1)),
                        ColorSequenceKeypoint.new(0.833, Color3.fromHSV(0.833, 1, 1)),
                        ColorSequenceKeypoint.new(1, Color3.fromHSV(1, 1, 1))
                    }), Parent = colorPickerObj.hueSlider
                })
                
                colorPickerObj.hueCursor = makeThingExist("Frame", {
                    BackgroundColor3 = Color3.new(1, 1, 1),
                    Position = UDim2.new(currentH, -7, 0.5, -7),
                    Size = UDim2.new(0, 14, 0, 14), ZIndex = 10001, Parent = colorPickerObj.hueSlider
                })
                makeThingExist("UICorner", {CornerRadius = UDim.new(1, 0), Parent = colorPickerObj.hueCursor})
                makeThingExist("UIStroke", {Color = Color3.fromRGB(40, 40, 40), Thickness = 2, Parent = colorPickerObj.hueCursor})
                
                local presetColors = {
                    Color3.fromRGB(38, 70, 83), Color3.fromRGB(42, 157, 143), 
                    Color3.fromRGB(233, 196, 106), Color3.fromRGB(244, 162, 97),
                    Color3.fromRGB(231, 111, 81), Color3.fromRGB(190, 49, 49),
                    Color3.fromRGB(40, 55, 114), Color3.fromRGB(68, 114, 196),
                    Color3.fromRGB(78, 166, 206), Color3.fromRGB(108, 225, 226)
                }
                
                local presetY = 145 * mobileScaleFactor
                for i, preset in ipairs(presetColors) do
                    local col = (i - 1) % 5
                    local row = math.floor((i - 1) / 5)
                    local presetBtn = makeThingExist("Frame", {
                        BackgroundColor3 = preset,
                        Position = UDim2.new(0, 10 + col * 38 * mobileScaleFactor, 0, presetY + row * 28 * mobileScaleFactor),
                        Size = UDim2.new(0, 32 * mobileScaleFactor, 0, 22 * mobileScaleFactor),
                        ZIndex = 10000, Parent = colorPickerObj.pickerHolder
                    })
                    makeThingExist("UICorner", {CornerRadius = UDim.new(1, 0), Parent = presetBtn})
                    
                    local presetClick = makeThingExist("TextButton", {
                        Text = "", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0),
                        ZIndex = 10001, Parent = presetBtn
                    })
                    presetClick.MouseButton1Click:Connect(function()
                        currentH, currentS, currentV = rgbToHsv(preset)
                        colorPickerObj.value = preset
                        colorPickerObj.colorPreview.BackgroundColor3 = preset
                        colorPickerObj.svBox.BackgroundColor3 = Color3.fromHSV(currentH, 1, 1)
                        colorPickerObj.svCursor.Position = UDim2.new(currentS, -6, 1 - currentV, -6)
                        colorPickerObj.hueCursor.Position = UDim2.new(currentH, -7, 0.5, -7)
                        refreshColorPickerSearchEntry()
                        groupObj.Library:_ShakeSnowOffTarget(colorPickerObj.colorPreview, 0.08)
                        colorPickerConfig.Callback(preset)
                    end)
                end
                
                local function updateColor()
                    colorPickerObj.value = Color3.fromHSV(currentH, currentS, currentV)
                    colorPickerObj.colorPreview.BackgroundColor3 = colorPickerObj.value
                    colorPickerObj.svBox.BackgroundColor3 = Color3.fromHSV(currentH, 1, 1)
                    refreshColorPickerSearchEntry()
                    colorPickerConfig.Callback(colorPickerObj.value)
                end
                
                local svClickBtn = makeThingExist("TextButton", {
                    Text = "", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0),
                    ZIndex = 10002, Parent = colorPickerObj.svBox
                })
                
                local svDragging = false
                svClickBtn.MouseButton1Down:Connect(function() svDragging = true end)
                groupObj.Library:_TrackConnection(thisInputServiceGoesHard.InputEnded:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                        svDragging = false
                    end
                end))
                groupObj.Library:_TrackConnection(thisInputServiceGoesHard.InputChanged:Connect(function(input)
                    if svDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                        local absPos, absSize = colorPickerObj.svBox.AbsolutePosition, colorPickerObj.svBox.AbsoluteSize
                        currentS = math.clamp((input.Position.X - absPos.X) / absSize.X, 0, 1)
                        currentV = math.clamp(1 - (input.Position.Y - absPos.Y) / absSize.Y, 0, 1)
                        colorPickerObj.svCursor.Position = UDim2.new(currentS, -6, 1 - currentV, -6)
                        updateColor()
                    end
                end))
                
                local hueClickBtn = makeThingExist("TextButton", {
                    Text = "", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0),
                    ZIndex = 10002, Parent = colorPickerObj.hueSlider
                })
                
                local hueDragging = false
                hueClickBtn.MouseButton1Down:Connect(function() hueDragging = true end)
                groupObj.Library:_TrackConnection(thisInputServiceGoesHard.InputEnded:Connect(function(input)
                    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                        hueDragging = false
                    end
                end))
                groupObj.Library:_TrackConnection(thisInputServiceGoesHard.InputChanged:Connect(function(input)
                    if hueDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                        local absPos, absSize = colorPickerObj.hueSlider.AbsolutePosition, colorPickerObj.hueSlider.AbsoluteSize
                        currentH = math.clamp((input.Position.X - absPos.X) / absSize.X, 0, 1)
                        colorPickerObj.hueCursor.Position = UDim2.new(currentH, -7, 0.5, -7)
                        updateColor()
                    end
                end))
                
                local pickerClickBtn = makeThingExist("TextButton", {
                    Text = "", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0),
                    Parent = colorPickerObj.colorPreview
                })
                
                local colorPickerPositionConn = nil
                local colorPickerOutsideConn = nil
                local function closeColorPicker(isInstant)
                    colorPickerObj.isOpen = false
                    if colorPickerPositionConn then
                        colorPickerPositionConn()
                        colorPickerPositionConn = nil
                    end
                    if colorPickerOutsideConn then
                        colorPickerOutsideConn:Disconnect()
                        colorPickerOutsideConn = nil
                    end
                    if isInstant then
                        colorPickerObj.pickerHolder.Size = UDim2.new(0, 200 * mobileScaleFactor, 0, 0)
                        colorPickerObj.pickerHolder.Visible = false
                        return
                    end
                    smoothMoveGoWoosh(colorPickerObj.pickerHolder, {
                        Size = UDim2.new(0, 200 * mobileScaleFactor, 0, 0)
                    }, 0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
                    task.delay(0.2, function()
                        if colorPickerObj.pickerHolder.Parent and not colorPickerObj.isOpen then
                            colorPickerObj.pickerHolder.Visible = false
                        end
                    end)
                end

                local function updatePickerPosition()
                    local absPos = colorPickerObj.colorPreview.AbsolutePosition
                    local absSize = colorPickerObj.colorPreview.AbsoluteSize
                    colorPickerObj.pickerHolder.Position = UDim2.new(0, absPos.X - 160 * mobileScaleFactor, 0, absPos.Y + absSize.Y + 5)
                end
                
                pickerClickBtn.MouseButton1Click:Connect(function()
                    colorPickerObj.isOpen = not colorPickerObj.isOpen
                    groupObj.Library:_ShakeSnowOffTarget(colorPickerObj.colorPreview, colorPickerObj.isOpen and 0.08 or 0.06)
                    if colorPickerObj.isOpen then
                        updatePickerPosition()
                        colorPickerObj.pickerHolder.Visible = true
                        smoothMoveGoWoosh(colorPickerObj.pickerHolder, {
                            Size = UDim2.new(0, 200 * mobileScaleFactor, 0, 210 * mobileScaleFactor)
                        }, 0.26, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
                        if colorPickerPositionConn then colorPickerPositionConn() end
                        colorPickerPositionConn = startFloatingPositionTracker(groupObj.Library, colorPickerObj.colorPreview, function()
                            if colorPickerObj.isOpen then
                                updatePickerPosition()
                            end
                        end)
                        if colorPickerOutsideConn then
                            colorPickerOutsideConn:Disconnect()
                            colorPickerOutsideConn = nil
                        end
                        colorPickerOutsideConn = groupObj.Library:_TrackConnection(thisInputServiceGoesHard.InputBegan:Connect(function(input)
                            if not colorPickerObj.isOpen then
                                return
                            end
                            local isPress = input.UserInputType == Enum.UserInputType.MouseButton1
                                or input.UserInputType == Enum.UserInputType.MouseButton2
                                or input.UserInputType == Enum.UserInputType.Touch
                            if not isPress then
                                return
                            end

                            local clickPosition = input.Position
                            local pickerPosition = colorPickerObj.pickerHolder.AbsolutePosition
                            local pickerSize = colorPickerObj.pickerHolder.AbsoluteSize
                            local previewPosition = colorPickerObj.colorPreview.AbsolutePosition
                            local previewSize = colorPickerObj.colorPreview.AbsoluteSize

                            local insidePicker = clickPosition.X >= pickerPosition.X and clickPosition.X <= (pickerPosition.X + pickerSize.X)
                                and clickPosition.Y >= pickerPosition.Y and clickPosition.Y <= (pickerPosition.Y + pickerSize.Y)
                            local insidePreview = clickPosition.X >= previewPosition.X and clickPosition.X <= (previewPosition.X + previewSize.X)
                                and clickPosition.Y >= previewPosition.Y and clickPosition.Y <= (previewPosition.Y + previewSize.Y)

                            if not insidePicker and not insidePreview then
                                closeColorPicker(false)
                            end
                        end))
                    else
                        closeColorPicker(false)
                    end
                end)
                
                function colorPickerObj:Set(color, silent)
                    colorPickerObj.value = color
                    currentH, currentS, currentV = rgbToHsv(color)
                    colorPickerObj.colorPreview.BackgroundColor3 = color
                    colorPickerObj.svBox.BackgroundColor3 = Color3.fromHSV(currentH, 1, 1)
                    colorPickerObj.svCursor.Position = UDim2.new(currentS, -6, 1 - currentV, -6)
                    colorPickerObj.hueCursor.Position = UDim2.new(currentH, -7, 0.5, -7)
                    refreshColorPickerSearchEntry()
                    if not silent then
                        groupObj.Library:_ShakeSnowOffTarget(colorPickerObj.colorPreview, 0.08)
                    end
                    if not silent then
                        colorPickerConfig.Callback(color)
                    end
                end
                
                function colorPickerObj:Get() return colorPickerObj.value end

                function colorPickerObj:Close()
                    closeColorPicker(true)
                end
                groupObj.Library:RegisterControl(colorPickerConfig.Flag, function()
                    return colorPickerObj:Get()
                end, function(value)
                    if typeof(value) == "Color3" then
                        colorPickerObj:Set(value, true)
                    end
                end)

                groupObj.elementYPos = groupObj.elementYPos + 31 * mobileScaleFactor
                updateGroupSizeYay()
                table.insert(groupObj.elementsInGroup, colorPickerObj)
                return colorPickerObj
            end
            
            table.insert(tabObj.groupsInTab, groupObj)
            updateGroupSizeYay()
            groupObj:SetCollapsed(groupObj.isCollapsed, true)
            return groupObj
        end
        
        table.insert(sectionObj.tabsInSection, tabObj)
        table.insert(sectionObj.Library.tabsGoWoosh, tabObj)
        
        if #sectionObj.Library.tabsGoWoosh == 1 then tabObj:Activate() end
        
        task.defer(function()
            local tabsHeight = sectionObj.tabLayoutThing.AbsoluteContentSize.Y
            sectionObj.tabHolderFrame.Size = UDim2.new(0, 148 * mobileScaleFactor, 0, tabsHeight)
            sectionObj.containerFrame.Size = UDim2.new(0, 160 * mobileScaleFactor, 0, 34 * mobileScaleFactor + tabsHeight + 10)
        end)
        
        if sectionObj.Library._searchQuery ~= "" then
            sectionObj.Library:ApplySearchFilter(sectionObj.Library._searchQuery)
        end
        
        return tabObj
    end
    
    table.insert(self.sectionsAreAwesome, sectionObj)
    return sectionObj
end

function superMegaAwesomeLibrary:SetAccentColor(color)
    if typeof(color) ~= "Color3" then
        return
    end
    self.config.AccentColor = color
    for _, section in ipairs(self.sectionsAreAwesome) do
        for _, tab in ipairs(section.tabsInSection or {}) do
            if tab.isActive and tab.buttonFrame then
                tab.buttonFrame.BackgroundColor3 = color
            end
            for _, group in ipairs(tab.groupsInTab or {}) do
                for _, element in ipairs(group.elementsInGroup or {}) do
                    if type(element) == "table" then
                        if element.switchFrame and element.value == true then
                            element.switchFrame.BackgroundColor3 = color
                        end
                        if element.fillFrame then
                            element.fillFrame.BackgroundColor3 = color
                        end
                        if element.knobCore then
                            element.knobCore.BackgroundColor3 = color
                        end
                        if element.knobGlow then
                            element.knobGlow.BackgroundColor3 = color
                        end
                        if element.knobStroke then
                            element.knobStroke.Color = color:Lerp(Color3.fromRGB(26, 26, 28), 0.2)
                        end
                        if element.toggleSwitchFrame and element.toggleValue == true then
                            element.toggleSwitchFrame.BackgroundColor3 = color
                        end
                    end
                end
            end
        end
    end
    self:_RefreshAccentCore()
    if self.uiSettingsToggleRefs then
        for _, toggleRef in ipairs(self.uiSettingsToggleRefs) do
            if toggleRef and type(toggleRef.Get) == "function" and type(toggleRef.Set) == "function" then
                toggleRef:Set(toggleRef:Get(), true)
            end
        end
    end
    self:_UpdateESPPreview(0)
end

function superMegaAwesomeLibrary:SetBackgroundImage(imageSource)
    self.config.BackgroundImageSource = imageSource
    self._backgroundImageState = resolveNexusUIBackgroundImageSource(imageSource)
    self.config.BackgroundImage = self._backgroundImageState.ResolvedImage or ""
    self:_ApplyBackgroundImage()
    return self.config.BackgroundImage ~= "", self._backgroundImageState.Error or self._backgroundImageState.LocalPath or self.config.BackgroundImage
end

function superMegaAwesomeLibrary:Destroy()
    if self._destroyed then return end

    pcall(function()
        self:_TryAutoSaveConfig(true)
    end)

    self._destroyed = true

    for _, section in ipairs(self.sectionsAreAwesome) do
        for _, tab in ipairs(section.tabsInSection or {}) do
            for _, group in ipairs(tab.groupsInTab or {}) do
                for _, element in ipairs(group.elementsInGroup or {}) do
                    if type(element) == "table" and type(element.Close) == "function" then
                        pcall(function()
                            element:Close()
                        end)
                    end
                end
            end
        end
    end

    if type(self._videoLayers) == "table" then
        for name, layer in pairs(self._videoLayers) do
            if type(layer) == "table" and type(layer.Destroy) == "function" then
                pcall(function()
                    layer:Destroy()
                end)
            end
            self._videoLayers[name] = nil
        end
    end

    if self.currentTabYay and type(self.currentTabYay.Deactivate) == "function" then
        pcall(function()
            self.currentTabYay:Deactivate()
        end)
        self.currentTabYay = nil
    end

    for i = #self._connections, 1, -1 do
        disconnectNexusConnection(self._connections[i])
        self._connections[i] = nil
    end

    self._smoothScrollFrames = {}
    self._refreshJobs = {}
    self._trackedControls = {}
    self:_ClearSnowflakes()
    self:_DestroyESPPreviewCharacter()
    self._fpsRollingWindow = table.create and table.create(self._fpsRollingSize or 60, 0) or {}
    self._fpsRollingTotal = 0
    self._fpsRollingIndex = 1
    self._fpsRollingCount = 0
    self._latestFPSValue = 0
    self._cachedViewportSize = Vector2.new(1280, 720)
    self._cachedViewportWidth = 1280
    self._cachedViewportHeight = 720
    self._cachedViewportAreaScale = 1
    self._espPreviewState = nil
    self._espPreviewProvider = nil
    self._espPreviewData = nil
    self._espPreviewWalkTrack = nil
    self._espPreviewAnimationId = nil
    self._espPreviewAvatar3DUserId = nil
    self._espPreviewAvatar3DImageUrl = nil
    self._espPreviewRotationYaw = nil
    self._espPreviewRotationTargetYaw = nil
    self._espPreviewAllowManualRotation = nil
    self._espPreviewPivotYOffset = nil
    self._espPreviewRotateCapture = nil
    self._espPreviewIsRotating = false
    self._espPreviewRotateInput = nil
    self._espPreviewRotateLastX = nil
    self._textGradientAnimationTime = nil
    self._gradientAnimationAccumulator = 0
    self._backgroundFxAccumulator = 0
    self._overlayUpdateAccumulator = 0
    self._watermarkUpdateAccumulator = 0
    self._watermarkLastWidth = 0
    self._snowSpawnAccumulator = 0
    self._gradientObjects = {}
    self._espPreviewProjectionCache = nil
    self._espPreviewProjectionDirty = true

    if self._blurEffectRef and self._blurEffectRef.Parent then
        self._blurEffectRef:Destroy()
    end
    self._blurEffectRef = nil

    if self._espPreviewPanel and self._espPreviewPanel.Parent then
        self._espPreviewPanel:Destroy()
    end
    self._espPreviewPanel = nil
    self._espPreviewViewport = nil
    self._espPreviewWorldModel = nil
    self._espPreviewCamera = nil
    self._espPreviewHighlight = nil
    self._espPreviewHeaderTag = nil
    self._espPreviewBox = nil
    self._espPreviewBoxStroke = nil
    self._espPreviewHealthTrack = nil
    self._espPreviewHealthFill = nil
    self._espPreviewDot = nil
    self._espPreviewTracer = nil
    self._espPreviewName = nil
    self._espPreviewItem = nil
    self._espPreviewDistance = nil
    self._espPreviewRotateCapture = nil

    if self.screenGuiYay and self.screenGuiYay.Parent then
        self.screenGuiYay:Destroy()
    end

    local sharedEnv = getNexusUISharedEnvironment()
    if rawget(sharedEnv, NexusUIRuntimeInstanceKey) == self or rawget(sharedEnv, LegacyNexusUIRuntimeInstanceKey) == self then
        rawset(sharedEnv, NexusUIRuntimeInstanceKey, nil)
        rawset(sharedEnv, LegacyNexusUIRuntimeInstanceKey, nil)
    end
end

return superMegaAwesomeLibrary