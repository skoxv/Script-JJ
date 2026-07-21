local palavras = {
    "UM!", "DOIS!", "TRÊS!", "QUATRO!", "CINCO!", "SEIS!", "SETE!", "OITO!", "NOVE!", "DEZ!",
    "ONZE!", "DOZE!", "TREZE!", "QUATORZE!", "QUINZE!", "DEZESSEIS!", "DEZESSETE!", "DEZOITO!", "DEZENOVE!", "VINTE!",
    "VINTE E UM!", "VINTE E DOIS!", "VINTE E TRÊS!", "VINTE E QUATRO!", "VINTE E CINCO!", "VINTE E SEIS!", "VINTE E SETE!", "VINTE E OITO!", "VINTE E NOVE!", "TRINTA!",
    "TRINTA E UM!", "TRINTA E DOIS!", "TRINTA E TRÊS!", "TRINTA E QUATRO!", "TRINTA E CINCO!", "TRINTA E SEIS!", "TRINTA E SETE!", "TRINTA E OITO!", "TRINTA E NOVE!", "QUARENTA!",
    "QUARENTA E UM!", "QUARENTA E DOIS!", "QUARENTA E TRÊS!", "QUARENTA E QUATRO!", "QUARENTA E CINCO!", "QUARENTA E SEIS!", "QUARENTA E SETE!", "QUARENTA E OITO!", "QUARENTA E NOVE!", "CINQUENTA!",
    "CINQUENTA E UM!", "CINQUENTA E DOIS!", "CINQUENTA E TRÊS!", "CINQUENTA E QUATRO!", "CINQUENTA E CINCO!", "CINQUENTA E SEIS!", "CINQUENTA E SETE!", "CINQUENTA E OITO!", "CINQUENTA E NOVE!", "SESSENTA!",
    "SESSENTA E UM!", "SESSENTA E DOIS!", "SESSENTA E TRÊS!", "SESSENTA E QUATRO!", "SESSENTA E CINCO!", "SESSENTA E SEIS!", "SESSENTA E SETE!", "SESSENTA E OITO!", "SESSENTA E NOVE!", "SETENTA!",
    "SETENTA E UM!", "SETENTA E DOIS!", "SETENTA E TRÊS!", "SETENTA E QUATRO!", "SETENTA E CINCO!", "SETENTA E SEIS!", "SETENTA E SETE!", "SETENTA E OITO!", "SETENTA E NOVE!", "OITENTA!",
    "OITENTA E UM!", "OITENTA E DOIS!", "OITENTA E TRÊS!", "OITENTA E QUATRO!", "OITENTA E CINCO!", "OITENTA E SEIS!", "OITENTA E SETE!", "OITENTA E OITO!", "OITENTA E NOVE!", "NOVENTA!",
    "NOVENTA E UM!", "NOVENTA E DOIS!", "NOVENTA E TRÊS!", "NOVENTA E QUATRO!", "NOVENTA E CINCO!", "NOVENTA E SEIS!", "NOVENTA E SETE!", "NOVENTA E OITO!", "NOVENTA E NOVE!", "CEM!",
    "CENTO E UM!", "CENTO E DOIS!", "CENTO E TRÊS!", "CENTO E QUATORZE!", "CENTO E QUINZE!", "CENTO E DEZESSEIS!", "CENTO E DEZESSETE!", "CENTO E DEZOITO!", "CENTO E DEZENOVE!", "CENTO E VINTE!",
    "CENTO E VINTE E UM!", "CENTO E VINTE E DOIS!", "CENTO E VINTE E TRÊS!", "CENTO E VINTE E QUATRO!", "CENTO E VINTE E CINCO!", "CENTO E VINTE E SEIS!", "CENTO E VINTE E SETE!", "CENTO E VINTE E OITO!", "CENTO E VINTE E NOVE!", "CENTO E TRINTA!",
    "CENTO E TRINTA E UM!", "CENTO E TRINTA E DOIS!", "CENTO E TRINTA E TRÊS!", "CENTO E TRINTA E QUATRO!", "CENTO E TRINTA E CINCO!", "CENTO E TRINTA E SEIS!", "CENTO E TRINTA E SETE!", "CENTO E TRINTA E OITO!", "CENTO E TRINTA E NOVE!", "CENTO E QUARENTA!",
    "CENTO E QUARENTA E UM!", "CENTO E QUARENTA E DOIS!", "CENTO E QUARENTA E TRÊS!", "CENTO E QUARENTA E QUATRO!", "CENTO E QUARENTA E CINCO!", "CENTO E QUARENTA E SEIS!", "CENTO E QUARENTA E SETE!", "CENTO E QUARENTA E OITO!", "CENTO E QUARENTA E NOVE!", "CENTO E CINQUENTA!",
    "CENTO E CINQUENTA E UM!", "CENTO E CINQUENTA E DOIS!", "CENTO E CINQUENTA E TRÊS!", "CENTO E CINQUENTA E QUATRO!", "CENTO E CINQUENTA E CINCO!", "CENTO E CINQUENTA E SEIS!", "CENTO E CINQUENTA E SETE!", "CENTO E CINQUENTA E OITO!", "CENTO E CINQUENTA E NOVE!", "CENTO E SESSENTA!",
    "CENTO E SESSENTA E UM!", "CENTO E SESSENTA E DOIS!", "CENTO E SESSENTA E TRÊS!", "CENTO E SESSENTA E QUATRO!", "CENTO E SESSENTA E CINCO!", "CENTO E SESSENTA E SEIS!", "CENTO E SETENTA E SETE!", "CENTO E SESSENTA E OITO!", "CENTO E SESSENTA E NOVE!", "CENTO E SETENTA!",
    "CENTO E SETENTA E UM!", "CENTO E SETENTA E DOIS!", "CENTO E SETENTA E TRÊS!", "CENTO E SETENTA E QUATRO!", "CENTO E SETENTA E CINCO!", "CENTO E SETENTA E SEIS!", "CENTO E SETENTA E SETE!", "CENTO E SETENTA E OITO!", "CENTO E SETENTA E NOVE!", "CENTO E OITENTA!",
    "CENTO E OITENTA E UM!", "CENTO E OITENTA E DOIS!", "CENTO E OITENTA E TRÊS!", "CENTO E OITENTA E QUATRO!", "CENTO E OITENTA E CINCO!", "CENTO E OITENTA E SEIS!", "CENTO E OITENTA E SETE!", "CENTO E OITENTA E OITO!", "CENTO E OITENTA E NOVE!", "CENTO E NOVENTA!",
    "CENTO E NOVENTA E UM!", "CENTO E NOVENTA E DOIS!", "CENTO E NOVENTA E TRÊS!", "CENTO E NOVENTA E QUATRO!", "CENTO E NOVENTA E CINCO!", "CENTO E NOVENTA E SEIS!", "CENTO E NOVENTA E SETE!", "CENTO E NOVENTA E OITO!", "CENTO E NOVENTA E NOVE!", "DUZENTOS!",
    "DUZENTOS E UM!", "DUZENTOS E DOIS!", "DUZENTOS E TRÊS!", "DUZENTOS E QUATRO!", "DUZENTOS E CINCO!", "DUZENTOS E SEIS!", "DUZENTOS E SETE!", "DUZENTOS E OITO!", "DUZENTOS E NOVE!", "DUZENTOS E DEZ!",
    "DUZENTOS E ONZE!", "DUZENTOS E DOZE!", "DUZENTOS E TREZE!", "DUZENTOS E QUATORZE!", "DUZENTOS E QUINZE!", "DUZENTOS E DEZESSEIS!", "DUZENTOS E DEZESSETE!", "DUZENTOS E DEZOITO!", "DUZENTOS E DEZENOVE!", "DUZENTOS E VINTE!",
    "DUZENTOS E VINTE E UM!", "DUZENTOS E VINTE E DOIS!", "DUZENTOS E VINTE E TRÊS!", "DUZENTOS E VINTE E QUATRO!", "DUZENTOS E VINTE E CINCO!", "DUZENTOS E VINTE E SEIS!", "DUZENTOS E VINTE E SETE!", "DUZENTOS E VINTE E OITO!", "DUZENTOS E VINTE E NOVE!", "DUZENTOS E TRINTA!",
    "DUZENTOS E TRINTA E UM!", "DUZENTOS E TRINTA E DOIS!", "DUZENTOS E TRINTA E TRÊS!", "DUZENTOS E TRINTA E QUATRO!", "DUZENTOS E TRINTA E CINCO!", "DUZENTOS E TRINTA E SEIS!", "DUZENTOS E TRINTA E SETE!", "DUZENTOS E TRINTA E OITO!", "DUZENTOS E TRINTA E NOVE!", "DUZENTOS E QUARENTA!",
    "DUZENTOS E QUARENTA E UM!", "DUZENTOS E QUARENTA E DOIS!", "DUZENTOS E QUARENTA E TRÊS!", "DUZENTOS E QUARENTA E QUATRO!", "DUZENTOS E QUARENTA E CINCO!", "DUZENTOS E QUARENTA E SEIS!", "DUZENTOS E SETENTA E SETE!", "DUZENTOS E QUARENTA E OITO!", "DUZENTOS E QUARENTA E NOVE!", "DUZENTOS E CINQUENTA!",
    "DUZENTOS E CINQUENTA E UM!", "DUZENTOS E CINQUENTA E DOIS!", "DUZENTOS E CINQUENTA E TRÊS!", "DUZENTOS E CINQUENTA E QUATRO!", "DUZENTOS E CINQUENTA E CINCO!", "DUZENTOS E CINQUENTA E SEIS!", "DUZENTOS E SETENTA E SETE!", "DUZENTOS E CINQUENTA E OITO!", "DUZENTOS E CINQUENTA E NOVE!", "DUZENTOS E SESSENTA!",
    "DUZENTOS E SESSENTA E UM!", "DUZENTOS E SESSENTA E DOIS!", "DUZENTOS E SESSENTA E TRÊS!", "DUZENTOS E SESSENTA E QUATRO!", "DUZENTOS E SESSENTA E CINCO!", "DUZENTOS E SESSENTA E SEIS!", "DUZENTOS E SETENTA E SETE!", "DUZENTOS E SESSENTA E OITO!", "DUZENTOS E SESSENTA E NOVE!", "DUZENTOS E SETENTA!",
    "DUZENTOS E SETENTA E UM!", "DUZENTOS E SETENTA E DOIS!", "DUZENTOS E SETENTA E TRÊS!", "DUZENTOS E SETENTA E QUATRO!", "DUZENTOS E SETENTA E CINCO!", "DUZENTOS E SETENTA E SEIS!", "DUZENTOS E SETENTA E SETE!", "DUZENTOS E SETENTA E OITO!", "DUZENTOS E SETENTA E NOVE!", "DUZENTOS E OITENTA!",
    "DUZENTOS E OITENTA E UM!", "DUZENTOS E OITENTA E DOIS!", "DUZENTOS E OITENTA E TRÊS!", "DUZENTOS E OITENTA E QUATRO!", "DUZENTOS E OITENTA E CINCO!", "DUZENTOS E OITENTA E SEIS!", "DUZENTOS E SETENTA E SETE!", "DUZENTOS E OITENTA E OITO!", "DUZENTOS E OITENTA E NOVE!", "DUZENTOS E NOVENTA!",
    "DUZENTOS E NOVENTA E UM!", "DUZENTOS E NOVENTA E DOIS!", "DUZENTOS E NOVENTA E TRÊS!", "DUZENTOS E NOVENTA E QUATRO!", "DUZENTOS E NOVENTA E CINCO!", "DUZENTOS E NOVENTA E SEIS!", "DUZENTOS E SETENTA E SETE!", "DUZENTOS E NOVENTA E OITO!", "DUZENTOS E NOVENTA E NOVE!", "TREZENTOS!",
    "TREZENTOS E UM!", "TREZENTOS E DOIS!", "TREZENTOS E TRÊS!", "TREZENTOS E QUATRO!", "TREZENTOS E CINCO!", "TREZENTOS E SEIS!", "TREZENTOS E SETE!", "TREZENTOS E OITO!", "TREZENTOS E NOVE!", "TREZENTOS E DEZ!",
    "TREZENTOS E ONZE!", "TREZENTOS E DOZE!", "TREZENTOS E TREZE!", "TREZENTOS E QUATORZE!", "TREZENTOS E QUINZE!", "TREZENTOS E DEZESSEIS!", "TREZENTOS E DEZESSETE!", "TREZENTOS E DEZOITO!", "TREZENTOS E DEZENOVE!", "TREZENTOS E VINTE!",
    "TREZENTOS E VINTE E UM!", "TREZENTOS E VINTE E DOIS!", "TREZENTOS E VINTE E TRÊS!", "TREZENTOS E VINTE E QUATRO!", "TREZENTOS E VINTE E CINCO!", "TREZENTOS E VINTE E SEIS!", "TREZENTOS E VINTE E SETE!", "TREZENTOS E VINTE E OITO!", "TREZENTOS E VINTE E NOVE!", "TREZENTOS E TRINTA!",
    "TREZENTOS E TRINTA E UM!", "TREZENTOS E TRINTA E DOIS!", "TREZENTOS E TRINTA E TRÊS!", "TREZENTOS E TRINTA E QUATRO!", "TREZENTOS E TRINTA E CINCO!", "TREZENTOS E TRINTA E SEIS!", "TREZENTOS E TRINTA E SETE!", "TREZENTOS E TRINTA E OITO!", "TREZENTOS E TRINTA E NOVE!", "TREZENTOS E QUARENTA!",
    "TREZENTOS E QUARENTA E UM!", "TREZENTOS E QUARENTA E DOIS!", "TREZENTOS E QUARENTA E TRÊS!", "TREZENTOS E QUARENTA E QUATRO!", "TREZENTOS E QUARENTA E CINCO!", "TREZENTOS E QUARENTA E SEIS!", "TREZENTOS E QUARENTA E SETE!", "TREZENTOS E QUARENTA E OITO!", "TREZENTOS E QUARENTA E NOVE!", "TREZENTOS E CINQUENTA!",
    "TREZENTOS E CINQUENTA E UM!", "TREZENTOS E CINQUENTA E DOIS!", "TREZENTOS E CINQUENTA E TRÊS!", "TREZENTOS E CINQUENTA E QUATRO!", "TREZENTOS E CINQUENTA E CINCO!", "TREZENTOS E CINQUENTA E SEIS!", "TREZENTOS E SETENTA E SETE!", "TREZENTOS E CINQUENTA E OITO!", "TREZENTOS E CINQUENTA E NOVE!", "TREZENTOS E SESSENTA!",
    "TREZENTOS E SESSENTA E UM!", "TREZENTOS E SESSENTA E DOIS!", "TREZENTOS E SESSENTA E TRÊS!", "TREZENTOS E SESSENTA E QUATRO!", "TREZENTOS E SESSENTA E CINCO!", "TREZENTOS E SESSENTA E SEIS!", "TREZENTOS E SETENTA E SETE!", "TREZENTOS E SESSENTA E OITO!", "TREZENTOS E SESSENTA E NOVE!", "TREZENTOS E SETENTA!",
    "TREZENTOS E SETENTA E UM!", "TREZENTOS E SETENTA E DOIS!", "TREZENTOS E SETENTA E TRÊS!", "TREZENTOS E SETENTA E QUATRO!", "TREZENTOS E SETENTA E CINCO!", "TREZENTOS E SETENTA E SEIS!", "TREZENTOS E SETENTA E SETE!", "TREZENTOS E SETENTA E OITO!", "TREZENTOS E SETENTA E NOVE!", "TREZENTOS E OITENTA!",
    "TREZENTOS E OITENTA E UM!", "TREZENTOS E OITENTA E DOIS!", "TREZENTOS E OITENTA E TRÊS!", "TREZENTOS E OITENTA E QUATRO!", "TREZENTOS E OITENTA E CINCO!", "TREZENTOS E OITENTA E SEIS!", "TREZENTOS E SETENTA E SETE!", "TREZENTOS E OITENTA E OITO!", "TREZENTOS E OITENTA E NOVE!", "TREZENTOS E NOVENTA!",
    "TREZENTOS E NOVENTA E UM!", "TREZENTOS E NOVENTA E DOIS!", "TREZENTOS E NOVENTA E TRÊS!", "TREZENTOS E NOVENTA E QUATRO!", "TREZENTOS E NOVENTA E CINCO!", "TREZENTOS E NOVENTA E SEIS!", "TREZENTOS E SETENTA E SETE!", "TREZENTOS E NOVENTA E OITO!", "TREZENTOS E NOVENTA E NOVE!", "QUATROCENTOS!"
}

local TextChatService = game:GetService("TextChatService")
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local rodando = false
local pausado = false
local autojump = false
local modoFlexoes = false
local indiceAtual = 1
local delayEntreEnvios = 2

local palavrasFlexoes = {}
if palavras then
    for i, v in ipairs(palavras) do
        local limpo = v:gsub("!", "")
        local comEspacos = ""
        local len = #limpo
        local idx = 1
        while idx <= len do
            local byte = string.byte(limpo, idx)
            local caractere = ""
            if byte >= 192 and byte <= 223 then
                caractere = string.sub(limpo, idx, idx + 1)
                idx = idx + 2
            elseif byte >= 224 and byte <= 239 then
                caractere = string.sub(limpo, idx, idx + 2)
                idx = idx + 3
            elseif byte >= 240 and byte <= 247 then
                caractere = string.sub(limpo, idx, idx + 3)
                idx = idx + 4
            else
                caractere = string.sub(limpo, idx, idx)
                idx = idx + 1
            end
            if caractere ~= " " then
                comEspacos = comEspacos .. caractere .. " "
            else
                comEspacos = comEspacos .. "  "
            end
        end
        comEspacos = comEspacos:gsub("%s+$", "") .. " !"
        palavrasFlexoes[i] = comEspacos
    end
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "AutoJJGui"
ScreenGui.ResetOnSpawn = false

local sucesso, resultado = pcall(function()
    ScreenGui.Parent = CoreGui
end)
if not sucesso then
    ScreenGui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
end

-- Tamanhos ajustados: área de hover minimizada maior (40px de altura)
local tamanhoMinimizado = UDim2.new(0, 200, 0, 40)
local tamanhoExpandido = UDim2.new(0, 200, 0, 280)

local Frame = Instance.new("Frame")
Frame.Size = tamanhoMinimizado
Frame.AnchorPoint = Vector2.new(0, 1)
Frame.Position = UDim2.new(0, 10, 1, -10)
Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Frame.BorderSizePixel = 0
Frame.Active = true
Frame.ClipsDescendants = true
Frame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 8)
UICorner.Parent = Frame

-- Animação mais lenta (0.45s) para dar tempo de passar o mouse com calma
local infoTween = TweenInfo.new(0.45, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)

Frame.MouseEnter:Connect(function()
    TweenService:Create(Frame, infoTween, {Size = tamanhoExpandido}):Play()
end)

Frame.MouseLeave:Connect(function()
    if not arrastando then
        TweenService:Create(Frame, infoTween, {Size = tamanhoMinimizado}):Play()
    end
end)

local Titulo = Instance.new("TextLabel")
Titulo.Size = UDim2.new(1, -30, 0, 40)
Titulo.Position = UDim2.new(0, 8, 0, 0)
Titulo.BackgroundTransparency = 1
Titulo.TextColor3 = Color3.fromRGB(255, 255, 255)
Titulo.Text = "Metodo JJ do SKO"
Titulo.Font = Enum.Font.SourceSansBold
Titulo.TextSize = 16
Titulo.TextXAlignment = Enum.TextXAlignment.Left
Titulo.Parent = Frame

-- Botão de Fechar (X)
local BotaoFechar = Instance.new("TextButton")
BotaoFechar.Size = UDim2.new(0, 28, 0, 28)
BotaoFechar.Position = UDim2.new(1, -32, 0, 6)
BotaoFechar.BackgroundTransparency = 1
BotaoFechar.TextColor3 = Color3.fromRGB(200, 200, 200)
BotaoFechar.Text = "X"
BotaoFechar.Font = Enum.Font.SourceSansBold
BotaoFechar.TextSize = 16
BotaoFechar.Parent = Frame

BotaoFechar.MouseEnter:Connect(function()
    BotaoFechar.TextColor3 = Color3.fromRGB(231, 76, 60)
end)

BotaoFechar.MouseLeave:Connect(function()
    BotaoFechar.TextColor3 = Color3.fromRGB(200, 200, 200)
end)

BotaoFechar.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

local Botao = Instance.new("TextButton")
Botao.Size = UDim2.new(0, 160, 0, 35)
Botao.Position = UDim2.new(0.5, -80, 0, 45)
Botao.BackgroundColor3 = Color3.fromRGB(46, 204, 113)
Botao.TextColor3 = Color3.fromRGB(255, 255, 255)
Botao.Text = "INICIAR"
Botao.Font = Enum.Font.SourceSansBold
Botao.TextSize = 16
Botao.Parent = Frame

local BotaoCorner = Instance.new("UICorner")
BotaoCorner.CornerRadius = UDim.new(0, 6)
BotaoCorner.Parent = Botao

local BotaoPause = Instance.new("TextButton")
BotaoPause.Size = UDim2.new(0, 160, 0, 35)
BotaoPause.Position = UDim2.new(0.5, -80, 0, 85)
BotaoPause.BackgroundColor3 = Color3.fromRGB(241, 196, 15)
BotaoPause.TextColor3 = Color3.fromRGB(255, 255, 255)
BotaoPause.Text = "PAUSAR"
BotaoPause.Font = Enum.Font.SourceSansBold
BotaoPause.TextSize = 14
BotaoPause.Parent = Frame

local PauseCorner = Instance.new("UICorner")
PauseCorner.CornerRadius = UDim.new(0, 6)
PauseCorner.Parent = BotaoPause

local BotaoModo = Instance.new("TextButton")
BotaoModo.Size = UDim2.new(0, 160, 0, 35)
BotaoModo.Position = UDim2.new(0.5, -80, 0, 125)
BotaoModo.BackgroundColor3 = Color3.fromRGB(52, 152, 219)
BotaoModo.TextColor3 = Color3.fromRGB(255, 255, 255)
BotaoModo.Text = "MODO: JJ"
BotaoModo.Font = Enum.Font.SourceSansBold
BotaoModo.TextSize = 14
BotaoModo.Parent = Frame

local ModoCorner = Instance.new("UICorner")
ModoCorner.CornerRadius = UDim.new(0, 6)
ModoCorner.Parent = BotaoModo

local BotaoJump = Instance.new("TextButton")
BotaoJump.Size = UDim2.new(0, 160, 0, 35)
BotaoJump.Position = UDim2.new(0.5, -80, 0, 165)
BotaoJump.BackgroundColor3 = Color3.fromRGB(231, 76, 60)
BotaoJump.TextColor3 = Color3.fromRGB(255, 255, 255)
BotaoJump.Text = "AUTOJUMP: DESLIGADO"
BotaoJump.Font = Enum.Font.SourceSansBold
BotaoJump.TextSize = 14
BotaoJump.Parent = Frame

local JumpCorner = Instance.new("UICorner")
JumpCorner.CornerRadius = UDim.new(0, 6)
JumpCorner.Parent = BotaoJump

local SliderLabel = Instance.new("TextLabel")
SliderLabel.Size = UDim2.new(0, 160, 0, 20)
SliderLabel.Position = UDim2.new(0.5, -80, 0, 205)
SliderLabel.BackgroundTransparency = 1
SliderLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
SliderLabel.Text = "Delay: 2.0s"
SliderLabel.Font = Enum.Font.SourceSansBold
SliderLabel.TextSize = 14
SliderLabel.Parent = Frame

local SliderFundo = Instance.new("Frame")
SliderFundo.Size = UDim2.new(0, 160, 0, 8)
SliderFundo.Position = UDim2.new(0.5, -80, 0, 235)
SliderFundo.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
SliderFundo.BorderSizePixel = 0
SliderFundo.Parent = Frame

local SliderFundoCorner = Instance.new("UICorner")
SliderFundoCorner.CornerRadius = UDim.new(0, 4)
SliderFundoCorner.Parent = SliderFundo

local SliderBotao = Instance.new("TextButton")
SliderBotao.Size = UDim2.new(0, 16, 0, 16)
SliderBotao.Position = UDim2.new(0.487, -8, 0.5, -8)
SliderBotao.BackgroundColor3 = Color3.fromRGB(52, 152, 219)
SliderBotao.Text = ""
SliderBotao.Parent = SliderFundo

local SliderBotaoCorner = Instance.new("UICorner")
SliderBotaoCorner.CornerRadius = UDim.new(1, 0)
SliderBotaoCorner.Parent = SliderBotao

local arrastando = false

SliderBotao.MouseButton1Down:Connect(function()
    arrastando = true
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        arrastando = false
        TweenService:Create(Frame, infoTween, {Size = tamanhoMinimizado}):Play()
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if arrastando and input.UserInputType == Enum.UserInputType.MouseMovement then
        local xMax = SliderFundo.AbsoluteSize.X
        local xMouse = input.Position.X - SliderFundo.AbsolutePosition.X
        local pct = math.clamp(xMouse / xMax, 0, 1)
        
        SliderBotao.Position = UDim2.new(pct, -8, 0.5, -8)
        
        local valor = 0.1 + (pct * (4 - 0.1))
        delayEntreEnvios = math.round(valor * 10) / 10
        SliderLabel.Text = "Delay: " .. string.format("%.1f", delayEntreEnvios) .. "s"
    end
end)

local function enviarMensagemNoChat(texto)
    if TextChatService.TextChannels:FindFirstChild("RBXGeneral") then
        TextChatService.TextChannels.RBXGeneral:SendAsync(texto)
    else
        local chatEvents = game:GetService("ReplicatedStorage"):FindFirstChild("DefaultChatSystemChatEvents")
        if chatEvents and chatEvents:FindFirstChild("SayMessageRequest") then
            chatEvents.SayMessageRequest:FireServer(texto, "All")
        end
    end
end

local function forcarPulo()
    local jogador = Players.LocalPlayer
    if jogador and jogador.Character then
        local humanoid = jogador.Character:FindFirstChildOfClass("Humanoid")
        if humanoid then
            humanoid.Jump = true
        end
    end
end

task.spawn(function()
    while true do
        if rodando and not pausado then
            local listaAtual = modoFlexoes and palavrasFlexoes or palavras
            if listaAtual and indiceAtual <= #listaAtual then
                local palavraAtual = listaAtual[indiceAtual]
                enviarMensagemNoChat(palavraAtual)
                
                if autojump then
                    task.defer(forcarPulo)
                end
                
                indiceAtual = indiceAtual + 1
                task.wait(delayEntreEnvios)
            else
                rodando = false
                pausado = false
                indiceAtual = 1
                Botao.Text = "INICIAR"
                Botao.BackgroundColor3 = Color3.fromRGB(46, 204, 113)
                BotaoPause.Text = "PAUSAR"
                BotaoPause.BackgroundColor3 = Color3.fromRGB(241, 196, 15)
            end
        else
            task.wait(0.2)
        end
    end
end)

Botao.MouseButton1Click:Connect(function()
    rodando = not rodando
    if rodando then
        Botao.Text = "PARAR"
        Botao.BackgroundColor3 = Color3.fromRGB(231, 76, 60)
    else
        Botao.Text = "INICIAR"
        Botao.BackgroundColor3 = Color3.fromRGB(46, 204, 113)
        pausado = false
        BotaoPause.Text = "PAUSAR"
        BotaoPause.BackgroundColor3 = Color3.fromRGB(241, 196, 15)
        indiceAtual = 1
    end
end)

BotaoPause.MouseButton1Click:Connect(function()
    if not rodando then return end
    pausado = not pausado
    if pausado then
        BotaoPause.Text = "DESPAUSAR"
        BotaoPause.BackgroundColor3 = Color3.fromRGB(46, 204, 113)
    else
        BotaoPause.Text = "PAUSAR"
        BotaoPause.BackgroundColor3 = Color3.fromRGB(241, 196, 15)
    end
end)

BotaoModo.MouseButton1Click:Connect(function()
    modoFlexoes = not modoFlexoes
    indiceAtual = 1
    if modoFlexoes then
        BotaoModo.Text = "MODO: FLEXÕES"
        BotaoModo.BackgroundColor3 = Color3.fromRGB(155, 89, 182)
    else
        BotaoModo.Text = "MODO: JJ"
        BotaoModo.BackgroundColor3 = Color3.fromRGB(52, 152, 219)
    end
end)

BotaoJump.MouseButton1Click:Connect(function()
    autojump = not autojump
    if autojump then
        BotaoJump.Text = "AUTOJUMP: LIGADO"
        BotaoJump.BackgroundColor3 = Color3.fromRGB(46, 204, 113)
    else
        BotaoJump.Text = "AUTOJUMP: DESLIGADO"
        BotaoJump.BackgroundColor3 = Color3.fromRGB(231, 76, 60)
    end
end)