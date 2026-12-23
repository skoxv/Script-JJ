--!nocheck
-- Metodo JJ do SKO — original UI, modo Alternar, Começar de:, Parar em:, hover fix

local TextChatService = game:GetService("TextChatService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

-- ===================== NUMBER NAMING (pure, tested outside Luau before porting) =====================
local UNIDADES = { [0] = "", [1] = "UM", [2] = "DOIS", [3] = "TRÊS", [4] = "QUATRO", [5] = "CINCO", [6] = "SEIS", [7] = "SETE", [8] = "OITO", [9] = "NOVE" }
local DEZ_A_19 = { [10] = "DEZ", [11] = "ONZE", [12] = "DOZE", [13] = "TREZE", [14] = "QUATORZE", [15] = "QUINZE", [16] = "DEZESSEIS", [17] = "DEZESSETE", [18] = "DEZOITO", [19] = "DEZENOVE" }
local DEZENAS   = { [2] = "VINTE", [3] = "TRINTA", [4] = "QUARENTA", [5] = "CINQUENTA", [6] = "SESSENTA", [7] = "SETENTA", [8] = "OITENTA", [9] = "NOVENTA" }
local CENTENAS  = { [1] = "CENTO", [2] = "DUZENTOS", [3] = "TREZENTOS", [4] = "QUATROCENTOS", [5] = "QUINHENTOS", [6] = "SEISCENTOS", [7] = "SETECENTOS", [8] = "OITOCENTOS", [9] = "NOVECENTOS" }

local function under100(n)
	if n == 0 then return "" end
	if n < 10 then return UNIDADES[n] end
	if n < 20 then return DEZ_A_19[n] end
	local d, u = math.floor(n / 10), n % 10
	if u == 0 then return DEZENAS[d] end
	return DEZENAS[d] .. " E " .. UNIDADES[u]
end

local function under1000(n)
	if n == 0 then return "" end
	if n == 100 then return "CEM" end
	local c, r = math.floor(n / 100), n % 100
	if c == 0 then return under100(r) end
	if r == 0 then return CENTENAS[c] end
	return CENTENAS[c] .. " E " .. under100(r)
end

local function numberName(n)
	if n <= 0 then return "ZERO" end
	local milhoes = math.floor(n / 1000000)
	local resto = n % 1000000
	local milhares = math.floor(resto / 1000)
	local unidades = resto % 1000
	local parts = {}
	if milhoes > 0 then
		parts[#parts + 1] = (milhoes == 1) and "UM MILHÃO" or (under1000(milhoes) .. " MILHÕES")
	end
	if milhares > 0 then
		parts[#parts + 1] = (milhares == 1) and "MIL" or (under1000(milhares) .. " MIL")
	end
	if unidades > 0 then
		parts[#parts + 1] = under1000(unidades)
	end
	if #parts == 0 then return "ZERO" end
	if #parts == 1 then return parts[1] end
	local head = table.concat(parts, " ", 1, #parts - 1)
	local last = parts[#parts]
	if unidades > 0 and unidades < 100 then return head .. " E " .. last end
	return head .. " " .. last
end

local function spaceOut(word)
	local pieces = {}
	for _, cp in utf8.codes(word) do
		local ch = utf8.char(cp)
		pieces[#pieces + 1] = (ch == " ") and "  " or (ch .. " ")
	end
	return (table.concat(pieces):gsub("%s+$", "")) .. " !"
end

-- mode: "JJ" (always plain), "FLEXOES" (always spaced), "ALTERNAR" (plain, spaced, plain, spaced, ...)
local function formatNumero(n, mode, seqIndex)
	local nome = numberName(n)
	if mode == "FLEXOES" then return spaceOut(nome) end
	if mode == "ALTERNAR" then
		if seqIndex % 2 == 1 then return nome .. "!" else return spaceOut(nome) end
	end
	return nome .. "!" -- "JJ"
end

-- ===================== STATE =====================
local rodando = false
local pausado = false
local autojump = false
local modo = "JJ" -- "JJ" | "FLEXOES" | "ALTERNAR"
local numeroInicio = 1
local numeroParar = nil -- nil = no auto-pause point
local numeroAtual = 1
local seqIndex = 1
local delayEntreEnvios = 2
local arrastando = false

-- ===================== CHAT / INPUT =====================
local function enviarMensagemNoChat(texto)
	local ok = pcall(function()
		TextChatService.TextChannels.RBXGeneral:SendAsync(texto)
	end)
	if not ok then
		local chatEvents = ReplicatedStorage:FindFirstChild("DefaultChatSystemChatEvents")
		if chatEvents and chatEvents:FindFirstChild("SayMessageRequest") then
			chatEvents.SayMessageRequest:FireServer(texto, "All")
		end
	end
end

local function forcarPulo()
	local jogador = Players.LocalPlayer
	local humanoid = jogador and jogador.Character and jogador.Character:FindFirstChildOfClass("Humanoid")
	if humanoid then humanoid.Jump = true end
end

-- ===================== UI (original style) =====================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "AutoJJGui"
ScreenGui.ResetOnSpawn = false
local sucesso = pcall(function() ScreenGui.Parent = CoreGui end)
if not sucesso then ScreenGui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui") end

local tamanhoMinimizado = UDim2.new(0, 200, 0, 40)
local tamanhoExpandido = UDim2.new(0, 200, 0, 370)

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

local infoTween = TweenInfo.new(0.45, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)

-- "Near" zone: bigger and more forgiving than Frame's own bounds, so the panel
-- only collapses once the mouse has genuinely left the area around it, and
-- clicking buttons inside the panel never triggers a collapse by itself.
local MARGEM_PROXIMO = 30 -- px of extra margin on every side, UI feel value
local DEBOUNCE_SAIR = 0.6 -- seconds the mouse must stay away before collapsing

local HoverZone = Instance.new("Frame")
HoverZone.BackgroundTransparency = 1
HoverZone.BorderSizePixel = 0
HoverZone.Active = true
HoverZone.AnchorPoint = Vector2.new(0, 1)
HoverZone.Position = UDim2.new(0, 10 - MARGEM_PROXIMO, 1, -10 + MARGEM_PROXIMO)
HoverZone.Size = UDim2.new(0, tamanhoExpandido.X.Offset + MARGEM_PROXIMO * 2, 0, tamanhoExpandido.Y.Offset + MARGEM_PROXIMO * 2)
HoverZone.ZIndex = 0
HoverZone.Parent = ScreenGui

local mouseProximo = false
local saindoToken = 0
local function definirProximo(v)
	mouseProximo = v
	saindoToken += 1
	if v then
		TweenService:Create(Frame, infoTween, { Size = tamanhoExpandido }):Play()
	else
		local meu = saindoToken
		task.delay(DEBOUNCE_SAIR, function()
			if saindoToken == meu and not arrastando and not mouseProximo then
				TweenService:Create(Frame, infoTween, { Size = tamanhoMinimizado }):Play()
			end
		end)
	end
end
HoverZone.MouseEnter:Connect(function() definirProximo(true) end)
HoverZone.MouseLeave:Connect(function() definirProximo(false) end)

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

local BotaoFechar = Instance.new("TextButton")
BotaoFechar.Size = UDim2.new(0, 28, 0, 28)
BotaoFechar.Position = UDim2.new(1, -32, 0, 6)
BotaoFechar.BackgroundTransparency = 1
BotaoFechar.TextColor3 = Color3.fromRGB(200, 200, 200)
BotaoFechar.Text = "X"
BotaoFechar.Font = Enum.Font.SourceSansBold
BotaoFechar.TextSize = 16
BotaoFechar.Parent = Frame

BotaoFechar.MouseEnter:Connect(function() BotaoFechar.TextColor3 = Color3.fromRGB(231, 76, 60) end)
BotaoFechar.MouseLeave:Connect(function() BotaoFechar.TextColor3 = Color3.fromRGB(200, 200, 200) end)
BotaoFechar.MouseButton1Click:Connect(function() ScreenGui:Destroy() end)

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

local MODOS_ORDEM = { "JJ", "FLEXOES", "ALTERNAR" }
local MODOS_LABEL = { JJ = "MODO: JJ", FLEXOES = "MODO: FLEXÕES", ALTERNAR = "MODO: ALTERNAR" }
local MODOS_COR = {
	JJ = Color3.fromRGB(52, 152, 219),
	FLEXOES = Color3.fromRGB(155, 89, 182),
	ALTERNAR = Color3.fromRGB(230, 126, 34),
}
BotaoModo.MouseButton1Click:Connect(function()
	local i = table.find(MODOS_ORDEM, modo) or 1
	modo = MODOS_ORDEM[(i % #MODOS_ORDEM) + 1]
	BotaoModo.Text = MODOS_LABEL[modo]
	BotaoModo.BackgroundColor3 = MODOS_COR[modo]
end)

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

-- Começar de:
local LabelInicio = Instance.new("TextLabel")
LabelInicio.Size = UDim2.new(0, 160, 0, 18)
LabelInicio.Position = UDim2.new(0.5, -80, 0, 205)
LabelInicio.BackgroundTransparency = 1
LabelInicio.TextColor3 = Color3.fromRGB(255, 255, 255)
LabelInicio.Text = "Começar de:"
LabelInicio.Font = Enum.Font.SourceSansBold
LabelInicio.TextSize = 14
LabelInicio.TextXAlignment = Enum.TextXAlignment.Left
LabelInicio.Parent = Frame

local CaixaInicio = Instance.new("TextBox")
CaixaInicio.Size = UDim2.new(0, 160, 0, 28)
CaixaInicio.Position = UDim2.new(0.5, -80, 0, 225)
CaixaInicio.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
CaixaInicio.TextColor3 = Color3.fromRGB(255, 255, 255)
CaixaInicio.PlaceholderText = "1"
CaixaInicio.PlaceholderColor3 = Color3.fromRGB(150, 150, 150)
CaixaInicio.Text = ""
CaixaInicio.ClearTextOnFocus = false
CaixaInicio.Font = Enum.Font.SourceSans
CaixaInicio.TextSize = 14
CaixaInicio.Parent = Frame

local CaixaInicioCorner = Instance.new("UICorner")
CaixaInicioCorner.CornerRadius = UDim.new(0, 6)
CaixaInicioCorner.Parent = CaixaInicio

CaixaInicio.FocusLost:Connect(function()
	local n = tonumber((CaixaInicio.Text:gsub("%D", "")))
	numeroInicio = (n and n >= 1) and math.floor(n) or 1
	CaixaInicio.Text = tostring(numeroInicio)
end)

-- Parar em: (blank = no auto-pause)
local LabelParar = Instance.new("TextLabel")
LabelParar.Size = UDim2.new(0, 160, 0, 18)
LabelParar.Position = UDim2.new(0.5, -80, 0, 261)
LabelParar.BackgroundTransparency = 1
LabelParar.TextColor3 = Color3.fromRGB(255, 255, 255)
LabelParar.Text = "Parar em:"
LabelParar.Font = Enum.Font.SourceSansBold
LabelParar.TextSize = 14
LabelParar.TextXAlignment = Enum.TextXAlignment.Left
LabelParar.Parent = Frame

local CaixaParar = Instance.new("TextBox")
CaixaParar.Size = UDim2.new(0, 160, 0, 28)
CaixaParar.Position = UDim2.new(0.5, -80, 0, 281)
CaixaParar.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
CaixaParar.TextColor3 = Color3.fromRGB(255, 255, 255)
CaixaParar.PlaceholderText = "sem limite"
CaixaParar.PlaceholderColor3 = Color3.fromRGB(150, 150, 150)
CaixaParar.Text = ""
CaixaParar.ClearTextOnFocus = false
CaixaParar.Font = Enum.Font.SourceSans
CaixaParar.TextSize = 14
CaixaParar.Parent = Frame

local CaixaPararCorner = Instance.new("UICorner")
CaixaPararCorner.CornerRadius = UDim.new(0, 6)
CaixaPararCorner.Parent = CaixaParar

CaixaParar.FocusLost:Connect(function()
	local limpo = CaixaParar.Text:gsub("%D", "")
	if limpo == "" then
		numeroParar = nil
		CaixaParar.Text = ""
	else
		local n = tonumber(limpo)
		numeroParar = (n and n >= 1) and math.floor(n) or nil
		CaixaParar.Text = numeroParar and tostring(numeroParar) or ""
	end
end)

local SliderLabel = Instance.new("TextLabel")
SliderLabel.Size = UDim2.new(0, 160, 0, 20)
SliderLabel.Position = UDim2.new(0.5, -80, 0, 317)
SliderLabel.BackgroundTransparency = 1
SliderLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
SliderLabel.Text = "Delay: 2.0s"
SliderLabel.Font = Enum.Font.SourceSansBold
SliderLabel.TextSize = 14
SliderLabel.Parent = Frame

local SliderFundo = Instance.new("Frame")
SliderFundo.Size = UDim2.new(0, 160, 0, 8)
SliderFundo.Position = UDim2.new(0.5, -80, 0, 347)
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

SliderBotao.MouseButton1Down:Connect(function() arrastando = true end)

-- Only a slider-drag release touches the panel's size here. Any other click
-- (buttons, textboxes, elsewhere on screen) no longer collapses the panel.
UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 and arrastando then
		arrastando = false
		definirProximo(mouseProximo) -- re-check: collapse only if the mouse has actually left the near-zone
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

-- ===================== MAIN LOOP =====================
local function pararEResetar()
	rodando = false
	pausado = false
	numeroAtual = numeroInicio
	seqIndex = 1
	Botao.Text = "INICIAR"
	Botao.BackgroundColor3 = Color3.fromRGB(46, 204, 113)
	BotaoPause.Text = "PAUSAR"
	BotaoPause.BackgroundColor3 = Color3.fromRGB(241, 196, 15)
end

local function pausarAutomaticamente()
	pausado = true
	BotaoPause.Text = "DESPAUSAR"
	BotaoPause.BackgroundColor3 = Color3.fromRGB(46, 204, 113)
end

Botao.MouseButton1Click:Connect(function()
	rodando = not rodando
	if rodando then
		numeroAtual = numeroInicio
		seqIndex = 1
		Botao.Text = "PARAR"
		Botao.BackgroundColor3 = Color3.fromRGB(231, 76, 60)
	else
		pararEResetar()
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

task.spawn(function()
	while true do
		if rodando and not pausado then
			local numeroEnviado = numeroAtual
			local texto = formatNumero(numeroEnviado, modo, seqIndex)
			enviarMensagemNoChat(texto)
			if autojump then task.defer(forcarPulo) end
			numeroAtual += 1
			seqIndex += 1
			if numeroParar and numeroEnviado >= numeroParar then
				pausarAutomaticamente()
			end
			task.wait(delayEntreEnvios)
		else
			task.wait(0.2)
		end
	end
end)
