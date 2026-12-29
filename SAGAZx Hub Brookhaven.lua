----------------------------------------------------------------------------------------------------------------
-----------------------------------------Aba Redz Lib-----------------------------------------------------
----------------------------------------------------------------------------------------------------------------

local MyLibrary = loadstring(game:HttpGet("https://raw.githubusercontent.com/psychoSAGAZ/REDZ-lib/refs/heads/main/Redz%20Lib%20by%20redz999%20Mod%20By%20SAGAZx.lua"))()

local Window = MyLibrary:MakeWindow({
    Title = "SAGAZx Hub",
    SubTitle = "by SAGAZx😎",
    SaveFolder = "SAGAZxConfig",
    Update = {
        Title = "SAGAZx Hub Athualizou!",
        Game = "Brookhaven",
        Log = [[
! Fix: Aba Avatar
+ Add: novos temas e janela de update e intro
- Deleted: aba Áudio All
]]
    }
})


----------------------------------------------------------------------------------------------------------------
-----------------------------------------Aba Home-----------------------------------------------------
----------------------------------------------------------------------------------------------------------------
local Tab1 = Window:MakeTab({ "| Início", "menu" })

Tab1:AddDiscordInvite({
    Name = "SAGAZx",
    Description = "",
    Logo = "rbxassetid://86050226751861",
    ["Tik Tok"] = "tiktok.com/@sagazx_xd",
    Discord = "https://discord.gg/JHHZUtUeT8"
})

Tab1:AddSection({Name = "Perfil"})


local function detectExecutor()
    if identifyexecutor then
        return identifyexecutor()
    elseif syn then
        return "Synapse X4"
    elseif KRNL_LOADED then
        return "KRNL4"
    elseif is_sirhurt_closure then
        return "SirHurt"
    elseif pebc_execute then
        return "ProtoSmasher"
    elseif getexecutorname then
        return getexecutorname()
    else
        return "Executor Desconhecido"
    end
end

local executorName = detectExecutor()



local Paragraph = Tab1:AddParagraph({"Execultor", executorName})

local Players = game:GetService("Players")
local player = Players.LocalPlayer

-- Pega nickname do jogador
local nickname = player.Name 

-- Novo bloco igual ao do Executor
Tab1:AddParagraph({"Nickname", nickname})
Tab1:AddParagraph({"Versão", "3.0.1"})


----------------------------------------------------------------------------------------------------------------
-----------------------------------------Aba Cliente-----------------------------------------------------
----------------------------------------------------------------------------------------------------------------

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local CoreGui = game:GetService("CoreGui")

local LocalPlayer = Players.LocalPlayer
local cam = workspace.CurrentCamera

-- Variaveis de Controle Geral
local InfiniteJumpEnabled = false
local noclipEnabled = false
local character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()

LocalPlayer.CharacterAdded:Connect(function(char)
    character = char
end)

-- Loop do Noclip (Unificado)
RunService.Stepped:Connect(function()
    if noclipEnabled and character then
        for _, part in ipairs(character:GetDescendants()) do
            if part:IsA("BasePart") and part.CanCollide then
                part.CanCollide = false
            end
        end
    end
end)

-- ==========================================
-- ABA 2 - CLIENTE
-- ==========================================
local Tab2 = Window:MakeTab({ "| Cliente", "user" })

----------------------------------------------------
-- Referências principais (evita erro de variável global)
----------------------------------------------------
local Players           = game:GetService("Players")
local RunService        = game:GetService("RunService")
local UserInputService  = game:GetService("UserInputService")
local Lighting          = game:GetService("Lighting")

local LocalPlayer = Players.LocalPlayer
local character   = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()

-- Variáveis de estado globais da aba
local InfiniteJumpEnabled = false
local noclipEnabled       = false

-- Atualiza a referência do character sempre que respawnar
LocalPlayer.CharacterAdded:Connect(function(c)
    character = c
end)

----------------------------------------------------
-- SEÇÃO 1 — Movimento
----------------------------------------------------
Tab2:AddSection({ Name = "Movimento" })

Tab2:AddSlider({
    Name = "Velocidade",
    Increase = 1,
    MinValue = 16,
    MaxValue = 1000,
    Default = 16,
    Callback = function(Value)
        local hum = character and character:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = Value end
    end
})

Tab2:AddSlider({
    Name = "Pulo",
    Increase = 1,
    MinValue = 50,
    MaxValue = 500,
    Default = 50,
    Callback = function(Value)
        local hum = character and character:FindFirstChildOfClass("Humanoid")
        if hum then hum.JumpPower = Value end
    end
})

Tab2:AddSlider({
    Name = "Gravidade",
    Increase = 1,
    MinValue = 0,
    MaxValue = 10000,
    Default = 196.2,
    Callback = function(Value)
        Workspace.Gravity = Value
    end
})

Tab2:AddButton({
    Name = "Redefinir Velocidade / Pulo / Gravidade",
    Callback = function()
        local hum = character and character:FindFirstChildOfClass("Humanoid")
        if hum then
            hum.WalkSpeed = 16
            hum.JumpPower = 50
        end
        Workspace.Gravity = 196.2
        InfiniteJumpEnabled = false
    end
})

----------------------------------------------------
-- SEÇÃO 2 — Habilidades
----------------------------------------------------
Tab2:AddSection({ Name = "Habilidades" })

Tab2:AddToggle({
    Name = "Pulo Infinito",
    Default = false,
    Callback = function(Value)
        InfiniteJumpEnabled = Value
    end
})

UserInputService.JumpRequest:Connect(function()
    if InfiniteJumpEnabled and character then
        local hum = character:FindFirstChildOfClass("Humanoid")
        if hum then
            hum:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
end)

Tab2:AddToggle({
    Name = "Noclip",
    Description = "Atravessa paredes",
    Default = false,
    Callback = function(Value)
        noclipEnabled = Value
    end
})

-- Loop do noclip (só roda quando ativado)
RunService.Stepped:Connect(function()
    if noclipEnabled and character then
        for _, v in ipairs(character:GetDescendants()) do
            if v:IsA("BasePart") and v.CanCollide then
                v.CanCollide = false
            end
        end
    end
end)

Tab2:AddToggle({
    Name = "Spin",
    Description = "Gira o personagem infinitamente",
    Default = false,
    Callback = function(Value)
        if Value then
            _G.SpinSpeed = _G.SpinSpeed or 0.5
            _G.SpinConnection = RunService.RenderStepped:Connect(function(dt)
                local root = character and character:FindFirstChild("HumanoidRootPart")
                if root then
                    root.CFrame = root.CFrame * CFrame.Angles(0, math.rad(360 * _G.SpinSpeed * dt), 0)
                end
            end)
        else
            if _G.SpinConnection then
                _G.SpinConnection:Disconnect()
                _G.SpinConnection = nil
            end
        end
    end
})

Tab2:AddTextBox({
    Name = "Velocidade do Spin",
    PlaceholderText = "Ex: 0.5",
    ClearText = false,
    Callback = function(Value)
        local n = tonumber(Value)
        if n then _G.SpinSpeed = n end
    end
})

----------------------------------------------------
-- SEÇÃO 3 — Float (V1 / V2)
----------------------------------------------------
Tab2:AddSection({ Name = "Float" })

do
    local function makeFloat(isV2)
        local state = { Enabled = false, Part = nil, Render = nil, Jump = nil, TargetY = 0 }

        local function disconnectAll()
            if state.Render then state.Render:Disconnect(); state.Render = nil end
            if state.Jump   then state.Jump:Disconnect();   state.Jump   = nil end
        end

        local function disable()
            state.Enabled = false
            disconnectAll()
            if state.Part then state.Part:Destroy(); state.Part = nil end
        end

        local function enable()
            if state.Enabled then return end
            local char = LocalPlayer.Character
            if not char then return end
            local root = char:FindFirstChild("HumanoidRootPart")
            local hum  = char:FindFirstChildOfClass("Humanoid")
            if not root or not hum then return end

            state.Enabled = true
            state.TargetY = root.Position.Y - (hum.HipHeight + 1.5)

            state.Part = Instance.new("Part")
            state.Part.Name       = "SAGAZ_Float_" .. (isV2 and "V2" or "V1")
            state.Part.Size       = Vector3.new(7, 1, 7)
            state.Part.Transparency = 1
            state.Part.Anchored   = true
            state.Part.CanCollide = true
            state.Part.Parent     = workspace

            state.Jump = hum.Jumping:Connect(function()
                if not state.Part then return end
                state.Part.CanCollide = false
                task.spawn(function()
                    local r = root
                    while r and r.Parent and r.AssemblyLinearVelocity.Y > 0 do task.wait() end
                    if state.Part then
                        if not isV2 and r and r.Parent then
                            local h = char:FindFirstChildOfClass("Humanoid")
                            if h then state.TargetY = r.Position.Y - (h.HipHeight + 1.5) end
                        end
                        state.Part.CanCollide = true
                    end
                end)
            end)

            state.Render = RunService.RenderStepped:Connect(function()
                local c = LocalPlayer.Character
                if not state.Part or not c then return end
                local r = c:FindFirstChild("HumanoidRootPart")
                local h = c:FindFirstChildOfClass("Humanoid")
                if not r or not h then return end

                state.Part.Position = Vector3.new(r.Position.X, state.TargetY, r.Position.Z)

                local st = h:GetState()
                local grounded = st == Enum.HumanoidStateType.Running
                    or st == Enum.HumanoidStateType.RunningNoPhysics
                    or st == Enum.HumanoidStateType.Landed
                    or st == Enum.HumanoidStateType.Seated

                if grounded and state.Part.CanCollide then
                    r.AssemblyLinearVelocity = Vector3.new(r.AssemblyLinearVelocity.X, 0, r.AssemblyLinearVelocity.Z)
                end
            end)
        end

        return {
            SetState = function(v) if v then enable() else disable() end end,
            Disable  = disable
        }
    end

    local FloatV1 = makeFloat(false)
    local FloatV2 = makeFloat(true)

    LocalPlayer.CharacterAdded:Connect(function()
        FloatV1.Disable()
        FloatV2.Disable()
    end)

    Tab2:AddToggle({
        Name = "Float V1",
        Default = false,
        Callback = function(v) FloatV1.SetState(v) end
    })

    Tab2:AddToggle({
        Name = "Float V2",
        Default = false,
        Callback = function(v) FloatV2.SetState(v) end
    })
end

----------------------------------------------------
-- SEÇÃO 4 — Visual
----------------------------------------------------
Tab2:AddSection({ Name = "Visual" })

Tab2:AddToggle({
    Name = "FullBright",
    Description = "Deixa o mapa iluminado",
    Default = false,
    Callback = function(Value)
        if Value then
            Lighting.Ambient        = Color3.fromRGB(255, 255, 255)
            Lighting.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
            Lighting.Brightness     = 2
        else
            Lighting.Ambient        = Color3.fromRGB(127, 127, 127)
            Lighting.OutdoorAmbient = Color3.fromRGB(127, 127, 127)
            Lighting.Brightness     = 1
        end
    end
})

----------------------------------------------------
-- SEÇÃO 5 — Estados do Personagem
----------------------------------------------------
Tab2:AddSection({ Name = "Estados do Personagem" })

-- Swim
do
    local OldGravity, SwimBeat, GravReset

    Tab2:AddToggle({
        Name = "Swim",
        Description = "Nadar sem água",
        Default = false,
        Callback = function(Value)
            if not character then return end
            local hum  = character:FindFirstChildWhichIsA("Humanoid")
            local root = character:FindFirstChild("HumanoidRootPart")
            if not hum or not root then return end

            if Value then
                OldGravity = Workspace.Gravity
                Workspace.Gravity = 0

                GravReset = hum.Died:Connect(function()
                    Workspace.Gravity = OldGravity
                    if SwimBeat then SwimBeat:Disconnect(); SwimBeat = nil end
                end)

                for _, State in ipairs(Enum.HumanoidStateType:GetEnumItems()) do
                    if State ~= Enum.HumanoidStateType.None then
                        hum:SetStateEnabled(State, false)
                    end
                end
                hum:ChangeState(Enum.HumanoidStateType.Swimming)

                SwimBeat = RunService.Heartbeat:Connect(function()
                    if hum.MoveDirection.Magnitude > 0 then
                        root.Velocity = hum.MoveDirection * 20
                    elseif UserInputService:IsKeyDown(Enum.KeyCode.Space) then
                        root.Velocity = Vector3.new(0, 20, 0)
                    else
                        root.Velocity = Vector3.zero
                    end
                    hum:ChangeState(Enum.HumanoidStateType.Swimming)
                end)
            else
                Workspace.Gravity = OldGravity or 196.2
                if GravReset then GravReset:Disconnect(); GravReset = nil end
                if SwimBeat  then SwimBeat:Disconnect();  SwimBeat  = nil end
                for _, State in ipairs(Enum.HumanoidStateType:GetEnumItems()) do
                    if State ~= Enum.HumanoidStateType.None then
                        hum:SetStateEnabled(State, true)
                    end
                end
            end
        end
    })
end

-- Deitar
do
    local LayConnection

    Tab2:AddToggle({
        Name = "Deitar",
        Description = "Deita no chão",
        Default = false,
        Callback = function(Value)
            if not character then return end
            local hum  = character:FindFirstChildWhichIsA("Humanoid")
            local root = character:FindFirstChild("HumanoidRootPart")
            if not hum or not root then return end

            if Value then
                LayConnection = RunService.Heartbeat:Connect(function()
                    hum.PlatformStand = true
                    root.CFrame = CFrame.new(root.Position)
                        * CFrame.Angles(math.rad(90), math.rad(root.Orientation.Y), 0)
                end)
            else
                if LayConnection then LayConnection:Disconnect(); LayConnection = nil end
                hum.PlatformStand = false
                hum:ChangeState(Enum.HumanoidStateType.GettingUp)
            end
        end
    })
end

----------------------------------------------------
-- SEÇÃO 6 — Ferramentas / Extras
----------------------------------------------------
Tab2:AddSection({ Name = "Ferramentas" })

Tab2:AddButton({
    Name = "Sit",
    Description = "Faz o personagem sentar",
    Callback = function()
        local hum = character and character:FindFirstChildWhichIsA("Humanoid")
        if hum then hum.Sit = true end
    end
})

Tab2:AddButton({
    Name = "Tp Tool",
    Description = "Teleporta para onde você clicar",
    Callback = function()
        if LocalPlayer.Backpack:FindFirstChild("Tp Tool") then return end
        local Mouse = LocalPlayer:GetMouse()
        local Tool  = Instance.new("Tool")
        Tool.Name          = "Tp Tool"
        Tool.RequiresHandle = false

        Tool.Activated:Connect(function()
            local root = character and character:FindFirstChild("HumanoidRootPart")
            if root then
                root.CFrame = CFrame.new(Mouse.Hit.Position + Vector3.new(0, 2.5, 0))
            end
        end)
        Tool.Parent = LocalPlayer.Backpack
    end
})

Tab2:AddButton({
    Name = "Jerk",
    Callback = function()
        loadstring(game:HttpGet("https://pastefy.app/YZoglOyJ/raw"))()
    end
})

Tab2:AddSection({ Name = "Salvar Posições" })

--// Configurações e Variáveis
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local FILE_PATH = "SgxPosicoes.json"

-- Tabela para armazenar as posições (Nome = {X, Y, Z})
local Posicoes = {}
-- Variável para guardar o item selecionado no dropdown
local SelectedOption = nil

--// Funções de Persistência (JSON)
local function LoadPositions()
    if isfile(FILE_PATH) then
        local success, data = pcall(function()
            return HttpService:JSONDecode(readfile(FILE_PATH))
        end)
        if success and type(data) == "table" then
            Posicoes = data
        else
            warn("Sgx: Erro ao carregar JSON, iniciando vazio.")
            Posicoes = {}
        end
    else
        Posicoes = {}
    end
end

local function SavePositionsToFile()
    local success, encoded = pcall(function()
        return HttpService:JSONEncode(Posicoes)
    end)
    if success then
        writefile(FILE_PATH, encoded)
    else
        warn("Sgx: Erro ao salvar JSON.")
    end
end

--// Carregar dados iniciais
LoadPositions()

--// Variável de referência para o Dropdown (para atualizar depois)
local DropdownRef = nil

--// Função para atualizar as opções do Dropdown
local function RefreshDropdown()
    local options = {}
    for name, _ in pairs(Posicoes) do
        table.insert(options, name)
    end
    
    -- Se o dropdown já existe, usamos o método :Set para atualizar
    if DropdownRef then
        -- Passamos a nova lista. O segundo parâmetro (true) limpa a seleção anterior.
        -- Nota: A Redz Lib pode variar na assinatura, mas geralmente :Set(list, clear) funciona.
        pcall(function()
            DropdownRef:Set(options, true)
        end)
    end
end

Tab2:AddTextBox({
    Name = "Nome da Posição",
    Description = "Digite o nome para salvar a posição atual",
    PlaceholderText = "Ex: Base, Farm, Spawn...",
    Callback = function(text)
        -- Apenas armazenamos o texto para uso no botão de salvar
        _G.Sgx_CurrentNameInput = text
    end
})

DropdownRef = Tab2:AddDropdown({
    Name = "Posições Salvas",
    Description = "Selecione uma posição para teleportar ou deletar",
    Options = {}, -- Inicia vazio, será preenchido pelo Refresh
    Default = nil,
    Callback = function(value)
        SelectedOption = value
    end
})

Tab2:AddButton({
    Name = "Salvar Nova Posição",
    Callback = function()
        local name = _G.Sgx_CurrentNameInput
        if not name or name == "" then
            redzlib:Notify({Title = "Erro", Content = "Digite um nome no campo de texto."})
            return
        end
        
        local char = LocalPlayer.Character
        if char and char:FindFirstChild("HumanoidRootPart") then
            local pos = char.HumanoidRootPart.Position
            Posicoes[name] = {pos.X, pos.Y, pos.Z}
            SavePositionsToFile()
            RefreshDropdown() -- Atualiza o Dropdown com o novo item via :Set
            redzlib:Notify({Title = "Sucesso", Content = "Posição '" .. name .. "' salva!"})
        end
    end
})

Tab2:AddButton({
    Name = "Teleportar para Posição",
    Callback = function()
        if not SelectedOption or SelectedOption == "" then
            redzlib:Notify({Title = "Erro", Content = "Nenhuma posição selecionada."})
            return
        end
        
        local data = Posicoes[SelectedOption]
        local char = LocalPlayer.Character
        if data and char and char:FindFirstChild("HumanoidRootPart") then
            char.HumanoidRootPart.CFrame = CFrame.new(data[1], data[2], data[3])
            redzlib:Notify({Title = "Teleporte", Content = "Indo para: " .. SelectedOption})
        end
    end
})

Tab2:AddButton({
    Name = "Salvar Posição Atual Na Opção Selecionada",
    Callback = function()
        if not SelectedOption or SelectedOption == "" then
            redzlib:Notify({Title = "Erro", Content = "Selecione uma opção no dropdown primeiro."})
            return
        end
        
        local char = LocalPlayer.Character
        if char and char:FindFirstChild("HumanoidRootPart") then
            local pos = char.HumanoidRootPart.Position
            Posicoes[SelectedOption] = {pos.X, pos.Y, pos.Z}
            SavePositionsToFile()
            RefreshDropdown() -- Atualiza a lista visualmente (embora o nome não mude, é boa prática)
            redzlib:Notify({Title = "Sucesso", Content = "Posição '" .. SelectedOption .. "' atualizada!"})
        end
    end
})

Tab2:AddButton({
    Name = "Deletar Opção Selecionada",
    Callback = function()
        if not SelectedOption or SelectedOption == "" then
            redzlib:Notify({Title = "Erro", Content = "Selecione uma opção para deletar."})
            return
        end
        
        if Posicoes[SelectedOption] then
            Posicoes[SelectedOption] = nil
            SavePositionsToFile()
            SelectedOption = nil -- Reseta a seleção local
            RefreshDropdown() -- Atualiza o Dropdown removendo o item via :Set
            redzlib:Notify({Title = "Sucesso", Content = "Posição deletada."})
        else
            redzlib:Notify({Title = "Erro", Content = "Posição não encontrada."})
        end
    end
})

--// Atualizar o dropdown inicialmente com o que foi carregado do JSON
RefreshDropdown()

local SAMPLE_TEXT = "Seu Nome"

----------------------------------------------------------------
-- ESTILOS DE FONTE
----------------------------------------------------------------
local function mapStyle(tbl, upperToo)
	return function(ch)
		return tbl[ch] or (upperToo and tbl[ch:lower()]) or ch
	end
end
local function rangeStyle(U, L, D)
	return function(ch)
		local cp = utf8.codepoint(ch)
		if cp >= 65 and cp <= 90 then return utf8.char(U + (cp - 65)) end
		if cp >= 97 and cp <= 122 then return utf8.char(L + (cp - 97)) end
		if D and cp >= 48 and cp <= 57 then return utf8.char(D + (cp - 48)) end
		return ch
	end
end
local function fromLists(lower, upper, digits)
	local t = {}
	local lo = "abcdefghijklmnopqrstuvwxyz"
	for i = 1, 26 do
		local l = lower[i]
		if l and l ~= "" then t[lo:sub(i, i)] = l end
		local u = upper and upper[i]
		if u and u ~= "" then t[lo:sub(i, i):upper()] = u end
	end
	if digits then
		for i = 0, 9 do
			if digits[i + 1] then t[tostring(i)] = digits[i + 1] end
		end
	end
	return mapStyle(t, upper == nil)
end
local function comb(cp)
	return function(ch)
		if ch == " " then return ch end
		return ch .. utf8.char(cp)
	end
end
local function plain(ch) return ch end

local SMALLCAPS = fromLists(
	{ "ᴀ", "ʙ", "ᴄ", "ᴅ", "ᴇ", "ꜰ", "ɢ", "ʜ", "ɪ", "ᴊ", "ᴋ", "ʟ", "ᴍ", "ɴ", "ᴏ", "ᴘ", "ǫ", "ʀ", "ꜱ", "ᴛ", "ᴜ", "ᴠ", "ᴡ", "x", "ʏ", "ᴢ" })
local SUPER = fromLists(
	{ "ᵃ", "ᵇ", "ᶜ", "ᵈ", "ᵉ", "ᶠ", "ᵍ", "ʰ", "ⁱ", "ʲ", "ᵏ", "ˡ", "ᵐ", "ⁿ", "ᵒ", "ᵖ", "q", "ʳ", "ˢ", "ᵗ", "ᵘ", "ᵛ", "ʷ", "ˣ", "ʸ", "ᶻ" },
	{ "ᴬ", "ᴮ", "ᶜ", "ᴰ", "ᴱ", "ᶠ", "ᴳ", "ᴴ", "ᴵ", "ᴶ", "ᴷ", "ᴸ", "ᴹ", "ᴺ", "ᴼ", "ᴾ", "Q", "ᴿ", "ˢ", "ᵀ", "ᵁ", "ⱽ", "ᵂ", "ˣ", "ʸ", "ᶻ" },
	{ "⁰", "¹", "²", "³", "⁴", "⁵", "⁶", "⁷", "⁸", "⁹" })
local FLIP = fromLists(
	{ "ɐ", "q", "ɔ", "p", "ǝ", "ɟ", "ƃ", "ɥ", "ᴉ", "ɾ", "ʞ", "l", "ɯ", "u", "o", "d", "b", "ɹ", "s", "ʇ", "n", "ʌ", "ʍ", "x", "ʎ", "z" })
local ACCENT = fromLists(
	{ "ä", "ḅ", "ċ", "ď", "ë", "ḟ", "ġ", "ḧ", "ï", "ĵ", "ķ", "ļ", "ṁ", "ñ", "ö", "ṗ", "q", "ŕ", "ş", "ţ", "ü", "ṽ", "ẅ", "ẍ", "ÿ", "ż" },
	{ "Ä", "Ḅ", "Ċ", "Ď", "Ë", "Ḟ", "Ġ", "Ḧ", "Ï", "Ĵ", "Ķ", "Ļ", "Ṁ", "Ñ", "Ö", "Ṗ", "Q", "Ŕ", "Ş", "Ţ", "Ü", "Ṽ", "Ẅ", "Ẍ", "Ÿ", "Ż" })
local PAREN = fromLists(
	{ "⒜", "⒝", "⒞", "⒟", "⒠", "⒡", "⒢", "⒣", "⒤", "⒥", "⒦", "⒧", "⒨", "⒩", "⒪", "⒫", "⒬", "⒭", "⒮", "⒯", "⒰", "⒱", "⒲", "⒳", "⒴", "⒵" })
local GREEK = fromLists(
	{ "α", "в", "¢", "∂", "є", "ƒ", "g", "н", "ι", "ʝ", "к", "ℓ", "м", "и", "σ", "ρ", "q", "я", "ѕ", "т", "υ", "ν", "ω", "x", "у", "z" },
	{ "Α", "В", "С", "Δ", "Ε", "Ϝ", "G", "Н", "Ι", "Ј", "К", "L", "М", "Ν", "Ο", "Ρ", "Q", "Я", "Ѕ", "Т", "U", "Ѵ", "Ԝ", "Χ", "Υ", "Ζ" })
local CYRILLIC = fromLists(
	{ "а", "", "с", "", "е", "", "", "һ", "і", "ј", "к", "", "м", "", "о", "р", "", "", "ѕ", "т", "", "", "", "х", "у", "" },
	{ "А", "В", "С", "", "Е", "", "", "Н", "І", "Ј", "К", "", "М", "", "О", "Р", "", "", "Ѕ", "Т", "", "", "", "Х", "У", "" })
local HOOK = fromLists(
	{ "ą", "ɓ", "ƈ", "ɗ", "ę", "ƒ", "ɠ", "ɦ", "į", "ʝ", "ƙ", "ƚ", "ɱ", "ŋ", "ǫ", "ƥ", "ʠ", "ɾ", "ʂ", "ƭ", "ų", "ʋ", "ɯ", "x", "ƴ", "ʐ" })
local SLASH = fromLists(
	{ "ⱥ", "ƀ", "ȼ", "đ", "ɇ", "", "ǥ", "ħ", "ɨ", "ɉ", "ҟ", "ł", "", "", "ø", "ᵽ", "ɋ", "ɍ", "", "ŧ", "ʉ", "", "", "", "ɏ", "ƶ" },
	{ "Ⱥ", "Ƀ", "Ȼ", "Đ", "Ɇ", "", "Ǥ", "Ħ", "Ɨ", "Ɉ", "Ҟ", "Ł", "", "", "Ø", "Ᵽ", "Ɋ", "Ɍ", "", "Ŧ", "Ʉ", "", "", "", "Ɏ", "Ƶ" })
local DOTTED = fromLists(
	{ "ȧ", "ḃ", "ċ", "ḋ", "ė", "ḟ", "ġ", "ḣ", "", "", "", "", "ṁ", "ṅ", "ȯ", "ṗ", "", "ṙ", "ṡ", "ṫ", "", "", "ẇ", "ẋ", "ẏ", "ż" },
	{ "Ȧ", "Ḃ", "Ċ", "Ḋ", "Ė", "Ḟ", "Ġ", "Ḣ", "İ", "", "", "", "Ṁ", "Ṅ", "Ȯ", "Ṗ", "", "Ṙ", "Ṡ", "Ṫ", "", "", "Ẇ", "Ẋ", "Ẏ", "Ż" })
local CANADA = fromLists(
	{ "ᗩ", "ᗷ", "ᑕ", "ᗪ", "E", "ᖴ", "G", "ᕼ", "I", "ᒍ", "K", "ᒪ", "ᗰ", "ᑎ", "O", "ᑭ", "ᑫ", "ᖇ", "ᔕ", "T", "ᑌ", "ᐯ", "ᗯ", "ᕽ", "Y", "ᘔ" })
local CURRENCY = fromLists(
	{ "₳", "฿", "₵", "Đ", "Ɇ", "₣", "₲", "Ħ", "ɨ", "J", "₭", "Ⱡ", "₥", "₦", "Ø", "₱", "Q", "Ɽ", "₴", "₮", "Ʉ", "V", "₩", "Ӿ", "Ɏ", "Ⱬ" })
local TECH = fromLists(
	{ "ǟ", "ɮ", "ƈ", "ɖ", "ɛ", "ʄ", "ɢ", "ɦ", "ɨ", "ʝ", "ӄ", "ʟ", "ʍ", "ռ", "օ", "ք", "զ", "ʀ", "ֆ", "ȶ", "ʊ", "ʋ", "ա", "Ӽ", "ʏ", "ʐ" })

-- { nome, função(char), extra }  extra: "reverse" | "alt" | "sep:X" | "wrap:pre|pos"
local STYLES = {
	{ "Normal", plain },
	{ "Versalete", SMALLCAPS },
	{ "Largo", rangeStyle(0xFF21, 0xFF41, 0xFF10) },
	{ "Bolha", function(ch)
		local cp = utf8.codepoint(ch)
		if cp >= 65 and cp <= 90 then return utf8.char(0x24B6 + (cp - 65)) end
		if cp >= 97 and cp <= 122 then return utf8.char(0x24D0 + (cp - 97)) end
		if cp == 48 then return utf8.char(0x24EA) end
		if cp >= 49 and cp <= 57 then return utf8.char(0x2460 + (cp - 49)) end
		return ch
	end },
	{ "Parênteses", PAREN },
	{ "Mini", SUPER },
	{ "Acentos", ACCENT },
	{ "Pontilhado", DOTTED },
	{ "Barrado", SLASH },
	{ "Gancho", HOOK },
	{ "Grego", GREEK },
	{ "Cirílico", CYRILLIC },
	{ "Canadá", CANADA },
	{ "Moeda", CURRENCY },
	{ "Sublinhado", function(ch) return ch .. utf8.char(0x332) end },
	{ "Riscado", function(ch) return ch .. utf8.char(0x336) end },
	{ "Espaçado", plain, "sep: " },
	{ "Sep. Ponto", plain, "sep:•" },
	{ "Sep. Estrela", plain, "sep:★" },
	{ "Sep. Coração", plain, "sep:♥" },
	{ "Sep. Onda", plain, "sep:~" },
	{ "Tech", TECH },
	{ "MAIÚSCULAS", function(ch) return ch:upper() end },
	{ "minúsculas", function(ch) return ch:lower() end },
	{ "aLtErNaDo", plain, "alt" },
	{ "Sobrelinha", comb(0x305) },
	{ "Sublinha Dupla", comb(0x333) },
	{ "Ponto Embaixo", comb(0x323) },
	{ "Til", comb(0x334) },
	{ "Cortado", comb(0x338) },
	{ "Sep. Traço", plain, "sep:-" },
	{ "Sep. Mais", plain, "sep:+" },
	{ "Sep. Barra", plain, "sep:/" },
	{ "Sep. Flor", plain, "sep:✿" },
	{ "Sep. Brilho", plain, "sep:✦" },
	{ "Sep. Música", plain, "sep:♪" },
	{ "Sep. Losango", plain, "sep:◆" },
	{ "Sep. Seta", plain, "sep:→" },
	{ "Moldura Coroa", plain, "wrap:♛ | ♛" },
	{ "Moldura Estrela", plain, "wrap:★·.· | ·.·★" },
	{ "Moldura Brilho", plain, "wrap:✦ | ✦" },
	{ "Moldura Corações", plain, "wrap:♡ | ♡" },
	{ "Moldura Lua", plain, "wrap:☾ | ☽" },
	{ "Moldura Flor", plain, "wrap:❀ | ❀" },
	{ "Moldura Música", plain, "wrap:♪♫ | ♫♪" },
	{ "Moldura Losango", plain, "wrap:◆◇ | ◇◆" },
	{ "Moldura Cruz", plain, "wrap:✞ | ✞" },
	{ "Moldura Linha", plain, "wrap:━━ | ━━" },
	{ "Moldura Onda", plain, "wrap:~•~ | ~•~" },
	{ "Moldura Bloco", plain, "wrap:▌| ▐" },
	{ "Moldura Colchete", plain, "wrap:【|】" },
	{ "Moldura Canto", plain, "wrap:『|』" },
	{ "Moldura Aspas", plain, "wrap:❝ | ❞" },
	{ "Moldura Ângulo", plain, "wrap:« | »" },
	{ "Moldura Barra", plain, "wrap:║ | ║" },
	{ "Moldura Pontos", plain, "wrap:•°• | •°•" },
	{ "De Cabeça p/ Baixo", FLIP, "reverse" },
}

local STYLE_BY_NAME, FONT_OPTIONS = {}, { "Nenhum" }
for _, st in ipairs(STYLES) do
	STYLE_BY_NAME[st[1]] = st
	table.insert(FONT_OPTIONS, st[1])
end

local function convert(text, style)
	local fn, extra = style[2], style[3]
	local ok, result = pcall(function()
		local out = {}
		for _, cp in utf8.codes(text) do
			local ch = utf8.char(cp)
			if extra == "alt" then ch = (#out % 2 == 0) and ch:lower() or ch:upper() end
			table.insert(out, fn(ch))
		end
		if extra == "reverse" then
			local rev = {}
			for i = #out, 1, -1 do table.insert(rev, out[i]) end
			out = rev
		end
		local sep = ""
		if extra and extra:sub(1, 4) == "sep:" then sep = extra:sub(5) end
		local joined = table.concat(out, sep)
		if extra and extra:sub(1, 5) == "wrap:" then
			local pre, post = extra:match("^wrap:(.-)|(.*)$")
			joined = (pre or "") .. joined .. (post or "")
		end
		return joined
	end)
	return ok and result or text
end

----------------------------------------------------------------
-- SÍMBOLOS
----------------------------------------------------------------
local SYMBOLS = {
	"★","☆","♥","♡","♦","♢","♣","♧","♠","♤","♔","♕","♖","♗","♘","♙",
	"♚","♛","♜","♝","♞","♪","♫","♬","♩","♭","♮","♯","☼","☾","☽","❀",
	"✿","✓","✗","✘","✞","✟","➤","➜","➔","➢","←","↑","→","↓","↖","↗",
	"↘","↙","↺","↻","⇒","⇔","∞","≈","≠","≥","≤","±","×","÷","√","∑",
	"∆","∇","∫","∂","∴","∵","°","‰","¶","§","©","®","¤","¥","£","€",
	"¢","†","‡","•","‣","◆","◇","◈","◉","◎","●","○","◐","◑","◒","◓",
	"■","□","▪","▫","▲","△","▼","▽","►","◄","▶","◀","░","▒","▓","█",
	"▌","▐","▀","▄","▬","┃","━","═","║","╬","╔","╗","╚","╝","┈","┊",
	"⋆","⋄","⌘","⌥","«","»","‹","›","『","』","【","】","〖","〗","〔","〕",
	"「","」","〈","〉","❝","❞","❮","❯","❥","❦","❧","☙","☚","☛","☜","☞",
	"✦","✧","✩","✪","✫","✬","✭","✮","✯","✰","✱","✲","✳","✴","✵","✶",
	"✷","✸","✹","✺","✻","✼","✽","✾","❁","❂","❃","❋","❖","⁂","※","⁎",
	"⁕","⁜","♰","♱","☩","☨","☥","☦","☧","✠","☬","☫","⚚","ღ","ツ","シ",
	"ッ","ʚ","ɞ","ᵔ","ᴥ","ᴗ","ᵕ","ᴖ","ᓚ","ᘏ","ᓛ","༺","༻","༒","꧁",
	"꧂","∀","∃","∅","∈","∉","⊕","⊗","⊙","⊚","⊛","⋈","⊰","⊱","⋰","⋱",
	"┌","┐","└","┘","├","┤","┬","┴","┼","╭","╮","╯","╰","╱","╲","╳",
	"▁","▂","▃","▅","▆","▇","▏","▎","▍","◢","◣","◤","◥","◬","◭","◮",
	"◯","◌","◍","☗","☖","⋙","⋘","≫","≪","⌈","⌉","⌊","⌋","⎛","⎞","⎝",
	"⎠","⟨","⟩","⟪","⟫","⦅","⦆","﹏","﹌","︵","︶","︹","︺","︽","︾","〰",
}
local SYMBOL_OPTIONS = { "Nenhum" }
for _, s in ipairs(SYMBOLS) do table.insert(SYMBOL_OPTIONS, s) end

local SIDE_OPTIONS = { "Esquerda", "Direita", "Ambos" }

----------------------------------------------------------------
-- REMOTE DO NOME RP
----------------------------------------------------------------
local rpNameEvent
task.spawn(function()
	local RE = ReplicatedStorage:WaitForChild("RE", 10)
	if not RE then return end
	rpNameEvent = RE:WaitForChild("1RPNam1eTex1t", 10)
end)

----------------------------------------------------------------
-- ESTADO
----------------------------------------------------------------
local nameText = ""
local fontChoice = "Nenhum"
local symbolChoice = "Nenhum"
local sideChoice = "Esquerda"

local function build(text)
	local s = text
	if fontChoice ~= "Nenhum" then
		s = convert(text, STYLE_BY_NAME[fontChoice])
	end
	if symbolChoice ~= "Nenhum" then
		if sideChoice == "Esquerda" then s = symbolChoice .. " " .. s
		elseif sideChoice == "Direita" then s = s .. " " .. symbolChoice
		else s = symbolChoice .. " " .. s .. " " .. symbolChoice end
	end
	return s
end

----------------------------------------------------------------
-- INTERFACE
----------------------------------------------------------------
Tab2:AddSection({Name = "Nome Com Fontes"})

local EMPTY_PREVIEW = "Seu Nome"
local previewPara

-- a prévia é o TÍTULO do parágrafo
local function updatePreview()
	local txt
	if fontChoice == "Nenhum" and symbolChoice == "Nenhum" then
		txt = EMPTY_PREVIEW
	else
		txt = build(nameText:match("%S") and nameText or SAMPLE_TEXT)
	end
	pcall(function()
		if previewPara.SetTitle then
			previewPara:SetTitle(txt)
		elseif previewPara.Set then
			previewPara:Set(txt, "")
		end
	end)
end

Tab2:AddTextBox({
	Name = "Nome",
	Description = "Digite seu nome",
	PlaceholderText = "Seu nome",
	Callback = function(value)
		nameText = value or ""
		updatePreview()
	end,
})

previewPara = Tab2:AddParagraph({ EMPTY_PREVIEW, "" })

Tab2:AddDropdown({
	Name = "Fonte",
	Options = FONT_OPTIONS,
	Default = "Nenhum",
	Callback = function(value)
		fontChoice = value
		updatePreview()
	end,
})

Tab2:AddDropdown({
	Name = "Símbolo",
	Options = SYMBOL_OPTIONS,
	Default = "Nenhum",
	Callback = function(value)
		symbolChoice = value
		updatePreview()
	end,
})

Tab2:AddDropdown({
	Name = "Posição do símbolo",
	Options = SIDE_OPTIONS,
	Default = "Esquerda",
	Callback = function(value)
		sideChoice = value
		updatePreview()
	end,
})

Tab2:AddButton({ "Colocar o Nome", function()
	if not nameText:match("%S") or not rpNameEvent then return end
	pcall(function() rpNameEvent:FireServer("RolePlayName", build(nameText)) end)
end })

-- ==========================================
-- SEÇÃO ESPIÃO (COLOCADA NA COREGUI)
-- ==========================================
Tab2:AddSection({ Name = "Espião" })

local viewing = false
local playerList = {}
local currentIndex = 1
local screenGui
local lastPlayerName = nil

local function UpdatePlayerList()
    playerList = {}
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer then table.insert(playerList, plr) end
    end
    table.sort(playerList, function(a,b) return a.Name < b.Name end)
end

local function GetCurrentPlayer() return playerList[currentIndex] end

local function Spectate(plr)
    if not plr then return end
    local char = plr.Character or plr.CharacterAdded:Wait()
    local hum = char:FindFirstChild("Humanoid")
    if hum then cam.CameraSubject = hum end
end

local function ResetCamera()
    local char = LocalPlayer.Character
    if char and char:FindFirstChild("Humanoid") then cam.CameraSubject = char.Humanoid end
end

local function CreateUI()
    if screenGui then screenGui:Destroy() end

    screenGui = Instance.new("ScreenGui")
    screenGui.Name = "EspiaoCoreGui"
    screenGui.Parent = CoreGui

    local back = Instance.new("TextButton", screenGui)
    back.Size = UDim2.new(0, 60, 0, 60)
    back.Position = UDim2.new(0, 412, 0, 425)
    back.Text = "<"
    back.TextSize = 50
    back.BackgroundColor3 = Color3.fromRGB(108,108,108)
    Instance.new("UICorner", back)

    local frame = Instance.new("Frame", screenGui)
    frame.Size = UDim2.new(0, 200, 0, 60)
    frame.Position = UDim2.new(1, -688, 0, 425)
    frame.BackgroundColor3 = Color3.fromRGB(108,108,108)
    Instance.new("UICorner", frame)

    local img = Instance.new("ImageLabel", frame)
    img.Size = UDim2.new(0,40,0,40)
    img.Position = UDim2.new(0,10,0,10)
    img.BackgroundTransparency = 1

    local titulo = Instance.new("TextLabel", frame)
    titulo.Size = UDim2.new(1,-60,0,20)
    titulo.Position = UDim2.new(0,60,0,8)
    titulo.Text = "Espionando:"
    titulo.TextColor3 = Color3.new(1,1,1)
    titulo.BackgroundTransparency = 1
    titulo.Font = Enum.Font.GothamBold
    titulo.TextSize = 15
    titulo.TextXAlignment = Enum.TextXAlignment.Left

    local username = Instance.new("TextLabel", frame)
    username.Size = UDim2.new(1,-60,0,18)
    username.Position = UDim2.new(0,60,0,30)
    username.BackgroundTransparency = 1
    username.TextColor3 = Color3.new(1,1,1)
    username.Font = Enum.Font.Gotham
    username.TextSize = 12
    username.TextXAlignment = Enum.TextXAlignment.Left

    local nextBtn = Instance.new("TextButton", screenGui)
    nextBtn.Size = UDim2.new(0, 60, 0, 60)
    nextBtn.Position = UDim2.new(0, 685, 0, 425)
    nextBtn.Text = ">"
    nextBtn.TextSize = 50
    nextBtn.BackgroundColor3 = Color3.fromRGB(108,108,108)
    Instance.new("UICorner", nextBtn)

    local function UpdateUI()
        local plr = GetCurrentPlayer()
        if not plr then return end
        lastPlayerName = plr.Name
        username.Text = "@" .. plr.Name
        img.Image = "https://www.roblox.com/headshot-thumbnail/image?userId=" .. plr.UserId .. "&width=150&height=150&format=png"
        Spectate(plr)
    end

    back.MouseButton1Click:Connect(function()
        if #playerList == 0 then return end
        currentIndex = currentIndex - 1
        if currentIndex < 1 then currentIndex = #playerList end
        UpdateUI()
    end)

    nextBtn.MouseButton1Click:Connect(function()
        if #playerList == 0 then return end
        currentIndex = currentIndex + 1
        if currentIndex > #playerList then currentIndex = 1 end
        UpdateUI()
    end)

    UpdateUI()
end



Players.PlayerAdded:Connect(UpdatePlayerList)
Players.PlayerRemoving:Connect(UpdatePlayerList)

-- ==========================================
-- GERENCIADOR DE ESP & CORES UNIFICADO
-- ==========================================
local selectedColor = "RGB"
local espEnabled = false
local billboardGuis = {}
local connections = {}

-- Variáveis para os Cones
local ActiveEsps = {}
local EspConesEnabled = false
local TargetFolder = Workspace:WaitForChild("WorkspaceCom", 10):WaitForChild("001_TrafficCones", 10)

local function getESPColor()
    if selectedColor == "RGB" then
        local h = (tick() % 5) / 5
        return Color3.fromHSV(h, 1, 1)
    elseif selectedColor == "Preto" then return Color3.fromRGB(0,0,0)
    elseif selectedColor == "Branco" then return Color3.fromRGB(255,255,255)
    elseif selectedColor == "Vermelho" then return Color3.fromRGB(255,0,0)
    elseif selectedColor == "Verde" then return Color3.fromRGB(0,255,0)
    elseif selectedColor == "Azul" then return Color3.fromRGB(0,170,255)
    elseif selectedColor == "Amarelo" then return Color3.fromRGB(255,255,0)
    elseif selectedColor == "Rosa" then return Color3.fromRGB(255,105,180)
    elseif selectedColor == "Roxo" then return Color3.fromRGB(128,0,128)
    end
    return Color3.new(1,1,1)
end

Tab2:AddDropdown({
    Name = "COR DO ESP",
    Default = "RGB",
    Options = {"RGB", "Branco", "Preto", "Vermelho", "Verde", "Azul", "Amarelo", "Rosa", "Roxo"},
    Search = true,
    Callback = function(value)
        selectedColor = value
        local color = getESPColor()
        for _, gui in pairs(billboardGuis) do
            if gui and gui:FindFirstChild("TextLabel") then gui.TextLabel.TextColor3 = color end
        end
        for _, data in pairs(ActiveEsps) do
            if data.Label then data.Label.TextColor3 = color end
            if data.Highlight then data.Highlight.OutlineColor = color end
        end
    end
})

Tab2:AddToggle({
    Name = "Espiona Todos Os Players",
    Default = false,
    Callback = function(Value)
        viewing = Value
        if viewing then
            UpdatePlayerList()
            if #playerList == 0 then return end
            currentIndex = 1
            if lastPlayerName then
                for i, plr in ipairs(playerList) do
                    if plr.Name == lastPlayerName then currentIndex = i break end
                end
            end
            CreateUI()
            Spectate(GetCurrentPlayer())
        else
            if screenGui then screenGui:Destroy() screenGui = nil end
            ResetCamera()
        end
    end
})

-- Funções ESP Players
local function updateESP(player)
    if player == LocalPlayer or not espEnabled then return end
    local char = player.Character
    local head = char and char:FindFirstChild("Head")
    if not head then return end

    local gui = billboardGuis[player]
    if gui and gui:FindFirstChild("TextLabel") then
        gui.TextLabel.TextColor3 = getESPColor()
        return
    elseif gui then
        gui:Destroy()
    end

    local billboard = Instance.new("BillboardGui", head)
    billboard.Name = "ESP_Billboard"
    billboard.Adornee = head
    billboard.Size = UDim2.new(0, 200, 0, 50)
    billboard.StudsOffset = Vector3.new(0,3,0)
    billboard.AlwaysOnTop = true

    local textLabel = Instance.new("TextLabel", billboard)
    textLabel.Name = "TextLabel"
    textLabel.Size = UDim2.new(1,0,1,0)
    textLabel.BackgroundTransparency = 1
    textLabel.TextStrokeTransparency = 0.5
    textLabel.Font = Enum.Font.SourceSansBold
    textLabel.TextSize = 14
    textLabel.Text = player.Name .. " | " .. player.AccountAge .. " dias"
    textLabel.TextColor3 = getESPColor()

    billboardGuis[player] = billboard
end

local function removeESP(player)
    if billboardGuis[player] then
        billboardGuis[player]:Destroy()
        billboardGuis[player] = nil
    end
end

Tab2:AddToggle({
    Name = "ESP PLAYERS",
    Description = "MOSTRA NOME E DIAS DOS PLAYERS",
    Default = false,
    Callback = function(value)
        espEnabled = value
        if espEnabled then
            for _, player in pairs(Players:GetPlayers()) do updateESP(player) end
            table.insert(connections, Players.PlayerAdded:Connect(function(p)
                updateESP(p)
                table.insert(connections, p.CharacterAdded:Connect(function() updateESP(p) end))
            end))
            table.insert(connections, Players.PlayerRemoving:Connect(removeESP))
        else
            for _, player in pairs(Players:GetPlayers()) do removeESP(player) end
            for _, conn in pairs(connections) do conn:Disconnect() end
            connections = {}
            billboardGuis = {}
        end
    end
})

-- ==========================================
-- ESP TRAFFIC CONES (LIMPO E LONGO ALCANCE)
-- ==========================================
local function CreateConeEsp(model)
    if not model:IsA("Model") or ActiveEsps[model] then return end
    local adornPart = model:FindFirstChildWhichIsA("BasePart")
    if not adornPart then return end

    local espData = {}
    local currentColor = getESPColor()

    -- Remove o prefixo "Prop_" ou "Prop" deixando apenas o nome real do player
    local cleanName = string.gsub(model.Name, "^Prop_?", "")

    -- Visto de muito longe e através de paredes (AlwaysOnTop)
    local highlight = Instance.new("Highlight")
    highlight.Name = "ZsgdHighlight"
    highlight.FillColor = currentColor
    highlight.FillTransparency = 0.5
    highlight.OutlineColor = currentColor
    highlight.OutlineTransparency = 0
    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    highlight.Adornee = model
    highlight.Parent = model
    espData.Highlight = highlight

    local billboard = Instance.new("BillboardGui", model)
    billboard.Name = "ZsgdBillboard"
    billboard.Size = UDim2.new(0, 200, 0, 50)
    billboard.StudsOffset = Vector3.new(0, 3, 0)
    billboard.AlwaysOnTop = true
    billboard.Adornee = adornPart
    espData.Billboard = billboard

    local label = Instance.new("TextLabel", billboard)
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = cleanName
    label.TextColor3 = currentColor
    label.TextStrokeTransparency = 0
    label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    label.Font = Enum.Font.GothamBold
    label.TextSize = 12
    espData.Label = label

    ActiveEsps[model] = espData
end

local function RemoveConeEsp(model)
    local data = ActiveEsps[model]
    if data then
        if data.Highlight then data.Highlight:Destroy() end
        if data.Billboard then data.Billboard:Destroy() end
        ActiveEsps[model] = nil
    end
end

local function CleanAllConeEsps()
    for model, _ in pairs(ActiveEsps) do RemoveConeEsp(model) end
end

-- Loop Geral de Atualização de Cores (RGB) e Verificação de Cones
RunService.Heartbeat:Connect(function()
    local color = getESPColor()
    
    -- Atualiza Cores de Players
    if espEnabled and selectedColor == "RGB" then
        for _, player in pairs(Players:GetPlayers()) do
            local gui = billboardGuis[player]
            if gui and gui:FindFirstChild("TextLabel") then gui.TextLabel.TextColor3 = color end
        end
    end

    -- Gerenciamento do ESP de Cones
    if not EspConesEnabled or not TargetFolder then 
        CleanAllConeEsps()
        return 
    end

    for _, child in ipairs(TargetFolder:GetChildren()) do
        if string.sub(child.Name, 1, 4) == "Prop" then
            CreateConeEsp(child)
        end
    end

    for model, data in pairs(ActiveEsps) do
        if not model or not model.Parent then
            ActiveEsps[model] = nil
        else
            if selectedColor == "RGB" then
                if data.Label then data.Label.TextColor3 = color end
                if data.Highlight then data.Highlight.OutlineColor = color end
            end
        end
    end
end)

Tab2:AddToggle({
    Name = "Esp Props",
    Description = "Mostra os Props e Donos",
    Default = false,
    Callback = function(Value)
        EspConesEnabled = Value
        if not Value then CleanAllConeEsps() end
    end
})

----------------------------------------------------------------------------------------------------------------
-----------------------------------------Aba Jogadores-----------------------------------------------------
----------------------------------------------------------------------------------------------------------------

local Tab3 = Window:MakeTab({ "| Jogadores", "users" })

local selectedPlayer = nil
local selectedMethod = nil
local selectedObject = nil

-- Tabela centralizada e editável de objetos estruturada por método
ObjectConfig = {
    ["ônibus"] = {
        { Name = "Ônibus Padrão", RemoteName = "Bus", ToolType = "Work", SpawnPos = CFrame.new(82.657265, 6.133477, -1368.286011) }
    },
    ["sofa"] = {
        { Name = "Sofá Padrão", RemoteName = "Couch", ToolType = "PickingTools" }
    },
    ["prop"] = {
        { Name = "Prop Padrão", RemoteName = "PropMaker", PropName = "FurnitureBleachers", PropCategory = "Furniture" }
    },
    ["bola"] = {
        { Name = "Bola Padrão", RemoteName = "SoccerBall", ToolType = "PickingTools" }
    }
}

-- Coordenadas das jaulas para o novo recurso Jailbreak
local JailPositions = {
    Vector3.new(625.80, 26.97, -179.84),
    Vector3.new(626.86, 11.23, 55.38)
}

-- Persistência organizada por método compatível com SagazObjectSelection.json
local SAVE_FILE = "SagazObjectSelection.json"
local HttpService = game:GetService("HttpService")

local function LoadSavedData()
    local success, result = pcall(function()
        if isfile(SAVE_FILE) then
            return HttpService:JSONDecode(readfile(SAVE_FILE))
        end
    end)
    if success and type(result) == "table" then
        return result.method, result.objects
    end
    return nil, nil
end

local savedMethod, savedObjectsMap = LoadSavedData()
if not savedObjectsMap then
    savedObjectsMap = {}
end

local function SaveSelections()
    pcall(function()
        local data = {
            method = selectedMethod,
            objects = savedObjectsMap,
            object = selectedObject
        }
        writefile(SAVE_FILE, HttpService:JSONEncode(data))
    end)
end

-- Cache de serviços frequentes para otimização de desempenho
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local VirtualUser = game:GetService("VirtualUser")
local Workspace = game:GetService("Workspace")

local LocalPlayer = Players.LocalPlayer
local Remotes = ReplicatedStorage:WaitForChild("RE")

--==============================================================
-- 🎯 SEÇÃO: DROPDOWNS E INTERFACE
--==============================================================

Tab3:AddDropdownPlayer({
    Name = "Selecionar Jogador",
    Callback = function(Value)
        selectedPlayer = (typeof(Value) == "Instance") and Value.Name or tostring(Value)
    end
})

local dropdownObjectRef = nil

local function GetObjectNames(methodName)
    local list = {}
    if ObjectConfig[methodName] then
        for _, obj in ipairs(ObjectConfig[methodName]) do
            table.insert(list, obj.Name)
        end
    end
    return list
end

if savedMethod and ObjectConfig[savedMethod] then
    selectedMethod = savedMethod
else
    selectedMethod = "ônibus"
end

local function GetBestObjectForMethod(methodName)
    local available = GetObjectNames(methodName)
    if #available == 0 then return nil end
    
    if savedObjectsMap and savedObjectsMap[methodName] then
        local savedName = savedObjectsMap[methodName]
        for _, name in ipairs(available) do
            if name == savedName then
                return savedName
            end
        end
    end
    
    return available[1]
end

selectedObject = GetBestObjectForMethod(selectedMethod)
if savedObjectsMap then
    savedObjectsMap[selectedMethod] = selectedObject
end

Tab3:AddDropdown({
    Name = "Método",
    Options = { "ônibus", "sofa", "prop", "bola" },
    Default = selectedMethod,
    Callback = function(Value)
        selectedMethod = Value
        local newOptions = GetObjectNames(Value)
        
        selectedObject = GetBestObjectForMethod(Value)
        if selectedObject and savedObjectsMap then
            savedObjectsMap[Value] = selectedObject
        end
        
        if dropdownObjectRef and dropdownObjectRef.Set then
            dropdownObjectRef:Set(newOptions)
        end
        SaveSelections()
    end
})

dropdownObjectRef = Tab3:AddDropdown({
    Name = "Selecionar Objeto",
    Options = GetObjectNames(selectedMethod),
    Default = selectedObject,
    Callback = function(Value)
        if Value and Value ~= "" then
            selectedObject = Value
            if selectedMethod then
                if not savedObjectsMap then savedObjectsMap = {} end
                savedObjectsMap[selectedMethod] = Value
            end
            SaveSelections()
        end
    end
})

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Cam = workspace.CurrentCamera

local viewing = false

-- Restaura a câmera para o próprio personagem
local function ResetCamera()
    local char = LocalPlayer.Character
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then
            Cam.CameraSubject = hum
        end
    end
end

----------------------------------------------------
-- TOGGLE REDZ LIB
----------------------------------------------------

Tab3:AddToggle({
    Name = "Visualizar Jogador",
    Default = false,
    Callback = function(Value)
        viewing = Value

        if viewing then
            task.spawn(function()
                local shown = false

                while viewing do
                    -- Busca o jogador pelo nome selecionado no Dropdown
                    local target = Players:FindFirstChild(selectedPlayer)

                    if target then
                        -- Envia a notificação apenas uma vez ao iniciar a visualização
                        if not shown then
                            local thumbUrl = "https://www.roblox.com/headshot-thumbnail/image?userId=" .. target.UserId .. "&width=150&height=150&format=png"
                            
                            MyLibrary:NotifyWithImage({
                                Name = "Visualizando:",
                                Sub = target.DisplayName,        -- Nome secundário / visual
                                Text = "@" .. target.Name,       -- Nome original / username
                                Icon = thumbUrl,
                                Time = 3
                            })
                            shown = true
                        end

                        -- Acompanha o Humanoid do alvo
                        local char = target.Character
                        if char then
                            local hum = char:FindFirstChildOfClass("Humanoid")
                            if hum then
                                Cam.CameraSubject = hum
                            end
                        end
                    else
                        -- Notificação quando o jogador selecionado não é encontrado ou sai
                        MyLibrary:NotifyWithImage({
                            Name = "Jogador Indisponível",
                            Sub = tostring(selectedPlayerOutros),
                            Text = "Jogador desconectado ou inválido",
                            Icon = "rbxassetid://86050226751861",
                            Time = 3
                        })

                        viewing = false
                        ResetCamera()
                        break
                    end
                    task.wait(0.1)
                end
            end)
        else
            ResetCamera()
        end
    end
})

--==============================================================
-- 🚀 SEÇÃO: BOTÃO TP JOGADOR
--==============================================================

Tab3:AddButton({
    Name = "Tp Jogador",
    Callback = function()
        if not selectedPlayer then
            MyLibrary:Notify({ Title = "Notificação", Message = "Nenhum jogador selecionado!", Duration = 3 })
            return
        end

        local Players = game:GetService("Players")
        local LocalPlayer = Players.LocalPlayer
        local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
        local HRP = Character:FindFirstChild("HumanoidRootPart")

        local target = Players:FindFirstChild(selectedPlayer)
        if not target or not target.Character or not target.Character:FindFirstChild("HumanoidRootPart") then
            MyLibrary:Notify({ Title = "Notificação", Message = "Jogador não encontrado!", Duration = 3 })
            return
        end

        local targetHRP = target.Character:FindFirstChild("HumanoidRootPart")
        HRP.CFrame = targetHRP.CFrame + Vector3.new(0, 3, 0)
    end
})

local function GetCurrentObjectConfig()
    if not selectedMethod or not selectedObject then return nil end
    local list = ObjectConfig[selectedMethod]
    if not list then return nil end
    for _, obj in ipairs(list) do
        if obj.Name == selectedObject then
            return obj
        end
    end
    return list[1]
end

--==============================================================
-- 🚀 SEÇÃO: BOTÃO BRING
--==============================================================

Tab3:AddButton({
    Name = "Bring",
    Callback = function()
        if not selectedPlayer then
            MyLibrary:Notify({ Title = "Notificação", Message = "Nenhum jogador selecionado!", Duration = 3 })
            return
        end
        if not selectedMethod then
            MyLibrary:Notify({ Title = "Notificação", Message = "Escolha um método antes!", Duration = 3 })
            return
        end

        local objConfig = GetCurrentObjectConfig()

        -----------------------------------------------------------
        -- 🚌 BRING: ÔNIBUS
        -----------------------------------------------------------
        if selectedMethod == "ônibus" then
            task.spawn(function()
                local targetPlayer = Players:FindFirstChild(selectedPlayer)
                if not targetPlayer or not targetPlayer.Character then return end

                local character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
                local rootPart  = character:WaitForChild("HumanoidRootPart")
                local humanoid  = character:WaitForChild("Humanoid")

                local realOriginalPos = rootPart.CFrame
                local busSpawnPlace   = objConfig and objConfig.SpawnPos or CFrame.new(82.657265, 6.133477, -1368.286011)

                rootPart.CFrame = busSpawnPlace
                task.wait(0.5)

                pcall(function()
                    Remotes:WaitForChild("1Ca1r"):FireServer("PickingCar", objConfig and objConfig.RemoteName or "Bus", objConfig and objConfig.ToolType or "Work")
                end)

                local bus = nil
                local spawnStart = tick()
                while tick() - spawnStart < 5 do
                    bus = Workspace.Vehicles:FindFirstChild(LocalPlayer.Name .. "Car")
                    if bus and bus:FindFirstChild("Seats") then break end
                    task.wait(0.2)
                end

                if bus then
                    local seat = bus:FindFirstChild("Seats") and bus.Seats:FindFirstChild("VehicleSeat")
                    if seat then
                        seat:Sit(humanoid)
                        local sitStart = tick()
                        while not humanoid.Sit and (tick() - sitStart) < 3 do
                            task.wait(0.1)
                        end
                    end

                    local tChar = targetPlayer.Character
                    local tRoot = tChar and tChar:FindFirstChild("HumanoidRootPart")
                    local tHum  = tChar and tChar:FindFirstChildOfClass("Humanoid")

                    if tRoot and tHum then
                        local pullTimer = tick()
                        while tHum.Health > 0 and not tHum.Sit and (tick() - pullTimer) < 15 do
                            task.wait()
                            local time = tick() * 35
                            local lateralOffset   = math.sin(time) * 4
                            local frontBackOffset = math.cos(time) * 20
                            bus:PivotTo(tRoot.CFrame * CFrame.new(lateralOffset, 0, frontBackOffset))
                        end

                        if tHum.Sit then
                            task.wait(0.3)
                            bus:PivotTo(realOriginalPos)
                            task.wait(0.8)
                        end
                    end

                    humanoid.Sit = false
                    task.wait(0.1)
                    rootPart.CFrame = realOriginalPos + Vector3.new(0, 3, 0)
                    task.wait(0.2)

                    pcall(function()
                        Remotes:WaitForChild("1Ca1r"):FireServer("DeleteAllVehicles")
                    end)
                end
            end)

        -----------------------------------------------------------
        -- 🛋️ BRING: SOFÁ
        -----------------------------------------------------------
        elseif selectedMethod == "sofa" then
            task.spawn(function()
                local targetPlayer = Players:FindFirstChild(selectedPlayer)
                local char = LocalPlayer.Character
                if not targetPlayer or not char then return end

                local hum       = char:FindFirstChildOfClass("Humanoid")
                local root      = char:FindFirstChild("HumanoidRootPart")
                local targetRoot = targetPlayer.Character and targetPlayer.Character:FindFirstChild("HumanoidRootPart")
                local targetHum  = targetPlayer.Character and targetPlayer.Character:FindFirstChildOfClass("Humanoid")

                if not hum or not root or not targetRoot or not targetHum then return end

                local originalCFrame = root.CFrame
                local toolName = objConfig and objConfig.RemoteName or "Couch"

                Remotes:WaitForChild("1Clea1rTool1s"):FireServer("ClearAllTools")
                task.wait(0.15)
                Remotes:WaitForChild("1Too1l"):InvokeServer(objConfig and objConfig.ToolType or "PickingTools", toolName)

                local couch = LocalPlayer.Backpack:WaitForChild(toolName, 5)
                if not couch then return end
                couch.Parent = char

                task.wait(0.15)
                VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.F, false, game)
                hum:SetStateEnabled(Enum.HumanoidStateType.Seated, false)

                local bp = Instance.new("BodyPosition")
                bp.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                bp.D = 100
                bp.P = 10000
                bp.Parent = targetRoot

                local startTime = tick()
                while tick() - startTime < 7 do
                    if targetHum.Sit then break end
                    local rot = CFrame.Angles(math.rad(math.random(-90, 90)), math.rad(math.random(-90, 90)), math.rad(math.random(-90, 90)))
                    local offset = Vector3.new(math.random(-4, 4), 2, math.random(-4, 4))
                    root.CFrame = CFrame.new(targetRoot.Position + offset) * rot
                    bp.Position = root.Position
                    task.wait(0.04)
                end

                bp:Destroy()
                root.Velocity = Vector3.zero
                root.RotVelocity = Vector3.zero
                root.CFrame = originalCFrame
                task.wait(0.8)

                Remotes:WaitForChild("1Clea1rTool1s"):FireServer("ClearAllTools")
                local checkTool = char:FindFirstChild(toolName) or LocalPlayer.Backpack:FindFirstChild(toolName)
                if checkTool then checkTool:Destroy() end

                hum:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
                hum.WalkSpeed = 0
                hum.JumpPower = 0

                local stopTime = tick()
                while tick() - stopTime < 2.5 do
                    root.Velocity = Vector3.zero
                    root.RotVelocity = Vector3.zero
                    root.CFrame = originalCFrame
                    task.wait()
                end

                hum.WalkSpeed = 16
                hum.JumpPower = 50
            end)

        -----------------------------------------------------------
        -- 📦 BRING: PROP
        -----------------------------------------------------------
elseif selectedMethod == "prop" then
    task.spawn(function()
        local targetPlayer = Players:FindFirstChild(selectedPlayer)
        if not targetPlayer then return end

        -- Remote global que substitui o antigo SetCurrentCFrame por prop
        local propRemote = ReplicatedStorage
            :WaitForChild("Remotes")
            :WaitForChild("PropEditable_Request")

        local function ClearTools()
            pcall(function()
                Remotes:FindFirstChild("1Clea1rTool1s"):FireServer("ClearAllTools")
                Remotes:FindFirstChild("1Clea1rTool1s"):FireServer("ClearAllProps")
            end)
        end

        local function GetMyProps()
            local props = {}
            local workspaceCom = Workspace:FindFirstChild("WorkspaceCom")
            if not workspaceCom then return props end
            for _, folder in ipairs(workspaceCom:GetChildren()) do
                for _, prop in ipairs(folder:GetChildren()) do
                    -- Antes: exigia prop:FindFirstChild("SetCurrentCFrame").
                    -- Agora: filtra só pelo nome do Model.
                    if prop.Name:find("Prop" .. LocalPlayer.Name, 1, true) then
                        table.insert(props, prop)
                    end
                end
            end
            return props
        end

        local function TeleportProps(cf)
            if not propRemote then return end
            for _, prop in ipairs(GetMyProps()) do
                if prop and prop.Parent then
                    task.spawn(function()
                        -- Antes: prop.SetCurrentCFrame:InvokeServer(cf)
                        -- Agora: PropEditable_Request:InvokeServer("SetCurrentCFrame", prop, cf)
                        pcall(function()
                            propRemote:InvokeServer("SetCurrentCFrame", prop, cf)
                        end)
                    end)
                end
            end
        end

        ClearTools()
        task.wait(0.15)
        local char = LocalPlayer.Character
        if not char then return end
        local hrp      = char:WaitForChild("HumanoidRootPart")
        local humanoid = char:WaitForChild("Humanoid")

        local toolName = objConfig and objConfig.RemoteName or "PropMaker"
        local propName = objConfig and objConfig.PropName or "FurnitureBleachers"
        local propCategory = objConfig and objConfig.PropCategory or "Furniture"

        Remotes:FindFirstChild("1Too1l"):InvokeServer("PickingTools", toolName)
        local tool = LocalPlayer.Backpack:WaitForChild(toolName, 5)
        if tool then
            humanoid:EquipTool(tool)
            task.wait(0.25)
            pcall(function()
                Remotes:FindFirstChild("1Clea1rTool1s"):FireServer("RequestingPropName", propName, propCategory)
            end)
            task.wait(0.4)
            local toolRemote = tool:FindFirstChild("Tool_PropMake")
            if toolRemote then
                pcall(function()
                    toolRemote:FireServer(Workspace.Model.Street.Street, hrp.Position + Vector3.new(0, -15, 0))
                end)
            end
            VirtualUser:Button1Down(Vector2.new(0, 500), Workspace.CurrentCamera.CFrame)
            task.wait(0.1)
            VirtualUser:Button1Up(Vector2.new(0, 500), Workspace.CurrentCamera.CFrame)
        end

        local wasSitting  = false
        local liftOffset  = -10

        local connection
        local startTime = tick()

        connection = RunService.Heartbeat:Connect(function()
            local c = targetPlayer.Character
            local r = c and c:FindFirstChild("HumanoidRootPart")
            local h = c and c:FindFirstChild("Humanoid")

            if not r or not h or (tick() - startTime > 12) then
                if connection then connection:Disconnect() end
                ClearTools()
                return
            end

            if h.Sit then
                if not wasSitting then
                    wasSitting = true
                    TeleportProps(LocalPlayer.Character and LocalPlayer.Character.HumanoidRootPart.CFrame + Vector3.new(0, 3, 3) or r.CFrame)
                    task.wait(0.35)
                    if connection then connection:Disconnect() end
                    ClearTools()
                end
            else
                wasSitting = false
                liftOffset = liftOffset + 0.5
                if liftOffset > 2 then liftOffset = -10 end
                TeleportProps(r.CFrame * CFrame.new(0, liftOffset, 0))
            end
        end)
    end)

        -----------------------------------------------------------
        -- ⚽ BRING: BOLA
        -----------------------------------------------------------
        elseif selectedMethod == "bola" then
            MyLibrary:Notify({
                Title = "Notificação",
                Message = "Método 'bola' é exclusivo para Fling.",
                Duration = 3
            })

        else
            MyLibrary:Notify({ Title = "Notificação", Message = "Nenhum método selecionado!", Duration = 3 })
        end
    end
})

--==============================================================
-- 🚀 SEÇÃO: BOTÃO KILL
--==============================================================

Tab3:AddButton({
    Name = "Kill",
    Callback = function()
        if not selectedPlayer then
            MyLibrary:Notify({ Title = "Notificação", Message = "Nenhum jogador selecionado!", Duration = 3 })
            return
        end
        if not selectedMethod then
            MyLibrary:Notify({ Title = "Notificação", Message = "Escolha um método antes!", Duration = 3 })
            return
        end

        local objConfig = GetCurrentObjectConfig()

        -----------------------------------------------------------
        -- 🚌 KILL: ÔNIBUS
        -----------------------------------------------------------
        if selectedMethod == "ônibus" then
            task.spawn(function()
                local targetPlayer = Players:FindFirstChild(selectedPlayer)
                if not targetPlayer or not targetPlayer.Character then return end

                local character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
                local rootPart  = character:WaitForChild("HumanoidRootPart")
                local humanoid  = character:WaitForChild("Humanoid")
                local oldPos    = rootPart.CFrame

                rootPart.CFrame = objConfig and objConfig.SpawnPos or CFrame.new(82.657265, 6.133477, -1368.286011)
                task.wait(0.5)

                pcall(function()
                    Remotes:WaitForChild("1Ca1r"):FireServer("PickingCar", objConfig and objConfig.RemoteName or "Bus", objConfig and objConfig.ToolType or "Work")
                end)

                local bus = nil
                local spawnStart = tick()
                while tick() - spawnStart < 5 do
                    bus = Workspace:WaitForChild("Vehicles"):FindFirstChild(LocalPlayer.Name .. "Car")
                    if bus and bus:FindFirstChild("Seats") then break end
                    task.wait(0.2)
                end

                if bus then
                    local seat = bus:FindFirstChild("Seats") and bus.Seats:FindFirstChild("VehicleSeat")
                    if seat then
                        seat:Sit(humanoid)
                        local sitStart = tick()
                        while not humanoid.Sit and (tick() - sitStart) < 3 do
                            task.wait(0.1)
                        end
                    end

                    local tChar = targetPlayer.Character
                    local tRoot = tChar and tChar:FindFirstChild("HumanoidRootPart")
                    local tHum  = tChar and tChar:FindFirstChildOfClass("Humanoid")

                    if tRoot and tHum then
                        local killTimer = tick()
                        while tHum.Health > 0 and not tHum.Sit and (tick() - killTimer) < 15 do
                            task.wait()
                            local randomX, randomY, randomZ = math.random(-360, 360), math.random(-360, 360), math.random(-360, 360)
                            local offset = tHum.MoveDirection * (tRoot.Velocity.Magnitude / 1.05)
                            local ang = CFrame.Angles(math.rad(randomX), math.rad(randomY), math.rad(randomZ))

                            local function kill(pos)
                                if bus and (bus.PrimaryPart or bus:FindFirstChild("Seats")) then
                                    bus:PivotTo(CFrame.new(tRoot.Position) * pos * ang)
                                end
                            end

                            kill(CFrame.new(0, 1, 0) + offset)
                            kill(CFrame.new(0, -2.25, 5) + offset)
                            kill(CFrame.new(0, 2.25, 0.25) + offset)
                            kill(CFrame.new(-2.25, -1.5, 2.25) + offset)
                            kill(CFrame.new(0, 1.5, 0) + offset)
                            kill(CFrame.new(0, -1.5, 0) + offset)
                        end
                    end

                    bus:PivotTo(CFrame.new(0, -470, 0))
                    task.wait(0.15)
                    humanoid.Sit = false
                    task.wait(0.1)
                    rootPart.CFrame = oldPos
                    pcall(function()
                        Remotes.RE:FindFirstChild("1Ca1r"):FireServer("DeleteAllVehicles")
                    end)
                end
            end)

        -----------------------------------------------------------
        -- 🛋️ KILL: SOFÁ
        -----------------------------------------------------------
        elseif selectedMethod == "sofa" then
            task.spawn(function()
                local targetPlayer = Players:FindFirstChild(selectedPlayer)
                local char = LocalPlayer.Character
                if not targetPlayer or not char then return end

                local hum        = char:FindFirstChildOfClass("Humanoid")
                local root       = char:FindFirstChild("HumanoidRootPart")
                local targetRoot = targetPlayer.Character and targetPlayer.Character:FindFirstChild("HumanoidRootPart")
                local targetHum  = targetPlayer.Character and targetPlayer.Character:FindFirstChildOfClass("Humanoid")

                if not hum or not root or not targetRoot or not targetHum then return end

                local originalCFrame = root.CFrame
                local toolName = objConfig and objConfig.RemoteName or "Couch"

                Remotes:WaitForChild("1Clea1rTool1s"):FireServer("ClearAllTools")
                task.wait(0.25)
                Remotes:WaitForChild("1Too1l"):InvokeServer(objConfig and objConfig.ToolType or "PickingTools", toolName)

                local couch = LocalPlayer.Backpack:WaitForChild(toolName, 5)
                if not couch then return end
                couch.Parent = char

                task.wait(0.15)
                VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.F, false, game)
                hum:SetStateEnabled(Enum.HumanoidStateType.Seated, false)

                local bp = Instance.new("BodyPosition")
                bp.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                bp.D = 100
                bp.P = 10000
                bp.Parent = targetRoot

                local startTime = tick()
                while tick() - startTime < 7 do
                    if targetHum.Sit then break end
                    local rot = CFrame.Angles(math.rad(math.random(-90, 90)), math.rad(math.random(-90, 90)), math.rad(math.random(-90, 90)))
                    local offset = Vector3.new(math.random(-4, 4), 2, math.random(-4, 4))
                    root.CFrame = CFrame.new(targetRoot.Position + offset) * rot
                    bp.Position = root.Position
                    task.wait(0.04)
                end

                bp:Destroy()
                root.Velocity    = Vector3.zero
                root.RotVelocity = Vector3.zero

                if targetHum.Sit then
                    task.wait(0.1)
                    root.CFrame = CFrame.new(root.Position.X, -100, root.Position.Z)
                    task.wait(0.25)

                    Remotes:WaitForChild("1Clea1rTool1s"):FireServer("ClearAllTools")
                    local checkTool = char:FindFirstChild(toolName) or LocalPlayer.Backpack:FindFirstChild(toolName)
                    if checkTool then checkTool:Destroy() end
                    task.wait(0.4)
                end

                hum:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
                root.Velocity    = Vector3.zero
                root.RotVelocity = Vector3.zero
                root.CFrame      = originalCFrame

                hum.WalkSpeed = 0
                hum.JumpPower = 0

                local stopTime = tick()
                while tick() - stopTime < 2.5 do
                    root.Velocity    = Vector3.zero
                    root.RotVelocity = Vector3.zero
                    root.CFrame      = originalCFrame
                    task.wait()
                end
                hum.WalkSpeed = 16
                hum.JumpPower = 50
            end)

        -----------------------------------------------------------
        -- 📦 KILL: PROP
        -----------------------------------------------------------
elseif selectedMethod == "prop" then
    task.spawn(function()
        local targetPlayer = Players:FindFirstChild(selectedPlayer)
        if not targetPlayer then return end

        -- Remote global que substitui o antigo SetCurrentCFrame por prop
        local propRemote = ReplicatedStorage
            :WaitForChild("Remotes")
            :WaitForChild("PropEditable_Request")

        local function ClearTools()
            pcall(function()
                Remotes:FindFirstChild("1Clea1rTool1s"):FireServer("ClearAllTools")
                Remotes:FindFirstChild("1Clea1rTool1s"):FireServer("ClearAllProps")
            end)
        end

        local function GetMyProps()
            local props = {}
            local workspaceCom = Workspace:FindFirstChild("WorkspaceCom")
            if not workspaceCom then return props end
            for _, folder in ipairs(workspaceCom:GetChildren()) do
                for _, prop in ipairs(folder:GetChildren()) do
                    -- Antes: exigia prop:FindFirstChild("SetCurrentCFrame").
                    -- Agora: filtra só pelo nome do Model.
                    if prop.Name:find("Prop" .. LocalPlayer.Name, 1, true) then
                        table.insert(props, prop)
                    end
                end
            end
            return props
        end

        local function TeleportProps(cf)
            if not propRemote then return end
            for _, prop in ipairs(GetMyProps()) do
                if prop and prop.Parent then
                    task.spawn(function()
                        -- Antes: prop.SetCurrentCFrame:InvokeServer(cf)
                        -- Agora: PropEditable_Request:InvokeServer("SetCurrentCFrame", prop, cf)
                        pcall(function()
                            propRemote:InvokeServer("SetCurrentCFrame", prop, cf)
                        end)
                    end)
                end
            end
        end

        ClearTools()
        task.wait(0.15)
        local char = LocalPlayer.Character
        if not char then return end
        local hrp      = char:WaitForChild("HumanoidRootPart")
        local humanoid = char:WaitForChild("Humanoid")

        local toolName = objConfig and objConfig.RemoteName or "PropMaker"
        local propName = objConfig and objConfig.PropName or "FurnitureBleachers"
        local propCategory = objConfig and objConfig.PropCategory or "Furniture"

        Remotes:FindFirstChild("1Too1l"):InvokeServer("PickingTools", toolName)
        local tool = LocalPlayer.Backpack:WaitForChild(toolName, 5)
        if tool then
            humanoid:EquipTool(tool)
            task.wait(0.25)
            pcall(function()
                Remotes:FindFirstChild("1Clea1rTool1s"):FireServer("RequestingPropName", propName, propCategory)
            end)
            task.wait(0.4)
            local toolRemote = tool:FindFirstChild("Tool_PropMake")
            if toolRemote then
                pcall(function()
                    toolRemote:FireServer(Workspace.Model.Street.Street, hrp.Position + Vector3.new(0, -15, 0))
                end)
            end
            VirtualUser:Button1Down(Vector2.new(0, 500), Workspace.CurrentCamera.CFrame)
            task.wait(0.1)
            VirtualUser:Button1Up(Vector2.new(0, 500), Workspace.CurrentCamera.CFrame)
        end

        local wasSitting  = false
        local liftOffset  = -10
        local destinationCF = CFrame.new(216, -1338, -477)

        local connection
        local startTime = tick()

        connection = RunService.Heartbeat:Connect(function()
            local c = targetPlayer.Character
            local r = c and c:FindFirstChild("HumanoidRootPart")
            local h = c and c:FindFirstChild("Humanoid")

            if not r or not h or (tick() - startTime > 12) then
                if connection then connection:Disconnect() end
                ClearTools()
                return
            end

            if h.Sit then
                if not wasSitting then
                    wasSitting = true
                    TeleportProps(destinationCF)
                    task.wait(0.35)
                    if connection then connection:Disconnect() end
                    ClearTools()
                end
            else
                wasSitting = false
                liftOffset = liftOffset + 0.5
                if liftOffset > 2 then liftOffset = -10 end
                TeleportProps(r.CFrame * CFrame.new(0, liftOffset, 0))
            end
        end)
    end)

        -----------------------------------------------------------
        -- ⚽ KILL: BOLA
        -----------------------------------------------------------
        elseif selectedMethod == "bola" then
            MyLibrary:Notify({
                Title = "Notificação",
                Message = "Método 'bola' é exclusivo para Fling.",
                Duration = 3
            })

        else
            MyLibrary:Notify({ Title = "Notificação", Message = "Nenhum método selecionado!", Duration = 3 })
        end
    end
})

--==============================================================
-- 🚀 SEÇÃO: BOTÃO JAILBREAK (Posicionado entre Kill e Fling)
--==============================================================

Tab3:AddButton({
    Name = "Jailbreak",
    Description = "",
    Callback = function()
        if not selectedPlayer then
            MyLibrary:Notify({ Title = "Notificação", Message = "Nenhum jogador selecionado!", Duration = 3 })
            return
        end
        if not selectedMethod then
            MyLibrary:Notify({ Title = "Notificação", Message = "Escolha um método antes!", Duration = 3 })
            return
        end

        local objConfig = GetCurrentObjectConfig()
        if not objConfig then
            MyLibrary:Notify({ Title = "Notificação", Message = "Configuração do objeto não encontrada!", Duration = 3 })
            return
        end

        local targetPosition = JailPositions[1] -- Utiliza a primeira posição da jaula como padrão

        -----------------------------------------------------------
        -- 🚌 JAILBREAK: ÔNIBUS
        -----------------------------------------------------------
        if selectedMethod == "ônibus" then
            task.spawn(function()
                local targetPlayer = Players:FindFirstChild(selectedPlayer)
                if not targetPlayer or not targetPlayer.Character then return end

                local character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
                local rootPart  = character:WaitForChild("HumanoidRootPart")
                local humanoid  = character:WaitForChild("Humanoid")
                local oldPos    = rootPart.CFrame
                local spawnPlace = objConfig.SpawnPos or CFrame.new(82.657265, 6.133477, -1368.286011)

                rootPart.CFrame = spawnPlace
                task.wait(0.5)

                pcall(function()
                    Remotes:WaitForChild("1Ca1r"):FireServer("PickingCar", objConfig.RemoteName or "Bus", objConfig.ToolType or "Work")
                end)

                local bus = nil
                local spawnStart = tick()
                while tick() - spawnStart < 5 do
                    bus = Workspace.Vehicles:FindFirstChild(LocalPlayer.Name .. "Car")
                    if bus and bus:FindFirstChild("Seats") then break end
                    task.wait(0.2)
                end

                if bus then
                    local seat = bus:FindFirstChild("Seats") and bus.Seats:FindFirstChild("VehicleSeat")
                    if seat then
                        seat:Sit(humanoid)
                        local sitStart = tick()
                        while not humanoid.Sit and (tick() - sitStart) < 3 do
                            task.wait(0.1)
                        end
                    end

                    local tChar = targetPlayer.Character
                    local tRoot = tChar and tChar:FindFirstChild("HumanoidRootPart")
                    local tHum  = tChar and tChar:FindFirstChildOfClass("Humanoid")

                    if tRoot and tHum then
                        local pullTimer = tick()
                        while tHum.Health > 0 and not tHum.Sit and (tick() - pullTimer) < 15 do
                            task.wait()
                            local time = tick() * 35
                            local lateralOffset   = math.sin(time) * 4
                            local frontBackOffset = math.cos(time) * 20
                            bus:PivotTo(tRoot.CFrame * CFrame.new(lateralOffset, 0, frontBackOffset))
                        end

                        if tHum.Sit then
                            task.wait(0.3)
                            bus:PivotTo(CFrame.new(targetPosition))
                            task.wait(0.8)
                        end
                    end

                    humanoid.Sit = false
                    task.wait(0.1)
                    rootPart.CFrame = oldPos
                    pcall(function()
                        Remotes:WaitForChild("1Ca1r"):FireServer("DeleteAllVehicles")
                    end)
                end
            end)

        -----------------------------------------------------------
        -- 🛋️ JAILBREAK: SOFÁ
        -----------------------------------------------------------
        elseif selectedMethod == "sofa" then
            task.spawn(function()
                local targetPlayer = Players:FindFirstChild(selectedPlayer)
                local char = LocalPlayer.Character
                if not targetPlayer or not char then return end

                local hum        = char:FindFirstChildOfClass("Humanoid")
                local root       = char:FindFirstChild("HumanoidRootPart")
                local targetRoot = targetPlayer.Character and targetPlayer.Character:FindFirstChild("HumanoidRootPart")
                local targetHum  = targetPlayer.Character and targetPlayer.Character:FindFirstChildOfClass("Humanoid")

                if not hum or not root or not targetRoot or not targetHum then return end

                local originalCFrame = root.CFrame
                local toolName = objConfig.RemoteName or "Couch"

                Remotes:WaitForChild("1Clea1rTool1s"):FireServer("ClearAllTools")
                task.wait(0.15)
                Remotes:WaitForChild("1Too1l"):InvokeServer(objConfig.ToolType or "PickingTools", toolName)

                local couch = LocalPlayer.Backpack:WaitForChild(toolName, 5)
                if not couch then return end
                couch.Parent = char

                task.wait(0.15)
                VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.F, false, game)
                hum:SetStateEnabled(Enum.HumanoidStateType.Seated, false)

                local bp = Instance.new("BodyPosition")
                bp.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                bp.D = 100
                bp.P = 10000
                bp.Parent = targetRoot

                local startTime = tick()
                while tick() - startTime < 7 do
                    if targetHum.Sit then break end
                    local rot = CFrame.Angles(math.rad(math.random(-90, 90)), math.rad(math.random(-90, 90)), math.rad(math.random(-90, 90)))
                    local offset = Vector3.new(math.random(-4, 4), 2, math.random(-4, 4))
                    root.CFrame = CFrame.new(targetRoot.Position + offset) * rot
                    bp.Position = root.Position
                    task.wait(0.04)
                end

                if targetHum.Sit then
                    task.wait(0.2)
                    root.CFrame = CFrame.new(targetPosition)
                    task.wait(0.5)
                end

                bp:Destroy()
                root.Velocity = Vector3.zero
                root.RotVelocity = Vector3.zero
                root.CFrame = originalCFrame
                task.wait(0.5)

                Remotes:WaitForChild("1Clea1rTool1s"):FireServer("ClearAllTools")
                local checkTool = char:FindFirstChild(toolName) or LocalPlayer.Backpack:FindFirstChild(toolName)
                if checkTool then checkTool:Destroy() end

                hum:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
                hum.WalkSpeed = 16
                hum.JumpPower = 50
            end)

        -----------------------------------------------------------
        -- 📦 JAILBREAK: PROP
        -----------------------------------------------------------
elseif selectedMethod == "prop" then
    task.spawn(function()
        local targetPlayer = Players:FindFirstChild(selectedPlayer)
        if not targetPlayer then return end

        -- Remote global que substitui o antigo SetCurrentCFrame por prop
        local propRemote = ReplicatedStorage
            :WaitForChild("Remotes")
            :WaitForChild("PropEditable_Request")

        local function ClearTools()
            pcall(function()
                Remotes:FindFirstChild("1Clea1rTool1s"):FireServer("ClearAllTools")
                Remotes:FindFirstChild("1Clea1rTool1s"):FireServer("ClearAllProps")
            end)
        end

        local function GetMyProps()
            local props = {}
            local workspaceCom = Workspace:FindFirstChild("WorkspaceCom")
            if not workspaceCom then return props end
            for _, folder in ipairs(workspaceCom:GetChildren()) do
                for _, prop in ipairs(folder:GetChildren()) do
                    -- Antes: exigia prop:FindFirstChild("SetCurrentCFrame").
                    -- Agora: filtra só pelo nome do Model.
                    if prop.Name:find("Prop" .. LocalPlayer.Name, 1, true) then
                        table.insert(props, prop)
                    end
                end
            end
            return props
        end

        local function TeleportProps(cf)
            if not propRemote then return end
            for _, prop in ipairs(GetMyProps()) do
                if prop and prop.Parent then
                    task.spawn(function()
                        -- Antes: prop.SetCurrentCFrame:InvokeServer(cf)
                        -- Agora: PropEditable_Request:InvokeServer("SetCurrentCFrame", prop, cf)
                        pcall(function()
                            propRemote:InvokeServer("SetCurrentCFrame", prop, cf)
                        end)
                    end)
                end
            end
        end

        ClearTools()
        task.wait(0.15)
        local char = LocalPlayer.Character
        if not char then return end
        local hrp      = char:WaitForChild("HumanoidRootPart")
        local humanoid = char:WaitForChild("Humanoid")

        local toolName = objConfig.RemoteName or "PropMaker"
        local propName = objConfig.PropName or "FurnitureBleachers"
        local propCategory = objConfig.PropCategory or "Furniture"

        Remotes:FindFirstChild("1Too1l"):InvokeServer("PickingTools", toolName)
        local tool = LocalPlayer.Backpack:WaitForChild(toolName, 5)
        if tool then
            humanoid:EquipTool(tool)
            task.wait(0.25)
            pcall(function()
                Remotes:FindFirstChild("1Clea1rTool1s"):FireServer("RequestingPropName", propName, propCategory)
            end)
            task.wait(0.4)
            local toolRemote = tool:FindFirstChild("Tool_PropMake")
            if toolRemote then
                pcall(function()
                    toolRemote:FireServer(Workspace.Model.Street.Street, hrp.Position + Vector3.new(0, -15, 0))
                end)
            end
            VirtualUser:Button1Down(Vector2.new(0, 500), Workspace.CurrentCamera.CFrame)
            task.wait(0.1)
            VirtualUser:Button1Up(Vector2.new(0, 500), Workspace.CurrentCamera.CFrame)
        end

        local wasSitting  = false
        local liftOffset  = -10
        local jailCF = CFrame.new(targetPosition)

        local connection
        local startTime = tick()

        connection = RunService.Heartbeat:Connect(function()
            local c = targetPlayer.Character
            local r = c and c:FindFirstChild("HumanoidRootPart")
            local h = c and c:FindFirstChild("Humanoid")

            if not r or not h or (tick() - startTime > 12) then
                if connection then connection:Disconnect() end
                ClearTools()
                return
            end

            if h.Sit then
                if not wasSitting then
                    wasSitting = true
                    TeleportProps(jailCF)
                    task.wait(0.35)
                    if connection then connection:Disconnect() end
                    ClearTools()
                end
            else
                wasSitting = false
                liftOffset = liftOffset + 0.5
                if liftOffset > 2 then liftOffset = -10 end
                TeleportProps(r.CFrame * CFrame.new(0, liftOffset, 0))
            end
        end)
    end)

        -----------------------------------------------------------
        -- ⚽ JAILBREAK: BOLA
        -----------------------------------------------------------
        elseif selectedMethod == "bola" then
            MyLibrary:Notify({
                Title = "Notificação",
                Message = "Método 'bola' não suporta operação direta de Jailbreak.",
                Duration = 3
            })

        else
            MyLibrary:Notify({ Title = "Notificação", Message = "Nenhum método selecionado!", Duration = 3 })
        end
    end
})

--==============================================================
-- 🚀 SEÇÃO: BOTÃO FLING
--==============================================================

local isFlinging = false

Tab3:AddButton({
    Name = "Fling",
    Description = "",
    Callback = function()
        if isFlinging then
            MyLibrary:Notify({ Title = "Notificação", Message = "Uma execução de Fling já está em andamento!", Duration = 2 })
            return
        end

        if not selectedMethod then
            MyLibrary:Notify({ Title = "Notificação", Message = "Escolha um método antes!", Duration = 3 })
            return
        end
        if not selectedPlayer then
            MyLibrary:Notify({ Title = "Notificação", Message = "Escolha um jogador antes!", Duration = 3 })
            return
        end

        isFlinging = true
        local objConfig = GetCurrentObjectConfig()

        task.spawn(function()
            local success, err = pcall(function()
                -----------------------------------------------------------
                -- 🚌 FLING: ÔNIBUS
                -----------------------------------------------------------
                if selectedMethod == "ônibus" then
                    local targetPlayer = Players:FindFirstChild(selectedPlayer)
                    if not targetPlayer or not targetPlayer.Character then return end

                    local character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
                    local rootPart  = character:WaitForChild("HumanoidRootPart")
                    local humanoid  = character:WaitForChild("Humanoid")
                    local oldPos    = rootPart.CFrame
                    local spawnPlace = objConfig and objConfig.SpawnPos or CFrame.new(82.657265, 6.133477, -1368.286011)

                    rootPart.CFrame = spawnPlace
                    task.wait(0.5)

                    pcall(function()
                        Remotes:WaitForChild("1Ca1r"):FireServer("PickingCar", objConfig and objConfig.RemoteName or "Bus", objConfig and objConfig.ToolType or "Work")
                    end)

                    local bus = nil
                    local spawnStart = tick()
                    while tick() - spawnStart < 5 do
                        bus = Workspace.Vehicles:FindFirstChild(LocalPlayer.Name .. "Car")
                        if bus and bus:FindFirstChild("Seats") then break end
                        task.wait(0.2)
                    end

                    if bus then
                        local seat = bus:FindFirstChild("Seats") and bus.Seats:FindFirstChild("VehicleSeat")
                        if seat then
                            seat:Sit(humanoid)
                            local sitStart = tick()
                            while not humanoid.Sit and (tick() - sitStart) < 3 do
                                task.wait(0.1)
                            end
                        end

                        local tChar = targetPlayer.Character
                        local tRoot = tChar and tChar:FindFirstChild("HumanoidRootPart")
                        local tHum  = tChar and tChar:FindFirstChildOfClass("Humanoid")

                        if tRoot and tHum then
                            local searchTimer = tick()
                            while tHum.Health > 0 and not tHum.Sit and (tick() - searchTimer) < 15 do
                                task.wait()
                                local time = tick() * 60
                                bus:PivotTo(tRoot.CFrame * CFrame.new(math.sin(time) * 5, 0, math.cos(time) * 5) * CFrame.Angles(0, time, 0))
                            end

                            if tHum.Sit then
                                local extremeSkyPos = CFrame.new(tRoot.Position.X, 999999, tRoot.Position.Z)
                                bus:PivotTo(extremeSkyPos)
                                task.wait(0.4)

                                local destroyHeight = Workspace.FallenPartsDestroyHeight or -500
                                local flingTimer = tick()
                                while (tick() - flingTimer) < 12 do
                                    RunService.Heartbeat:Wait()

                                    if not targetPlayer.Parent or not targetPlayer.Character or not targetPlayer.Character:FindFirstChild("HumanoidRootPart") then
                                        break
                                    end

                                    local currentTargetRoot = targetPlayer.Character:FindFirstChild("HumanoidRootPart")
                                    local currentTargetHum = targetPlayer.Character:FindFirstChildOfClass("Humanoid")

                                    if currentTargetHum and currentTargetHum.Health <= 0 then
                                        break
                                    end

                                    if currentTargetRoot and currentTargetRoot.Position.Y < (destroyHeight + 50) then
                                        break
                                    end

                                    local randRotation = CFrame.Angles(
                                        math.rad(math.random(-10000, 10000)),
                                        math.rad(math.random(-10000, 10000)),
                                        math.rad(math.random(-10000, 10000))
                                    )
                                    bus:PivotTo(extremeSkyPos * randRotation)
                                end
                            end
                        end

                        task.wait(0.1)
                        humanoid.Sit = false
                        rootPart.CFrame = oldPos
                        pcall(function()
                            Remotes:WaitForChild("1Ca1r"):FireServer("DeleteAllVehicles")
                        end)
                    end

                -----------------------------------------------------------
                -- 🛋️ FLING: SOFÁ
                -----------------------------------------------------------
                elseif selectedMethod == "sofa" then
                    local cam = Workspace.CurrentCamera
                    local target = Players:FindFirstChild(selectedPlayer)
                    if target and target.Character then
                        local char = LocalPlayer.Character
                        local root = char and char:FindFirstChild("HumanoidRootPart")
                        local tRoot = target.Character:FindFirstChild("HumanoidRootPart")
                        local tHum  = target.Character:FindFirstChildOfClass("Humanoid")
                        local hum   = char and char:FindFirstChildOfClass("Humanoid")
                        
                        if root and tRoot and tHum and hum then
                            local toolName = objConfig and objConfig.RemoteName or "Couch"

                            Remotes:WaitForChild("1Clea1rTool1s"):FireServer("ClearAllTools")
                            task.wait(0.25)
                            Remotes:WaitForChild("1Too1l"):InvokeServer(objConfig and objConfig.ToolType or "PickingTools", toolName)

                            local original = root.CFrame
                            local tool = LocalPlayer.Backpack:FindFirstChildOfClass("Tool")
                            if tool then tool.Parent = char end

                            Workspace.FallenPartsDestroyHeight = -math.huge

                            local bv = Instance.new("BodyVelocity")
                            bv.Name = "FlingForce"
                            bv.Velocity = Vector3.new(9e8, 9e8, 9e8)
                            bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                            bv.Parent = root

                            hum:SetStateEnabled(Enum.HumanoidStateType.Seated, false)
                            hum.PlatformStand = false
                            cam.CameraSubject = tRoot

                            local angle = 0
                            local t = tick()
                            while tick() - t < 3 and target and target.Character and target.Character:FindFirstChildOfClass("Humanoid") do
                                tHum  = target.Character:FindFirstChildOfClass("Humanoid")
                                tRoot = target.Character:FindFirstChild("HumanoidRootPart")
                                if not tRoot then break end
                                angle += 30
                                root.CFrame = CFrame.new(tRoot.Position + Vector3.new(0, 1, 0)) * CFrame.Angles(math.rad(angle), 0, 0)
                                root.Velocity    = Vector3.new(9e8, 9e8, 9e8)
                                root.RotVelocity = Vector3.new(9e8, 9e8, 9e8)
                                task.wait()
                            end

                            bv:Destroy()
                            hum:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
                            hum.PlatformStand = false
                            root.CFrame = original
                            cam.CameraSubject = hum
                            for _, p in pairs(char:GetDescendants()) do
                                if p:IsA("BasePart") then
                                    p.Velocity    = Vector3.zero
                                    p.RotVelocity = Vector3.zero
                                end
                            end
                            hum:UnequipTools()
                            pcall(function()
                                Remotes:WaitForChild("1Too1l"):InvokeServer(objConfig and objConfig.ToolType or "PickingTools", toolName)
                            end)
                        end
                    end

                -----------------------------------------------------------
                -- 📦 FLING: PROP
                -----------------------------------------------------------
                elseif selectedMethod == "prop" then
                    local targetPlayer = Players:FindFirstChild(selectedPlayer)
                    if targetPlayer then
                        pcall(function()
                            Remotes:FindFirstChild("1Clea1rTool1s"):FireServer("ClearAllTools")
                            Remotes:FindFirstChild("1Clea1rTool1s"):FireServer("ClearAllProps")
                        end)
                        task.wait(0.15)

                        local char = LocalPlayer.Character
                        if char then
                            local hrp      = char:WaitForChild("HumanoidRootPart")
                            local humanoid = char:WaitForChild("Humanoid")

                            -- Remote global que substitui o antigo SetCurrentCFrame por prop
                            local propRemote = ReplicatedStorage
                                :WaitForChild("Remotes")
                                :WaitForChild("PropEditable_Request")

                            local function teleportAll(cf)
                                if not propRemote then return end
                                local wCom = Workspace:FindFirstChild("WorkspaceCom")
                                if not wCom then return end
                                for _, f in ipairs(wCom:GetChildren()) do
                                    for _, prop in ipairs(f:GetChildren()) do
                                        -- Antes: exigia prop:FindFirstChild("SetCurrentCFrame")
                                        -- Agora: filtra só pelo nome + checa se ainda está no mundo
                                        if prop.Name:find("Prop" .. LocalPlayer.Name, 1, true)
                                            and prop.Parent then
                                            pcall(function()
                                                -- Antes: prop.SetCurrentCFrame:InvokeServer(cf)
                                                -- Agora: PropEditable_Request:InvokeServer("SetCurrentCFrame", prop, cf)
                                                propRemote:InvokeServer("SetCurrentCFrame", prop, cf)
                                            end)
                                        end
                                    end
                                end
                            end

                            local toolName = objConfig and objConfig.RemoteName or "PropMaker"
                            local propName = objConfig and objConfig.PropName or "FurnitureBleachers"
                            local propCategory = objConfig and objConfig.PropCategory or "Furniture"

                            Remotes:FindFirstChild("1Too1l"):InvokeServer("PickingTools", toolName)
                            local tool = LocalPlayer.Backpack:WaitForChild(toolName, 5)
                            if tool then
                                humanoid:EquipTool(tool)
                                task.wait(0.25)
                                pcall(function()
                                    Remotes:FindFirstChild("1Clea1rTool1s"):FireServer("RequestingPropName", propName, propCategory)
                                end)
                                task.wait(0.4)
                                local toolRemote = tool:FindFirstChild("Tool_PropMake")
                                if toolRemote then
                                    pcall(function()
                                        toolRemote:FireServer(Workspace.Model.Street.Street, hrp.Position + Vector3.new(0, -15, 0))
                                    end)
                                end
                                VirtualUser:Button1Down(Vector2.new(0, 500), Workspace.CurrentCamera.CFrame)
                                task.wait(0.1)
                                VirtualUser:Button1Up(Vector2.new(0, 500), Workspace.CurrentCamera.CFrame)
                            end

                            local wasSitting = false
                            local liftOffset = -10
                            local destinationCF = CFrame.new(1082537, 81322368, -4719626)

                            local startTime = tick()
                            while tick() - startTime < 10 and targetPlayer.Character do
                                RunService.Heartbeat:Wait()
                                local c = targetPlayer.Character
                                local r = c and c:FindFirstChild("HumanoidRootPart")
                                local h = c and c:FindFirstChild("Humanoid")
                                if not r or not h then break end

                                if h.Sit then
                                    if not wasSitting then
                                        wasSitting = true
                                        teleportAll(destinationCF)
                                        task.wait(0.35)
                                        pcall(function()
                                            Remotes:FindFirstChild("1Clea1rTool1s"):FireServer("ClearAllTools")
                                            Remotes:FindFirstChild("1Clea1rTool1s"):FireServer("ClearAllProps")
                                        end)
                                        break
                                    end
                                else
                                    wasSitting = false
                                    liftOffset = liftOffset + 0.5
                                    if liftOffset > 2 then liftOffset = -10 end
                                    teleportAll(r.CFrame * CFrame.new(0, liftOffset, 0))
                                end
                            end
                        end
                    end

                -----------------------------------------------------------
                -- ⚽ FLING: BOLA
                -----------------------------------------------------------
                elseif selectedMethod == "bola" then
                    local targetPlayer = Players:FindFirstChild(selectedPlayer)
                    if targetPlayer and targetPlayer.Character then
                        local character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
                        local backpack  = LocalPlayer:WaitForChild("Backpack")
                        local ServerBalls = Workspace:WaitForChild("WorkspaceCom"):WaitForChild("001_SoccerBalls")

                        local toolName = objConfig and objConfig.RemoteName or "SoccerBall"

                        if not backpack:FindFirstChild(toolName) and not character:FindFirstChild(toolName) then
                            pcall(function()
                                Remotes.RE:FindFirstChild("1Too1l"):InvokeServer(objConfig and objConfig.ToolType or "PickingTools", toolName)
                            end)
                        end

                        local waitToolStart = tick()
                        while not backpack:FindFirstChild(toolName) and not character:FindFirstChild(toolName) and tick() - waitToolStart < 3 do
                            task.wait(0.1)
                        end

                        local ballTool = backpack:FindFirstChild(toolName)
                        if ballTool then ballTool.Parent = character end

                        local waitBallStart = tick()
                        local Ball = nil
                        while not Ball and tick() - waitBallStart < 3 do
                            Ball = ServerBalls:FindFirstChild("Soccer" .. LocalPlayer.Name)
                            task.wait(0.1)
                        end

                        if Ball then
                            Ball.CanCollide = false
                            Ball.Massless = true
                            Ball.CustomPhysicalProperties = PhysicalProperties.new(0.0001, 0, 0)

                            local tchar = targetPlayer.Character
                            local troot = tchar and tchar:FindFirstChild("HumanoidRootPart")
                            local thum  = tchar and tchar:FindFirstChildOfClass("Humanoid")
                            
                            if troot and thum then
                                if Ball:FindFirstChildWhichIsA("BodyVelocity") then
                                    Ball:FindFirstChildWhichIsA("BodyVelocity"):Destroy()
                                end

                                local bv = Instance.new("BodyVelocity")
                                bv.Name = "FlingPower"
                                bv.Velocity = Vector3.new(9e8, 9e8, 9e8)
                                bv.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                                bv.P = 9e900
                                bv.Parent = Ball

                                local cycleStart = tick()
                                while thum.Health > 0 and targetPlayer.Parent == Players and (tick() - cycleStart < 12) do
                                    RunService.Heartbeat:Wait()
                                    
                                    local myChar = LocalPlayer.Character
                                    local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
                                    if myHum and myHum.FloorMaterial ~= Enum.Material.Air then
                                        if tick() - cycleStart > 1.5 then
                                            break
                                        end
                                    end

                                    if troot and troot.Parent then
                                        if troot.Velocity.Magnitude > 0 then
                                            local pos = troot.Position + (troot.Velocity / 1.5)
                                            Ball.CFrame = CFrame.new(pos)
                                            Ball.Orientation += Vector3.new(45, 60, 30)
                                        else
                                            for _, v in pairs(tchar:GetChildren()) do
                                                if v:IsA("BasePart") and v.CanCollide and not v.Anchored then
                                                    Ball.CFrame = v.CFrame
                                                    break
                                                end
                                            end
                                        end
                                    else
                                        break
                                    end
                                end

                                pcall(function()
                                    bv:Destroy()
                                    Ball.CFrame = CFrame.new(0, -500, 0)
                                end)
                            end
                        end
                    end
                end
            end)

            -- Bloco centralizado de limpeza garantida em caso de sucesso ou erro
            pcall(function()
                if selectedMethod == "ônibus" then
                    pcall(function()
                        Remotes:WaitForChild("1Ca1r"):FireServer("DeleteAllVehicles")
                    end)
                end
                local char = LocalPlayer.Character
                if char then
                    local hum = char:FindFirstChildOfClass("Humanoid")
                    if hum then
                        hum.Sit = false
                    end
                end
            end)

            if not success and err then
                warn("[SAGAZx] Erro na execução do Fling: ", err)
            end

            isFlinging = false
        end)
    end
})

Tab3:AddSection({Name = "Outros"})

Tab3:AddToggle({
    Name = "Head Sit (Cavalinho)",
    Default = false,
    Callback = function(bool)
        local Players = game:GetService("Players")
        local RunService = game:GetService("RunService")

        local player = Players.LocalPlayer
        local character = player.Character or player.CharacterAdded:Wait()
        local humanoidRootPart = character:WaitForChild("HumanoidRootPart")
        local humanoid = character:WaitForChild("Humanoid")

        if bool then
            if not selectedPlayer then
                warn("Nenhum jogador selecionado!")
                return false
            end

            humanoid.Sit = true

            -- Anti fling
            humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
            humanoidRootPart.AssemblyAngularVelocity = Vector3.zero

            if headSitConnection then
                headSitConnection:Disconnect()
            end

            headSitConnection = RunService.Heartbeat:Connect(function()
                -- Atualiza o alvo em tempo real
                local targetPlayer = Players:FindFirstChild(selectedPlayer)

                if targetPlayer
                    and targetPlayer.Character
                    and targetPlayer.Character:FindFirstChild("Head") then

                    -- Continua sentado mesmo se apertar espaço
                    if not humanoid.Sit then
                        humanoid.Sit = true
                    end

                    local head = targetPlayer.Character.Head

                    humanoidRootPart.CFrame =
                        head.CFrame * CFrame.new(0, 1.6, 0.4)

                    -- Anti fling
                    humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
                    humanoidRootPart.AssemblyAngularVelocity = Vector3.zero
                else
                    if headSitConnection then
                        headSitConnection:Disconnect()
                        headSitConnection = nil
                    end

                    humanoid.Sit = false
                end
            end)
        else
            if headSitConnection then
                headSitConnection:Disconnect()
                headSitConnection = nil
            end

            humanoid.Sit = false
            humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
            humanoidRootPart.AssemblyAngularVelocity = Vector3.zero
        end
    end
})


Tab3:AddButton({
    Name = "Colocar Banana no Player",
    Callback = function()
        if selectedPlayer and selectedPlayer ~= "..." and selectedPlayer ~= "Selecionar Jogador" then
            
            local targetPlayer = game:GetService("Players"):FindFirstChild(selectedPlayer)
            
            if targetPlayer and targetPlayer.Character then
                local TargetRoot = targetPlayer.Character:FindFirstChild("HumanoidRootPart")
                local LocalPlayer = game:GetService("Players").LocalPlayer
                local MyCharacter = LocalPlayer.Character
                local MyRoot = MyCharacter and MyCharacter:FindFirstChild("HumanoidRootPart")
                local Humanoid = MyCharacter and MyCharacter:FindFirstChildOfClass("Humanoid")
                
                if TargetRoot and MyRoot and Humanoid then
                    
                    -- 🎥 LÓGICA DO VIEW TEMPORÁRIO (Se o Toggle de View contínua não estiver ativo)
                    if not viewing then
                        local targetHumanoid = targetPlayer.Character:FindFirstChildOfClass("Humanoid")
                        if targetHumanoid then
                            task.spawn(function()
                                local cam = workspace.CurrentCamera
                                cam.CameraSubject = targetHumanoid
                                ShowPlayerNotification(targetPlayer) -- Dispara a sua notificação visual personalizada
                                
                                task.wait(3) -- Mantém visualizando por 3 segundos
                                
                                -- Restaura a câmera para o seu personagem apenas se o toggle contínuo não tiver sido ligado nesse meio tempo
                                if not viewing and MyCharacter and MyCharacter:FindFirstChildOfClass("Humanoid") then
                                    cam.CameraSubject = MyCharacter:FindFirstChildOfClass("Humanoid")
                                end
                            end)
                        end
                    end
                    
                    -- 1. FUNÇÃO INTERNA PARA BUSCAR A TOOL NO INVENTÁRIO OU NA MÃO
                    local function obterPeelTool()
                        local tool = nil
                        if LocalPlayer:FindFirstChild("Backpack") then
                            tool = LocalPlayer.Backpack:FindFirstChild("Minions2026_BananaPeel")
                        end
                        if not tool and MyCharacter then
                            tool = MyCharacter:FindFirstChild("Minions2026_BananaPeel")
                        end
                        return tool
                    end

                    local PeelTool = obterPeelTool()

                    -- 2. SE NÃO TIVER A TOOL, SOLICITA AO SERVIDOR E AGUARDA APARECER
                    if not PeelTool then
                        local args = {
                            [1] = "AcceptedToolToServer",
                            [2] = "Minions2026_BananaPeel",
                            [3] = LocalPlayer
                        }
                        
                        local triggerEvent = game:GetService("ReplicatedStorage").RE:FindFirstChild("1Playe1rTrigge1rEven1t")
                        if triggerEvent then
                            triggerEvent:FireServer(unpack(args))
                            
                            -- Aguarda a ferramenta chegar na mochila por até 2 segundos
                            local timeout = 0
                            while not PeelTool and timeout < 40 do
                                timeout = timeout + 1
                                task.wait(0.05)
                                PeelTool = obterPeelTool()
                            end
                        end
                    end

                    -- 3. EXECUTA A LÓGICA SE A FERRAMENTA ESTIVER DISPONÍVEL
                    if PeelTool then
                        local RemotesLib = nil
                        pcall(function()
                            RemotesLib = require(game:GetService("ReplicatedStorage").Packages.Remotes)
                        end)

                        if RemotesLib and RemotesLib.fireServerComponent then
                            pcall(function()
                                -- Garante que a ferramenta está equipada na mão
                                if PeelTool.Parent ~= MyCharacter then
                                    Humanoid:EquipTool(PeelTool)
                                    task.wait(0.05)
                                end

                                local TargetPosition = TargetRoot.Position - Vector3.new(0, 3, 0)
                                local distancia = (MyRoot.Position - TargetRoot.Position).Magnitude
                                
                                -- Se estiver longe (mais de 30 studs), teleporta com segurança por baixo
                                if distancia > 30 then
                                    local originalCFrame = MyRoot.CFrame
                                    
                                    local bV = Instance.new("BodyVelocity")
                                    bV.Velocity = Vector3.new(0, 0, 0)
                                    bV.MaxForce = Vector3.new(0, math.huge, 0)
                                    bV.Parent = MyRoot
                                    
                                    MyRoot.CFrame = TargetRoot.CFrame * CFrame.new(0, -14, 0)
                                    task.wait(0.35)
                                    
                                    RemotesLib.fireServerComponent(PeelTool, "PlaceBananaPeel", TargetPosition)
                                    task.wait(0.10)
                                    
                                    MyRoot.CFrame = originalCFrame
                                    bV:Destroy()
                                else
                                    RemotesLib.fireServerComponent(PeelTool, "PlaceBananaPeel", TargetPosition)
                                end
                            end)
                        else
                            warn("Biblioteca de Remotes nativa não encontrada.")
                        end
                    else
                        warn("Não foi possível puxar ou encontrar a casca de banana.")
                    end
                    
                end
            end
        else
            warn("Nenhum jogador válido selecionado no dropdown.")
        end
    end
})

----------------------------------------------------------------------------------------------------------------
----------------------------------------- Aba Antis (ISOLADA) ------------------------------------------------
----------------------------------------------------------------------------------------------------------------
;(function()
    local Tab4 = Window:MakeTab({ "| Proteção", "shield" })

    -- Referências locais
    local Players     = game:GetService("Players")
    local RunService  = game:GetService("RunService")
    local LocalPlayer = Players.LocalPlayer
    local Workspace   = game:GetService("Workspace")

    ------------------------------------------------------------
    -- Anti-Sit
    ------------------------------------------------------------
    local antiSitEnabled = false
    local antiSitLoop

    Tab4:AddToggle({
        Name = "Anti-Sit",
        Description = "Impede o jogador de sentar",
        Default = false,
        Callback = function(state)
            antiSitEnabled = state

            if state then
                antiSitLoop = task.spawn(function()
                    while antiSitEnabled do
                        local character = game.Players.LocalPlayer.Character

                        if character then
                            local humanoid = character:FindFirstChildOfClass("Humanoid")

                            if humanoid then
                                humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, false)

                                if humanoid.Sit then
                                    humanoid.Sit = false
                                    humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
                                end
                            end
                        end

                        task.wait()
                    end
                end)
            else
                local character = game.Players.LocalPlayer.Character

                if character then
                    local humanoid = character:FindFirstChildOfClass("Humanoid")

                    if humanoid then
                        humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
                    end
                end
            end
        end
    })

    ------------------------------------------------------------
    -- Anti Void
    ------------------------------------------------------------
    local VoidConnection

    local function ToggleVoidProtection(bool)
        if bool then
            game.Workspace.FallenPartsDestroyHeight = 0 / 0
        else
            game.Workspace.FallenPartsDestroyHeight = -500
        end
    end

    Tab4:AddToggle({
        Name = "Anti Void",
        Description = "Não deixar você morrer para o void",
        Default = false,
        Callback = function(Value)
            ToggleVoidProtection(Value)
        end
    })

    ------------------------------------------------------------
    -- Anti Bananas
    ------------------------------------------------------------
    local bananaConnection

    Tab4:AddToggle({
        Name = "Anti Bananas",
        Default = false,
        Callback = function(Value)
            if Value then
                for _, v in ipairs(Workspace:GetChildren()) do
                    if v.Name:match("^BananaPeel_") then
                        local touch = v:FindFirstChild("Touch")
                        if touch then touch:Destroy() end
                    end
                end

                bananaConnection = Workspace.ChildAdded:Connect(function(v)
                    if v.Name:match("^BananaPeel_") then
                        local touch = v:WaitForChild("Touch", 3)
                        if touch then touch:Destroy() end
                    end
                end)
            else
                if bananaConnection then
                    bananaConnection:Disconnect()
                    bananaConnection = nil
                end
            end
        end
    })

    ------------------------------------------------------------
    -- ANTI PART
    ------------------------------------------------------------
    local hiddenDoors = {}

    Tab4:AddToggle({
        Name = "ANTI PART",
        Description = "",
        Default = false,
        Callback = function(state)
            if state then
                hiddenDoors = {}
                for _, obj in ipairs(Workspace:GetDescendants()) do
                    if obj:IsA("BasePart") and obj.Name:lower():find("door") then
                        local doorData = {
                            door = obj,
                            originalTransparency = obj.Transparency,
                            originalCanCollide = obj.CanCollide,
                            originalCastShadow = obj.CastShadow
                        }

                        obj.Transparency = 1
                        obj.CanCollide = false
                        obj.CastShadow = false

                        for _, child in ipairs(obj:GetChildren()) do
                            if child:IsA("BasePart") then
                                child.Transparency = 1
                                child.CanCollide = false
                            elseif child:IsA("SurfaceGui") or child:IsA("BillboardGui") then
                                child.Enabled = false
                            end
                        end

                        table.insert(hiddenDoors, doorData)
                    end
                end
            else
                for _, doorData in ipairs(hiddenDoors) do
                    if doorData.door and doorData.door.Parent then
                        doorData.door.Transparency = doorData.originalTransparency
                        doorData.door.CanCollide = doorData.originalCanCollide
                        doorData.door.CastShadow = doorData.originalCastShadow

                        for _, child in ipairs(doorData.door:GetChildren()) do
                            if child:IsA("BasePart") then
                                child.Transparency = 0
                                child.CanCollide = true
                            elseif child:IsA("SurfaceGui") or child:IsA("BillboardGui") then
                                child.Enabled = true
                            end
                        end
                    end
                end
                hiddenDoors = {}
            end
        end
    })

    ------------------------------------------------------------
    -- Anti Fling (genérico)
    ------------------------------------------------------------
    local backupTables = {
        Vehicles = {},
        Canoes   = {},
        Jets     = {},
        Helis    = {},
        Balls    = {}
    }

    local function AntiFlingLoop(name, getFolderFunc)
        local active = false

        task.spawn(function()
            while true do
                if active and LocalPlayer.Character then
                    local folder = getFolderFunc()
                    if folder then
                        for _, item in ipairs(folder:GetChildren()) do
                            local isMine = false

                            if name == "Vehicles" then
                                for _, seat in ipairs(item:GetDescendants()) do
                                    if (seat:IsA("VehicleSeat") or seat:IsA("Seat"))
                                        and seat.Occupant
                                        and seat.Occupant.Parent == LocalPlayer.Character then
                                        isMine = true
                                        break
                                    end
                                end
                            elseif name == "Canoes" then
                                local owner = item:FindFirstChild("Owner")
                                isMine = owner and owner.Value == LocalPlayer
                            elseif name == "Jets" or name == "Helis" then
                                isMine = item.Name == LocalPlayer.Name
                            end

                            if not isMine then
                                table.insert(backupTables[name], item:Clone())
                                item:Destroy()
                            end
                        end
                    end
                end
                task.wait(0.03)
            end
        end)

        return function(state)
            active = state
            if not state then
                for _, item in ipairs(backupTables[name]) do
                    local parentFolder = getFolderFunc()
                    if parentFolder then item.Parent = parentFolder end
                end
                backupTables[name] = {}
            end
        end
    end

    Tab4:AddToggle({
        Name = "ANTI FLING",
        Description = "",
        Default = false,
        Callback = AntiFlingLoop("Vehicles", function()
            return Workspace:FindFirstChild("Vehicles")
        end)
    })

    Tab4:AddToggle({
        Name = "ANTI FLING CANOE",
        Description = "",
        Default = false,
        Callback = AntiFlingLoop("Canoes", function()
            local workspaceCom = Workspace:FindFirstChild("WorkspaceCom")
            return workspaceCom and workspaceCom:FindFirstChild("001_CanoeStorage")
        end)
    })

    Tab4:AddToggle({
        Name = "ANTI FLING JETS",
        Description = "",
        Default = false,
        Callback = AntiFlingLoop("Jets", function()
            local folder = Workspace:FindFirstChild("WorkspaceCom")
            if folder and folder:FindFirstChild("001_Airport") then
                local storage = folder["001_Airport"]:FindFirstChild("AirportHanger")
                if storage then
                    return storage:FindFirstChild("001_JetStorage")
                        and storage["001_JetStorage"]:FindFirstChild("JetAirport")
                end
            end
        end)
    })

    Tab4:AddToggle({
        Name = "ANTU FLING HELI",
        Description = "",
        Default = false,
        Callback = AntiFlingLoop("Helis", function()
            local folder = Workspace:FindFirstChild("WorkspaceCom")
            return folder
                and folder:FindFirstChild("001_HeliStorage")
                and folder["001_HeliStorage"]:FindFirstChild("PoliceStationHeli")
        end)
    })

    Tab4:AddToggle({
        Name = "ANTI FLING BALL",
        Description = "",
        Default = false,
        Callback = AntiFlingLoop("Balls", function()
            local folder = Workspace:FindFirstChild("WorkspaceCom")
            return folder and folder:FindFirstChild("001_SoccerBalls")
        end)
    })

    ------------------------------------------------------------
    -- Anti Kick/AFK
    ------------------------------------------------------------
    Tab4:AddToggle({
        Name = "Anti Kick/AFK",
        Description = "",
        Default = false,
        Callback = function(Value)
            local ED = getgenv().ED_AntiKick or {}
            getgenv().ED_AntiKick = ED
            ED.Enabled = Value

            -- Flag que o painel ADM ativa pra permitir o kick
            if _G.SAGAZx_KICK_PERMITIDO == nil then
                _G.SAGAZx_KICK_PERMITIDO = false
            end

            if Value then
                if ED.__loaded then return end
                ED.__loaded = true

                local cloneref      = cloneref or function(...) return ... end
                local clonefunction = clonefunction or function(...) return ... end

                local P_Local = cloneref(Players.LocalPlayer)

                local CompareInstances = function(a, b)
                    return typeof(a) == "Instance" and typeof(b) == "Instance"
                end

                ED.SendNotifications = false
                ED.CheckCaller = true

                -- Função que decide se deve bloquear ou não
                local function deveBloquear()
                    if not ED.Enabled then return false end
                    if _G.SAGAZx_KICK_PERMITIDO then return false end
                    return true
                end

                local OldNamecall
                OldNamecall = hookmetamethod(game, "__namecall", newcclosure(function(...)
                    local self = ...
                    local method = getnamecallmethod()

                    if CompareInstances(self, P_Local)
                        and string.gsub(method, "^%l", string.upper) == "Kick"
                        and deveBloquear() then
                        return
                    end

                    return OldNamecall(...)
                end))

                local OldKick
                OldKick = hookfunction(P_Local.Kick, newcclosure(function(...)
                    local self = ...
                    if CompareInstances(self, P_Local)
                        and deveBloquear() then
                        return
                    end
                end))
            end
        end
    })
end)()
----------------------------------------------------------------------------------------------------------------
-----------------------------------------Aba Avatar---------------------------------------------------------
----------------------------------------------------------------------------------------------------------------
;(function()
local Tab5 = Window:MakeTab({ "| Avatar", "shirt" })

--==============================================================
-- 📦 SERVIÇOS E REFERÊNCIAS GLOBAIS
--==============================================================
local Players           = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService       = game:GetService("HttpService")
local Remotes           = ReplicatedStorage:WaitForChild("Remotes")

local LocalPlayer       = Players.LocalPlayer

--==============================================================
-- 🧬 TABELA GLOBAL DE CORPOS
--==============================================================
local BODY_CODES = {
    ["Corpo Normal"]          = "BH-AE-53a20ace4f5d4fab823540560b43b828",
    ["Corpo Normal Esticado"] = "BH-AE-3d9449e076a94039b92cf7392b357a6b",
    ["Corpo Alto Fino"]       = "BH-AE-114e8bd7d9bd4eae8d3e542f140c95af"
}

local BODY_OPTIONS = { "Corpo Normal", "Corpo Normal Esticado", "Corpo Alto Fino" }

--==============================================================
-- 🛠️ FUNÇÕES UTILITÁRIAS GLOBAIS
--==============================================================

-- Vestir um item com delay anti rate-limit
local function SafeWear(assetId)
    if not assetId or assetId == 0 or assetId == "0" then return end
    pcall(function()
        Remotes.Wear:InvokeServer(tonumber(assetId))
    end)
    task.wait(0.35)
end

-- Equipar as 6 partes do corpo via Wear (substitui ChangeCharacterBody)
-- Ordem recomendada: Torso primeiro, depois membros e cabeça
local function EquipBodyParts(bodyData)
    if not bodyData then return end
    -- Ordem: Torso → RightArm → LeftArm → RightLeg → LeftLeg → Head
    local order = { "Torso", "RightArm", "LeftArm", "RightLeg", "LeftLeg", "Head" }
    for _, key in ipairs(order) do
        local id = bodyData[key]
        if id and tonumber(id) and tonumber(id) ~= 0 then
            SafeWear(id)
        end
    end
end

-- Adicionar ID à tabela de verificação
local function addId(tbl, id)
    if id and tonumber(id) and tonumber(id) ~= 0 then
        tbl[tonumber(id)] = true
    end
end

-- Coletar todos IDs de uma HumanoidDescription
local function collectDescriptionIds(desc)
    local ids = {}
    if not desc then return ids end
    addId(ids, desc.Shirt)
    addId(ids, desc.Pants)
    addId(ids, desc.Face)
    for _, acc in ipairs(desc:GetAccessories(true)) do
        addId(ids, acc.AssetId)
    end
    return ids
end

-- Extrair dados completos do avatar de uma HumanoidDescription
local function extractAvatarData(humanoid, character)
    if not humanoid then return nil end
    local Desc = humanoid:GetAppliedDescription()
    local data = {
        Body = {
            Torso    = Desc.Torso,
            RightArm = Desc.RightArm,
            LeftArm  = Desc.LeftArm,
            RightLeg = Desc.RightLeg,
            LeftLeg  = Desc.LeftLeg,
            Head     = Desc.Head
        },
        Clothing = {
            Shirt = Desc.Shirt,
            Pants = Desc.Pants,
            Face  = Desc.Face
        },
        Accessories = {},
        Animations = {
            Idle  = Desc.IdleAnimation,
            Walk  = Desc.WalkAnimation,
            Run   = Desc.RunAnimation,
            Jump  = Desc.JumpAnimation,
            Fall  = Desc.FallAnimation,
            Climb = Desc.ClimbAnimation,
            Swim  = Desc.SwimAnimation
        }
    }
    for _, acc in ipairs(Desc:GetAccessories(true)) do
        if acc.AssetId and tonumber(acc.AssetId) then
            table.insert(data.Accessories, tonumber(acc.AssetId))
        end
    end
    if character then
        local bc = character:FindFirstChild("Body Colors")
        if bc then data.BodyColor = tostring(bc.HeadColor) end
    end
    return data
end

-- Aplicar um body code no Brookhaven (síncrono)
local function loadBodyCode(chosenBody)
    local code = BODY_CODES[chosenBody] or BODY_CODES["Corpo Normal"]
    pcall(function()
        Remotes.AvatarEditorOutfitCodes:InvokeServer("Load", code)
    end)
end

--==============================================================
-- 🎮 SEÇÃO: DROPDOWNS (TAB5)
--==============================================================
local SelectedPlayerAvatar = nil

local DropdownJogadoresAvatar = Tab5:AddDropdownPlayer({
    Name = "Selecionar Jogador",
    Callback = function(Value)
        SelectedPlayerAvatar = Value
    end
})

-- Dropdown "Tipo de Corpo" usado pelos botões de Copiar Avatar
local CopyAvatarBodyType = Tab5:AddDropdown({
    Name = "Tipo de Corpo",
    Description = "Selecione o corpo base para carregar a skin",
    Options = BODY_OPTIONS,
    Default = "Corpo Normal",
    Flag = "body_type_dropdown",
    Callback = function(Value)
        _G.SelectedBodyType = Value
    end
})

--==============================================================
-- 🚀 SEÇÃO: BOTÃO COPIAR AVATAR (jogador do Brookhaven)
--==============================================================
local BtnCopiarAvatar = Tab5:AddButton({
    Name = "Copiar Avatar",
    Callback = function()
        if not SelectedPlayerAvatar then
            MyLibrary:Notify({ Title = "Aviso", Message = "Nenhum jogador selecionado", Duration = 4 })
            return
        end

        local LChar = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
        local TPlayer = Players:FindFirstChild(SelectedPlayerAvatar)
        if not TPlayer then
            MyLibrary:Notify({ Title = "Erro", Message = "Jogador não encontrado", Duration = 4 })
            return
        end

        local TChar = TPlayer.Character or TPlayer.CharacterAdded:Wait()
        if not TChar then
            MyLibrary:Notify({ Title = "Erro", Message = "Character do alvo não carregado", Duration = 4 })
            return
        end

        local LHumanoid = LChar:FindFirstChildOfClass("Humanoid")
        local THumanoid = TChar:FindFirstChildOfClass("Humanoid")
        if not LHumanoid or not THumanoid then
            MyLibrary:Notify({ Title = "Erro", Message = "Humanoid não encontrado", Duration = 4 })
            return
        end

        -- 1. Capturar dados do alvo
        local PDesc = THumanoid:GetAppliedDescription()
        local targetIDs = collectDescriptionIds(PDesc)
        local targetAccessories = PDesc:GetAccessories(true)
        local targetBody = {
            Torso    = PDesc.Torso,
            RightArm = PDesc.RightArm,
            LeftArm  = PDesc.LeftArm,
            RightLeg = PDesc.RightLeg,
            LeftLeg  = PDesc.LeftLeg,
            Head     = PDesc.Head
        }

        -- 2. Resetar com corpo escolhido
        loadBodyCode(_G.SelectedBodyType or "Corpo Normal")
        task.wait(2)

        -- 3. EQUIPAR CORPO PRIMEIRO (via Wear, uma parte por vez)
        EquipBodyParts(targetBody)
        task.wait(0.5)

        -- 4. Depois roupas
        if targetIDs[tonumber(PDesc.Shirt)] then SafeWear(PDesc.Shirt) end
        if targetIDs[tonumber(PDesc.Pants)] then SafeWear(PDesc.Pants) end
        if targetIDs[tonumber(PDesc.Face)]  then SafeWear(PDesc.Face)  end

        -- 5. Acessórios
        for _, acc in ipairs(targetAccessories) do
            if acc.AssetId then SafeWear(acc.AssetId) end
        end

        -- 6. Cor da pele
        local SkinColor = TChar:FindFirstChild("Body Colors")
        if SkinColor then
            pcall(function()
                Remotes.ChangeBodyColor:FireServer(tostring(SkinColor.HeadColor))
            end)
            task.wait(0.3)
        end

        -- Função de revisão (double-check com proteção de troca de skin do alvo)
        local function RunRevision(revisionNumber)
            local checkTChar = TPlayer.Character
            local checkTHumanoid = checkTChar and checkTChar:FindFirstChildOfClass("Humanoid")
            if not checkTHumanoid then return false end

            local NewPDesc = checkTHumanoid:GetAppliedDescription()
            local currentTargetIDs = collectDescriptionIds(NewPDesc)

            local totalOriginalItems, matchingItems = 0, 0
            for id in pairs(targetIDs) do
                totalOriginalItems = totalOriginalItems + 1
                if currentTargetIDs[id] then matchingItems = matchingItems + 1 end
            end

            local matchRatio = totalOriginalItems > 0 and (matchingItems / totalOriginalItems) or 1
            if matchRatio < 0.6 then
                MyLibrary:Notify({
                    Title = "Aviso",
                    Message = "Alvo mudou de skin — revisão " .. revisionNumber .. " abortada",
                    Duration = 3
                })
                return false
            end

            local LDesc = LHumanoid:GetAppliedDescription()
            local myEquipped = collectDescriptionIds(LDesc)

            for id in pairs(targetIDs) do
                if not myEquipped[id] then
                    SafeWear(id)
                end
            end
            return true
        end

        task.wait(1.5) RunRevision(2)
        task.wait(1.5) RunRevision(3)

        -- 7. Animações
        local Animations = {
            PDesc.IdleAnimation, PDesc.WalkAnimation, PDesc.RunAnimation,
            PDesc.JumpAnimation, PDesc.FallAnimation, PDesc.ClimbAnimation, PDesc.SwimAnimation
        }
        for _, anim in ipairs(Animations) do
            if tonumber(anim) and anim ~= 0 then SafeWear(anim) end
        end

        MyLibrary:Notify({
            Title = "Sucesso",
            Message = "Avatar de " .. SelectedPlayerAvatar .. " copiado com sucesso!",
            Duration = 4
        })
    end
})

--==============================================================
-- 🚀 SEÇÃO: BOTÃO COPIAR AVATAR ROBLOX (perfil original)
--==============================================================
local BtnCopiarAvatarRoblox = Tab5:AddButton({
    Name = "Copiar Avatar Roblox",
    Callback = function()
        if not SelectedPlayerAvatar then
            MyLibrary:Notify({ Title = "Aviso", Message = "Nenhum jogador selecionado", Duration = 4 })
            return
        end

        local LChar = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
        local TPlayer = Players:FindFirstChild(SelectedPlayerAvatar)
        if not TPlayer then
            MyLibrary:Notify({ Title = "Erro", Message = "Jogador não encontrado", Duration = 4 })
            return
        end

        local LHumanoid = LChar:FindFirstChildOfClass("Humanoid")
        if not LHumanoid then
            MyLibrary:Notify({ Title = "Erro", Message = "Seu Humanoid não foi encontrado", Duration = 4 })
            return
        end

        -- 1. Puxar descrição via API da Roblox
        local success, PDesc = pcall(function()
            return Players:GetHumanoidDescriptionFromUserId(TPlayer.UserId)
        end)
        if not success or not PDesc then
            MyLibrary:Notify({ Title = "Erro", Message = "Não foi possível carregar o avatar original", Duration = 4 })
            return
        end

        local targetIDs = collectDescriptionIds(PDesc)
        local targetAccessories = PDesc:GetAccessories(true)
        local targetBody = {
            Torso    = PDesc.Torso,
            RightArm = PDesc.RightArm,
            LeftArm  = PDesc.LeftArm,
            RightLeg = PDesc.RightLeg,
            LeftLeg  = PDesc.LeftLeg,
            Head     = PDesc.Head
        }

        -- 2. Reset com corpo escolhido
        loadBodyCode(_G.SelectedBodyType or "Corpo Normal")
        task.wait(2)

        -- 3. EQUIPAR CORPO PRIMEIRO (via Wear, uma parte por vez)
        EquipBodyParts(targetBody)
        task.wait(0.5)

        -- 4. Roupas
        if targetIDs[tonumber(PDesc.Shirt)] then SafeWear(PDesc.Shirt) end
        if targetIDs[tonumber(PDesc.Pants)] then SafeWear(PDesc.Pants) end
        if targetIDs[tonumber(PDesc.Face)]  then SafeWear(PDesc.Face)  end

        -- 5. Acessórios
        for _, acc in ipairs(targetAccessories) do
            if acc.AssetId then SafeWear(acc.AssetId) end
        end

        -- 6. Cor da pele (corrigido: usa HeadColor direto)
        pcall(function()
            Remotes.ChangeBodyColor:FireServer(tostring(PDesc.HeadColor))
        end)
        task.wait(0.3)

        local function RunRevision(revisionNumber)
            local LDesc = LHumanoid:GetAppliedDescription()
            local myEquipped = collectDescriptionIds(LDesc)
            for id in pairs(targetIDs) do
                if not myEquipped[id] then
                    SafeWear(id)
                end
            end
            return true
        end

        task.wait(1.5) RunRevision(2)
        task.wait(1.5) RunRevision(3)

        -- 7. Animações
        local Animations = {
            PDesc.IdleAnimation, PDesc.WalkAnimation, PDesc.RunAnimation,
            PDesc.JumpAnimation, PDesc.FallAnimation, PDesc.ClimbAnimation, PDesc.SwimAnimation
        }
        for _, anim in ipairs(Animations) do
            if tonumber(anim) and anim ~= 0 then SafeWear(anim) end
        end

        MyLibrary:Notify({
            Title = "Sucesso",
            Message = "Avatar Roblox de " .. SelectedPlayerAvatar .. " copiado!",
            Duration = 4
        })
    end
})

local HttpService       = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local SavePath          = "saved_skins.json"

--==============================================================
-- 📦 ESTRUTURA DE DADOS
--==============================================================
-- LastSlot   = maior slot já usado (nunca diminui)
-- FreeSlots  = lista de slots livres (deletados) para reaproveitar
-- Skins      = { [nome] = slot }

local function GetDefaultData()
    return {
        LastSlot  = 25, -- próximo slot novo será 26
        FreeSlots = {}, -- pilha de slots reaproveitáveis
        Skins     = {}
    }
end

--==============================================================
-- 💾 PERSISTÊNCIA
--==============================================================
local function LoadSkinsData()
    if isfile and isfile(SavePath) then
        local success, result = pcall(function()
            return HttpService:JSONDecode(readfile(SavePath))
        end)
        if success and type(result) == "table" and result.Skins then
            -- Migração: garante campos novos em JSONs antigos
            if type(result.LastSlot) ~= "number" then
                result.LastSlot = 25
            end
            if type(result.FreeSlots) ~= "table" then
                result.FreeSlots = {}
            end
            return result
        end
    end
    return GetDefaultData()
end

local function SaveSkinsData(data)
    if writefile then
        pcall(function()
            writefile(SavePath, HttpService:JSONEncode(data))
        end)
    end
end

-- Tabela em memória
local SkinData = LoadSkinsData()

--==============================================================
-- 🛠️ HELPERS DE SLOT
--==============================================================

-- Pega um slot: primeiro tenta reaproveitar os livres, senão cria novo
local function AcquireSlot()
    table.sort(SkinData.FreeSlots) -- mantém ordem estável (menor primeiro)
    local slot = table.remove(SkinData.FreeSlots, 1)
    if slot then
        return slot
    end
    SkinData.LastSlot = SkinData.LastSlot + 1
    return SkinData.LastSlot
end

-- Devolve um slot à lista de livres
local function ReleaseSlot(slot)
    if type(slot) ~= "number" then return end
    -- Evita duplicar na lista
    for _, s in ipairs(SkinData.FreeSlots) do
        if s == slot then return end
    end
    table.insert(SkinData.FreeSlots, slot)
    table.sort(SkinData.FreeSlots)
end

--==============================================================
-- 🛠️ HELPERS DE LISTA
--==============================================================
local function GetSkinNames()
    local names = {}
    for name, _ in pairs(SkinData.Skins) do
        table.insert(names, name)
    end
    table.sort(names)
    return names
end

--==============================================================
-- 🎨 UI
--==============================================================
Tab5:AddSection({ "skins instantâneas" })

-- 1. TextBox para o Nome da Skin
local SkinNameInput = ""
Tab5:AddTextBox({
    Name = "Nome da Skin",
    Default = "",
    PlaceholderText = "Digite o nome aqui...",
    ClearTextOnFocus = false,
    Callback = function(Value)
        SkinNameInput = Value
    end
})

-- 2. Dropdown com as Skins Salvas
local SelectedSkinName = ""
local SkinDropdown

SkinDropdown = Tab5:AddDropdown({
    Name = "Skins Salvas",
    Options = GetSkinNames(),
    Default = "",
    Callback = function(Value)
        SelectedSkinName = Value
    end
})

-- Atualiza a lista do dropdown
local function RefreshDropdown()
    local currentNames = GetSkinNames()
    if SkinDropdown and SkinDropdown.Set then
        SkinDropdown:Set(currentNames)
    end
end

--==============================================================
-- 🚀 BOTÕES
--==============================================================

-- 3. Botão para Salvar Skin (nova)
Tab5:AddButton({
    Name = "Salvar Skin",
    Callback = function()
        if SkinNameInput == "" then
            MyLibrary:Notify({
                Title = "Erro",
                Message = "Digite um nome para a skin!",
                Duration = 3
            })
            return
        end

        if SkinData.Skins[SkinNameInput] then
            MyLibrary:Notify({
                Title = "Aviso",
                Message = "Já existe uma skin com esse nome! Use 'Atualizar Skin Selecionada'.",
                Duration = 3
            })
            return
        end

        -- 🔁 Reaproveita slot livre OU gera um novo
        local currentSlot = AcquireSlot()

        -- Chamada do Remote
        local ok = pcall(function()
            ReplicatedStorage.Remotes.SaveOutfit:InvokeServer(currentSlot, SkinNameInput)
        end)
        if not ok then
            -- Se falhou, devolve o slot pra lista (não desperdiça)
            ReleaseSlot(currentSlot)
            MyLibrary:Notify({
                Title = "Erro",
                Message = "Falha ao salvar no servidor. Slot devolvido.",
                Duration = 3
            })
            return
        end

        -- Salva no JSON
        SkinData.Skins[SkinNameInput] = currentSlot
        SaveSkinsData(SkinData)

        RefreshDropdown()

        MyLibrary:Notify({
            Title = "Sucesso",
            Message = "Skin '" .. SkinNameInput .. "' salva no slot " .. currentSlot .. "!",
            Duration = 3
        })
    end
})

-- 4. Botão para Carregar Skin Selecionada
Tab5:AddButton({
    Name = "Carregar Skin",
    Callback = function()
        if SelectedSkinName == "" or not SkinData.Skins[SelectedSkinName] then
            MyLibrary:Notify({
                Title = "Aviso",
                Message = "Selecione uma skin válida no Dropdown!",
                Duration = 3
            })
            return
        end

        local SlotToLoad = SkinData.Skins[SelectedSkinName]

        local ok = pcall(function()
            ReplicatedStorage.Remotes.LoadOutfit:InvokeServer(SlotToLoad)
        end)
        if not ok then
            MyLibrary:Notify({
                Title = "Erro",
                Message = "Falha ao carregar a skin no servidor.",
                Duration = 3
            })
            return
        end

        MyLibrary:Notify({
            Title = "Sucesso",
            Message = "Skin '" .. SelectedSkinName .. "' carregada!",
            Duration = 3
        })
    end
})

-- 5. ⭐ NOVO: Botão para Atualizar Skin Selecionada (sobrescreve o slot existente)
Tab5:AddButton({
    Name = "Atualizar Skin Selecionada",
    Callback = function()
        if SelectedSkinName == "" or not SkinData.Skins[SelectedSkinName] then
            MyLibrary:Notify({
                Title = "Aviso",
                Message = "Selecione uma skin no Dropdown para atualizar!",
                Duration = 3
            })
            return
        end

        local SlotToUpdate = SkinData.Skins[SelectedSkinName]

        -- Sobrescreve o slot com o avatar atual
        local ok = pcall(function()
            ReplicatedStorage.Remotes.SaveOutfit:InvokeServer(SlotToUpdate, SelectedSkinName)
        end)
        if not ok then
            MyLibrary:Notify({
                Title = "Erro",
                Message = "Falha ao atualizar no servidor.",
                Duration = 3
            })
            return
        end

        -- Não precisa mexer no JSON (slot e nome continuam iguais)
        MyLibrary:Notify({
            Title = "Sucesso",
            Message = "Skin '" .. SelectedSkinName .. "' atualizada no slot " .. SlotToUpdate .. "!",
            Duration = 3
        })
    end
})

-- 6. Botão para Deletar Skin Selecionada
Tab5:AddButton({
    Name = "Deletar Skin",
    Callback = function()
        if SelectedSkinName == "" or not SkinData.Skins[SelectedSkinName] then
            MyLibrary:Notify({
                Title = "Aviso",
                Message = "Selecione uma skin para deletar!",
                Duration = 3
            })
            return
        end

        local DeletedName = SelectedSkinName
        local FreedSlot   = SkinData.Skins[SelectedSkinName]

        -- Remove a skin da tabela
        SkinData.Skins[SelectedSkinName] = nil

        -- 🔁 Devolve o slot para a lista de reaproveitamento
        ReleaseSlot(FreedSlot)

        SaveSkinsData(SkinData)

        SelectedSkinName = ""
        RefreshDropdown()

        MyLibrary:Notify({
            Title = "Removido",
            Message = "Skin '" .. DeletedName .. "' deletada (slot " .. FreedSlot .. " liberado).",
            Duration = 3
        })
    end
})

--==============================================================
-- 💾 SEÇÃO: SKIN MANAGER
--==============================================================
Tab5:AddSection({ "Salva Skins" })

local FILE_NAME = "SAGAZxAvataLoad.json"

local Skins = {}

-- ---------------------------------------------
-- Persistência
-- ---------------------------------------------
local function LoadFiles()
    if isfile(FILE_NAME) then
        local ok, result = pcall(function() return HttpService:JSONDecode(readfile(FILE_NAME)) end)
        Skins = (ok and type(result) == "table") and result or {}
    else
        writefile(FILE_NAME, "{}")
    end
end

local function SaveSkinsFile()
    pcall(function()
        writefile(FILE_NAME, HttpService:JSONEncode(Skins))
    end)
end

LoadFiles()

-- ---------------------------------------------
-- Helpers do Skin Manager
-- ---------------------------------------------
local function GetCurrentAvatarData()
    local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
    local hum  = char:FindFirstChildOfClass("Humanoid")
    return extractAvatarData(hum, char)
end

local function GetAvatarDataFromPlayer(targetPlayer)
    if not targetPlayer then return nil end
    local char = targetPlayer.Character or targetPlayer.CharacterAdded:Wait()
    local hum  = char:FindFirstChildOfClass("Humanoid")
    return extractAvatarData(hum, char)
end

-- Aplicar uma skin salva (com 3 revisões + animações)
local function AplicarSkin(data)
    if not data then return end

    local LChar = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
    local LHumanoid = LChar:FindFirstChildOfClass("Humanoid")
    if not LHumanoid then return end

    local targetIDs = {}
    if data.Clothing then
        addId(targetIDs, data.Clothing.Shirt)
        addId(targetIDs, data.Clothing.Pants)
        addId(targetIDs, data.Clothing.Face)
    end
    if data.Accessories then
        for _, id in ipairs(data.Accessories) do addId(targetIDs, id) end
    end

    -- Reset com o corpo escolhido no Skin Manager
    loadBodyCode(_G.SelectedBodyTypeSkinManager or "Corpo Normal")
    task.wait(2)

    -- Corpo (via Wear, primeiro)
    if data.Body then
        EquipBodyParts(data.Body)
        task.wait(0.5)
    end

    -- Roupas
    if data.Clothing then
        if targetIDs[tonumber(data.Clothing.Shirt)] then SafeWear(data.Clothing.Shirt) end
        if targetIDs[tonumber(data.Clothing.Pants)] then SafeWear(data.Clothing.Pants) end
        if targetIDs[tonumber(data.Clothing.Face)]  then SafeWear(data.Clothing.Face)  end
    end

    -- Acessórios
    if data.Accessories then
        for _, id in ipairs(data.Accessories) do SafeWear(id) end
    end

    -- Cor da pele
    if data.BodyColor then
        pcall(function()
            Remotes.ChangeBodyColor:FireServer(tostring(data.BodyColor))
        end)
        task.wait(0.3)
    end

    -- Revisão de roupas/acessórios
    local function RunRevision()
        local LDesc = LHumanoid:GetAppliedDescription()
        local myEquipped = collectDescriptionIds(LDesc)
        for id in pairs(targetIDs) do
            if not myEquipped[id] then SafeWear(id) end
        end
    end

    task.wait(1.5) RunRevision()
    task.wait(1.5) RunRevision()

    -- Animações + revisão
    if data.Animations then
        local animKeys = {"Idle", "Walk", "Run", "Jump", "Fall", "Climb", "Swim"}

        local function RunAnimRevision()
            local LDesc = LHumanoid:GetAppliedDescription()
            local current = {
                Idle  = LDesc.IdleAnimation,  Walk  = LDesc.WalkAnimation,
                Run   = LDesc.RunAnimation,   Jump  = LDesc.JumpAnimation,
                Fall  = LDesc.FallAnimation,  Climb = LDesc.ClimbAnimation,
                Swim  = LDesc.SwimAnimation
            }
            for _, key in ipairs(animKeys) do
                local saved = tonumber(data.Animations[key])
                local curr  = tonumber(current[key])
                if saved and saved ~= 0 and saved ~= curr then
                    SafeWear(saved)
                end
            end
        end

        for _, key in ipairs(animKeys) do
            local animId = data.Animations[key]
            if tonumber(animId) and tonumber(animId) ~= 0 then SafeWear(animId) end
        end

        task.wait(1.5) RunAnimRevision()
        task.wait(1.5) RunAnimRevision()
    end

    MyLibrary:Notify({ Title = "Sucesso", Message = "Skin aplicada com sucesso!", Duration = 4 })
end

-- ---------------------------------------------
-- Helpers de dropdown
-- ---------------------------------------------
local function GetSkinList()
    local list = {}
    for name in pairs(Skins) do table.insert(list, name) end
    table.sort(list)
    return list
end

-- ---------------------------------------------
-- Variáveis de UI do Skin Manager
-- ---------------------------------------------
local SkinName     = ""
local SelectedSkin = nil

-- ---------------------------------------------
-- UI: TextBox + Dropdowns
-- ---------------------------------------------
local SkinManagerNameBox = Tab5:AddTextBox({
    Name = "Nome da Skin",
    PlaceholderText = "Digite o nome...",
    Callback = function(value) SkinName = value end
})

local SkinManagerSkinDropdown = Tab5:AddDropdown({
    Name = "Skins Salvas",
    Options = GetSkinList(),
    Callback = function(option) SelectedSkin = option end
})

local SkinManagerBodyTypeDropdown = Tab5:AddDropdown({
    Name = "Tipo de Corpo (Skin Manager)",
    Description = "Selecione o corpo base para carregar a skin",
    Options = BODY_OPTIONS,
    Default = "Corpo Normal",
    Flag = "body_type_dropdown_sm",
    Callback = function(Value)
        _G.SelectedBodyTypeSkinManager = Value
    end
})

-- Refresh helper
local function RefreshSkinDropdown()
    local newList = GetSkinList()
    if SkinManagerSkinDropdown.Set then
        SkinManagerSkinDropdown:Set(newList)
    elseif SkinManagerSkinDropdown.Refresh then
        SkinManagerSkinDropdown:Refresh(newList, true)
    end
    SelectedSkin = nil
end

--==============================================================
-- 🚀 SEÇÃO: BOTÕES DO SKIN MANAGER
--==============================================================

local BtnSalvarSkinPlayer = Tab5:AddButton({
    Name = "Salvar Skin do Player Selecionado",
    Callback = function()
        if not SelectedPlayerAvatar then
            MyLibrary:Notify({ Title = "Aviso", Message = "Nenhum player selecionado.", Duration = 4 })
            return
        end

        local targetPlayer = Players:FindFirstChild(SelectedPlayerAvatar)
        if not targetPlayer then
            MyLibrary:Notify({ Title = "Erro", Message = "Player não encontrado.", Duration = 4 })
            return
        end

        local PlayerData = GetAvatarDataFromPlayer(targetPlayer)
        if not PlayerData then
            MyLibrary:Notify({ Title = "Erro", Message = "Erro ao extrair skin.", Duration = 4 })
            return
        end

        local nomeLimpo = tostring(SkinName):gsub("^%s*(.-)%s*$", "%1")
        if nomeLimpo == "" then nomeLimpo = SelectedPlayerAvatar end

        Skins[nomeLimpo] = PlayerData
        SaveSkinsFile()
        RefreshSkinDropdown()
        MyLibrary:Notify({ Title = "Sucesso", Message = "Skin salva como: " .. nomeLimpo, Duration = 4 })
    end
})

local BtnSalvarSkin = Tab5:AddButton({
    Name = "Salvar Skin",
    Callback = function()
        local nomeLimpo = tostring(SkinName):gsub("^%s*(.-)%s*$", "%1")
        if nomeLimpo == "" then
            MyLibrary:Notify({ Title = "Aviso", Message = "Digite um nome na TextBox.", Duration = 4 })
            return
        end

        local CurrentData = GetCurrentAvatarData()
        if not CurrentData then return end

        Skins[nomeLimpo] = CurrentData
        SaveSkinsFile()
        RefreshSkinDropdown()
        MyLibrary:Notify({ Title = "Sucesso", Message = "Skin salva: " .. nomeLimpo, Duration = 4 })
    end
})

local BtnCarregarSkin = Tab5:AddButton({
    Name = "Carregar Skin Selecionada",
    Callback = function()
        if SelectedSkin and Skins[SelectedSkin] then
            AplicarSkin(Skins[SelectedSkin])
        else
            MyLibrary:Notify({ Title = "Aviso", Message = "Selecione uma skin na lista.", Duration = 4 })
        end
    end
})

local BtnSalvarSkinAtualNaSelecionada = Tab5:AddButton({
    Name = "Salvar Skin Atual na Opção Selecionada",
    Callback = function()
        if not SelectedSkin then
            MyLibrary:Notify({ Title = "Aviso", Message = "Selecione uma skin na Dropdown primeiro!", Duration = 4 })
            return
        end

        local CurrentData = GetCurrentAvatarData()
        if not CurrentData then return end

        Skins[SelectedSkin] = CurrentData
        SaveSkinsFile()
        MyLibrary:Notify({ Title = "Sucesso", Message = "Skin " .. SelectedSkin .. " atualizada!", Duration = 4 })
    end
})

local BtnDeletarSkin = Tab5:AddButton({
    Name = "Deletar Skin Selecionada",
    Callback = function()
        if SelectedSkin and Skins[SelectedSkin] then
            Skins[SelectedSkin] = nil
            SaveSkinsFile()
            SelectedSkin = nil
            RefreshSkinDropdown()
            MyLibrary:Notify({ Title = "Sucesso", Message = "Skin deletada.", Duration = 4 })
        else
            MyLibrary:Notify({ Title = "Aviso", Message = "Selecione uma skin para deletar.", Duration = 4 })
        end
    end
})

local Players           = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Remotes           = ReplicatedStorage:WaitForChild("Remotes")
local LocalPlayer       = Players.LocalPlayer

local BODY_ORDER = { "Torso", "RightArm", "LeftArm", "RightLeg", "LeftLeg", "Head" }

local function Notify(titulo, mensagem, duracao)
	duracao = duracao or 4
	if MyLibrary and MyLibrary.Notify then
		MyLibrary:Notify({ Title = titulo, Message = mensagem, Duration = duracao })
	end
end

local function SafeWear(assetId)
	if not assetId or assetId == 0 or assetId == "0" then return end
	pcall(function()
		Remotes.Wear:InvokeServer(tonumber(assetId))
	end)
	task.wait(0.35)
end

local function getCurrentBodyParts()
	local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
	local hum  = char:FindFirstChildOfClass("Humanoid")
	if not hum then return nil end
	local desc = hum:GetAppliedDescription()
	return {
		Torso    = tonumber(desc.Torso)    or 0,
		RightArm = tonumber(desc.RightArm) or 0,
		LeftArm  = tonumber(desc.LeftArm)  or 0,
		RightLeg = tonumber(desc.RightLeg) or 0,
		LeftLeg  = tonumber(desc.LeftLeg)  or 0,
		Head     = tonumber(desc.Head)     or 0,
	}
end

--==============================================================
-- 🛠️ APLICAR DESCRIÇÃO VIA API DO ROBLOX (ApplyDescription)
--==============================================================
local function aplicarDescricao(bodyIds)
	local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
	local hum  = char:FindFirstChildOfClass("Humanoid")
	if not hum then return false end

	local desc = hum:GetAppliedDescription()

	for _, key in ipairs(BODY_ORDER) do
		local id = tonumber(bodyIds[key]) or 0
		if id ~= 0 then
			desc[key] = id
		end
	end

	local ok = pcall(function()
		hum:ApplyDescription(desc)
	end)

	return ok
end

--==============================================================
-- 🧬 EQUIPAR CORPO COM REVISÃO (Wear + ApplyDescription)
--==============================================================
local function EquipBodyComVerificacao(bodyIds, nomeCorpo)
	if not bodyIds then return end

	local atuais = getCurrentBodyParts()
	if not atuais then
		Notify("Erro", "Não foi possível ler seu corpo atual.", 4)
		return
	end

	-- Verifica se tudo já está igual
	local tudoIgual = true
	for _, key in ipairs(BODY_ORDER) do
		local idNovo = tonumber(bodyIds[key]) or 0
		if idNovo ~= 0 and atuais[key] ~= idNovo then
			tudoIgual = false
			break
		end
	end

	if tudoIgual then
		Notify("Info", ("O corpo '%s' já está montado."):format(nomeCorpo or "selecionado"), 4)
		return
	end

	-- 1ª passada: Wear em cada peça diferente
	for _, key in ipairs(BODY_ORDER) do
		local idNovo = tonumber(bodyIds[key]) or 0
		if idNovo ~= 0 and atuais[key] ~= idNovo then
			SafeWear(idNovo)
		end
	end

	-- Revisão com ApplyDescription (Roblox API) — garante 100% das peças
	task.wait(0.6)
	aplicarDescricao(bodyIds)

	-- Revisão final: confere e re-aplica o que faltar
	task.wait(0.6)
	local faltando = {}
	local atuais2 = getCurrentBodyParts()
	if atuais2 then
		for _, key in ipairs(BODY_ORDER) do
			local idNovo = tonumber(bodyIds[key]) or 0
			if idNovo ~= 0 and atuais2[key] ~= idNovo then
				table.insert(faltando, key)
			end
		end
	end

	if #faltando > 0 then
		-- 2ª tentativa via Wear nas peças que faltaram
		for _, key in ipairs(faltando) do
			SafeWear(bodyIds[key])
		end
		task.wait(0.5)
		aplicarDescricao(bodyIds)
		Notify("Sucesso", ("Corpo '%s' equipado (com revisão)."):format(nomeCorpo or "selecionado"), 4)
	else
		Notify("Sucesso", ("Corpo '%s' equipado."):format(nomeCorpo or "selecionado"), 4)
	end
end

--==============================================================
-- 🦴 EQUIPAR PARTE ÚNICA
--==============================================================
local function EquipSinglePart(partKey, assetId, nomeParte)
	if not partKey or not assetId or tonumber(assetId) == 0 then
		Notify("Aviso", "Peça inválida.", 3)
		return
	end

	local atuais = getCurrentBodyParts()
	if not atuais then
		Notify("Erro", "Não foi possível ler seu corpo atual.", 4)
		return
	end

	if atuais[partKey] == tonumber(assetId) then
		Notify("Info", ("A peça '%s' já está equipada."):format(nomeParte or partKey), 4)
		return
	end

	SafeWear(assetId)
	task.wait(0.3)

	-- Revisão via ApplyDescription apenas dessa peça
	local char = LocalPlayer.Character
	local hum  = char and char:FindFirstChildOfClass("Humanoid")
	if hum then
		local desc = hum:GetAppliedDescription()
		desc[partKey] = tonumber(assetId)
		pcall(function() hum:ApplyDescription(desc) end)
	end

	Notify("Sucesso", ("Peça '%s' equipada."):format(nomeParte or partKey), 4)
end

--==============================================================
-- 🧱 CRIAR SEÇÃO + DROPDOWN + BOTÃO
--==============================================================
local function criarSecaoCorpos(tituloSecao, listaCorpos)
	local Sec = Tab5:AddSection(tituloSecao)

	local nomes, mapa = {}, {}
	for _, corpo in ipairs(listaCorpos) do
		table.insert(nomes, corpo.Nome)
		mapa[corpo.Nome] = corpo
	end

	local corpoSelecionado = nil

	Sec:AddDropdown({
		Name = "Selecionar Corpo",
		Options = nomes,
		Callback = function(valorEscolhido)
			corpoSelecionado = mapa[valorEscolhido]
		end
	})

	Sec:AddButton({
		Name = "Equipar Corpo Selecionado",
		Callback = function()
			if not corpoSelecionado then
				Notify("Aviso", "Selecione um corpo na dropdown primeiro.", 4)
				return
			end

			EquipBodyComVerificacao({
				Torso    = corpoSelecionado.Torso,
				RightArm = corpoSelecionado.RightArm,
				LeftArm  = corpoSelecionado.LeftArm,
				RightLeg = corpoSelecionado.RightLeg,
				LeftLeg  = corpoSelecionado.LeftLeg,
				Head     = corpoSelecionado.Head,
			}, corpoSelecionado.Nome)
		end
	})
end

--==============================================================
-- 🦴 SEÇÃO: PARTES DO CORPO
--==============================================================
local SecPartes = Tab5:AddSection("Partes do Corpo")

local PARTES_CORPO = {
	{ Nome = "Headless Head",                   AssetId = 15093053680, PartKey = "Head"     },
	{ Nome = "Zombie Right Leg",                AssetId = 37754710,    PartKey = "RightLeg" },
	{ Nome = "Skeleton Left Leg",               AssetId = 36781481,    PartKey = "LeftLeg"  },
	{ Nome = "Korblox Deathspeaker Right Leg",  AssetId = 139607718,   PartKey = "RightLeg" },
}

local nomesPartes, mapaPartes = {}, {}
for _, parte in ipairs(PARTES_CORPO) do
	table.insert(nomesPartes, parte.Nome)
	mapaPartes[parte.Nome] = parte
end

local parteSelecionada = nil

SecPartes:AddDropdown({
	Name = "Selecionar Parte",
	Options = nomesPartes,
	Callback = function(valorEscolhido)
		parteSelecionada = mapaPartes[valorEscolhido]
	end
})

SecPartes:AddButton({
	Name = "Equipar Parte Selecionada",
	Callback = function()
		if not parteSelecionada then
			Notify("Aviso", "Selecione uma parte na dropdown primeiro.", 4)
			return
		end
		EquipSinglePart(parteSelecionada.PartKey, parteSelecionada.AssetId, parteSelecionada.Nome)
	end
})

--==============================================================
-- 👗 SEÇÕES DE CORPOS
--==============================================================
criarSecaoCorpos("Corpos Femininos", {
	{
		Nome     = "Mulher Fina",
		Torso    = 96491916349570,
		RightArm = 86499698,
		LeftArm  = 86499716,
		RightLeg = 0,
		LeftLeg  = 0,
		Head     = 0,
	},
	{
		Nome     = "Mulher mão Fofa",
		Torso    = 107410074963017,
		RightArm = 122191855488744,
		LeftArm  = 100247266052115,
		RightLeg = 0,
		LeftLeg  = 0,
		Head     = 0,
	},
})

criarSecaoCorpos("Corpos Masculinos", {
	{
		Nome     = "Homem Fino",
		Torso    = 82491774691726,
		RightArm = 99519402284266,
		LeftArm  = 115905570886697,
		RightLeg = 84418052877367,
		LeftLeg  = 124343282827669,
		Head     = 0,
	},
})

criarSecaoCorpos("Corpos Pequenos", {
	{
		Nome     = "Pequeno Gordin",
		Torso    = 14579958702,
		RightArm = 14579959062,
		LeftArm  = 14579959191,
		RightLeg = 14579959249,
		LeftLeg  = 14579963667,
		Head     = 0,
	},
	{
		Nome     = "Pequeno Fino",
		Torso    = 101678129797722,
		RightArm = 74948603903648,
		LeftArm  = 114267907635155,
		RightLeg = 101387518276175,
		LeftLeg  = 100840538291335,
		Head     = 0,
	},
	{
		Nome     = "Mini Fininha Quadradinha",
		Torso    = 131874555878233,
		RightArm = 99486463297992,
		LeftArm  = 108727383951471,
		RightLeg = 123517735897772,
		LeftLeg  = 139105312953608,
		Head     = 0,
	},
	{
		Nome     = "Pequeno das Pernas Gordinha",
		Torso    = 14826000631,
		RightArm = 14826000850,
		LeftArm  = 14826000632,
		RightLeg = 14579959249,
		LeftLeg  = 14579963667,
		Head     = 0,
	},
	{
		Nome     = "Cachorro",
		Torso    = 17267677772,
		RightArm = 17267677732,
		LeftArm  = 17267677707,
		RightLeg = 17267677652,
		LeftLeg  = 17267677787,
		Head     = 0,
	},
	{
		Nome     = "Pequeno das Pernas Grandes",
		Torso    = 82318122660907,
		RightArm = 86770305706868,
		LeftArm  = 105392627824391,
		RightLeg = 0,
		LeftLeg  = 0,
		Head     = 0,
	},
})

criarSecaoCorpos("Corpos Musculosos e Gigantes", {
	{
		Nome     = "Homem Musculoso",
		Torso    = 18178775358,
		RightArm = 18178775182,
		LeftArm  = 18178775725,
		RightLeg = 18178777453,
		LeftLeg  = 18178775695,
		Head     = 0,
	},
	{
		Nome     = "Homem de Musculos Grande",
		Torso    = 106646306961776,
		RightArm = 72951123742968,
		LeftArm  = 81248622873061,
		RightLeg = 87666174812433,
		LeftLeg  = 95036381784666,
		Head     = 0,
	},
	{
		Nome     = "Braços Grandes",
		Torso    = 77616785544978,
		RightArm = 89618098969398,
		LeftArm  = 0,
		RightLeg = 80245769527311,
		LeftLeg  = 0,
		Head     = 0,
	},
	{
		Nome     = "Taix Carla",
		Torso    = 17713016036,
		RightArm = 17713016151,
		LeftArm  = 17713015861,
		RightLeg = 17713021340,
		LeftLeg  = 17713016191,
		Head     = 134082579,
	},
	{
		Nome     = "Braço Direito Grande",
		Torso    = 0,
		RightArm = 17713016151,
		LeftArm  = 0,
		RightLeg = 139607718,
		LeftLeg  = 0,
		Head     = 134082579,
	},
	{
		Nome     = "Gigante",
		Torso    = 81881085814072,
		RightArm = 77616785544978,
		LeftArm  = 89618098969398,
		RightLeg = 106740492797177,
		LeftLeg  = 81153927159685,
		Head     = 15021889465,
	},
})

criarSecaoCorpos("Corpos Estranhos", {
	{
		Nome     = "Tipo Banco",
		Torso    = 17061950321,
		RightArm = 17061950752,
		LeftArm  = 17061950749,
		RightLeg = 17061950868,
		LeftLeg  = 17061954240,
		Head     = 0,
	},
	{
		Nome     = "Gorila",
		Torso    = 16766192865,
		RightArm = 16766190802,
		LeftArm  = 16766190790,
		RightLeg = 16766190782,
		LeftLeg  = 16766190791,
		Head     = 0,
	},
	{
		Nome     = "Mãos Grandes",
		Torso    = 18666976564,
		RightArm = 18666976661,
		LeftArm  = 18666976631,
		RightLeg = 18666976759,
		LeftLeg  = 18666976467,
		Head     = 0,
	},
	{
		Nome     = "Gordo",
		Torso    = 16305051918,
		RightArm = 16305053205,
		LeftArm  = 16305051718,
		RightLeg = 16305051982,
		LeftLeg  = 16305053865,
		Head     = 0,
	},
})

Tab5:AddSection({ " Animações Secretas" })

local function aplicarAnimacao(animId)
	pcall(function()
		local remotes = game:GetService("ReplicatedStorage"):FindFirstChild("Remotes")
		if remotes and remotes:FindFirstChild("Wear") then
			remotes.Wear:InvokeServer(tonumber(animId))
		end
	end)
end

local animacoes = {
	{ Nome = "Mr. Toilet Idle", Id = 4418326547 },
	{ Nome = "Mr. Toilet Run",  Id = 4418324223 },
	{ Nome = "Borock Idle",     Id = 3710007708 },
	{ Nome = "R15 Idle",        Id = 4211409027 },
	{ Nome = "Ud'zal Idle",     Id = 3307605825 },
}

for _, anim in ipairs(animacoes) do
	Tab5:AddButton({
		Name = anim.Nome,
		Callback = function()
			aplicarAnimacao(anim.Id)
		end
	})
end

end)()


    ----------------------------------------------------------------------------------------------------------------
    ----------------------------------------- Aba RGB -----------------------------------------------------------
    ----------------------------------------------------------------------------------------------------------------
;(function()
    local RbgTab = Window:MakeTab({ Title = "| RGB", Icon = "rbxassetid://10734910187" })

    -- =========================================================
    -- SERVIÇOS E CONFIGURAÇÕES INICIAIS
    -- =========================================================
    local Players = game:GetService("Players")
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local LocalPlayer = Players.LocalPlayer

    -- Tabela de Cores Padrão (RGB/HSV)
    local colorMap = {
        ["Vermelho"] = Color3.fromRGB(255, 0, 0),
        ["Verde"]    = Color3.fromRGB(0, 255, 0),
        ["Azul"]     = Color3.fromRGB(0, 0, 255),
        ["Amarelo"]  = Color3.fromRGB(255, 255, 0),
        ["Roxo"]     = Color3.fromRGB(128, 0, 128),
        ["Ciano"]    = Color3.fromRGB(0, 255, 255),
        ["Laranja"]  = Color3.fromRGB(255, 165, 0),
        ["Rosa"]     = Color3.fromRGB(255, 192, 203),
        ["Branco"]   = Color3.fromRGB(255, 255, 255)
    }

    local colorList = {"RGB", "Vermelho", "Verde", "Azul", "Amarelo", "Roxo", "Ciano", "Laranja", "Rosa", "Branco"}

    local bodyColors = {
        "Pastel brown", "Pastel yellow", "Pastel blue", "Pastel green", "Pastel pink",
        "Really red", "Bright orange", "Bright blue", "Bright violet", "Bright green",
        "Bright yellow", "White", "Black", "Dark stone grey", "Medium stone grey",
        "Light stone grey", "Bright red", "Bright yellowish green", "Bright bluish green",
        "Bright purple", "Bright pink", "Reddish brown", "Earth green", "Sand red",
        "Sand blue", "Sand green", "Dark green", "Navy blue", "Toothpaste", "Cyan",
        "Hot pink", "Crimson", "Royal purple", "Neon orange", "Neon green", "Neon pink",
        "Neon blue", "Gold", "Bright gold", "New Yeller", "Dark orange", "Deep blue",
        "Maroon", "Bright maroon"
    }

    -- Controllers e Remotes
    local WearingController = require(ReplicatedStorage.Modules.Client.AvatarEditor.WearingController)
    local Remotes = ReplicatedStorage:WaitForChild("Remotes", 5)
    local ChangeBodyColor = Remotes and Remotes:WaitForChild("ChangeBodyColor", 5)

    -- Estados Globais da Aba
    local effectSpeed = 5
    local selectedColor = "RGB"
    local selectedTarget = "Nome e Bio"
    local isEffectActive = false

    local pulseSpeed = 5
    local selectedPalette = "RGB"

    -- Estados dos Toggles
    local toolActive = false
    local houseActive = false
    local houseTextActive = false
    local vehicleActive = false
    local carActive = false
    local bodyActive = false
    local hairActive = false
    local accessoriesActive = false

    -- =========================================================
    -- FUNÇÕES DE SUPORTE
    -- =========================================================
    local function fireServer(eventName, args)
        local event = ReplicatedStorage:FindFirstChild("RE") and ReplicatedStorage.RE:FindFirstChild(eventName)
        if event then
            pcall(function()
                event:FireServer(unpack(args))
            end)
        end
    end

    local function applyColor(color)
        if selectedTarget == "Nome" or selectedTarget == "Nome e Bio" then
            fireServer("1RPNam1eColo1r", { "PickingRPNameColor", color })
        end
        if selectedTarget == "Bio" or selectedTarget == "Nome e Bio" then
            fireServer("1RPNam1eColo1r", { "PickingRPBioColor", color })
        end
    end

    local function calculateDynamicColor(tickCounter)
        local brightness = 0.25 + (math.sin(tickCounter) + 1) * 0.375

        if selectedPalette == "RGB" then
            local hue = (tickCounter * 0.1) % 1
            return Color3.fromHSV(hue, 1, brightness)
        else
            local baseColor = colorMap[selectedPalette] or Color3.fromRGB(255, 255, 255)
            local h, s, _ = baseColor:ToHSV()
            return Color3.fromHSV(h, s, brightness)
        end
    end

    local function getCarColorRemote()
        local playerGui = LocalPlayer:FindFirstChild("PlayerGui")
        if not playerGui then return nil end

        local mainGui = playerGui:FindFirstChild("MainGUIHandler")
        if not mainGui then return nil end

        local vehicleControl = mainGui:FindFirstChild("VehicleControl")
        if not vehicleControl then return nil end

        local colorPicker = vehicleControl:FindFirstChild("UIColorPicker")
        if not colorPicker then return nil end

        return colorPicker:FindFirstChild("SetColor")
    end

    local function MudarCorDoCabelo(novaCor)
        local character = LocalPlayer.Character
        if not character then return end

        for _, child in ipairs(character:GetChildren()) do
            if child:IsA("Accessory") and child.AccessoryType == Enum.AccessoryType.Hair then
                local assetId = child:GetAttribute("AssetId") or child:GetAttribute("AcessoryId")
                if assetId then
                    pcall(function()
                        WearingController.SetAccessoryColor(assetId, novaCor)
                    end)
                end
            end
        end
    end

    local function MudarCorDeTodosOsAcessorios(novaCor)
        local character = LocalPlayer.Character
        if not character then return end

        for _, child in ipairs(character:GetChildren()) do
            if child:IsA("Accessory") then
                local assetId = child:GetAttribute("AssetId") or child:GetAttribute("AcessoryId")
                if assetId then
                    pcall(function()
                        WearingController.SetAccessoryColor(assetId, novaCor)
                    end)
                end
            end
        end
    end

    local function getSetColorRemote()
        local toolGui = LocalPlayer:FindFirstChild("PlayerGui") and LocalPlayer.PlayerGui:FindFirstChild("ToolGui")
        if not toolGui then return nil end

        local toolSettings = toolGui:FindFirstChild("ToolSettings")
        if not toolSettings then return nil end

        local settings = toolSettings:FindFirstChild("Settings")
        if not settings then return nil end

        local propsColor = settings:FindFirstChild("PropsColor")
        if not propsColor then return nil end

        return propsColor:FindFirstChild("SetColor")
    end

    local function updateHouseColor(targetColor)
        pcall(function()
            local userGui = LocalPlayer:FindFirstChild("PlayerGui")
            if userGui then
                local settingsModule = userGui:FindFirstChild("Player8Handler") and userGui.Player8Handler:FindFirstChild("Game8Settings")
                if settingsModule then
                    local settingsData = require(settingsModule)
                    local colorKey = settingsData.PickingHouseColor
                    local houseRemote = settingsData.PlayersHouse
                    if houseRemote and colorKey then
                        houseRemote:FireServer(colorKey, targetColor)
                    end
                end
            end
            
            local hasPackages, packageRemotes = pcall(function() 
                return require(ReplicatedStorage.Packages.Remotes) 
            end)
            if hasPackages and packageRemotes and packageRemotes.fireServer then
                packageRemotes.fireServer("Property:SetColor", targetColor)
            end
        end)
    end

    local function fireVehicleServer(eventName, args)
        local event = ReplicatedStorage:FindFirstChild("RE")
        if event and event:FindFirstChild(eventName) then
            pcall(function()
                event[eventName]:FireServer(unpack(args))
            end)
        end
    end

    -- =========================================================
    -- CONFIGURAÇÕES DO EFEITO LENTO (NOME E BIO)
    -- =========================================================
    RbgTab:AddSection({"Configurações do Efeito Lento"})

    RbgTab:AddSlider({
        Name = "Velocidade do Efeito",
        Min = 5,
        Max = 30,
        Increase = 1,
        Default = 5,
        Callback = function(value)
            effectSpeed = value
        end
    })

    RbgTab:AddDropdown({
        Name = "Cor",
        Options = colorList,
        Default = "RGB",
        Callback = function(option)
            selectedColor = option
        end
    })

    RbgTab:AddDropdown({
        Name = "Local",
        Options = {"Nome", "Bio", "Nome e Bio"},
        Default = "Nome e Bio",
        Callback = function(option)
            selectedTarget = option
        end
    })

    RbgTab:AddToggle({
        Name = "Nome/Bio RGB",
        Description = "",
        Default = false,
        Callback = function(state)
            isEffectActive = state
            if state then
                task.spawn(function()
                    local timeOffset = 0
                    local goingDark = true

                    while isEffectActive and LocalPlayer.Character do
                        local waitTime = math.clamp(0.25 - (effectSpeed * 0.02), 0.03, 0.25)
                        local step = 0.02 * (effectSpeed / 2)

                        if selectedColor == "RGB" then
                            local hue = (timeOffset % 1)
                            local brightness = goingDark and (1 - (timeOffset % 1)) or (timeOffset % 1)
                            brightness = math.clamp(brightness, 0.1, 1)

                            applyColor(Color3.fromHSV(hue, 1, brightness))
                            timeOffset = timeOffset + step

                            if timeOffset >= 1 then
                                timeOffset = 0
                                goingDark = not goingDark
                            end
                        else
                            local baseColor = colorMap[selectedColor] or Color3.fromRGB(255, 255, 255)
                            local h, s, _ = baseColor:ToHSV()

                            local brightness = goingDark and (1 - (timeOffset % 1)) or (timeOffset % 1)
                            brightness = math.clamp(brightness, 0.15, 1)

                            applyColor(Color3.fromHSV(h, s, brightness))
                            timeOffset = timeOffset + step

                            if timeOffset >= 1 then
                                timeOffset = 0
                                goingDark = not goingDark
                            end
                        end

                        task.wait(waitTime)
                    end
                end)
            end
        end
    })

    -- =========================================================
    -- CONFIGURAÇÕES GERAIS (PULSE SPEED & PALETA)
    -- =========================================================
    RbgTab:AddSection({"OUTROS"})

    RbgTab:AddSlider({
        Name = "Velocidade do Efeito",
        Min = 5,
        Max = 30,
        Increase = 1,
        Default = 5,
        Callback = function(val)
            pulseSpeed = val
        end
    })

    RbgTab:AddDropdown({
        Name = "Seleção de Cor",
        Options = colorList,
        Default = "RGB",
        Callback = function(choice)
            selectedPalette = choice
        end
    })

    -- =========================================================
    -- TOGGLES DE EFEITOS RGB
    -- =========================================================
    RbgTab:AddSection({"RGB Em Tools"})

    RbgTab:AddToggle({
        Name = "Tools RGB",
        Description = "Aplicar RGB Em Todos os Tools",
        Default = false,
        Callback = function(enabled)
            toolActive = enabled
            if enabled then
                task.spawn(function()
                    local tickCounter = 0
                    while toolActive do
                        local delayTime = math.clamp(0.12 - (pulseSpeed * 0.003), 0.015, 0.12)
                        local step = 0.04 * (pulseSpeed / 5)

                        tickCounter = tickCounter + step
                        local currentColor = calculateDynamicColor(tickCounter)
                        
                        local setColor = getSetColorRemote()
                        if setColor then
                            pcall(function()
                                setColor:FireServer(currentColor)
                            end)
                        end

                        task.wait(delayTime)
                    end
                end)
            end
        end
    })

    RbgTab:AddSection({"RGB Em Casas"})

    RbgTab:AddToggle({
        Name = "Casa RGB",
        Description = "",
        Default = false,
        Callback = function(enabled)
            houseActive = enabled
            if enabled then
                task.spawn(function()
                    local tickCounter = 0
                    while houseActive do
                        local delayTime = math.clamp(0.12 - (pulseSpeed * 0.003), 0.015, 0.12)
                        local step = 0.04 * (pulseSpeed / 5)
                        
                        tickCounter = tickCounter + step
                        updateHouseColor(calculateDynamicColor(tickCounter))
                        
                        task.wait(delayTime)
                    end
                end)
            end
        end
    })

    RbgTab:AddToggle({
        Name = "Texto Da Casa RGB",
        Description = "",
        Default = false,
        Callback = function(enabled)
            houseTextActive = enabled
            if enabled then
                task.spawn(function()
                    local tickCounter = 0
                    while houseTextActive do
                        local delayTime = math.clamp(0.12 - (pulseSpeed * 0.003), 0.015, 0.12)
                        local step = 0.04 * (pulseSpeed / 5)
                        
                        tickCounter = tickCounter + step
                        fireVehicleServer("1RPHous1eEven1tColo1r", {
                            "PickingBusinessNameColor",
                            calculateDynamicColor(tickCounter)
                        })
                        
                        task.wait(delayTime)
                    end
                end)
            end
        end
    })

    RbgTab:AddSection({"RGB Em Veículos"})

    RbgTab:AddToggle({
        Name = "Veículo Sem Motor RGB",
        Description = "",
        Default = false,
        Callback = function(enabled)
            vehicleActive = enabled
            if enabled then
                task.spawn(function()
                    local tickCounter = 0
                    while vehicleActive do
                        local delayTime = math.clamp(0.12 - (pulseSpeed * 0.003), 0.015, 0.12)
                        local step = 0.04 * (pulseSpeed / 5)
                        
                        tickCounter = tickCounter + step
                        fireVehicleServer("1Player1sCa1r", {
                            "NoMotorColor",
                            calculateDynamicColor(tickCounter)
                        })
                        
                        task.wait(delayTime)
                    end
                end)
            end
        end
    })

    RbgTab:AddToggle({
        Name = "Carro RGB",
        Description = "Tem Que Estar Sentado No Carro",
        Default = false,
        Callback = function(enabled)
            carActive = enabled
            if enabled then
                task.spawn(function()
                    local tickCounter = 0
                    while carActive do
                        local delayTime = math.clamp(0.12 - (pulseSpeed * 0.003), 0.015, 0.12)
                        local step = 0.04 * (pulseSpeed / 5)

                        tickCounter = tickCounter + step
                        local currentColor = calculateDynamicColor(tickCounter)
                        
                        local carRemote = getCarColorRemote()
                        if carRemote then
                            pcall(function()
                                carRemote:FireServer(currentColor)
                            end)
                        end

                        task.wait(delayTime)
                    end
                end)
            end
        end
    })
    
RbgTab:AddSection({"RGB Em Pets e Kids"})

local kidsActive = false
RbgTab:AddToggle({
    Name = "RGB Kids",
    Default = false,
    Callback = function(enabled)
        kidsActive = enabled
        if enabled then
            task.spawn(function()
                local player = game:GetService("Players").LocalPlayer
                
                -- Localiza a pasta/frame com os itens de cor
                local playerGui = player:FindFirstChild("PlayerGui")
                local noReset = playerGui and playerGui:FindFirstChild("NoResetGUIHandler")
                local petsMenu = noReset and noReset:FindFirstChild("PetsKidsMenu")
                local catalog = petsMenu and petsMenu:FindFirstChild("Catalog")
                local container = catalog and catalog:FindFirstChild("Container")
                local scrollingFrame = container and container:FindFirstChild("ScrollingFrameKid2")
                local frame = scrollingFrame and scrollingFrame:FindFirstChild("Frame")

                -- Tenta obter o Remote do Game8Settings
                local remote = nil
                pcall(function()
                    local StarterGui = game:GetService("StarterGui")
                    local gameSettings = StarterGui:FindFirstChild("Player8Handler") and StarterGui.Player8Handler:FindFirstChild("Game8Settings")
                    if gameSettings then
                        local settingsData = require(gameSettings)
                        remote = settingsData.RPNameColorRemote
                    end
                end)

                if frame and remote then
                    -- Coleta os objetos de cor válidos (filtrando "Institutional white")
                    local listaObjetosCor = {}
                    for _, item in ipairs(frame:GetChildren()) do
                        if item.Name == "FollowColor" then
                            local objetoCor = item:FindFirstChild("Color")
                            if objetoCor and objetoCor.Value ~= "Institutional white" and objetoCor.Name ~= "Institutional white" then
                                table.insert(listaObjetosCor, objetoCor)
                            end
                        end
                    end

                    -- Loop de execução
                    while kidsActive and #listaObjetosCor > 0 do
                        for _, objetoCor in ipairs(listaObjetosCor) do
                            if not kidsActive then break end
                            
                            pcall(function()
                                remote:FireServer("PickingRPFollowColor", objetoCor)
                            end)

                            -- Delay dinâmico baseado na velocidade do slider
                            local dynamicWait = math.clamp(0.5 / (pulseSpeed / 5), 0.05, 0.5)
                            task.wait(dynamicWait)
                        end
                    end
                end
            end)
        end
    end
})

local petsActive = false
RbgTab:AddToggle({
    Name = "RGB Pets",
    Default = false,
    Callback = function(enabled)
        petsActive = enabled
        if enabled then
            task.spawn(function()
                local player = game:GetService("Players").LocalPlayer
                
                -- Localiza a pasta/frame com os itens de cor dos pets
                local playerGui = player:FindFirstChild("PlayerGui")
                local noReset = playerGui and playerGui:FindFirstChild("NoResetGUIHandler")
                local petsMenu = noReset and noReset:FindFirstChild("PetsKidsMenu")
                local catalog = petsMenu and petsMenu:FindFirstChild("Catalog")
                local container = catalog and catalog:FindFirstChild("Container")
                local scrollingFrame = container and container:FindFirstChild("ScrollingFramePet2")
                local frame = scrollingFrame and scrollingFrame:FindFirstChild("Frame")

                -- Tenta carregar o módulo de Remotes
                local hasPackages, Remotes = pcall(function()
                    return require(ReplicatedStorage.Packages.Remotes)
                end)

                if frame and hasPackages and Remotes and Remotes.fireServer then
                    -- Coleta as cores válidas (filtrando "Institutional white")
                    local listaCores = {}
                    for _, item in ipairs(frame:GetChildren()) do
                        if item.Name == "FollowColor" then
                            local colorObj = item:FindFirstChild("Color")
                            if colorObj and colorObj:IsA("StringValue") and colorObj.Value ~= "Institutional white" then
                                table.insert(listaCores, colorObj.Value)
                            end
                        end
                    end

                    -- Loop de execução
                    while petsActive and #listaCores > 0 do
                        for _, nomeCor in ipairs(listaCores) do
                            if not petsActive then break end
                            
                            pcall(function()
                                Remotes.fireServer("Pet_SetNameColor", nomeCor)
                            end)

                            -- Delay dinâmico baseado na velocidade do slider
                            local dynamicWait = math.clamp(0.5 / (pulseSpeed / 5), 0.05, 0.5)
                            task.wait(dynamicWait)
                        end
                    end
                end
            end)
        end
    end
})

 RbgTab:AddSection({"RGB Em Você"})

    RbgTab:AddToggle({
        Name = "Corpo RGB",
        Description = "",
        Default = false,
        Callback = function(enabled)
            bodyActive = enabled
            if enabled and ChangeBodyColor then
                task.spawn(function()
                    while bodyActive do
                        for _, colorName in ipairs(bodyColors) do
                            if not bodyActive then break end
                            pcall(function()
                                ChangeBodyColor:FireServer(colorName)
                            end)
                            local dynamicWait = math.clamp(0.3 / (pulseSpeed / 5), 0.05, 0.5)
                            task.wait(dynamicWait)
                        end
                    end
                end)
            end
        end
    })

    RbgTab:AddToggle({
        Name = "Cabelo RGB",
        Description = "",
        Default = false,
        Callback = function(enabled)
            hairActive = enabled
            if enabled then
                task.spawn(function()
                    local tickCounter = 0
                    while hairActive do
                        local delayTime = math.clamp(0.12 - (pulseSpeed * 0.003), 0.015, 0.12)
                        local step = 0.04 * (pulseSpeed / 5)
                        
                        tickCounter = tickCounter + step
                        MudarCorDoCabelo(calculateDynamicColor(tickCounter))
                        
                        task.wait(delayTime)
                    end
                end)
            end
        end
    })

    RbgTab:AddToggle({
        Name = "Acessórios RGB",
        Description = "",
        Default = false,
        Callback = function(enabled)
            accessoriesActive = enabled
            if enabled then
                task.spawn(function()
                    local tickCounter = 0
                    while accessoriesActive do
                        local delayTime = math.clamp(0.12 - (pulseSpeed * 0.003), 0.015, 0.12)
                        local step = 0.04 * (pulseSpeed / 5)
                        
                        tickCounter = tickCounter + step
                        MudarCorDeTodosOsAcessorios(calculateDynamicColor(tickCounter))
                        
                        task.wait(delayTime)
                    end
                end)
            end
        end
    })

end)()

----------------------------------------------------------------------------------------------------------------
-----------------------------------------Aba Casas---------------------------------------------------------
----------------------------------------------------------------------------------------------------------------
;(function()
local Tab6= Window:MakeTab({ "| Casas", "home" })

Tab6:AddSection({ "Remover ban" })

--==============================================================
-- 🚫 SEÇÃO: BAN REMOVER
--==============================================================

local function RemoveAllBannedBlocks()
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj.Name:match("^BannedBlock") then
            pcall(function()
                obj:Destroy()
            end)
        end
    end
end

Tab6:AddButton({
    Name = "Remover Ban",
    Description = "Remove ban de todas as casas",
    Callback = function()
        RemoveAllBannedBlocks()
    end
})

Tab6:AddToggle({
    Name = "Auto Remove Ban",
    Description = "Remove ban automaticamente",
    Default = false,
    Callback = function(Value)
        getgenv().AutoRemoveBan = Value

        if Value then
            task.spawn(function()
                while getgenv().AutoRemoveBan do
                    RemoveAllBannedBlocks()
                    task.wait(1)
                end
            end)
        end
    end
})

Tab6:AddSection({ "Banir Jogadores da Sua Casa" })

do -- ESCOPO ISOLADO
    local Players = game:GetService("Players")
    local LocalPlayer = Players.LocalPlayer

    -- Variáveis de controle totalmente privadas deste bloco
    local listaDisponiveis = {}
    local listaSalvos = {}

    local selecionadoDropdown1 = nil
    local selecionadoDropdown2 = nil
    local banirListaAtivo = false
    local banirTodosAtivo = false

    -- Coleta os players iniciais
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            table.insert(listaDisponiveis, player.Name)
        end
    end

    -- Declaração local dos elementos
    local Dropdown1 = nil
    local Dropdown2 = nil

    -- Atualizado para usar o método :Refresh com a Opção 2
    local function atualizarInterfaces()
        if Dropdown1 then Dropdown1:Refresh(listaDisponiveis) end
        if Dropdown2 then Dropdown2:Refresh(listaSalvos) end
    end

    local function reiniciarListas()
        listaDisponiveis = {}
        listaSalvos = {}
        selecionadoDropdown1 = nil
        selecionadoDropdown2 = nil
        
        for _, player in ipairs(Players:GetPlayers()) do
            if player ~= LocalPlayer then
                table.insert(listaDisponiveis, player.Name)
            end
        end
        atualizarInterfaces()
    end

    -- 🎯 DROPDOWN 1: SELECIONAR JOGADORES
    Dropdown1 = Tab6:AddDropdownPlayer({
        Name = "Selecionar Jogador",
        Options = listaDisponiveis,
        AutoSelect = false,
        Default = "...",
        Callback = function(Value)
            if Value and Value ~= "..." and Value ~= "Selecionar Jogador" then
                selecionadoDropdown1 = Value
                
                for i, nome in ipairs(listaDisponiveis) do
                    if nome == selecionadoDropdown1 then
                        table.remove(listaDisponiveis, i)
                        break
                    end
                end
                
                table.insert(listaSalvos, selecionadoDropdown1)
                selecionadoDropdown1 = nil
                atualizarInterfaces()
            end
        end
    })

    -- 🎯 DROPDOWN 2: LISTA DE JOGADORES SALVOS
    Dropdown2 = Tab6:AddDropdownPlayer({
        Name = "Jogadores na Lista",
        Options = listaSalvos,
        Default = "...",
        AutoSelect = false,
        Callback = function(Value)
            if Value and Value ~= "..." and Value ~= "Jogadores na Lista" then
                selecionadoDropdown2 = Value
            end
        end
    })

    -- 🛑 BOTÃO: REMOVER PLAYER SELECIONADO DA LISTA
    Tab6:AddButton({
        Name = "Remover player selecionado da lista",
        Callback = function()
            if selecionadoDropdown2 and selecionadoDropdown2 ~= "..." then
                for i, nome in ipairs(listaSalvos) do
                    if nome == selecionadoDropdown2 then
                        table.remove(listaSalvos, i)
                        break
                    end
                end
                
                table.insert(listaDisponiveis, selecionadoDropdown2)
                selecionadoDropdown2 = nil
                atualizarInterfaces()
            end
        end
    })

    -- 🧹 BOTÃO: REMOVER TODOS OS PLAYERS DA LISTA
    Tab6:AddButton({
        Name = "Remover todos os players da lista",
        Callback = function()
            reiniciarListas()
        end
    })

    -- ⚡ TOGGLE: BANIR JOGADORES DA LISTA
    Tab6:AddToggle({
        Name = "Banir jogadores da lista",
        Description = "Bane da Casa Apenas Quem Estiver Adicionado na Lista",
        Default = false,
        Callback = function(state)
            banirListaAtivo = state

            task.spawn(function()
                while banirListaAtivo do
                    for _, player in ipairs(Players:GetPlayers()) do
                        if player ~= LocalPlayer then
                            local naLista = false
                            for _, nomeSalvo in ipairs(listaSalvos) do
                                if player.Name == nomeSalvo then
                                    naLista = true
                                    break
                                end
                            end
                            
                            if naLista then
                                local lots = workspace:FindFirstChild("001_Lots")
                                if lots then
                                    for _, casa in pairs(lots:GetChildren()) do
                                        local permissao = casa:FindFirstChild("HousePickedByPlayer")
                                            and casa.HousePickedByPlayer:FindFirstChild("HouseModel")
                                            and casa.HousePickedByPlayer.HouseModel:FindFirstChild("Permissions:Disallow")

                                        if permissao then
                                            permissao:FireServer(player)
                                        end
                                    end
                                end
                            end
                        end
                    end
                    task.wait(1)
                end
            end)
        end
    })

    -- ⚡ TOGGLE: BANIR TODOS OS JOGADORES DA CASA (Menos os da lista)
    Tab6:AddToggle({
        Name = "Banir Todos os Jogadores da Casa",
        Description = "Bane todos do servidor exceto quem estiver na lista",
        Default = false,
        Callback = function(state)
            banirTodosAtivo = state

            task.spawn(function()
                while banirTodosAtivo do
                    for _, player in ipairs(Players:GetPlayers()) do
                        if player ~= LocalPlayer then
                            local estaProtegido = false
                            for _, nomeSalvo in ipairs(listaSalvos) do
                                if player.Name == nomeSalvo then
                                    estaProtegido = true
                                    break
                                end
                            end
                            
                            if not estaProtegido then
                                local lots = workspace:FindFirstChild("001_Lots")
                                if lots then
                                    for _, casa in pairs(lots:GetChildren()) do
                                        local permissao = casa:FindFirstChild("HousePickedByPlayer")
                                            and casa.HousePickedByPlayer:FindFirstChild("HouseModel")
                                            and casa.HousePickedByPlayer.HouseModel:FindFirstChild("Permissions:Disallow")

                                        if permissao then
                                            permissao:FireServer(player)
                                        end
                                    end
                                end
                            end
                        end
                    end
                    task.wait(1)
                end
            end)
        end
    })

    -- 🛠️ EVENTOS DE CONEXÃO E LIMPEZA
    Players.PlayerAdded:Connect(function(player)
        task.wait(0.5)
        local jaExiste = false
        for _, nome in ipairs(listaSalvos) do
            if nome == player.Name then jaExiste = true break end
        end
        for _, nome in ipairs(listaDisponiveis) do
            if nome == player.Name then jaExiste = true break end
        end
        
        if not jaExiste and player ~= LocalPlayer then
            table.insert(listaDisponiveis, player.Name)
            atualizarInterfaces()
        end
    end)

    Players.PlayerRemoving:Connect(function(player)
        for i, nome in ipairs(listaDisponiveis) do
            if nome == player.Name then table.remove(listaDisponiveis, i) break end
        end
        for i, nome in ipairs(listaSalvos) do
            if nome == player.Name then table.remove(listaSalvos, i) break end
        end
        
        if selecionadoDropdown2 == player.Name then
            selecionadoDropdown2 = nil
        end
        atualizarInterfaces()
    end)
end


Tab6:AddSection({ "Casas" })

local SelectHouse = nil
local NoclipDoor  = nil
local HouseDropdown

local Lots = workspace:WaitForChild("001_Lots")

-- Função para pegar casas
local function getHouseList()
    local Tabela = {}
    for _, House in ipairs(Lots:GetChildren()) do
        if House:IsA("Model") and House.Name ~= "For Sale" then
            table.insert(Tabela, House.Name)
        end
    end
    return Tabela
end

-- Criar dropdown uma única vez
HouseDropdown = Tab6:AddDropdown({
    Name = "Selecione a Casa",
    Options = getHouseList(),
    Default = "...",
    Callback = function(Value)
        SelectHouse = Value
        if NoclipDoor then
            NoclipDoor:Set(false)
        end
    end
})

-- Função de update
local function UpdateHouseDropdown()
    if not HouseDropdown then return end
    local newList = getHouseList()
    if HouseDropdown.Refresh then
        HouseDropdown:Refresh(newList)
    elseif HouseDropdown.Set then
        HouseDropdown:Set(newList)
    end
end

-- AUTO UPDATE 🔁
Lots.ChildAdded:Connect(function()
    task.wait(0.3)
    UpdateHouseDropdown()
end)

Lots.ChildRemoved:Connect(function()
    task.wait(0.3)
    UpdateHouseDropdown()
end)

-- Botão para teleportar para casa
pcall(function()
    Tab6:AddButton({
        Name = "Teleportar para Casa",
        Callback = function()
            local House = workspace["001_Lots"]:FindFirstChild(tostring(SelectHouse))
            if House and game.Players.LocalPlayer.Character then
                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(House.WorldPivot.Position)
            else
                print("Casa não encontrada: " .. tostring(SelectHouse))
            end
        end
    })
end)

-- Botão para teleportar para cofre
pcall(function()
    Tab6:AddButton({
        Name = "Teleportar para Cofre",
        Callback = function()
            local House = workspace["001_Lots"]:FindFirstChild(tostring(SelectHouse))
            if House and House:FindFirstChild("HousePickedByPlayer") and game.Players.LocalPlayer.Character then
                local safe = House.HousePickedByPlayer.HouseModel:FindFirstChild("001_Safe")
                if safe then
                    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(safe.WorldPivot.Position)
                else
                    print("Cofre não encontrado na casa: " .. tostring(SelectHouse))
                end
            else
                print("Casa não encontrada: " .. tostring(SelectHouse))
            end
        end
    })
end)

-- Toggle para bater na porta
pcall(function()
    Tab6:AddToggle({
        Name = "Bater na Porta loop",
        Description = "Em algumas casas nao fuciona",
        Default = false,
        Callback = function(Value)
            getgenv().ChaosHubAutoSpawnDoorValue = Value
            spawn(function()
                while getgenv().ChaosHubAutoSpawnDoorValue do
                    local House = workspace["001_Lots"]:FindFirstChild(tostring(SelectHouse))
                    if House and House:FindFirstChild("HousePickedByPlayer") then
                        local doors = House.HousePickedByPlayer.HouseModel:FindFirstChild("001_HouseDoors")
                        if doors and doors:FindFirstChild("HouseDoorFront") and doors.HouseDoorFront:FindFirstChild("Knock") then
                            pcall(function()
                                fireclickdetector(doors.HouseDoorFront.Knock.TouchBell.ClickDetector)
                            end)
                        end
                    end
                    task.wait(0.5)
                end
            end)
        end
    })
end)

local doorParts = {} -- Agora vai guardar o estado original: [part] = estado_original_booleano
local doorConnection

local function isDoor(obj)
    local name = obj.Name:lower()
    return name:find("door") or name:find("porta")
end

local function setDoorNoclip(obj, state)
    -- Função auxiliar para processar uma única parte
    local function processPart(part)
        if part:IsA("BasePart") then
            -- Só salva o estado original se a parte ainda não estiver na tabela
            if doorParts[part] == nil then
                doorParts[part] = part.CanCollide
            end
            
            if state then
                part.CanCollide = false -- Se noclip ativado, desativa colisão
            else
                part.CanCollide = doorParts[part] -- Se desativado, restaura o original
            end
        end
    end

    processPart(obj)
    for _, v in ipairs(obj:GetDescendants()) do
        processPart(v)
    end
end

local function applyDoorNoclip(state)
    for _, obj in ipairs(workspace:GetDescendants()) do
        if isDoor(obj) then
            setDoorNoclip(obj, state)
        end
    end
end

Tab6:AddToggle({
    Name = "Noclip Portas / Anti Fling Portas",
    Description = "As portas não vão mais te empurrar!",
    Default = false,
    Callback = function(Value)
        
        if Value then
            applyDoorNoclip(true)
            
            doorConnection = workspace.DescendantAdded:Connect(function(obj)
                if isDoor(obj) then
                    task.wait()
                    setDoorNoclip(obj, true)
                end
            end)
        else
            -- Desconecta o evento primeiro para não gerar conflitos
            if doorConnection then
                doorConnection:Disconnect()
                doorConnection = nil
            end

            -- Restaura o estado original de cada parte salva
            for part, originalCollide in pairs(doorParts) do
                if part and part.Parent then
                    part.CanCollide = originalCollide
                end
            end

            -- Limpa a tabela para a próxima vez
            table.clear(doorParts)
        end
    end
})

end)()
---------------------------------------------------------------------------------------------------------------------------------
                                          -- === Tab7 Carros=== --
---------------------------------------------------------------------------------------------------------------------------------

local Tab7= Window:MakeTab({ "| Carros", "car" })

local carSpeed = 25
local turboValue = "25"

Tab7:AddTextBox({
    Name = "Velocidade do carro",
    Description = "Digite a Velocidade",
    PlaceholderText = "Digite o valor da Velocidade...",
    Callback = function(Value)
		carSpeed = tonumber(Value) or carSpeed
    end
})

Tab7:AddTextBox({
    Name = "Definir Turbo",
    Description = "Defina o Turbo",
    PlaceholderText = "Digite o valor do Turbo...",
    Callback = function(Value)
        turboValue = tostring(Value)
    end
})

Tab7:AddButton({
	Name = "Mudar Velocidade e Turbo",
	Callback = function()
			local vehicles = workspace:FindFirstChild("Vehicles")
		local car = vehicles and vehicles:FindFirstChild(LocalPlayer.Name .. "Car")
		local seatsFolder = car and car:FindFirstChild("Seats")
		local seatInSeats = seatsFolder and seatsFolder:FindFirstChild("VehicleSeat")
		if seatInSeats then
			local maxSpeed = seatInSeats:FindFirstChild("MaxSpeed")
			if maxSpeed and maxSpeed:IsA("NumberValue") then
				maxSpeed.Value = carSpeed
			end

			local turbo = seatInSeats:FindFirstChild("Turbo")
			if turbo and turbo:IsA("StringValue") then
				turbo.Value = turboValue
			end
		end

		local bodyFolder = car and car:FindFirstChild("Body")
		local seatInBody = bodyFolder and bodyFolder:FindFirstChild("VehicleSeat")
		if seatInBody then
			local topSpeed = seatInBody:FindFirstChild("TopSpeed")
			if topSpeed and topSpeed:IsA("NumberValue") then
				topSpeed.Value = carSpeed
			end

			local turbo = seatInBody:FindFirstChild("Turbo")
			if turbo and turbo:IsA("StringValue") then
				turbo.Value = turboValue
			end
		end
        
	end
})

Tab7:AddSection({ "Outros" })

-- Botão dentro da Redz Lib que injeta o "Freio Avião" na GUI do veículo
-- O botão nasce no meio da parte inferior e pode ser arrastado

local player = game:GetService("Players").LocalPlayer

-- ===== Proteção contra execução repetida =====
local genv = getgenv() or _G
if genv.__FreioAviaoLoaded then
	return
end
genv.__FreioAviaoLoaded = true

local IMAGE_ID = "rbxassetid://132697572297978"

-- ===== Função que freia =====
local function frear()
	local character = player.Character
	if not character then return end

	local alvo = character
	local pai = character.Parent
	while pai and not pai:IsA("Model") do
		pai = pai.Parent
	end
	if pai and pai.PrimaryPart then
		alvo = pai
	end

	task.spawn(function()
		local fim = os.clock() + 0.5
		while os.clock() < fim do
			if alvo:IsA("BasePart") then
				alvo.AssemblyLinearVelocity = Vector3.zero
				alvo.AssemblyAngularVelocity = Vector3.zero
			end
			if alvo.PrimaryPart then
				alvo.PrimaryPart.AssemblyLinearVelocity = Vector3.zero
				alvo.PrimaryPart.AssemblyAngularVelocity = Vector3.zero
			end
			task.wait()
		end
	end)
end

-- ===== Cria o botão de freio (arrastável) =====
local function criarBotaoFreio()
	local playerGui = player:WaitForChild("PlayerGui")

	local mainGui = playerGui:WaitForChild("MainGUIHandler")
	local vehicleControls = mainGui:WaitForChild("VehicleControls")
	local controlsFrame = vehicleControls:WaitForChild("Controls")

	-- Remove botão antigo, se existir
	local antigo = controlsFrame:FindFirstChild("FreioaviaoButton")
	if antigo then
		antigo:Destroy()
	end

	local botao = Instance.new("ImageButton")
	botao.Name = "FreioaviaoButton"
	botao.Size = UDim2.new(0, 60, 0, 60)
	-- Nasce no meio da parte inferior do frame
	botao.AnchorPoint = Vector2.new(0.5, 1)
	botao.Position = UDim2.new(0.5, 0, 1, -10)
	botao.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
	botao.BackgroundTransparency = 0.15
	botao.Image = IMAGE_ID
	botao.ScaleType = Enum.ScaleType.Fit
	botao.Parent = controlsFrame

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(1, 0)
	corner.Parent = botao

	local stroke = Instance.new("UIStroke")
	stroke.Thickness = 3
	stroke.Color = Color3.fromRGB(255, 255, 255)
	stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	stroke.Parent = botao

	-- ===== Arrastar dentro do frame =====
	local dragging = false
	local dragStart = nil
	local startPos = nil
	local dragConnection = nil

	botao.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1
			or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = botao.Position

			if dragConnection then dragConnection:Disconnect() end
			dragConnection = input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
				end
			end)
		end
	end)

	game:GetService("UserInputService").InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
			or input.UserInputType == Enum.UserInputType.Touch) then
			local delta = input.Position - dragStart
			botao.Position = UDim2.new(
				startPos.X.Scale, startPos.X.Offset + delta.X,
				startPos.Y.Scale, startPos.Y.Offset + delta.Y
			)
		end
	end)

	botao.MouseButton1Click:Connect(frear)
	botao.TouchTap:Connect(frear)

	return botao
end

-- ===== Botão na Redz Lib =====
Tab7:AddButton({
	Name = "Freio Avião (Injetar no Veículo)",
	Callback = function()
		pcall(criarBotaoFreio)
	end
})

-- Botão na Redz Lib: levanta o jogador (se sentado) e ativa o boost
-- Brookhaven

local Players           = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local player            = Players.LocalPlayer

-- ===== 1) Se estiver sentado, levanta primeiro =====
local function unseatIfSitting()
	local character = player.Character
	if not character then return end

	local humanoid = character:FindFirstChildOfClass("Humanoid")
	if not humanoid then return end

	if humanoid.Sit or humanoid.SeatPart then
		pcall(function()
			humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, false)
		end)

		humanoid.Sit = false
		task.wait(0.3)

		pcall(function()
			humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
		end)
	end
end

-- ===== 2) Ativa o boost =====
local function activateBoost()
	-- Método 1: VehicleController.SetBoost
	pcall(function()
		local VehicleController = require(ReplicatedStorage.Modules.Client.Vehicles.VehicleController)
		VehicleController.SetBoost(true)
	end)

	-- Método 2: Forçar unlock + SetBoost
	pcall(function()
		local UnlockableController = require(ReplicatedStorage.Modules.Client.PlayerData.UnlockableController)
		local AdFeatures = require(ReplicatedStorage.Modules.Shared.Advertisements.AdFeatures)
		local BOOST_ID = AdFeatures.VEHICLE_BOOST.id

		local original = UnlockableController.IsFeatureUnlocked
		UnlockableController.IsFeatureUnlocked = function(id, ...)
			if id == BOOST_ID then return true end
			return original(id, ...)
		end

		local VehicleController = require(ReplicatedStorage.Modules.Client.Vehicles.VehicleController)
		VehicleController.SetBoost(true)
	end)

	-- Método 3: Simular clique no botão de boost
	pcall(function()
		local playerGui = player:WaitForChild("PlayerGui")
		local boostGui = playerGui:FindFirstChild("VehicleBoost")
			or playerGui:FindFirstChild("VehicleBoost", true)
		if not boostGui then return end

		local boostBtn = boostGui:FindFirstChild("BoostButton")
			or boostGui:FindFirstChild("BoostButton", true)
		if not boostBtn then return end

		if getconnections then
			for _, conn in ipairs(getconnections(boostBtn.MouseButton1Down)) do
				pcall(conn.Function)
			end
		elseif firesignal then
			firesignal(boostBtn.MouseButton1Down)
		end
	end)
end

-- ===== Executa na ordem =====
local function executarBoost()
	unseatIfSitting()
	activateBoost()
end

-- ===== Botão na Redz Lib =====
Tab7:AddButton({
	Name = "Boost Free ",
	Callback = function()
		pcall(executarBoost)
	end
})

Tab7:AddSection({ "Seleciona o Carrosl" })

local function updateVehicleList()
    local novaTabela = {}
    for _, v in pairs(game.Workspace.Vehicles:GetChildren()) do
        table.insert(novaTabela, v.Name)
    end
    return novaTabela
end

local selectedVehicle = nil

local CarrosTT = Tab7:AddDropdown({
    Name = "Selecionar Carro",
    Options = updateVehicleList(),
    Default = nil,
    Callback = function(Value)
        selectedVehicle = Value
    end
})

Tab7:AddButton({
    Name = "Atualiza Lista",
    Callback = function()
        CarrosTT:Set(updateVehicleList())
    end
})

Tab7:AddToggle({
    Name = "Ver Camera do Carro Selecionado",
    Description = "Foca a camera no carro selecionado",
    Default = false,
    Callback = function(state)
        local camera = workspace.CurrentCamera

        if state then
            if not selectedVehicle or selectedVehicle == "" then
                warn("Nenhum carro selecionado!")
                return
            end

            local vehiclesFolder = workspace:FindFirstChild("Vehicles")
            if not vehiclesFolder then
                warn("Pasta Vehicles não encontrada!")
                return
            end

            local vehicle = vehiclesFolder:FindFirstChild(selectedVehicle)
            if not vehicle then
                warn("Carro não encontrado!")
                return
            end

            local vehicleSeat = vehicle:FindFirstChildWhichIsA("VehicleSeat", true)
            if not vehicleSeat then
                warn("VehicleSeat não encontrado!")
                return
            end

            -- Salva estado original
            _G.OriginalCameraSubject = camera.CameraSubject
            _G.OriginalCameraType = camera.CameraType

            -- Ajusta câmera
            camera.CameraSubject = vehicleSeat
            camera.CameraType = Enum.CameraType.Follow

        else
            -- Restaura câmera
            if _G.OriginalCameraSubject then
                camera.CameraSubject = _G.OriginalCameraSubject
                camera.CameraType = _G.OriginalCameraType or Enum.CameraType.Custom

                _G.OriginalCameraSubject = nil
                _G.OriginalCameraType = nil
            end
        end
    end
})

Tab7:AddButton({
    Name = "Teleporta ao asento",
    Callback = function()
        local pl = game.Players.LocalPlayer
        local character = pl.Character or pl.CharacterAdded:Wait()
        local root = character:WaitForChild("HumanoidRootPart")

        if selectedVehicle then
            local vehicle = workspace.Vehicles:FindFirstChild(selectedVehicle)
            if vehicle and vehicle:FindFirstChild("Body") then
                local body = vehicle.Body
                local destino = nil
                if body:FindFirstChild("VehicleSeat") then
                    destino = body.VehicleSeat
                elseif body:FindFirstChild("CarSeatPosition") then
                    destino = body.CarSeatPosition
                elseif body:FindFirstChild("Passenger") then
                    destino = body.Passenger
                end
                if destino and destino:IsA("BasePart") then
                    root.CFrame = destino.CFrame + Vector3.new(0, 3, 0)
                end
            end
        end
    end
})

Tab7:AddToggle({
    Name = "Puxar Carro",
    Default = false,
    Callback = function(Value)
      	if not Value then return end

		local player = game.Players.LocalPlayer
		local char = player.Character or player.CharacterAdded:Wait()
		local hrp = char:FindFirstChild("HumanoidRootPart")
		if not hrp then return end

		if selectedVehicle then
			local vehicle = workspace.Vehicles:FindFirstChild(selectedVehicle)
			if vehicle and vehicle:FindFirstChild("Body") then
				local body = vehicle.Body
				local seat = body:FindFirstChild("CarSeatPosition") or body:FindFirstChild("VehicleSeat") or body:FindFirstChild("Passenger")

				if seat and seat:IsA("BasePart") then
					local originalPosition = hrp.CFrame
					hrp.CFrame = seat.CFrame
					wait(0.8)

					if vehicle.PrimaryPart then
						vehicle:SetPrimaryPartCFrame(originalPosition)
					elseif seat then
						vehicle:MoveTo(originalPosition.Position)
					end

					hrp.CFrame = originalPosition
				end
			end
		end
    end
})

local function teleportAllCars()
    for _, vehicle in ipairs(game.Workspace.Vehicles:GetChildren()) do
        for _, part in ipairs(vehicle:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
                part.Massless = true
            end
        end
    end
    
    wait(0.3)

    for _, vehicle in ipairs(game.Workspace.Vehicles:GetChildren()) do
        local playerPosition = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame
        vehicle:SetPrimaryPartCFrame(playerPosition)
        for _, part in ipairs(vehicle:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = true
                part.Massless = false
            end
        end
    end
end

Tab7:AddSection({ "Todos os Carros" })

Tab7:AddButton({
    Name = "Puxar Carros",
    Callback = function()
        teleportAllCars()
    end
})

Tab7:AddButton({
    Name = "Remover Carros",
    Callback = function()
        local ofnawufn = false

if ofnawufn == true then
    return
end
ofnawufn = true

local cawwfer = "MilitaryBoatFree" 
local oldcfffff = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1754, -2, 58) 
wait(0.3)

local args = {
    [1] = "PickingBoat",
    [2] = cawwfer
}

game:GetService("ReplicatedStorage").RE:FindFirstChild("1Ca1r"):FireServer(unpack(args))
wait(1)

local wrinfjn
for _, errb in pairs(game.workspace.Vehicles[game.Players.LocalPlayer.Name.."Car"]:GetDescendants()) do
    if errb:IsA("VehicleSeat") then
        wrinfjn = errb
    end
end

repeat
    if game.Players.LocalPlayer.Character.Humanoid.Health == 0 then return end
    if game.Players.LocalPlayer.Character.Humanoid.Sit == true then
        if not game.Players.LocalPlayer.Character.Humanoid.SeatPart == wrinfjn then
            game.Players.LocalPlayer.Character.Humanoid.Sit = false
        end
    end
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = wrinfjn.CFrame
    task.wait()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = wrinfjn.CFrame + Vector3.new(0,1,0)
    task.wait()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = wrinfjn.CFrame + Vector3.new(0,-1,0)
    task.wait()
until game.Players.LocalPlayer.Character.Humanoid.SeatPart == wrinfjn

for _, wifn in pairs(game.workspace.Vehicles[game.Players.LocalPlayer.Name.."Car"]:GetDescendants()) do
    if wifn.Name == "PhysicalWheel" then
        wifn:Destroy()
    end
end

local FLINGED = Instance.new("BodyThrust", game.workspace.Vehicles[game.Players.LocalPlayer.Name.."Car"].Chassis.Mass) 
FLINGED.Force = Vector3.new(50000, 0, 50000) 
FLINGED.Name = "SUNTERIUM HUB FLING"
FLINGED.Location = game.workspace.Vehicles[game.Players.LocalPlayer.Name.."Car"].Chassis.Mass.Position

for _, wvwvwasc in pairs(game.workspace.Vehicles:GetChildren()) do
    for _, ascegr in pairs(wvwvwasc:GetDescendants()) do
        if ascegr.Name == "VehicleSeat" then
            local targetcar = ascegr
            local tet = Instance.new("BodyVelocity", game.workspace.Vehicles[game.Players.LocalPlayer.Name.."Car"].Chassis.Mass)
            tet.MaxForce = Vector3.new(math.huge,math.huge,math.huge)
            tet.P = 1250
            tet.Velocity = Vector3.new(0,0,0)
            tet.Name = "#mOVOOEPF$#@F$#GERE..>V<<<<EW<V<<W"
            for m=1,25 do
                local pos = {x=0, y=0, z=0}
                pos.x = targetcar.Position.X
                pos.y = targetcar.Position.Y
                pos.z = targetcar.Position.Z
                pos.x = pos.x + targetcar.Velocity.X / 2
                pos.y = pos.y + targetcar.Velocity.Y / 2
                pos.z = pos.z + targetcar.Velocity.Z / 2
                if pos.y <= -200 then
                    game.workspace.Vehicles[game.Players.LocalPlayer.Name.."Car"].Chassis.Mass.CFrame = CFrame.new(0,1000,0)
                else
                    game.workspace.Vehicles[game.Players.LocalPlayer.Name.."Car"].Chassis.Mass.CFrame = CFrame.new(Vector3.new(pos.x,pos.y,pos.z))
                    task.wait()
                    game.workspace.Vehicles[game.Players.LocalPlayer.Name.."Car"].Chassis.Mass.CFrame = CFrame.new(Vector3.new(pos.x,pos.y,pos.z)) + Vector3.new(0,-2,0)
                    task.wait()
                    game.workspace.Vehicles[game.Players.LocalPlayer.Name.."Car"].Chassis.Mass.CFrame = CFrame.new(Vector3.new(pos.x,pos.y,pos.z)) * CFrame.new(0,0,2)
                    task.wait()
                    game.workspace.Vehicles[
game.Players.LocalPlayer.Name.."Car"].Chassis.Mass.CFrame = CFrame.new(Vector3.new(pos.x,pos.y,pos.z)) * CFrame.new(2,0,0)
                    task.wait()
                end
                task.wait()
            end
        end
    end
end

task.wait()
local args = {
    [1] = "DeleteAllVehicles"
}

game:GetService("ReplicatedStorage").RE:FindFirstChild("1Ca1r"):FireServer(unpack(args))
game.Players.LocalPlayer.Character.Humanoid.Sit = false
wait()
local tet = Instance.new("BodyVelocity", game.Players.LocalPlayer.Character.HumanoidRootPart)
tet.MaxForce = Vector3.new(math.huge,math.huge,math.huge)
tet.P = 1250
tet.Velocity = Vector3.new(0,0,0)
tet.Name = "#mOVOOEPF$#@F$#GERE..>V<<<<EW<V<<W"
wait(0.1)
for m=1,2 do 
    task.wait()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = oldcfffff
end
wait(1)
game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = oldcfffff
wait()
game.Players.LocalPlayer.Character.HumanoidRootPart:FindFirstChild("#mOVOOEPF$#@F$#GERE..>V<<<<EW<V<<W"):Destroy()
wait(0.2)
ofnawufn = false
    end
})

Tab7:AddSection({ "ESP Carros" })

local ESPEnabled = false
local espConnections = {}

local function createESP(vehicle)
    local billboard = Instance.new("BillboardGui")
    billboard.Name = "ESP"
    billboard.Adornee = vehicle
    billboard.Size = UDim2.new(0, 150, 0, 30)
    billboard.StudsOffset = Vector3.new(0, 3, 0)
    billboard.AlwaysOnTop = true

    local textLabel = Instance.new("TextLabel")
    textLabel.Size = UDim2.new(1, 0, 1, 0)
    textLabel.BackgroundTransparency = 1
    textLabel.TextColor3 = Color3.new(0, 1, 0)
    textLabel.TextScaled = true
    textLabel.Font = Enum.Font.SourceSansBold
    textLabel.Parent = billboard

    billboard.Parent = vehicle
    return textLabel
end

local function toggleESP(state)
    ESPEnabled = state
    if ESPEnabled then
        for _, vehicle in pairs(workspace.Vehicles:GetChildren()) do
            if not vehicle:FindFirstChild("ESP") and vehicle:IsA("Model") and vehicle.PrimaryPart then
                local textLabel = createESP(vehicle)
                local connection = game:GetService("RunService").RenderStepped:Connect(function()
                    if ESPEnabled and vehicle and vehicle.PrimaryPart then
                        local player = game.Players.LocalPlayer
                        local distance = (player.Character.PrimaryPart.Position - vehicle.PrimaryPart.Position).Magnitude
                        textLabel.Text = vehicle.Name .. " | Distância: " .. math.floor(distance) .. " studs"
                    end
                end)
                table.insert(espConnections, connection)
            end
        end
    else
        for _, connection in pairs(espConnections) do
            connection:Disconnect()
        end
        espConnections = {}
        for _, vehicle in pairs(workspace.Vehicles:GetChildren()) do
            if vehicle:FindFirstChild("ESP") then
                vehicle.ESP:Destroy()
            end
        end
    end
end

local Toggle = Tab7:AddToggle({
    Name = "ESP Carros",
    Default = false,
    Callback = function(Value)
        toggleESP(Value)
    end
})
----------------------------------------------------------------------------------------------------------------
-----------------------------------------Aba Outros-----------------------------------------------------
----------------------------------------------------------------------------------------------------------------
;(function()
-- Aba Child
local Tab8= Window:MakeTab({"| Outros", "rbxassetid://10723424505"})

local selectedPlayerOutros = nil

local DropdownJogadoresKid = Tab8:AddDropdownPlayer({
    Name = "Selecionar Jogador",
    Callback = function(Value)
        selectedPlayerOutros = Value
    end
})

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Cam = workspace.CurrentCamera

local viewing = false

-- Restaura a câmera para o próprio personagem
local function ResetCamera()
    local char = LocalPlayer.Character
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then
            Cam.CameraSubject = hum
        end
    end
end

----------------------------------------------------
-- TOGGLE REDZ LIB
----------------------------------------------------

Tab8:AddToggle({
    Name = "Visualizar Jogador",
    Default = false,
    Callback = function(Value)
        viewing = Value

        if viewing then
            task.spawn(function()
                local shown = false

                while viewing do
                    -- Busca o jogador pelo nome selecionado no Dropdown
                    local target = Players:FindFirstChild(selectedPlayerOutros)

                    if target then
                        -- Envia a notificação apenas uma vez ao iniciar a visualização
                        if not shown then
                            local thumbUrl = "https://www.roblox.com/headshot-thumbnail/image?userId=" .. target.UserId .. "&width=150&height=150&format=png"
                            
                            MyLibrary:NotifyWithImage({
                                Name = "Visualizando:",
                                Sub = target.DisplayName,        -- Nome secundário / visual
                                Text = "@" .. target.Name,       -- Nome original / username
                                Icon = thumbUrl,
                                Time = 3
                            })
                            shown = true
                        end

                        -- Acompanha o Humanoid do alvo
                        local char = target.Character
                        if char then
                            local hum = char:FindFirstChildOfClass("Humanoid")
                            if hum then
                                Cam.CameraSubject = hum
                            end
                        end
                    else
                        -- Notificação quando o jogador selecionado não é encontrado ou sai
                        MyLibrary:NotifyWithImage({
                            Name = "Jogador Indisponível",
                            Sub = tostring(selectedPlayerOutros),
                            Text = "Jogador desconectado ou inválido",
                            Icon = "rbxassetid://86050226751861",
                            Time = 3
                        })

                        viewing = false
                        ResetCamera()
                        break
                    end
                    task.wait(0.1)
                end
            end)
        else
            ResetCamera()
        end
    end
})

--==============================================================
-- 🛠️ HELPERS DA CRIANÇA
--==============================================================
local RunService = game:GetService("RunService")

-- Aguarda a criança ter Torso com BodyPosition/BodyGyro prontos
local function WaitForChildPhysics(followCharacter, timeout)
    timeout = timeout or 3
    local startTime = tick()
    repeat
        task.wait(0.05)
        local torso = followCharacter:FindFirstChild("Torso")
        if torso and torso:FindFirstChild("BodyPosition") and torso:FindFirstChild("BodyGyro") then
            return torso
        end
    until tick() - startTime > timeout
    return nil
end

-- Garante que a criança exista e retorne ela + torso prontos
local function GetOrSpawnChild()
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local playerFolder = workspace:FindFirstChild(game.Players.LocalPlayer.Name)
    local followCharacter = playerFolder and playerFolder:FindFirstChild("FollowCharacter")

    -- Spawna se não existir
    if not followCharacter then
        pcall(function()
            ReplicatedStorage.RE:FindFirstChild("1Bab1yFollo1w"):FireServer("CharacterFollowSpawnPlayer", "BabyBoy")
        end)

        local timeout = 3
        local startTime = tick()
        repeat
            task.wait(0.1)
            playerFolder = workspace:FindFirstChild(game.Players.LocalPlayer.Name)
            followCharacter = playerFolder and playerFolder:FindFirstChild("FollowCharacter")
        until followCharacter or tick() - startTime > timeout

        if not followCharacter then
            warn("Criança não spawnou a tempo.")
            return nil, nil
        end
    end

    -- Ativar colisão
    if playerFolder then
        for _, v in pairs(playerFolder:GetChildren()) do
            if v:IsA("BasePart") then
                v.CanCollide = true
            end
        end
    end

    -- Esperar física pronta (evita precisar de 2-3 cliques)
    local torso = WaitForChildPhysics(followCharacter, 3)
    if not torso then
        warn("Torso da criança não ficou pronto a tempo.")
        return followCharacter, nil
    end

    return followCharacter, torso
end

-- Desconecta loop anterior
local function DisconnectChildLoop()
    if getgenv().ChildFollowLoop then
        pcall(function() getgenv().ChildFollowLoop:Disconnect() end)
        getgenv().ChildFollowLoop = nil
    end
end



Tab8:AddSection({ Name = "Criança"})

--==============================================================
-- 👶 SEÇÃO: CRIANÇA - CONTROLE BÁSICO
--==============================================================

Tab8:AddButton({
    Name = "Enviar criança",
    Callback = function()
        if not selectedPlayerOutros then
            warn("Nenhum jogador selecionado!")
            return
        end

        local followCharacter, torso = GetOrSpawnChild()
        if not followCharacter then return end

        -- Reparent para o alvo
        local targetFolder = workspace:FindFirstChild(selectedPlayerOutros)
        if not (targetFolder and followCharacter) then return end

        followCharacter.Parent = targetFolder

        -- Se torso já pronto, conecta loop
        if torso then
            DisconnectChildLoop()
            getgenv().ChildFollowLoop = RunService.Heartbeat:Connect(function()
                local followNow = targetFolder:FindFirstChild("FollowCharacter")
                if not (followNow and followNow:FindFirstChild("Torso") and followNow.Torso:FindFirstChild("BodyPosition")) then
                    return
                end

                local hrp = targetFolder:FindFirstChild("HumanoidRootPart")
                if hrp then
                    followNow.Torso.BodyPosition.Position =
                        hrp.Position - (hrp.CFrame.LookVector * 3)

                    if followNow.Torso:FindFirstChild("BodyGyro") then
                        followNow.Torso.BodyGyro.CFrame = hrp.CFrame
                    end
                end
            end)
        end
    end
})

Tab8:AddButton({
    Title = "Enviar Criança Para Frente do Player",
    Description = "",
    Callback = function()
        if not selectedPlayerOutros then
            warn("Nenhum player selecionado!")
            return
        end

        local followCharacter, torso = GetOrSpawnChild()
        if not (followCharacter and torso) then return end

        local targetChar = workspace:FindFirstChild(selectedPlayerOutros)
        local hrp = targetChar and targetChar:FindFirstChild("HumanoidRootPart")
        if not hrp then warn("Target não encontrada!") return end

        followCharacter.Parent = workspace
        DisconnectChildLoop()

        getgenv().ChildFollowLoop = RunService.Heartbeat:Connect(function()
            if not (targetChar and targetChar:FindFirstChild("HumanoidRootPart") and torso) then
                getgenv().ChildFollowLoop:Disconnect()
                return
            end

            local currentHrp = targetChar:FindFirstChild("HumanoidRootPart")
            if not currentHrp then return end

            -- Posição: 2.5 studs na FRENTE do alvo, na altura do HRP
            local frontPos = currentHrp.Position + currentHrp.CFrame.LookVector * 2.5

            torso.BodyPosition.Position = frontPos
            -- Criança vira para o alvo
            torso.BodyGyro.CFrame = CFrame.lookAt(torso.Position, currentHrp.Position)
        end)
    end
})

-- BANG FACE (frente do rosto)
Tab8:AddButton({
    Title = "BANG FACE",
    Description = "",
    Callback = function()
        if not selectedPlayerOutros then
            warn("Nenhum player selecionado!")
            return
        end

        local followCharacter, torso = GetOrSpawnChild()
        if not (followCharacter and torso) then return end

        local targetChar = workspace:FindFirstChild(selectedPlayerOutros)
        local hrp = targetChar and targetChar:FindFirstChild("HumanoidRootPart")
        if not hrp then warn("Target não encontrada!") return end

        followCharacter.Parent = workspace
        DisconnectChildLoop()

        getgenv().ChildFollowLoop = RunService.Heartbeat:Connect(function()
            if not (targetChar and targetChar:FindFirstChild("HumanoidRootPart") and torso) then
                getgenv().ChildFollowLoop:Disconnect()
                return
            end

            local head = targetChar:FindFirstChild("Head")
            local facePos
            if head then
                facePos = head.Position + head.CFrame.LookVector * 0.1
            else
                facePos = hrp.Position + hrp.CFrame.LookVector * 0.1
            end

            local pos1 = facePos + hrp.CFrame.LookVector * -0.2
            local pos2 = facePos + hrp.CFrame.LookVector * 2.9

            local t = tick() % 1
            local progress = math.abs(math.sin(t * math.pi))
            local newPos = pos1:Lerp(pos2, progress)

            torso.BodyPosition.Position = newPos
            torso.BodyGyro.CFrame = CFrame.lookAt(torso.Position, facePos)
        end)
    end
})

Tab8:AddButton({
    Title = "BANG ATRÁS DO ALVO",
    Description = "",
    Callback = function()
        if not selectedPlayerOutros then
            warn("Nenhum player selecionado!")
            return
        end

        local followCharacter, torso = GetOrSpawnChild()
        if not (followCharacter and torso) then return end

        local targetChar = workspace:FindFirstChild(selectedPlayerOutros)
        local hrp = targetChar and targetChar:FindFirstChild("HumanoidRootPart")
        if not hrp then warn("Target não encontrada!") return end

        followCharacter.Parent = workspace
        DisconnectChildLoop()

        getgenv().ChildFollowLoop = RunService.Heartbeat:Connect(function()
            if not (targetChar and targetChar:FindFirstChild("HumanoidRootPart") and torso) then
                getgenv().ChildFollowLoop:Disconnect()
                return
            end

            local currentHrp = targetChar:FindFirstChild("HumanoidRootPart")
            if not currentHrp then return end

            local backPos = currentHrp.Position - currentHrp.CFrame.LookVector * 0.1
            local pos1 = backPos - currentHrp.CFrame.LookVector * 2.8
            local pos2 = backPos - currentHrp.CFrame.LookVector * -0.2

            local t = tick() % 1
            local progress = math.abs(math.sin(t * math.pi))
            local newPos = pos1:Lerp(pos2, progress)

            torso.BodyPosition.Position = newPos
            torso.BodyGyro.CFrame = CFrame.lookAt(torso.Position, currentHrp.Position)
        end)
    end
})

Tab8:AddButton({
    Name = "Retornar criança",
    Callback = function()
        DisconnectChildLoop()

        local ReplicatedStorage = game:GetService("ReplicatedStorage")
        pcall(function()
            ReplicatedStorage.RE:FindFirstChild("1Bab1yFollo1w"):FireServer("DeleteFollowCharacter")
        end)
        pcall(function()
            ReplicatedStorage.RE:FindFirstChild("1Bab1yFollo1w"):FireServer("CharacterFollowSpawnPlayer", "BabyBoy")
        end)
    end
})

--==============================================================
-- 🎮 SEÇÃO: CONTROLAR CRIANÇA (câmera + botões direcionais)
--==============================================================

-- Estado
local controllingChild   = false
local controlGui         = nil
local controlLoop        = nil
local savedCameraSubject = nil
local heldDirection      = nil -- "forward" | "backward" | "left" | "right" | nil

-- Configurações
local CHILD_SPEED  = 60   -- studs/s (fixo)
local childHeight  = 3    -- offset Y acima do chão
local HEIGHT_STEP  = 0.5  -- quanto +/− altera por clique

-- Raycast params reaproveitados
local rayParams = RaycastParams.new()
rayParams.FilterType = Enum.RaycastFilterType.Exclude
rayParams.IgnoreWater = true
-- ---------------------------------------------
-- Cria a UI de controle
-- ---------------------------------------------
local function CreateControlGUI()
    if controlGui then return controlGui end

    local CoreGui = game:GetService("CoreGui")

    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "ChildControllerUI"
    screenGui.IgnoreGuiInset = true
    screenGui.ResetOnSpawn = false
    screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    screenGui.DisplayOrder = 999
    screenGui.Parent = CoreGui

    -- Helper: cria um botão estilizado
    local function MakeButton(parent, name, symbol, size, position, color)
        local btn = Instance.new("TextButton")
        btn.Name = name
        btn.Size = size
        btn.Position = position
        btn.BackgroundColor3 = color or Color3.fromRGB(25, 25, 25)
        btn.BackgroundTransparency = 0.25
        btn.BorderSizePixel = 0
        btn.Text = symbol
        btn.TextColor3 = Color3.new(1, 1, 1)
        btn.Font = Enum.Font.GothamBold
        btn.TextSize = 26
        btn.AutoButtonColor = true
        btn.Parent = parent
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 12)

        local stroke = Instance.new("UIStroke", btn)
        stroke.Color = Color3.fromRGB(255, 255, 255)
        stroke.Transparency = 0.5
        stroke.Thickness = 2

        return btn
    end

    --=========================================================
    -- 🎮 Cruz direcional (canto inferior ESQUERDO)
    --=========================================================
    local dpadContainer = Instance.new("Frame")
    dpadContainer.Name = "DpadContainer"
    dpadContainer.Size = UDim2.new(0, 200, 0, 200)
    dpadContainer.Position = UDim2.new(0, 30, 1, -230) -- canto inferior esquerdo
    dpadContainer.BackgroundTransparency = 1
    dpadContainer.Parent = screenGui

    -- Conexões de segurar/soltar para os 4 botões direcionais
    local function ConnectDirectional(btn, dirKey)
        btn.MouseButton1Down:Connect(function()
            heldDirection = dirKey
        end)
        btn.MouseButton1Up:Connect(function()
            if heldDirection == dirKey then heldDirection = nil end
        end)
        btn.MouseLeave:Connect(function()
            if heldDirection == dirKey then heldDirection = nil end
        end)

        btn.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.Touch then
                heldDirection = dirKey
            end
        end)
        btn.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.Touch
            or input.UserInputType == Enum.UserInputType.MouseButton1 then
                if heldDirection == dirKey then heldDirection = nil end
            end
        end)
    end

    -- 4 botões na cruz (▲ ◀ ▶ ▼)
    local btnUp    = MakeButton(dpadContainer, "BtnUp",    "▲", UDim2.new(0, 60, 0, 60), UDim2.new(0.5, -30, 0, 0))
    local btnDown  = MakeButton(dpadContainer, "BtnDown",  "▼", UDim2.new(0, 60, 0, 60), UDim2.new(0.5, -30, 1, -60))
    local btnLeft  = MakeButton(dpadContainer, "BtnLeft",  "◀", UDim2.new(0, 60, 0, 60), UDim2.new(0, 0, 0.5, -30))
    local btnRight = MakeButton(dpadContainer, "BtnRight", "▶", UDim2.new(0, 60, 0, 60), UDim2.new(1, -60, 0.5, -30))

    ConnectDirectional(btnUp,    "forward")
    ConnectDirectional(btnDown,  "backward")
    ConnectDirectional(btnLeft,  "left")
    ConnectDirectional(btnRight, "right")

    --=========================================================
    -- ⬆⬇ Botões de altura (canto inferior DIREITO)
    --=========================================================
    local heightContainer = Instance.new("Frame")
    heightContainer.Name = "HeightContainer"
    heightContainer.Size = UDim2.new(0, 70, 0, 150)
    heightContainer.Position = UDim2.new(1, -100, 1, -180) -- canto inferior direito
    heightContainer.BackgroundTransparency = 1
    heightContainer.Parent = screenGui

    local btnHeightUp   = MakeButton(heightContainer, "BtnHeightUp",   "+", UDim2.new(0, 70, 0, 70), UDim2.new(0, 0, 0, 0),   Color3.fromRGB(30, 90, 30))
    local btnHeightDown = MakeButton(heightContainer, "BtnHeightDown", "−", UDim2.new(0, 70, 0, 70), UDim2.new(0, 0, 0, 80),  Color3.fromRGB(90, 30, 30))

    -- Ajuste em 1 clique = ±0.5 (com pequeno feedback visual)
    local function AdjustHeight(delta)
        childHeight = childHeight + delta
        if childHeight < 0 then childHeight = 0 end -- não deixa afundar abaixo do chão
    end

    btnHeightUp.MouseButton1Click:Connect(function()
        AdjustHeight(HEIGHT_STEP)
    end)
    btnHeightDown.MouseButton1Click:Connect(function()
        AdjustHeight(-HEIGHT_STEP)
    end)

    -- Suporte Touch
    btnHeightUp.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch then
            AdjustHeight(HEIGHT_STEP)
        end
    end)
    btnHeightDown.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch then
            AdjustHeight(-HEIGHT_STEP)
        end
    end)

    controlGui = screenGui
    return screenGui
end

local function DestroyControlGUI()
    if controlGui then
        controlGui:Destroy()
        controlGui = nil
    end
end

-- ---------------------------------------------
-- Loop de controle
-- ---------------------------------------------
local function StartControlLoop()
    if controlLoop then controlLoop:Disconnect() end

    controlLoop = RunService.Heartbeat:Connect(function(dt)
        if not controllingChild then return end

        -- Criança atual
        local folder = workspace:FindFirstChild(game.Players.LocalPlayer.Name)
        local child  = folder and folder:FindFirstChild("FollowCharacter")
        if not child then return end

        local torso = child:FindFirstChild("Torso")
        if not (torso and torso:FindFirstChild("BodyPosition") and torso:FindFirstChild("BodyGyro")) then
            return
        end

        local bp = torso.BodyPosition
        local bg = torso.BodyGyro

        local currentPos = torso.Position

        -- ============================================================
        -- Direção do movimento (se houver botão pressionado)
        -- ============================================================
        local moveDir = Vector3.zero

        if heldDirection then
            local camCF    = workspace.CurrentCamera.CFrame
            local camLook  = camCF.LookVector
            local camRight = camCF.RightVector

            local forward = Vector3.new(camLook.X, 0, camLook.Z)
            if forward.Magnitude < 0.01 then forward = Vector3.new(0, 0, -1) end
            forward = forward.Unit

            local right = Vector3.new(camRight.X, 0, camRight.Z)
            if right.Magnitude < 0.01 then right = Vector3.new(1, 0, 0) end
            right = right.Unit

            if heldDirection == "forward"        then moveDir = forward
            elseif heldDirection == "backward"   then moveDir = -forward
            elseif heldDirection == "left"       then moveDir = -right
            elseif heldDirection == "right"      then moveDir = right
            end
        end

        -- ============================================================
        -- Nova posição horizontal
        -- ============================================================
        local horizontalPos = currentPos + moveDir * CHILD_SPEED * dt

        -- ============================================================
        -- Raycast pro chão + altura
        -- ============================================================
        rayParams.FilterDescendantsInstances = { child }

        local origin = Vector3.new(horizontalPos.X, currentPos.Y + 100, horizontalPos.Z)
        local result = workspace:Raycast(origin, Vector3.new(0, -500, 0), rayParams)

        local groundY = result and result.Position.Y or currentPos.Y
        local finalY  = groundY + childHeight

        local newPos = Vector3.new(horizontalPos.X, finalY, horizontalPos.Z)

        bp.Position = newPos

        -- Vira a criança pra direção do movimento
        if moveDir.Magnitude > 0.05 then
            bg.CFrame = CFrame.lookAt(newPos, newPos + moveDir)
        end
    end)
end

local function StopControlLoop()
    if controlLoop then
        controlLoop:Disconnect()
        controlLoop = nil
    end
end

-- ---------------------------------------------
-- Toggle principal
-- ---------------------------------------------
Tab8:AddToggle({
    Name = "Controlar Criança",
    Description = "",
    Default = false,
    Callback = function(Value)
        if Value then
            local followCharacter = GetOrSpawnChild()
            if not followCharacter then
                warn("Não foi possível spawnar a criança.")
                return
            end

            DisconnectChildLoop()

            local localFolder = workspace:FindFirstChild(game.Players.LocalPlayer.Name)
            if localFolder and followCharacter.Parent ~= localFolder then
                followCharacter.Parent = localFolder
            end

            controllingChild = true
            heldDirection    = nil

            local cam = workspace.CurrentCamera
            savedCameraSubject = cam.CameraSubject

            local targetTorso = followCharacter:FindFirstChild("Torso")
            if targetTorso then
                cam.CameraSubject = targetTorso
            end
            game.Players.LocalPlayer.CameraMode = Enum.CameraMode.Classic

            CreateControlGUI()
            StartControlLoop()
        else
            controllingChild = false
            heldDirection    = nil

            local cam = workspace.CurrentCamera
            local myChar = game.Players.LocalPlayer.Character
            local myHum  = myChar and myChar:FindFirstChildOfClass("Humanoid")

            if myHum then
                cam.CameraSubject = myHum
            elseif savedCameraSubject then
                cam.CameraSubject = savedCameraSubject
            end

            DestroyControlGUI()
            StopControlLoop()
        end
    end
})

Tab8:AddSection({ Name = "Spawn Bombas", Icon = "rbxassetid://" })

local Players = game:GetService("Players")
local Player = Players.LocalPlayer
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local WorkspaceService = game:GetService("Workspace")


local BombAmount = 5 
local ColetandoBombas = false -- Controla se o loop de coleta deve rodar ou parar


local BlowBombsServer = nil
pcall(function()
    local SettingsModule = require(Player:WaitForChild("PlayerGui"):WaitForChild("Player8Handler"):WaitForChild("Game8Settings"))
    BlowBombsServer = SettingsModule.BlowBombsServer
end)

local BombFolder = nil
pcall(function()
    BombFolder = WorkspaceService.WorkspaceCom["001_CriminalWeapons"].GiveTools
end)


Tab8:AddTextBox({
    Name = "Quantidade De Bombas",
    Default = "5",
    PlaceholderText = "Digite um numero...",
    ClearTextOnFocus = false,
    Callback = function(value)
        local num = tonumber(value)
        if num and num > 0 then
            BombAmount = num
        else
            BombAmount = 5 -- Valor padrao caso o texto digitado seja inválido
        end
    end
})


local function getBombCount()
    local cnt = 0
    if Player:FindFirstChild("Backpack") then
        for _, t in ipairs(Player.Backpack:GetChildren()) do
            if t:IsA("Tool") and t.Name:lower():find("bomb") then
                cnt = cnt + 1
            end
        end
    end
    if Player.Character then
        for _, t in ipairs(Player.Character:GetChildren()) do
            if t:IsA("Tool") and t.Name:lower():find("bomb") then
                cnt = cnt + 1
            end
        end
    end
    return cnt
end


Tab8:AddButton({
    Name = "Pega Bombas",
    Callback = function()
        if ColetandoBombas then 
            print("Já existe uma coleta em andamento!")
            return 
        end
        
        ColetandoBombas = true
        
        task.spawn(function()
            local Character = Player.Character
            if not Character then
                print("Character não encontrado!")
                ColetandoBombas = false
                return
            end
            
            local RootPart = Character:WaitForChild("HumanoidRootPart", 5)
            if not RootPart then
                print("HumanoidRootPart não encontrado!")
                ColetandoBombas = false
                return
            end
            
            local origin = RootPart.CFrame
            local attempts = 0
            local collected = getBombCount()

            MyLibrary:Notify({
                Title = "Coleta",
                Message = "Iniciando coleta automatizada...",
                Duration = 2
            })

            -- Loop de repetição principal
            while ColetandoBombas and collected < BombAmount and attempts < 150 do
                attempts = attempts + 1
                
                -- Busca a bomba dinamicamente a cada loop para evitar referências nulas (nil)
                local AlvoBomba = nil
                
                -- 1ª Tentativa: Procura na pasta oficial que você informou
                if BombFolder then
                    AlvoBomba = BombFolder:FindFirstChild("Bomb") or BombFolder:FindFirstChildWhichIsA("BasePart")
                end
                
                -- 2ª Tentativa: Se não achou na pasta, escaneia o workspace por ClickDetectors de bomba
                if not AlvoBomba then
                    for _, v in ipairs(workspace:GetDescendants()) do
                        if v:IsA("ClickDetector") and v.Parent and v.Parent.Name:lower():find("bomb") then
                            AlvoBomba = v.Parent
                            break
                        end
                    end
                end

                -- Se encontrou a bomba e o ClickDetector, executa a aproximação e clique
                if AlvoBomba and AlvoBomba:FindFirstChild("ClickDetector") and RootPart then
                    pcall(function()
                        -- Teleporta ligeiramente acima do item
                        RootPart.CFrame = AlvoBomba.CFrame * CFrame.new(0, 1.8, 0)
                        task.wait(0.02)
                        fireclickdetector(AlvoBomba.ClickDetector, 2)
                    end)
                else
                    -- Se não encontrou nenhuma bomba no mapa inteiro, avisa no console
                    print("Procurando bomba no mapa... Nenhuma encontrada nesta tentativa (" .. tostring(attempts) .. ")")
                end

                task.wait(0.05) -- Delay seguro para o Roblox registrar o clique
                collected = getBombCount()
            end
            
            -- Retorna à posição original de forma segura
            pcall(function() 
                RootPart.CFrame = origin 
            end)
            
            -- Verificação final de estoque
            if ColetandoBombas then
                if collected >= BombAmount then
                    MyLibrary:Notify({
                        Title = "Sucesso",
                        Message = "Total de " .. tostring(collected) .. " bombas coletadas!",
                        Duration = 3
                    })
                else
                    MyLibrary:Notify({
                        Title = "Aviso",
                        Message = "A coleta encerrou. Total obtido: " .. tostring(collected) .. "/" .. tostring(BombAmount),
                        Duration = 4
                    })
                end
            end
            
            ColetandoBombas = false
        end)
    end
})




Tab8:AddButton({
    Name = "Parar de Pega Bombas",
    Callback = function()
        if ColetandoBombas then
            ColetandoBombas = false -- Altera a flag para fechar o loop do botão acima imediatamente
            MyLibrary:Notify({
                Title = "Interrompido",
                Message = "Cancelando coleta e retornando à posição...",
                Duration = 3
            })
        else
            MyLibrary:Notify({
                Title = "Info",
                Message = "Você não está coletando bombas no momento.",
                Duration = 2
            })
        end
    end
})


Tab8:AddButton({
    Name = "Spawn Bombas",
    Callback = function()
        task.spawn(function()
            local Character = Player.Character or Player.CharacterAdded:Wait()
            local RootPart = Character:WaitForChild("HumanoidRootPart")
            
            local ferramentas = {}
            
            if Player:FindFirstChild("Backpack") then
                for _, t in ipairs(Player.Backpack:GetChildren()) do
                    if t:IsA("Tool") and t.Name:lower():find("bomb") then
                        table.insert(ferramentas, t)
                    end
                end
            end

            for _, t in ipairs(Character:GetChildren()) do
                if t:IsA("Tool") and t.Name:lower():find("bomb") then
                    table.insert(ferramentas, t)
                end
            end

            if #ferramentas == 0 then
                MyLibrary:Notify({
                    Title = "Erro",
                    Message = "Nenhuma bomba encontrada no seu inventário!",
                    Duration = 3
                })
                return
            end

            for _, bomb in ipairs(ferramentas) do
                task.spawn(function()
                    pcall(function()
                        local mouseLoc = bomb:FindFirstChild("MouseLoc")
                        local mouseLocCone = bomb:FindFirstChild("MouseLocCone")

                        if mouseLoc then
                            mouseLoc.OnClientInvoke = function()
                                return RootPart.Position + Vector3.new(0, 4, 0)
                            end
                        end

                        if mouseLocCone then
                            mouseLocCone.OnClientInvoke = function()
                                return RootPart
                            end
                        end

                        if bomb.Parent ~= Character then
                            bomb.Parent = Character
                        end
                        bomb:Activate()
                    end)
                end)
            end
        end)
    end
})


Tab8:AddButton({
    Name = "Ativa Bombas",
    Callback = function()
        if BlowBombsServer and BlowBombsServer:IsA("RemoteEvent") then
            pcall(function()
                BlowBombsServer:FireServer("Bomb" .. Player.Name)
                MyLibrary:Notify({
                    Title = "Detonação",
                    Message = "Sinal enviado para explodir as bombas!",
                    Duration = 3
                })
            end)
        else
            pcall(function()
                ReplicatedStorage.RE["1Blo1wBomb1sServe1r"]:FireServer("Bomb" .. Player.Name)
                MyLibrary:Notify({
                    Title = "Detonação",
                    Message = "Sinal alternativo enviado!",
                    Duration = 3
                })
            end)
        end
    end
})


local LoopSpamBomba = false

Tab8:AddToggle({
    Name = "Auto Spawn e Ativar Bombas",
    Default = false,
    Callback = function(state)
        LoopSpamBomba = state
        
        if LoopSpamBomba then
            task.spawn(function()
                MyLibrary:Notify({
                    Title = "Auto Spam",
                    Message = "Loop de bombas ativado!",
                    Duration = 2
                })
                
                -- Loop principal enquanto o Toggle estiver ligado
                while LoopSpamBomba do
                    local Character = Player.Character
                    local RootPart = Character and Character:FindFirstChild("HumanoidRootPart")
                    
                    if Character and RootPart then
                        local ferramentas = {}
                        
                        -- 1. Coleta todas as bombas do inventário
                        if Player:FindFirstChild("Backpack") then
                            for _, t in ipairs(Player.Backpack:GetChildren()) do
                                if t:IsA("Tool") and t.Name:lower():find("bomb") then
                                    table.insert(ferramentas, t)
                                end
                            end
                        end
                        for _, t in ipairs(Character:GetChildren()) do
                            if t:IsA("Tool") and t.Name:lower():find("bomb") then
                                table.insert(ferramentas, t)
                            end
                        end

                        -- 2. Se houver bombas, inicia o processo de descarregar
                        if #ferramentas > 0 then
                            -- Move todas as bombas para o personagem imediatamente
                            for _, bomb in ipairs(ferramentas) do
                                pcall(function()
                                    local mouseLoc = bomb:FindFirstChild("MouseLoc")
                                    local mouseLocCone = bomb:FindFirstChild("MouseLocCone")

                                    if mouseLoc then
                                        mouseLoc.OnClientInvoke = function()
                                            return RootPart.Position + Vector3.new(0, 4, 0)
                                        end
                                    end
                                    if mouseLocCone then
                                        mouseLocCone.OnClientInvoke = function()
                                            return RootPart
                                        end
                                    end

                                    if bomb.Parent ~= Character then
                                        bomb.Parent = Character
                                    end
                                end)
                            end
                            
                            -- PAUSA CRÍTICA: Dá tempo (0.03s) para o Roblox reconhecer as bombas nas suas mãos
                            task.wait(0.03)

                            -- Ativa todas que foram equipadas
                            for _, bomb in ipairs(ferramentas) do
                                pcall(function()
                                    bomb:Activate()
                                end)
                            end

                            -- SEGUNDA PAUSA CRÍTICA: Dá tempo para as bombas irem para a cabeça antes do "Boom"
                            task.wait(0.05)
                            
                            -- 3. Detonação remota
                            if BlowBombsServer and BlowBombsServer:IsA("RemoteEvent") then
                                pcall(function()
                                    BlowBombsServer:FireServer("Bomb" .. Player.Name)
                                end)
                            else
                                pcall(function()
                                    ReplicatedStorage.RE["1Blo1wBomb1sServe1r"]:FireServer("Bomb" .. Player.Name)
                                end)
                            end
                        end
                    end
                    
                    -- Pequena espera de 0.1 segundos antes de repetir todo o ciclo novamente
                    task.wait(0.1) 
                end
                
                MyLibrary:Notify({
                    Title = "Auto Spam",
                    Message = "Loop de bombas desativado.",
                    Duration = 2
                })
            end)
        end
    end
})

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

-- ================= CONFIG =================
local auraDistance = 6
local auraSpeed = 4
local auraHeight = -3
local auraEnabled = false        -- Orbita Você
local auraTargetEnabled = false  -- Orbita Alvo
local orbitStaticEnabled = false -- Órbita Posição Atual
local staticPosition = nil
local staticYaw = 0

local currentShape = "Circulo"
local currentMovement = "Em fila"
local currentEffect = "Nenhum"
local currentPlane = "Horizontal (chao)"

local EFFECT_INTENSITY = 3 -- força fixa dos efeitos

local PLANES = {
    ["Horizontal (chao)"] = { tilt = 0, yaw = 0 },
    ["Vertical (frente)"] = { tilt = 90, yaw = 0 },
    ["Vertical (lado)"] = { tilt = 90, yaw = 90 },
}

-- ================= INTERFACE (Tab) =================
Tab8:AddSection({ Name = "Orbita Props", Icon = "rbxassetid://" })

Tab8:AddButton({
    Name = "Pega a Caixa de Props",
    Callback = function()
        pcall(function()
            game:GetService("ReplicatedStorage").RE:FindFirstChild("1Too1l"):InvokeServer("PickingTools", "PropMaker")
        end)
    end
})

Tab8:AddDropdown({
    Name = "Formas",
    Default = "Circulo",
    Multi = false,
    Options = { "Circulo", "Quadrado", "Triangulo" },
    Callback = function(v) currentShape = tostring(v) end
})

Tab8:AddDropdown({
    Name = "Plano da orbita",
    Default = "Horizontal (chao)",
    Multi = false,
    Options = { "Horizontal (chao)", "Vertical (frente)", "Vertical (lado)" },
    Callback = function(v) currentPlane = tostring(v) end
})

Tab8:AddDropdown({
    Name = "Movimentos",
    Default = "Em fila",
    Multi = false,
    Options = {
        "Em fila",
        "Para fora",
        "Para dentro",
        "Alinhado na borda",
        "De cabeça para baixo",
        "De cabeça para baixo para dentro",
        "De cabeça para baixo para fora",
        "Deitado",
        "Deitado para dentro",
        "Deitado para fora",
        "Girando",
        "Balancando",
    },
    Callback = function(v) currentMovement = tostring(v) end
})

Tab8:AddDropdown({
    Name = "Efeito",
    Default = "Nenhum",
    Multi = false,
    Options = { "Nenhum", "Onda", "Pulsar", "Espiral", "Tornado" },
    Callback = function(v) currentEffect = tostring(v) end
})

Tab8:AddSlider({
    Name = "Distância", Min = 1, Max = 100, Default = 6, Increase = 0.5,
    Callback = function(v) auraDistance = v end
})

Tab8:AddSlider({
    Name = "Velocidade", Min = 1, Max = 20, Default = 4, Increase = 1,
    Callback = function(v) auraSpeed = v end
})

Tab8:AddSlider({
    Name = "Altura", Min = -3, Max = 100, Default = -3, Increase = 0.5,
    Callback = function(v) auraHeight = v end
})

Tab8:AddToggle({
    Name = "Órbita Posição Atual",
    Default = false,
    Callback = function(v)
        orbitStaticEnabled = v
        if v then
            local char = LocalPlayer.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            if hrp then
                staticPosition = hrp.Position
                local l = hrp.CFrame.LookVector
                staticYaw = math.atan2(-l.X, -l.Z)
            else
                staticPosition = Vector3.new(0, 0, 0)
                staticYaw = 0
            end
        else
            staticPosition = nil
        end
    end
})

Tab8:AddToggle({
    Name = "Orbita Você",
    Default = false,
    Callback = function(v) auraEnabled = v end
})

Tab8:AddToggle({
    Name = "Orbita Alvo",
    Default = false,
    Callback = function(v) auraTargetEnabled = v end
})

-- ================= FORMAS (pontos igualmente espaçados no perímetro) =================
local TWO_PI = math.pi * 2

local SHAPE_DEFS = {
    Circulo   = { kind = "circle" },
    Triangulo = { kind = "poly", sides = 3, rot = -math.pi / 2 },
    Quadrado  = { kind = "poly", sides = 4, rot = math.pi / 4 },
}

local vertCache = {}
local function getVerts(name)
    if vertCache[name] then return vertCache[name] end
    local def = SHAPE_DEFS[name]
    local verts = {}
    for k = 0, def.sides - 1 do
        local a = def.rot + TWO_PI * k / def.sides
        verts[#verts + 1] = { math.cos(a), math.sin(a) }
    end
    vertCache[name] = verts
    return verts
end

-- u em [0,1): devolve x, z (raio 1) e a tangente (tx, tz) unitária
local function shapePoint(name, u)
    local def = SHAPE_DEFS[name] or SHAPE_DEFS.Circulo
    if def.kind == "circle" then
        local a = TWO_PI * u
        return math.cos(a), math.sin(a), -math.sin(a), math.cos(a)
    end
    local verts = getVerts(name)
    local E = #verts
    local s = u * E
    local k = math.floor(s)
    local f = s - k
    local A = verts[k + 1]
    local B = verts[(k + 1) % E + 1]
    local tx, tz = B[1] - A[1], B[2] - A[2]
    local len = math.sqrt(tx * tx + tz * tz)
    if len > 0 then tx, tz = tx / len, tz / len end
    return A[1] + (B[1] - A[1]) * f, A[2] + (B[2] - A[2]) * f, tx, tz
end

-- ================= LISTA DE PROPS (cache) =================
local myProps = {}
local lastScan = 0
local busy = setmetatable({}, { __mode = "k" })
local rtt = 0.1 -- latência média medida (segundos)

-- Remote global que substitui o antigo SetCurrentCFrame por prop.
-- Formato da chamada:
--   PropEditable_Request:InvokeServer("SetCurrentCFrame", propModel, cf)
local propRemote = game:GetService("ReplicatedStorage")
    :WaitForChild("Remotes")
    :WaitForChild("PropEditable_Request")

local function scanProps()
    local list = {}
    local root = workspace:FindFirstChild("WorkspaceCom") or workspace
    local agName = "PropsAg_" .. LocalPlayer.Name
    local propName = "Prop" .. LocalPlayer.Name
    for _, d in ipairs(root:GetDescendants()) do
        -- Antes exigia d:FindFirstChild("SetCurrentCFrame").
        -- Agora o remote é global, então filtramos só pelo Model + nome.
        if d:IsA("Model")
            and (d.Name == agName or d.Name:find(propName, 1, true)) then
            list[#list + 1] = d
        end
    end
    myProps = list
end

-- ================= ORIENTAÇÃO =================
local function yawOf(hrp)
    local l = hrp.CFrame.LookVector
    return math.atan2(-l.X, -l.Z)
end

local function orient(flags, p, outward, tangent, N, R0, spin, index)
    local cf
    if flags.fora then
        cf = CFrame.lookAt(p, p + outward, N)
    elseif flags.dentro then
        cf = CFrame.lookAt(p, p - outward, N)
    elseif flags.borda then
        cf = CFrame.lookAt(p, p + tangent, N)
    else
        cf = CFrame.new(p) * R0
    end

    if flags.baixo then
        cf = cf * CFrame.Angles(0, 0, math.pi)
    elseif flags.deitado then
        cf = cf * CFrame.Angles(math.pi / 2, 0, 0)
    end

    if flags.girando then
        cf = cf * CFrame.Angles(0, spin, 0)
    elseif flags.balanco then
        cf = cf * CFrame.Angles(math.sin(spin * 0.75 + index) * 0.6, 0, 0)
    end
    return cf
end

-- ================= LOOP PRINCIPAL =================
if getgenv and getgenv().__OrbitPropsConn then
    pcall(function() getgenv().__OrbitPropsConn:Disconnect() end)
end

local angle = 0

local conn = RunService.Heartbeat:Connect(function(dt)
    if not auraEnabled and not auraTargetEnabled and not orbitStaticEnabled then return end

    if os.clock() - lastScan > 0.75 then
        lastScan = os.clock()
        scanProps()
    end

    local total = #myProps
    if total == 0 then return end

    local myChar = LocalPlayer.Character
    local myHrp = myChar and myChar:FindFirstChild("HumanoidRootPart")

    local targetPlayerObj = selectedPlayerOutros and Players:FindFirstChild(selectedPlayerOutros)
    local targetChar = targetPlayerObj and targetPlayerObj.Character
    local targetHrp = targetChar and targetChar:FindFirstChild("HumanoidRootPart")

    -- grupos: cada prop com seu centro e yaw de referência
    local groups = {}
    local minTotal = math.huge
    local function addGroup(props, center, yaw)
        minTotal = math.min(minTotal, #props)
        for i, prop in ipairs(props) do
            groups[#groups + 1] = { prop = prop, center = center, yaw = yaw, index = i, total = #props }
        end
    end

    local useMe = auraEnabled and myHrp
    local useTarget = auraTargetEnabled and targetHrp

    if orbitStaticEnabled and staticPosition then
        addGroup(myProps, staticPosition, staticYaw)
    elseif useMe and useTarget then
        local half = math.ceil(total / 2)
        local a, b = {}, {}
        for i, p in ipairs(myProps) do
            if i <= half then a[#a + 1] = p else b[#b + 1] = p end
        end
        addGroup(a, myHrp.Position, yawOf(myHrp))
        if #b > 0 then addGroup(b, targetHrp.Position, yawOf(targetHrp)) end
    elseif useTarget then
        addGroup(myProps, targetHrp.Position, yawOf(targetHrp))
    elseif useMe then
        addGroup(myProps, myHrp.Position, yawOf(myHrp))
    end

    if #groups == 0 then return end

    -- Velocidade limitada pela latência: o passo por atualização nunca passa
    -- de 45% do espaço entre props vizinhos (evita o efeito de ir e voltar)
    local maxStep = math.min(0.3, (TWO_PI / math.max(minTotal, 1)) * 0.45)
    local effSpeed = math.min(auraSpeed, maxStep / math.max(rtt, 0.03))
    angle += dt * effSpeed

    -- flags do movimento
    local m = currentMovement:lower()
    local flags = {
        fora = m:find("fora", 1, true), dentro = m:find("dentro", 1, true),
        borda = m:find("borda", 1, true), baixo = m:find("baixo", 1, true),
        deitado = m:find("deitado", 1, true), girando = m:find("girando", 1, true),
        balanco = m:find("balancando", 1, true),
    }

    local plane = PLANES[currentPlane] or PLANES["Horizontal (chao)"]
    local tilt = math.rad(plane.tilt)
    local planeYaw = math.rad(plane.yaw)
    local I = EFFECT_INTENSITY

    for _, g in ipairs(groups) do
        local prop = g.prop
        -- Antes: local remote = prop.Parent and prop:FindFirstChild("SetCurrentCFrame")
        -- Agora: remote global + checa se o prop ainda existe
        if propRemote and prop.Parent and not busy[prop] then
            local n, i = g.total, g.index

            local frame = CFrame.Angles(0, g.yaw, 0)
            local planeRot = frame * CFrame.Angles(0, planeYaw, 0) * CFrame.Angles(tilt, 0, 0)
            local N = planeRot.UpVector

            -- ponto igualmente espaçado no perímetro da forma
            local u = ((i - 1) / n + angle / TWO_PI) % 1
            local ux, uz, tx, tz = shapePoint(currentShape, u)

            -- efeitos
            local R = auraDistance
            local lift = Vector3.zero
            if currentEffect == "Pulsar" then
                R = math.max(0.5, R + math.sin(angle * 0.5) * I)
            elseif currentEffect == "Tornado" then
                R = math.max(0.5, R * (0.25 + 0.75 * ((i - 1) / math.max(n - 1, 1))))
                lift = N * ((i - 1) * I * 0.3)
            elseif currentEffect == "Onda" then
                lift = N * (math.sin(u * TWO_PI * 3 + angle * 0.5) * I)
            elseif currentEffect == "Espiral" then
                lift = N * ((i - 1) * I * 0.3)
            end

            local center = g.center + Vector3.new(0, auraHeight, 0)
            local pos = center + planeRot:VectorToWorldSpace(Vector3.new(ux * R, 0, uz * R)) + lift

            local outward = planeRot:VectorToWorldSpace(Vector3.new(ux, 0, uz))
            if outward.Magnitude < 1e-4 then outward = planeRot.RightVector else outward = outward.Unit end
            local tangent = planeRot:VectorToWorldSpace(Vector3.new(tx, 0, tz))
            if tangent.Magnitude < 1e-4 then tangent = planeRot.RightVector else tangent = tangent.Unit end

            local cf = orient(flags, pos, outward, tangent, N, frame, angle, i)

            busy[prop] = true
            task.spawn(function()
                local t0 = os.clock()
                -- Antes: remote:InvokeServer(cf)
                -- Agora: PropEditable_Request:InvokeServer("SetCurrentCFrame", prop, cf)
                pcall(function()
                    propRemote:InvokeServer("SetCurrentCFrame", prop, cf)
                end)
                rtt = rtt * 0.85 + (os.clock() - t0) * 0.15
                busy[prop] = false
            end)
        end
    end
end)

if getgenv then getgenv().__OrbitPropsConn = conn end

Tab8:AddSection({ "Salvar Props" })

-- ==========================================
-- SAGAZx PROP BUILDER (REDZ LIB)
-- ==========================================
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")
local StarterGui = game:GetService("StarterGui")

local player = Players.LocalPlayer
local playerName = player.Name
local FILE_NAME = "SAGAZxProps.json"
local PROP_MODEL = "Prop" .. playerName
local PROP_AG = "PropsAg_" .. playerName
local PLACEHOLDER = "Nenhuma construção"

local function notify(title, msg)
    local ok = pcall(function()
        MyLibrary:Notify({ Title = title, Message = msg, Duration = 3 })
    end)
    if not ok then
        pcall(function()
            StarterGui:SetCore("SendNotification", { Title = title, Text = msg, Duration = 4 })
        end)
    end
end

-- ==========================================
-- DADOS
-- ==========================================
local categoriasMap = {}
pcall(function()
    local propsModule = require(ReplicatedStorage.Modules.Client.UI.LoadableEntries.Props)
    for _, entry in pairs(propsModule.Entries) do
        if not entry.IsCategory then
            local cat = entry.Category or entry.CategoryName or entry.Type or entry.SubCategory
            if cat then categoriasMap[entry.Name] = tostring(cat) end
        end
    end
end)

local rootWorkspace = Workspace:FindFirstChild("WorkspaceCom") or Workspace
local savedBuilds = {}

local function loadJSON()
    if isfile and isfile(FILE_NAME) then
        local ok, content = pcall(readfile, FILE_NAME)
        if ok and content then
            local ok2, data = pcall(HttpService.JSONDecode, HttpService, content)
            if ok2 and type(data) == "table" then savedBuilds = data end
        end
    end
end

local function saveJSON()
    local ok, err = pcall(function()
        writefile(FILE_NAME, HttpService:JSONEncode(savedBuilds))
    end)
    if not ok then warn("[Save] Erro ao gravar:", err) end
end

local function readId(inst)
    local id = inst:GetAttribute("id")
    if id ~= nil then return tostring(id) end
    for k, v in pairs(inst:GetAttributes()) do
        local l = k:lower()
        if l:match("id") or l:match("prop") then return tostring(v) end
    end
end

-- COR: lê a cor atual do prop (atributo CurrentColor ou cor da primeira parte)
local function getColorOf(inst)
    local attr = inst:GetAttribute("CurrentColor")
    if typeof(attr) == "Color3" then return attr end
    if type(attr) == "string" then
        local nums = {}
        for n in attr:gmatch("[-+]?[%d%.]+") do nums[#nums + 1] = tonumber(n) end
        if #nums >= 3 then
            if nums[1] > 1 or nums[2] > 1 or nums[3] > 1 then
                return Color3.fromRGB(nums[1], nums[2], nums[3])
            end
            return Color3.new(nums[1], nums[2], nums[3])
        end
    end
    local part = inst:FindFirstChildWhichIsA("BasePart", true)
    return part and part.Color or nil
end

local function round4(n) return math.floor(n * 10000 + 0.5) / 10000 end

-- remote novo para mover os props
local function setPropCF(prop, cf)
    local remotes = ReplicatedStorage:FindFirstChild("Remotes")
    local remote = remotes and remotes:FindFirstChild("PropEditable_Request")
    if not remote then return false end
    return pcall(function()
        remote:InvokeServer("SetCurrentCFrame", prop, cf)
    end)
end

-- COR: aplica a cor no prop (remote novo, ou o SetColor do jogo)
local function paintProp(prop, color)
    local remotes = ReplicatedStorage:FindFirstChild("Remotes")
    local remote = remotes and remotes:FindFirstChild("PropEditable_Request")
    if remote then
        local ok = pcall(function()
            remote:InvokeServer("ChangePropColor", prop, color)
        end)
        if ok then return true end
    end

    local pg = player:FindFirstChild("PlayerGui")
    local handler = pg and pg:FindFirstChild("NoResetGUIHandler")
    local picker = handler and handler:FindFirstChild("PropColorPicker")
    local setColor = picker and picker:FindFirstChild("SetColor")
    if setColor then
        pcall(function() setColor:FireServer(color, false) end)
        return true
    end
    return false
end

local function getCurrentProps()
    local list, accepted, skipped = {}, {}, 0

    for _, inst in ipairs(rootWorkspace:GetDescendants()) do
        if inst:IsA("Model") and (inst.Name == PROP_MODEL or inst.Name == PROP_AG) then
            -- ignora modelos aninhados dentro de outro prop já aceito
            local nested = false
            local p = inst.Parent
            while p do
                if accepted[p] then nested = true break end
                p = p.Parent
            end

            if not nested then
                local id = readId(inst)
                if id then
                    accepted[inst] = true
                    local pivot = inst:GetPivot()
                    local rx, ry, rz = pivot:ToEulerAnglesXYZ()

                    local scale = 1
                    local ok, s = pcall(function() return inst:GetScale() end)
                    if ok and type(s) == "number" then scale = s end

                    -- COR: salva como {R, G, B} de 0 a 1
                    local color
                    local c = getColorOf(inst)
                    if c then
                        color = { R = round4(c.R), G = round4(c.G), B = round4(c.B) }
                    end

                    table.insert(list, {
                        id = id,
                        category = categoriasMap[id] or "Desconhecida",
                        pos = { X = pivot.Position.X, Y = pivot.Position.Y, Z = pivot.Position.Z },
                        rot = { X = math.deg(rx), Y = math.deg(ry), Z = math.deg(rz) },
                        scale = scale,
                        color = color,
                    })
                else
                    skipped += 1
                end
            end
        end
    end

    if skipped > 0 then warn("[Save] " .. skipped .. " prop(s) sem id foram ignorados") end
    return list
end

-- ==========================================
-- CARREGAMENTO
-- ==========================================
local loading = false

local function getRemote(name)
    local re = ReplicatedStorage:FindFirstChild("RE")
    return re and re:FindFirstChild(name)
end

local function raycastFilter(char)
    local filter = { char }
    if rootWorkspace ~= Workspace then table.insert(filter, rootWorkspace) end
    return filter
end

-- devolve a parte do chão e a posição embaixo de um ponto
local function groundAt(point, char)
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = raycastFilter(char)
    local hit = Workspace:Raycast(point + Vector3.new(0, 10, 0), Vector3.new(0, -60, 0), params)
    if hit then return hit.Instance, hit.Position end
    return Workspace.Terrain, point
end

local function flatLook(hrp)
    local look = hrp.CFrame.LookVector
    local flat = Vector3.new(look.X, 0, look.Z)
    return flat.Magnitude > 0.001 and flat.Unit or Vector3.new(0, 0, -1)
end

-- calcula os CFrames finais (original ou na frente do player)
local function buildCFrames(data, inFront, char, hrp)
    local cfs = {}
    for i, p in ipairs(data) do
        cfs[i] = CFrame.new(p.pos.X, p.pos.Y, p.pos.Z)
            * CFrame.Angles(math.rad(p.rot.X), math.rad(p.rot.Y), math.rad(p.rot.Z))
    end
    if not inFront then return cfs end

    local sx, sz, minY = 0, 0, math.huge
    for _, cf in ipairs(cfs) do
        sx += cf.Position.X
        sz += cf.Position.Z
        minY = math.min(minY, cf.Position.Y)
    end
    local cx, cz = sx / #cfs, sz / #cfs

    local target = hrp.Position + flatLook(hrp) * 12
    local _, groundPos = groundAt(target, char)
    local offset = Vector3.new(target.X - cx, groundPos.Y - minY, target.Z - cz)

    for i, cf in ipairs(cfs) do cfs[i] = cf + offset end
    return cfs
end

-- spawna 1 prop e devolve a instância criada
local function spawnAndCapture(tool, char, hrp)
    local make = tool:FindFirstChild("Tool_PropMake") or tool:WaitForChild("Tool_PropMake", 3)
    if not make then
        warn("[Load] Tool_PropMake não encontrado")
        return nil
    end

    local nearPoint = hrp.Position + flatLook(hrp) * 6
    local groundPart, groundPos = groundAt(nearPoint, char)

    local captured
    local conn = rootWorkspace.DescendantAdded:Connect(function(d)
        if not captured and (d.Name == PROP_AG or d.Name == PROP_MODEL) then
            captured = d
        end
    end)

    pcall(function() make:FireServer(groundPart, groundPos) end)

    local t = 0
    while not captured and t < 4 do
        task.wait(0.1)
        t += 0.1
    end
    conn:Disconnect()
    return captured
end

local function loadBuild(buildName, inFront, clearProps)
    if loading then return end
    local data = savedBuilds[buildName]
    if type(data) ~= "table" or #data == 0 then
        return notify("Erro", "Construção vazia ou inválida.")
    end
    loading = true

    local okRun, err = pcall(function()
        local char = player.Character or player.CharacterAdded:Wait()
        local hrp = char:WaitForChild("HumanoidRootPart")
        local humanoid = char:WaitForChild("Humanoid")
        local backpack = player:WaitForChild("Backpack")

        -- 1. Pega a tool (só se não tiver) e equipa
        local function findTool()
            return char:FindFirstChild("PropMaker") or backpack:FindFirstChild("PropMaker")
        end

        local tool = findTool()
        if not tool then
            local toolRemote = getRemote("1Too1l")
            if toolRemote then
                pcall(function() toolRemote:InvokeServer("PickingTools", "PropMaker") end)
            end
            for _ = 1, 20 do
                task.wait(0.25)
                tool = findTool()
                if tool then break end
            end
        end
        if not tool then return notify("Erro", "Falha ao pegar a tool PropMaker.") end

        local function equip()
            if tool.Parent ~= char then
                pcall(function() humanoid:EquipTool(tool) end)
                for _ = 1, 10 do
                    if tool.Parent == char then break end
                    task.wait(0.1)
                end
            end
        end
        equip()

        -- 2. Limpa props (se o toggle estiver ligado)
        if clearProps then
            local clearRemote = getRemote("1Clea1rTool1s")
            if clearRemote then
                clearRemote:FireServer("ClearAllProps")
                task.wait(1)
            end
        end

        -- 3. Posições finais
        local finalCFs = buildCFrames(data, inFront, char, hrp)
        local selectRemote = getRemote("1Clea1rTool1s")
        if not selectRemote then return notify("Erro", "Remote 1Clea1rTool1s não encontrado.") end

        -- 4. Um por um: selecionar, spawnar, posição/rotação, escala, cor
        local placed, painted = 0, 0
        for i, propData in ipairs(data) do
            equip()
            hrp = char:FindFirstChild("HumanoidRootPart") or hrp

            selectRemote:FireServer("RequestingPropName", propData.id, propData.category)
            task.wait(0.4)

            local prop = spawnAndCapture(tool, char, hrp)
            if prop then
                if setPropCF(prop, finalCFs[i]) then
                    placed += 1
                end

                -- só espera o remote de escala se a escala for diferente de 1
                if type(propData.scale) == "number" and math.abs(propData.scale - 1) > 0.001 then
                    local setScale = prop:WaitForChild("SetCurrentScale", 2)
                    if setScale then
                        pcall(function() setScale:InvokeServer(propData.scale) end)
                    end
                end

                -- COR: aplica a cor salva
                local c = propData.color
                if type(c) == "table" and c.R and c.G and c.B then
                    if paintProp(prop, Color3.new(c.R, c.G, c.B)) then painted += 1 end
                end
            else
                warn("[Load] Prop não apareceu:", propData.id, propData.category)
            end
            task.wait(0.2)
        end

        notify("Concluído", placed .. " de " .. #data .. " prop(s) colocados, " .. painted .. " com cor.")
    end)

    loading = false
    if not okRun then
        warn("[Load] Erro:", err)
        notify("Erro", tostring(err))
    end
end

-- ==========================================
-- INTERFACE
-- ==========================================
loadJSON()

local selectedBuild = nil
local currentBuildName = ""
local shouldClear = true

local function getNames()
    local names = {}
    for k in pairs(savedBuilds) do table.insert(names, k) end
    table.sort(names, function(a, b) return a:lower() < b:lower() end)
    if #names == 0 then names[1] = PLACEHOLDER end
    return names
end

local Dropdown

local function refreshDropdown()
    local names = getNames()
    if Dropdown.Set then
        pcall(function() Dropdown:Set(names) end)
    elseif Dropdown.Refresh then
        pcall(function() Dropdown:Refresh(names) end)
    end
end

Tab8:AddTextBox({
    Name = "Nome da Construção",
    PlaceholderText = "Digite o nome aqui...",
    ClearTextOnFocus = false,
    Callback = function(Value)
        currentBuildName = (tostring(Value or ""):gsub("^%s+", ""):gsub("%s+$", ""))
    end
})

Dropdown = Tab8:AddDropdown({
    Name = "Construções Salvas",
    Default = "",
    Options = getNames(),
    Callback = function(Value)
        Value = tostring(Value or "")
        selectedBuild = savedBuilds[Value] and Value or nil
    end
})

Tab8:AddButton({
    Name = "Salvar Construção",
    Callback = function()
        if currentBuildName == "" then return notify("Erro", "Digite um nome!") end
        local props = getCurrentProps()
        if #props == 0 then return notify("Erro", "Nenhum prop encontrado!") end
        savedBuilds[currentBuildName] = props
        saveJSON()
        refreshDropdown()
        notify("Sucesso", "Salvo: " .. currentBuildName .. " (" .. #props .. " props)")
    end
})

Tab8:AddButton({
    Name = "Atualizar Construção Selecionada",
    Callback = function()
        if not selectedBuild then return notify("Erro", "Selecione uma construção!") end
        local props = getCurrentProps()
        if #props == 0 then return notify("Erro", "Nenhum prop encontrado!") end
        savedBuilds[selectedBuild] = props
        saveJSON()
        refreshDropdown()
        notify("Sucesso", "Atualizado: " .. selectedBuild .. " (" .. #props .. " props)")
    end
})

Tab8:AddToggle({
    Name = "Limpar props ao carregar",
    Default = true,
    Callback = function(Value) shouldClear = Value end
})

Tab8:AddButton({
    Name = "Carregar na Posição Original",
    Callback = function()
        if not selectedBuild then return notify("Erro", "Selecione uma construção!") end
        task.spawn(loadBuild, selectedBuild, false, shouldClear)
    end
})

Tab8:AddButton({
    Name = "Carregar na Minha Frente",
    Callback = function()
        if not selectedBuild then return notify("Erro", "Selecione uma construção!") end
        task.spawn(loadBuild, selectedBuild, true, shouldClear)
    end
})

Tab8:AddButton({
    Name = "Deletar Construção Selecionada",
    Callback = function()
        if not selectedBuild or not savedBuilds[selectedBuild] then
            return notify("Erro", "Selecione uma construção!")
        end
        local name = selectedBuild
        savedBuilds[name] = nil
        selectedBuild = nil
        saveJSON()
        refreshDropdown()
        notify("Sucesso", "Deletado: " .. name)
    end
})


-- ==========================================
-- ROBÔS SEGUIDORES (REDZ LIB)
-- ==========================================
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local StarterGui = game:GetService("StarterGui")

local player = Players.LocalPlayer
local PROP_MODEL = "Prop" .. player.Name
local PROP_AG = "PropsAg_" .. player.Name
local rootWorkspace = Workspace:FindFirstChild("WorkspaceCom") or Workspace

-- ================= CONFIG =================
local CFG = {
	BUILD_GROUND_Y = 0.025, -- altura do chão onde você montou os robôs
	FACING_OFFSET = 90,     -- gira a "frente" do robô
	ROT_ORDER = "XYZ",      -- troque para "YXZ" se o robô aparecer torto
	GAP_EXTRA = 25,         -- distância extra atrás de você
	SPEED_MULT = 1.1,       -- velocidade do robô vs sua WalkSpeed

	-- animação própria
	LEG_ANGLE = 22,         -- balanço das coxas (graus)
	KNEE_ANGLE = 40,        -- dobra do joelho ao andar
	ARM_ANGLE = 25,         -- balanço dos braços
	ELBOW_ANGLE = 30,       -- dobra do cotovelo ao andar
	WALK_RATE = 5,
	BOB_WALK = 1.5,
	BOB_IDLE = 0.5,
	UPDATE_WALK = 0.10,
	UPDATE_IDLE = 0.25,

	-- copiar animação do player
	MIMIC_RATE = 0.06,      -- menor = mais fluido
	SMOOTH = 0.6,           -- suavização (1 = sem suavizar, menor = mais suave)
	VERTICAL_MULT = 1,      -- pulo/agachar/sentar
	SWAP_SIDES = false,     -- true se direita/esquerda saírem invertidas
	NECK_DROP = 0,          -- desce o ponto de giro da cabeça (studs)
}

-- ================= DADOS =================
-- {id, categoria, X, Y, Z, rotX, rotY, rotZ, escala, parte}
-- partes: legA1 coxa | legA2 canela | armA1 braço | armA2 antebraço
--         (idem legB / armB) | body (torso) | head (cabeça)
-- lado A = direita do robô
local RAW = {
	["Robô 1"] = {
		{"Sandbags02","Construction",52.6601,11.4531,-56.6292,0,2.5042,90.0006,1,"legA2"},
		{"Sandbags02","Construction",52.6601,34.3231,-56.6292,0,2.5042,90.0006,1,"legA1"},
		{"Sandbags02","Construction",52.1095,11.4531,-69.2172,0,2.5042,90.0006,1,"legB2"},
		{"Sandbags02","Construction",52.1095,34.3231,-69.2172,0,2.5042,90.0006,1,"legB1"},
		{"Sandbags02","Construction",52.8358,61.7320,-57.2593,0.0007,4.4986,89.9833,1,"body"},
		{"Sandbags02","Construction",51.9290,61.7321,-68.7937,0.0007,4.4986,89.9833,1,"body"},
		{"Sandbags02","Construction",52.0002,41.5358,-84.9916,3.9901,4.4808,96.5410,1,"armB2"},
		{"Sandbags02","Construction",50.7864,63.9141,-83.3356,3.9899,4.4827,89.6649,1,"armB1"},
		{"Sandbags02","Construction",55.4374,41.5353,-41.2721,-3.9887,4.4882,97.1711,1,"armA2"},
		{"Sandbags02","Construction",53.9799,63.9136,-42.7175,-3.9882,4.4842,90.2931,1,"armA1"},
		{"Sandbags01","Construction",49.4146,45.8091,-62.7933,0,-87.4952,0,1,"body"},
		{"Sandbags01","Construction",49.4225,73.2191,-62.7937,-0.2676,-85.5056,-0.2676,1,"body"},
		{"PowerTurbine","Hazardous",49.1305,77.7582,-63.2626,-0.1379,-81.2728,-0.1379,0.627,"head"},
		{"CarTruckLightsOrange","Car",49.4558,86.5151,-62.7851,-0.1379,-81.2728,-0.1379,1,"head"},
	},
	["Robô 2"] = {
		{"WoodLongBoxes","Construction",49.2231,9.3320,-59.4368,-179.9999,-2.5042,-89.9994,1,"legA2"},
		{"WoodLongBoxes","Construction",49.2231,24.0920,-59.4368,-179.9999,-2.5042,-89.9994,1,"legA1"},
		{"WoodLongBoxes","Construction",48.9225,9.3320,-66.3102,-179.9999,-2.5042,-89.9994,1,"legB2"},
		{"WoodLongBoxes","Construction",48.9225,24.0920,-66.3102,-179.9999,-2.5042,-89.9994,1,"legB1"},
		{"WoodLongBoxes","Construction",52.0297,28.6520,-58.0411,-179.9394,87.4995,-90.0632,1,"armA2"},
		{"WoodLongBoxes","Construction",52.0297,43.1220,-58.0411,-179.9394,87.4995,-90.0632,1,"armA1"},
		{"WoodLongBoxes","Construction",51.4151,28.6520,-67.7475,-0.0605,-87.4994,89.9368,1,"armB2"},
		{"WoodLongBoxes","Construction",51.4151,43.1220,-67.7475,-0.0605,-87.4994,89.9368,1,"armB1"},
		{"WoodBrick","Construction",49.1363,35.1730,-62.8162,89.9972,-0.0026,-92.5006,1,"body"},
		{"WoodBrick","Construction",49.1363,41.2830,-62.8162,89.9972,-0.0026,-92.5006,1,"body"},
		{"WoodBrick","Construction",49.1363,47.7430,-62.8162,89.9972,-0.0026,-92.5006,1,"body"},
		{"FenceTall","Fence",48.2872,52.2220,-62.5499,89.9972,-0.0026,-92.5006,1,"body"},
		{"Incubator","Spooky",51.1929,51.4230,-62.8711,-180,87.4952,-180,1,"head"},
	},
}

-- ================= HELPERS =================
local function notify(title, msg)
	local ok = pcall(function()
		StarterGui:SetCore("SendNotification", { Title = title, Text = msg, Duration = 4 })
	end)
	if not ok then warn(title, msg) end
end

local function getRemote(name)
	local re = ReplicatedStorage:FindFirstChild("RE")
	return re and re:FindFirstChild(name)
end

-- remote novo para mover os props
local function setPropCF(prop, cf)
	local remotes = ReplicatedStorage:FindFirstChild("Remotes")
	local remote = remotes and remotes:FindFirstChild("PropEditable_Request")
	if not remote then return false end
	return pcall(function()
		remote:InvokeServer("SetCurrentCFrame", prop, cf)
	end)
end

local function eulerCF(x, y, z)
	x, y, z = math.rad(x), math.rad(y), math.rad(z)
	if CFG.ROT_ORDER == "YXZ" then return CFrame.fromOrientation(x, y, z) end
	return CFrame.Angles(x, y, z)
end

local function flatLook(hrp)
	local look = hrp.CFrame.LookVector
	local flat = Vector3.new(look.X, 0, look.Z)
	return flat.Magnitude > 0.001 and flat.Unit or Vector3.new(0, 0, -1)
end

local function rayParams(char)
	local p = RaycastParams.new()
	p.FilterType = Enum.RaycastFilterType.Exclude
	local f = { char }
	if rootWorkspace ~= Workspace then table.insert(f, rootWorkspace) end
	p.FilterDescendantsInstances = f
	return p
end

-- devolve parte do chão, posição e se achou
local function groundAt(point, char)
	local hit = Workspace:Raycast(point + Vector3.new(0, 10, 0), Vector3.new(0, -200, 0), rayParams(char))
	if hit then return hit.Instance, hit.Position, true end
	return Workspace.Terrain, point, false
end

local LIMBS = { "legA", "legB", "armA", "armB" }
local I = CFrame.new()

-- ================= PREPARO DOS ROBÔS =================
local function prepareBuild(def)
	local cfs, sx, sz = {}, 0, 0
	for i, r in ipairs(def) do
		cfs[i] = CFrame.new(r[3], r[4], r[5]) * eulerCF(r[6], r[7], r[8])
		sx += r[3]
		sz += r[5]
	end
	local base = CFrame.new(sx / #def, CFG.BUILD_GROUND_Y, sz / #def)

	local items, pos = {}, {}
	local radius, maxY = 0, 0
	local headSum, headN, headMinY = Vector3.zero, 0, math.huge

	for i, r in ipairs(def) do
		local rel = base:ToObjectSpace(cfs[i])
		local p = rel.Position
		local role = r[10]
		radius = math.max(radius, Vector3.new(p.X, 0, p.Z).Magnitude)
		maxY = math.max(maxY, p.Y)
		pos[role] = p
		if role == "head" then
			headSum += Vector3.new(p.X, 0, p.Z)
			headN += 1
			headMinY = math.min(headMinY, p.Y)
		end
		items[i] = { id = r[1], category = r[2], scale = r[9], role = role, rel = rel }
	end

	-- articulações: topo (quadril/ombro) e meio (joelho/cotovelo) de cada membro
	local joints = {}
	for _, limb in ipairs(LIMBS) do
		local p1, p2 = pos[limb .. "1"], pos[limb .. "2"]
		if p1 and p2 then
			local v = p1 - p2
			local len = v.Magnitude
			local d = len > 0.01 and v.Unit or Vector3.new(0, 1, 0)
			joints[limb] = { top = p1 + d * (len / 2), mid = (p1 + p2) / 2 }
		end
	end

	local hipSum, hipN = Vector3.zero, 0
	for _, limb in ipairs({ "legA", "legB" }) do
		if joints[limb] then
			hipSum += joints[limb].top
			hipN += 1
		end
	end
	local hipC = hipN > 0 and (hipSum / hipN) or Vector3.new(0, maxY / 2, 0)

	local neck
	if headN > 0 then
		neck = Vector3.new(headSum.X / headN, headMinY - CFG.NECK_DROP, headSum.Z / headN)
	else
		neck = Vector3.new(hipC.X, maxY, hipC.Z)
	end

	return {
		items = items, joints = joints, hipC = hipC, neck = neck,
		gap = radius + CFG.GAP_EXTRA, height = math.max(maxY, 10),
	}
end

local BUILDS = {}
for name, def in pairs(RAW) do BUILDS[name] = prepareBuild(def) end

-- ================= MONTAGEM DA POSE (com joelhos e cotovelos) =================
-- rots[parte] = rotação ABSOLUTA da parte (espaço do robô). Faltou = sem rotação.
local function composePose(build, rots, dy)
	local hipC = build.hipC
	local Rb = rots.body or I
	local pose = { dy = dy or 0 }

	pose.body = { rot = Rb, pivot = hipC, pivotNew = hipC }

	local neckNew = hipC + Rb:VectorToWorldSpace(build.neck - hipC)
	pose.head = { rot = rots.head or Rb, pivot = build.neck, pivotNew = neckNew }

	-- pernas: coxa gira no quadril, canela gira no joelho (que acompanha a coxa)
	for _, limb in ipairs({ "legA", "legB" }) do
		local j = build.joints[limb]
		if j then
			local R1, R2 = rots[limb .. "1"] or I, rots[limb .. "2"] or I
			pose[limb .. "1"] = { rot = R1, pivot = j.top, pivotNew = j.top }
			pose[limb .. "2"] = {
				rot = R2, pivot = j.mid,
				pivotNew = j.top + R1:VectorToWorldSpace(j.mid - j.top),
			}
		end
	end

	-- braços: ombro acompanha o torso, cotovelo acompanha o braço
	for _, limb in ipairs({ "armA", "armB" }) do
		local j = build.joints[limb]
		if j then
			local R1, R2 = rots[limb .. "1"] or I, rots[limb .. "2"] or I
			local shoulder = hipC + Rb:VectorToWorldSpace(j.top - hipC)
			pose[limb .. "1"] = { rot = R1, pivot = j.top, pivotNew = shoulder }
			pose[limb .. "2"] = {
				rot = R2, pivot = j.mid,
				pivotNew = shoulder + R1:VectorToWorldSpace(j.mid - j.top),
			}
		end
	end
	return pose
end

local function itemCF(item, pose)
	local e = pose[item.role] or pose.body
	local out = CFrame.new(e.pivotNew) * e.rot * CFrame.new(-e.pivot) * item.rel
	if pose.dy ~= 0 then out = CFrame.new(0, pose.dy, 0) * out end
	return out
end

local function rootCF(pos, dir)
	return CFrame.lookAt(pos, pos + dir) * CFrame.Angles(0, math.rad(CFG.FACING_OFFSET), 0)
end

-- ================= ANIMAÇÃO PRÓPRIA =================
-- balanço para frente/trás = rotação em Z no espaço do robô (frente = +X)
local function zRot(deg) return CFrame.Angles(0, 0, math.rad(deg)) end

local function ownPose(r, phase, walking, idleT)
	local rots, bob = {}, 0

	if walking then
		bob = math.abs(math.sin(phase)) * CFG.BOB_WALK
		for _, leg in ipairs({ "legA", "legB" }) do
			local ph = phase + (leg == "legA" and 0 or math.pi)
			local a = math.sin(ph) * CFG.LEG_ANGLE
			local k = -CFG.KNEE_ANGLE * math.max(0, math.cos(ph)) -- joelho dobra ao levantar a perna
			rots[leg .. "1"] = zRot(a)
			rots[leg .. "2"] = zRot(a + k)
		end
		for _, arm in ipairs({ "armA", "armB" }) do
			local ph = phase + (arm == "armA" and math.pi or 0) -- braço oposto à perna
			local a = math.sin(ph) * CFG.ARM_ANGLE
			local e = CFG.ELBOW_ANGLE * math.max(0, math.sin(ph))
			rots[arm .. "1"] = zRot(a)
			rots[arm .. "2"] = zRot(a + e)
		end
	else
		bob = math.sin(idleT * 1.6) * CFG.BOB_IDLE
		for _, arm in ipairs({ "armA", "armB" }) do
			local a = math.sin(idleT * 1.6 + (arm == "armA" and 0 or math.pi)) * 2
			rots[arm .. "1"] = zRot(a)
			rots[arm .. "2"] = zRot(a + 3)
		end
	end
	return composePose(r.build, rots, bob)
end

-- ================= COPIAR ANIMAÇÃO DO PLAYER =================
local mimic = { restHip = nil }
local smoothCache = {}

local function smooth(key, R)
	local prev = smoothCache[key]
	if prev then R = prev:Lerp(R, CFG.SMOOTH) end
	smoothCache[key] = R
	return R
end

local function rotOf(cf) return cf - cf.Position end

local RIG = {
	R15 = {
		body = "UpperTorso", lower = "LowerTorso", head = "Head",
		armR = "RightUpperArm", foreR = "RightLowerArm", armL = "LeftUpperArm", foreL = "LeftLowerArm",
		thighR = "RightUpperLeg", shinR = "RightLowerLeg", thighL = "LeftUpperLeg", shinL = "LeftLowerLeg",
	},
	R6 = {
		body = "Torso", lower = "Torso", head = "Head",
		armR = "Right Arm", foreR = "Right Arm", armL = "Left Arm", foreL = "Left Arm",
		thighR = "Right Leg", shinR = "Right Leg", thighL = "Left Leg", shinL = "Left Leg",
	},
}

-- lê a rotação de cada parte do seu personagem (relativa à direção que você olha)
local function readPlayerPose(char)
	local hrp = char:FindFirstChild("HumanoidRootPart")
	local hum = char:FindFirstChildOfClass("Humanoid")
	if not hrp or not hum then return nil end

	local names = hum.RigType == Enum.HumanoidRigType.R15 and RIG.R15 or RIG.R6
	local parts = {}
	for k, n in pairs(names) do
		local p = char:FindFirstChild(n)
		if not p then return nil end
		parts[k] = p
	end

	local look = hrp.CFrame.LookVector
	local yawInv = CFrame.Angles(0, math.atan2(-look.X, -look.Z), 0):Inverse()

	local rots = {}
	for k, p in pairs(parts) do
		if k ~= "lower" then rots[k] = smooth(k, yawInv * rotOf(p.CFrame)) end
	end
	return { hum = hum, hrp = hrp, hipY = parts.lower.Position.Y, rots = rots }
end

-- converte as rotações do player para as partes do robô
local function buildMimicRots(build, pose)
	local Ry = CFrame.Angles(0, math.rad(CFG.FACING_OFFSET), 0)
	local RyInv = Ry:Inverse()
	local function toLocal(R) return RyInv * R * Ry end

	local pr = pose.rots
	local out = { body = toLocal(pr.body), head = toLocal(pr.head) }

	for _, limb in ipairs(LIMBS) do
		local j = build.joints[limb]
		if j then
			-- lado do membro (direita/esquerda do player)
			local right = Ry:VectorToWorldSpace(j.top - build.hipC).X > 0
			if CFG.SWAP_SIDES then right = not right end
			local s = right and "R" or "L"

			if limb:sub(1, 3) == "leg" then
				out[limb .. "1"] = toLocal(pr["thigh" .. s])
				out[limb .. "2"] = toLocal(pr["shin" .. s])
			else
				out[limb .. "1"] = toLocal(pr["arm" .. s])
				out[limb .. "2"] = toLocal(pr["fore" .. s])
			end
		end
	end
	return out
end

local function samplePose(r, char)
	local pose = readPlayerPose(char)
	if not pose then return nil end
	local hum, hrp = pose.hum, pose.hrp

	local grounded = hum.FloorMaterial ~= Enum.Material.Air
	local hipDelta = pose.hipY - hrp.Position.Y
	if mimic.restHip == nil and grounded and not hum.Sit and hrp.AssemblyLinearVelocity.Magnitude < 1 then
		mimic.restHip = hipDelta
	end
	local hipDy = mimic.restHip and (hipDelta - mimic.restHip) or 0

	local baseline = (hum.RigType == Enum.HumanoidRigType.R6) and 3 or (hum.HipHeight + hrp.Size.Y / 2)
	local jump = 0
	if not grounded then
		local _, gp, found = groundAt(hrp.Position, char)
		if found then jump = math.clamp(hrp.Position.Y - gp.Y - baseline, 0, 40) end
	end

	local scaleH = r.build.height / math.max(baseline * 2, 1)
	local dy = (jump + hipDy) * scaleH * CFG.VERTICAL_MULT
	return composePose(r.build, buildMimicRots(r.build, pose), dy)
end

-- ================= ESTADO =================
local robot = nil       -- { build, props, pos, dir, busy }
local spawning = false
local shouldClear = true
local followConn = nil
local followOn = false
local copyOn = false

local function pushPose(r, pose)
	local root = rootCF(r.pos, r.dir)
	for i, item in ipairs(r.build.items) do
		local prop = r.props[i]
		if prop and prop.Parent and not r.busy[i] then
			r.busy[i] = true
			local cf = root * itemCF(item, pose)
			task.spawn(function()
				setPropCF(prop, cf)
				r.busy[i] = false
			end)
		end
	end
end

-- ================= SPAWN =================
local function spawnAndCapture(tool, char, hrp)
	local make = tool:FindFirstChild("Tool_PropMake") or tool:WaitForChild("Tool_PropMake", 3)
	if not make then
		warn("[Robô] Tool_PropMake não encontrado")
		return nil
	end

	local groundPart, groundPos = groundAt(hrp.Position + flatLook(hrp) * 6, char)

	local captured
	local conn = rootWorkspace.DescendantAdded:Connect(function(d)
		if not captured and (d.Name == PROP_AG or d.Name == PROP_MODEL) then
			captured = d
		end
	end)

	pcall(function() make:FireServer(groundPart, groundPos) end)

	local t = 0
	while not captured and t < 4 do
		task.wait(0.1)
		t += 0.1
	end
	conn:Disconnect()
	return captured
end

local function spawnRobot(name)
	if spawning then return end
	local build = BUILDS[name]
	if not build then return end
	spawning = true
	robot = nil
	local newRobot

	local okRun, err = pcall(function()
		local char = player.Character or player.CharacterAdded:Wait()
		local hrp = char:WaitForChild("HumanoidRootPart")
		local humanoid = char:WaitForChild("Humanoid")
		local backpack = player:WaitForChild("Backpack")

		local function findTool()
			return char:FindFirstChild("PropMaker") or backpack:FindFirstChild("PropMaker")
		end

		local tool = findTool()
		if not tool then
			local toolRemote = getRemote("1Too1l")
			if toolRemote then
				pcall(function() toolRemote:InvokeServer("PickingTools", "PropMaker") end)
			end
			for _ = 1, 20 do
				task.wait(0.25)
				tool = findTool()
				if tool then break end
			end
		end
		if not tool then return notify("Erro", "Falha ao pegar a tool PropMaker.") end

		local function equip()
			if tool.Parent ~= char then
				pcall(function() humanoid:EquipTool(tool) end)
				for _ = 1, 10 do
					if tool.Parent == char then break end
					task.wait(0.1)
				end
			end
		end
		equip()

		if shouldClear then
			local clearRemote = getRemote("1Clea1rTool1s")
			if clearRemote then
				clearRemote:FireServer("ClearAllProps")
				task.wait(1)
			end
		end

		local selectRemote = getRemote("1Clea1rTool1s")
		if not selectRemote then return notify("Erro", "Remote 1Clea1rTool1s não encontrado.") end

		-- posição inicial: atrás de você, no chão
		local dir = flatLook(hrp)
		local back = hrp.Position - dir * build.gap
		local _, gpos, found = groundAt(back, char)
		local startPos = Vector3.new(back.X, found and gpos.Y or (hrp.Position.Y - 3), back.Z)
		local root = rootCF(startPos, dir)

		local props, placed = {}, 0
		for i, item in ipairs(build.items) do
			equip()
			hrp = char:FindFirstChild("HumanoidRootPart") or hrp

			selectRemote:FireServer("RequestingPropName", item.id, item.category)
			task.wait(0.4)

			local prop = spawnAndCapture(tool, char, hrp)
			if prop then
				props[i] = prop
				if setPropCF(prop, root * item.rel) then
					placed += 1
				end
				if item.scale ~= 1 then
					local setScale = prop:WaitForChild("SetCurrentScale", 2)
					if setScale then
						pcall(function() setScale:InvokeServer(item.scale) end)
					end
				end
			else
				warn("[Robô] Prop não apareceu:", item.id, item.category)
			end
			task.wait(0.2)
		end

		newRobot = { build = build, props = props, pos = startPos, dir = dir, busy = {} }
		notify("Concluído", name .. ": " .. placed .. " de " .. #build.items .. " props colocados.")
	end)

	spawning = false
	robot = newRobot
	if not okRun then
		warn("[Robô] Erro:", err)
		notify("Erro", tostring(err))
	end
end

-- ================= SEGUIR =================
local function stopFollow()
	if followConn then
		followConn:Disconnect()
		followConn = nil
	end
	if robot and not spawning then pushPose(robot, composePose(robot.build, {}, 0)) end
end

local function startFollow()
	if followConn then return end
	local sendAcc, groundAcc, idleT, phase = 0, 0, 0, 0
	local moving, targetY = false, nil

	followConn = RunService.Heartbeat:Connect(function(dt)
		local r = robot
		if not r or spawning then return end
		local char = player.Character
		local hrp = char and char:FindFirstChild("HumanoidRootPart")
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if not hrp then return end

		local copy = copyOn
		idleT += dt
		local to = Vector3.new(hrp.Position.X - r.pos.X, 0, hrp.Position.Z - r.pos.Z)
		local dist = to.Magnitude
		local flatDir = dist > 0.01 and to.Unit or r.dir
		local gap = r.build.gap

		-- só anda se "Robô me segue" estiver ligado
		-- histerese (ao copiar, anda quase continuamente junto com você)
		if not followOn then
			moving = false
		elseif moving then
			if dist <= gap + (copy and 0.3 or 1) then moving = false end
		elseif dist > gap + (copy and 1.5 or 6) then
			moving = true
		end

		if moving then
			local speed = math.max(hum and hum.WalkSpeed or 16, 16) * CFG.SPEED_MULT
			local step = math.min(speed * dt, dist - gap)
			if step > 0 then r.pos += flatDir * step end
			phase += dt * CFG.WALK_RATE
		else
			phase = 0
		end

		-- vira suavemente na direção do jogador
		local newDir = r.dir:Lerp(flatDir, math.clamp(dt * 6, 0, 1))
		if newDir.Magnitude > 0.01 then r.dir = newDir.Unit end

		-- altura do chão
		groundAcc += dt
		if groundAcc >= 0.2 then
			groundAcc = 0
			local _, gp, found = groundAt(Vector3.new(r.pos.X, hrp.Position.Y, r.pos.Z), char)
			if found then targetY = gp.Y end
		end
		if targetY then
			r.pos = Vector3.new(r.pos.X, r.pos.Y + (targetY - r.pos.Y) * math.clamp(dt * 8, 0, 1), r.pos.Z)
		end

		-- envia pro servidor
		sendAcc += dt
		local interval = copy and CFG.MIMIC_RATE or (moving and CFG.UPDATE_WALK or CFG.UPDATE_IDLE)
		if sendAcc >= interval then
			sendAcc = 0
			local pose = copy and samplePose(r, char) or nil
			if not pose then pose = ownPose(r, phase, moving, idleT) end
			pushPose(r, pose)
		end
	end)
end

local function syncLoop()
	if followOn or copyOn then
		startFollow()
	else
		stopFollow()
	end
end

-- ================= INTERFACE =================
Tab8:AddSection({ "Robôs" })

Tab8:AddToggle({
	Name = "Limpar props antes de spawnar",
	Default = true,
	Callback = function(v) shouldClear = v end
})

Tab8:AddButton({
	Name = "Spawnar Robô 1",
	Callback = function() task.spawn(spawnRobot, "Robô 1") end
})

Tab8:AddButton({
	Name = "Spawnar Robô 2",
	Callback = function() task.spawn(spawnRobot, "Robô 2") end
})

Tab8:AddSection({ "Controle" })

Tab8:AddToggle({
	Name = "Robô me segue",
	Default = false,
	Callback = function(v)
		followOn = v
		if v and not robot then notify("Robôs", "Spawne um robô primeiro.") end
		syncLoop()
	end
})

Tab8:AddToggle({
	Name = "Copiar animação do player",
	Default = false,
	Callback = function(v)
		copyOn = v
		mimic.restHip = nil
		table.clear(smoothCache)
		if v and not robot then notify("Robôs", "Spawne um robô primeiro.") end
		syncLoop()
	end
})



end)()

---------------------------------------------------------------------------------------------------------------------------------
                                          -- === Aba Music === --
---------------------------------------------------------------------------------------------------------------------------------
;(function()
    local Tab9 = Window:MakeTab({"| Musicas", "music"})

    local HttpService = game:GetService("HttpService")

    -- ========== PLAYER (100% LOCAL) ==========
    -- Mode = "Local" trava o toggle em LOCAL (nao da pra mudar clicando)
    local MusicPlayer = Tab9:AddMusicPlayer({
        Title = "Music Player",
        Mode = "Local",
        Volume = 50,
    })

    -- ==================================================================
    -- FILAS (proxima/anterior)
    -- ==================================================================
    local playlistGeral = {}   -- { {id = "123", name = "Nome"}, ... } (todas as dropdowns)
    local playlistIds = {}     -- evita duplicar IDs na playlist geral
    local favoritos = {}       -- { {id = "123", name = "Nome"}, ... }
    local filaAtual = "geral"  -- "geral" ou "fav"

    -- Monta a fila do player de acordo com a origem da musica
    local function usarFila(tipo)
        filaAtual = tipo
        MusicPlayer:ClearTracks()
        local fonte = (tipo == "fav") and favoritos or playlistGeral
        for _, t in ipairs(fonte) do
            MusicPlayer:AddTrack(t.name, t.id)
        end
    end

    local function adicionarNaPlaylist(name, id)
        id = tostring(id)
        if playlistIds[id] then return end
        playlistIds[id] = true
        table.insert(playlistGeral, {id = id, name = name})
        if filaAtual == "geral" then
            MusicPlayer:AddTrack(name, id)
        end
    end

    -- ========== Tocar musica ==========
    -- Guarda a ultima musica usada/selecionada (base do sistema de favoritos)
    local ultimoSelecionado = nil -- {id = "123", name = "Nome" ou nil}
    local aoSelecionar = nil      -- definido na parte de favoritos

    -- fila: "geral" (padrao) ou "fav"
    local function tocarMusica(id, name, fila)
        if id == nil or id == "" then
            MusicPlayer:Stop()
        else
            id = tostring(id)
            ultimoSelecionado = {id = id, name = name}
            if aoSelecionar then aoSelecionar() end
            usarFila(fila or "geral")
            MusicPlayer:Play(id, name)
        end
    end

    getgenv().tocarMusica = tocarMusica
    _G.tocarMusica = tocarMusica
    getgenv().MusicPlayer = MusicPlayer

    -- ========== Validador ==========
    local function isValidMusicId(value)
        return value and value ~= ""
        and value ~= "Option 1"
        and not value:match("novas musica adds")
        and not value:match("musica brasil")
        and not value:match("musica do meu interece")
        and not value:match("musica dls por elas")
        and not value:match("meme abaixo")
        and not value:match("estourada")
    end

    getgenv().isValidMusicId = isValidMusicId
    _G.isValidMusicId = isValidMusicId

    -- ========== TextBox ==========
    Tab9:AddTextBox({
        Name = "ID da musica",
        PlaceholderText = "Digite o ID",
        Callback = function(value)
            if isValidMusicId(value) then
                tocarMusica(tostring(value))
            end
        end
    })

    -- ========== Dropdowns ==========
    local function createMusicDropdown(title, musicOptions, defaultOption)
        local musicNames = {}
        local categoryMap = {}

        local cats = {}
        for category in pairs(musicOptions) do table.insert(cats, category) end
        table.sort(cats, function(a, b) return tostring(a) < tostring(b) end)

        for _, category in ipairs(cats) do
            for _, music in ipairs(musicOptions[category]) do
                if music.name ~= "" then
                    table.insert(musicNames, music.name)
                    categoryMap[music.name] = {id = music.id, category = category}
                    if music.id and music.id ~= "" and music.id ~= "4354908569" then
                        adicionarNaPlaylist(music.name, music.id) -- fila geral p/ proxima/anterior
                    end
                end
            end
        end

        -- A lib dispara o callback uma vez ao criar a dropdown com o valor padrao.
        -- Essa flag ignora esse disparo inicial (so seleciona visualmente).
        local criando = true

        Tab9:AddDropdown({
            Name = title,
            Description = "all",
            Default = defaultOption or musicNames[1], -- primeira opcao selecionada
            MultiSelect = false,
            Options = musicNames,
            Search = true,
            Callback = function(selectedSound)
                if criando then return end
                if selectedSound and categoryMap[selectedSound] then
                    local soundId = categoryMap[selectedSound].id
                    if soundId and soundId ~= "" and soundId ~= "4354908569" then
                        tocarMusica(tostring(soundId), selectedSound, "geral")
                    end
                end
            end
        })

        task.defer(function() criando = false end)
    end

    getgenv().createMusicDropdown = createMusicDropdown
    _G.createMusicDropdown = createMusicDropdown

    -- ========== Carrega musicas ==========
    local MUSICAS_URL = "https://raw.githubusercontent.com/psychoSAGAZ/SAGAZx-HUB/refs/heads/main/Playlist/Musicas"

    local ok, err = pcall(function()
        loadstring(game:HttpGet(MUSICAS_URL))()
    end)

    if not ok then
        warn("[Musicas] Falha ao carregar musicas.lua: " .. tostring(err))
    end

    -- ==================================================================
    -- FAVORITOS
    -- ==================================================================
    local FAV_FOLDER = "SAGAZx HUB Lib"
    local FAV_FILE = FAV_FOLDER .. "/Favoritos.json"

    local function carregarFavoritos()
        if not (isfile and readfile and isfile(FAV_FILE)) then return end
        local okRead, data = pcall(function()
            return HttpService:JSONDecode(readfile(FAV_FILE))
        end)
        if okRead and type(data) == "table" then
            for _, f in ipairs(data) do
                if type(f) == "table" and f.id then
                    table.insert(favoritos, {
                        id = tostring(f.id),
                        name = tostring(f.name or ("ID " .. tostring(f.id)))
                    })
                end
            end
        end
    end

    local function salvarFavoritos()
        if not writefile then return end
        pcall(function()
            if makefolder and isfolder and not isfolder(FAV_FOLDER) then
                makefolder(FAV_FOLDER)
            end
            writefile(FAV_FILE, HttpService:JSONEncode(favoritos))
        end)
    end

    carregarFavoritos()

    -- monta a lista de nomes (nomes repetidos ganham o ID no final)
    local function montarLista()
        local nomes, mapa, usados = {}, {}, {}
        for _, f in ipairs(favoritos) do
            local label = f.name
            if usados[label] then label = label .. " (" .. f.id .. ")" end
            usados[label] = true
            table.insert(nomes, label)
            mapa[label] = f
        end
        return nomes, mapa
    end

    local nomesFav, mapaFav = montarLista()
    local favSelecionado = nil
    local atualizando = true -- true durante a criacao (ignora o callback inicial)

    -- escapa texto pro RichText do paragrafo
    local function esc(s)
        return (tostring(s):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"))
    end

    Tab9:AddSection({"Favoritos"})

    local StatusP = Tab9:AddParagraph({"Ultimo selecionado:", "Nenhuma musica ainda..."})

    local function mostrarSelecionado()
        local s = ultimoSelecionado
        StatusP:SetDesc(s and esc(s.name or ("ID " .. s.id)) or "Nenhuma musica ainda")
    end

    aoSelecionar = mostrarSelecionado
    mostrarSelecionado()

    local avisoId = 0
    local function aviso(msg)
        StatusP:SetDesc(esc(msg))
        avisoId = avisoId + 1
        local meu = avisoId
        task.delay(2.5, function()
            if meu == avisoId then mostrarSelecionado() end
        end)
    end

    local favDropdown

    local function atualizarDropdown()
        nomesFav, mapaFav = montarLista()
        atualizando = true -- evita tocar musica quando a lista e atualizada
        favDropdown:Refresh(nomesFav)

        -- mantem a selecao atual; se nao tiver nenhuma, seleciona a primeira (sem tocar)
        local atual = favDropdown:Get()
        if (atual == nil or not mapaFav[tostring(atual)]) and nomesFav[1] then
            favDropdown:Select(nomesFav[1])
            atual = nomesFav[1]
        end
        favSelecionado = (atual ~= nil and mapaFav[tostring(atual)]) and tostring(atual) or nil
        atualizando = false

        -- se estiver tocando pelos favoritos, atualiza a fila na hora
        if filaAtual == "fav" then usarFila("fav") end
    end

    favDropdown = Tab9:AddDropdown({
        Name = "Musicas Favoritas",
        Description = "all",
        MultiSelect = false,
        Default = nomesFav[1], -- primeira favorita selecionada (sem tocar)
        Options = nomesFav,
        Search = true,
        Callback = function(selected)
            if atualizando or not selected then return end
            local f = mapaFav[selected]
            if f then
                favSelecionado = selected
                tocarMusica(f.id, f.name, "fav") -- proxima/anterior = favoritos
            end
        end
    })

    Tab9:AddButton({
        Name = "Favoritar musica",
        Description = "Favorita a ultima musica usada/selecionada",
        Callback = function()
            local s = ultimoSelecionado
            if not s then
                aviso("Nenhuma musica selecionada")
                return
            end

            for _, f in ipairs(favoritos) do
                if f.id == s.id then
                    aviso("Ja esta nos favoritos")
                    return
                end
            end

            local nome = s.name or ("ID " .. s.id)
            table.insert(favoritos, {id = s.id, name = nome})
            salvarFavoritos()
            atualizarDropdown()
            aviso("Favoritado: " .. nome)
        end
    })

    -- ja marca a primeira favorita como selecionada (para o botao de remover)
    favSelecionado = nomesFav[1]
    task.defer(function() atualizando = false end)

    Tab9:AddButton({
        Name = "Remover favorito selecionado",
        Description = "Remove da lista o favorito escolhido na dropdown",
        Callback = function()
            local f = favSelecionado and mapaFav[favSelecionado]
            if not f then
                aviso("Selecione um favorito primeiro")
                return
            end

            for i, x in ipairs(favoritos) do
                if x.id == f.id then
                    table.remove(favoritos, i)
                    break
                end
            end

            favSelecionado = nil
            salvarFavoritos()
            atualizarDropdown()
            aviso("Removido: " .. f.name)
        end
    })
end)()
---------------------------------------------------------------------------------------------------------------------------------
                                          -- === Tab Script === --
---------------------------------------------------------------------------------------------------------------------------------
local TabScript = Window:MakeTab({"| Scripts ", "code"})

TabScript:AddSection({ Name = "Scripts Brookhaven" })

local function LoadEmotesScript()
    if _G.SgzxScriptLoaded then
        return
    end
    _G.SgzxScriptLoaded = true

    local Players = game:GetService("Players")
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local HttpService = game:GetService("HttpService")
    local RunService = game:GetService("RunService")
    local LocalPlayer = Players.LocalPlayer

    local catalogContainer = LocalPlayer:WaitForChild("PlayerGui")
        :WaitForChild("MainGUIHandler")
        :WaitForChild("MainAnimationsMenu")
        :WaitForChild("Catalog")
        :WaitForChild("Container")

    local filtersFolder = catalogContainer:WaitForChild("Filters")
    local originalDanceButton = filtersFolder:WaitForChild("Dance")
    local originalScrollingFrame = catalogContainer:WaitForChild("ScrollingFrame")
    local headerFrame = catalogContainer.Parent:WaitForChild("Header")

    local SgzxEmts = originalDanceButton:Clone()
    SgzxEmts.Name = "SgzxEmts"

    if SgzxEmts:IsA("ImageButton") then
        SgzxEmts.Image = ""
    end
    local iconInside = SgzxEmts:FindFirstChildOfClass("ImageLabel")
    if iconInside then iconInside:Destroy() end

    local buttonText = SgzxEmts:FindFirstChildOfClass("TextLabel") or SgzxEmts
    if buttonText:IsA("TextLabel") or buttonText:IsA("TextButton") then
        buttonText.Text = "Emotes Roblox"
    end
    SgzxEmts.Parent = filtersFolder

    local SgzxEmtsScroll = Instance.new("ScrollingFrame")
    SgzxEmtsScroll.Name = "SgzxEmtsScroll"
    SgzxEmtsScroll.Size = originalScrollingFrame.Size
    SgzxEmtsScroll.Position = originalScrollingFrame.Position
    SgzxEmtsScroll.BackgroundTransparency = 1
    SgzxEmtsScroll.ScrollBarThickness = 6
    SgzxEmtsScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
    SgzxEmtsScroll.ScrollingDirection = Enum.ScrollingDirection.Y
    SgzxEmtsScroll.Visible = false
    SgzxEmtsScroll.Parent = catalogContainer

    local Grid = Instance.new("UIGridLayout")
    Grid.Parent = SgzxEmtsScroll
    Grid.CellSize = UDim2.new(0.23, 0, 0, 90)
    Grid.CellPadding = UDim2.new(0.02, 0, 0, 8)
    Grid.SortOrder = Enum.SortOrder.LayoutOrder

    local LeftHeaderGroup = Instance.new("Frame")
    LeftHeaderGroup.Name = "SgzxHeaderGroup"
    LeftHeaderGroup.Size = UDim2.new(0.55, 0, 0.8, 0)
    LeftHeaderGroup.Position = UDim2.new(0.02, 0, 0.1, 0)
    LeftHeaderGroup.BackgroundTransparency = 1
    LeftHeaderGroup.Visible = false
    LeftHeaderGroup.Parent = headerFrame

    local HeaderLayout = Instance.new("UIListLayout")
    HeaderLayout.Parent = LeftHeaderGroup
    HeaderLayout.FillDirection = Enum.FillDirection.Horizontal
    HeaderLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    HeaderLayout.Padding = UDim.new(0, 10)

    local EmoteNameLabel = Instance.new("TextLabel")
    EmoteNameLabel.Name = "SgzxEmoteNameLabel"
    EmoteNameLabel.Size = UDim2.new(0.3, 0, 0.9, 0)
    EmoteNameLabel.Text = "Nome do Emote"
    EmoteNameLabel.TextScaled = true
    EmoteNameLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    EmoteNameLabel.BackgroundTransparency = 0.5
    EmoteNameLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
    Instance.new("UICorner", EmoteNameLabel)
    EmoteNameLabel.Parent = LeftHeaderGroup

    local SearchBar = Instance.new("TextBox")
    SearchBar.Name = "SgzxSearchBar"
    SearchBar.Size = UDim2.new(0.4, 0, 0.9, 0)
    SearchBar.PlaceholderText = "Pesquisar..."
    SearchBar.TextScaled = true
    SearchBar.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    SearchBar.BackgroundTransparency = 0.5
    SearchBar.TextColor3 = Color3.fromRGB(0, 0, 0)
    Instance.new("UICorner", SearchBar)
    SearchBar.Parent = LeftHeaderGroup

    local Movimento = Instance.new("TextButton")
    Movimento.Name = "SgzxMovimentoBtn"
    Movimento.Size = UDim2.new(0.25, 0, 0.9, 0)
    Movimento.TextScaled = true
    Movimento.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Movimento.BackgroundTransparency = 0.5
    Movimento.TextColor3 = Color3.fromRGB(0, 0, 0)
    Instance.new("UICorner", Movimento)
    local MovimentoAtivo = false
    local function AtualizarMovimento()
        Movimento.Text = MovimentoAtivo and "Movimento: ON" or "Movimento: OFF"
    end
    AtualizarMovimento()
    Movimento.Parent = LeftHeaderGroup

    SgzxEmts.MouseButton1Click:Connect(function()
        local isNowVisible = not SgzxEmtsScroll.Visible
        SgzxEmtsScroll.Visible = isNowVisible
        LeftHeaderGroup.Visible = isNowVisible

        if isNowVisible then
            originalScrollingFrame.Visible = false
        else
            originalScrollingFrame.Visible = true
        end
    end)

    for _, child in ipairs(filtersFolder:GetChildren()) do
        if child:IsA("GuiObject") and child.Name ~= "SgzxEmts" then
            child.MouseButton1Click:Connect(function()
                SgzxEmtsScroll.Visible = false
                LeftHeaderGroup.Visible = false
                originalScrollingFrame.Visible = true
            end)
        end
    end

    local CurrentTrack = nil

    local function PlayEmote(assetId, assetName)
        if not assetId then return end
        local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
        local Humanoid = Character:WaitForChild("Humanoid")

        if CurrentTrack then
            CurrentTrack:Stop()
            CurrentTrack = nil
        end

        EmoteNameLabel.Text = assetName or "Nome do Emote"

        local AnimationId
        local success, objects = pcall(function()
            return game:GetObjects("rbxassetid://" .. tostring(assetId))
        end)

        if success and objects and #objects > 0 then
            local obj = objects[1]
            if obj:IsA("Animation") then
                AnimationId = obj.AnimationId
            elseif obj:FindFirstChildOfClass("Animation") then
                AnimationId = obj:FindFirstChildOfClass("Animation").AnimationId
            else
                AnimationId = "rbxassetid://" .. assetId
            end
        else
            AnimationId = "rbxassetid://" .. assetId
        end

        local Animation = Instance.new("Animation")
        Animation.AnimationId = AnimationId

        local Track = Humanoid:LoadAnimation(Animation)
        Track.Priority = Enum.AnimationPriority.Action
        Track.Looped = true
        Track:Play()
        CurrentTrack = Track
    end

    Movimento.MouseButton1Click:Connect(function()
        MovimentoAtivo = not MovimentoAtivo
        AtualizarMovimento()
    end)

    RunService.Heartbeat:Connect(function()
        if MovimentoAtivo or not CurrentTrack then return end
        local Character = LocalPlayer.Character
        if not Character then return end
        local Humanoid = Character:FindFirstChildOfClass("Humanoid")
        if not Humanoid then return end

        if Humanoid.MoveDirection.Magnitude > 0.1 or Humanoid:GetState() == Enum.HumanoidStateType.Jumping or Humanoid:GetState() == Enum.HumanoidStateType.Freefall then
            CurrentTrack:Stop()
            CurrentTrack = nil
            EmoteNameLabel.Text = "Nome do Emote"
        end
    end)

    local Favorites = {}
    local LoadedEmotes = {}
    local AllEmotesData = {}
    local FAVORITES_FILE = "EmoteFavorites.json"

    if writefile and not isfile(FAVORITES_FILE) then writefile(FAVORITES_FILE, "{}") end
    if readfile and isfile(FAVORITES_FILE) then
        local success, data = pcall(function() return HttpService:JSONDecode(readfile(FAVORITES_FILE)) end)
        if success and type(data) == "table" then Favorites = data end
    end

    local function SaveFavorites()
        if writefile then
            writefile(FAVORITES_FILE, HttpService:JSONEncode(Favorites))
        end
    end

    local function RefreshLayout()
        SgzxEmtsScroll.CanvasSize = UDim2.new(0, 0, 0, Grid.AbsoluteContentSize.Y + 10)
    end

    local function ReorderItems()
        local FavOrder = 0
        local NormalOrder = 10000

        for _, obj in ipairs(SgzxEmtsScroll:GetChildren()) do
            if obj:IsA("ImageButton") then
                if Favorites[obj.Name] then
                    FavOrder = FavOrder + 1
                    obj.LayoutOrder = FavOrder
                else
                    NormalOrder = NormalOrder + 1
                    obj.LayoutOrder = NormalOrder
                end
            end
        end
    end

    local function CreateEmote(asset, isFavorite)
        local assetIdStr = tostring(asset.id)
        if LoadedEmotes[assetIdStr] then return SgzxEmtsScroll:FindFirstChild(assetIdStr) end
        LoadedEmotes[assetIdStr] = true

        local Emote = Instance.new("ImageButton")
        Emote.Parent = SgzxEmtsScroll
        Emote.Size = UDim2.fromOffset(90, 90)
        Emote.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        Emote.BackgroundTransparency = 0.5
        Emote.Name = assetIdStr

        Emote:SetAttribute("EmoteName", asset.name)
        Emote.Image = "rbxthumb://type=Asset&id=" .. assetIdStr .. "&w=150&h=150"
        Emote.ImageColor3 = Color3.fromRGB(0, 0, 0)
        Instance.new("UICorner", Emote)

        local Star = Instance.new("TextButton")
        Star.Parent = Emote
        Star.Size = UDim2.new(0, 22, 0, 22)
        Star.Position = UDim2.new(1, -24, 0, 2)
        Star.BackgroundTransparency = 1
        Star.Text = isFavorite and "★" or "☆"
        Star.TextScaled = true
        Star.TextColor3 = Color3.fromRGB(255, 220, 0)

        Star.MouseButton1Click:Connect(function()
            if Favorites[assetIdStr] then
                Favorites[assetIdStr] = nil
                Star.Text = "☆"
            else
                Favorites[assetIdStr] = asset.name
                Star.Text = "★"
            end
            SaveFavorites()
            ReorderItems()
        end)

        Emote.MouseButton1Click:Connect(function()
            PlayEmote(tonumber(assetIdStr), asset.name)
        end)

        return Emote
    end

    local searchToken = 0
    local function UpdateSearch()
        searchToken = searchToken + 1
        local currentToken = searchToken

        local Texto = string.lower(SearchBar.Text)

        if Texto ~= "" then
            for _, obj in ipairs(SgzxEmtsScroll:GetChildren()) do
                if obj:IsA("ImageButton") then
                    obj.Visible = false
                end
            end

            task.wait(0.1)
            if currentToken ~= searchToken then return end

            local itemsCreatedThisFrame = 0

            for _, asset in ipairs(AllEmotesData) do
                if currentToken ~= searchToken then return end

                local Nome = string.lower(asset.name or "")
                local Id = tostring(asset.id)

                if string.find(Nome, Texto, 1, true) or string.find(Id, Texto, 1, true) then
                    local isFav = Favorites[Id] ~= nil
                    local slot = CreateEmote(asset, isFav)
                    if slot then
                        slot.Visible = true
                    end

                    itemsCreatedThisFrame = itemsCreatedThisFrame + 1
                    if itemsCreatedThisFrame >= 15 then
                        itemsCreatedThisFrame = 0
                        RunService.Heartbeat:Wait()
                    end
                end
            end
        else
            for _, obj in ipairs(SgzxEmtsScroll:GetChildren()) do
                if obj:IsA("ImageButton") then
                    if obj:GetAttribute("Initial") or Favorites[obj.Name] then
                        obj.Visible = true
                    else
                        obj.Visible = false
                    end
                end
            end
        end

        ReorderItems()
        RefreshLayout()
    end

    SearchBar:GetPropertyChangedSignal("Text"):Connect(function()
        task.spawn(UpdateSearch)
    end)

    task.spawn(function()
        local url = "https://raw.githubusercontent.com/psychoSAGAZ/Anima-es-e-emotes/refs/heads/main/EmoteSniper.json"
        local success, response = pcall(function() return game:HttpGet(url) end)

        if success and response then
            local parsed = HttpService:JSONDecode(response)
            if parsed and parsed.data then
                AllEmotesData = parsed.data
                local totalEmotes = #AllEmotesData

                local startIndex = math.max(1, totalEmotes - 499)

                for favId, favValue in pairs(Favorites) do
                    local name = "Emote"
                    if type(favValue) == "string" then
                        name = favValue
                    else
                        for _, asset in ipairs(AllEmotesData) do
                            if tostring(asset.id) == tostring(favId) then
                                name = asset.name
                                break
                            end
                        end
                    end
                    CreateEmote({id = favId, name = name}, true)
                end

                for i = startIndex, totalEmotes do
                    local asset = AllEmotesData[i]
                    if asset and not Favorites[tostring(asset.id)] then
                        local slot = CreateEmote(asset, false)
                        if slot then
                            slot:SetAttribute("Initial", true)
                        end
                    end
                end

                ReorderItems()
                RefreshLayout()
            end
        end
    end)
end

TabScript:AddButton({
    Name = "Gui de Emotes Roblox",
Description = "Aparece dentro da Ui de emotes do Brookhaven",
    Callback = function()
        LoadEmotesScript()
    end
})

TabScript:AddButton({
    Name = "Interface de Botões Antigas do Brookhaven(Irreversível)",
    Description = "Meio Bugado",
    Callback = function()
        -- ====================================================================
        -- PROTEÇÃO CONTRA DUPLA EXECUÇÃO
        -- ====================================================================
        if _G.ScriptJaExecutado then
            warn("O script já foi executado! Ignorando nova execução.")
            return
        end
        _G.ScriptJaExecutado = true

        local Players = game:GetService("Players")
        local LocalPlayer = Players.LocalPlayer
        local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
        local MainGUIHandler = PlayerGui:WaitForChild("MainGUIHandler")
        local MainButtons = MainGUIHandler:WaitForChild("MainButtons")
        local NoResetGUIHandler = PlayerGui:WaitForChild("NoResetGUIHandler")

        -- 0. DESATIVA O FRAME "New"
        local newFrame = MainButtons:FindFirstChild("New")
        if newFrame then
            newFrame.Visible = false
        end

        -- ====================================================================
        -- 1. EXCLUI OS BOTÕES "005Close" DOS CAMINHOS ESPECIFICADOS
        -- ====================================================================
        local caminhosClose = {
            {"NoResetGUIHandler", "CharacterThemeMenu", "Catalog", "Header", "CategoryTabs", "005Close"},
            {"NoResetGUIHandler", "CharacterNameMenu", "Catalog", "Header", "CategoryTabs", "005Close"},
            {"NoResetGUIHandler", "CharacterJobMenu", "Catalog", "Header", "CategoryTabs", "005Close"},
            {"NoResetGUIHandler", "PetsKidsMenu", "Catalog", "Header", "CategoryTabs", "005Close"}
        }

        for _, caminho in ipairs(caminhosClose) do
            local obj = PlayerGui
            for _, nome in ipairs(caminho) do
                if obj then
                    obj = obj:FindFirstChild(nome)
                end
            end
            if obj then
                obj:Destroy()
            end
        end

        -- ====================================================================
        -- 2. RECONFIGURA O CATEGORYTABS E UILISTLAYOUT DO PETSKIDSMENU
        -- ====================================================================
        local petsKidsTabs = NoResetGUIHandler:FindFirstChild("PetsKidsMenu")
            and NoResetGUIHandler.PetsKidsMenu:FindFirstChild("Catalog")
            and NoResetGUIHandler.PetsKidsMenu.Catalog:FindFirstChild("Header")
            and NoResetGUIHandler.PetsKidsMenu.Catalog.Header:FindFirstChild("CategoryTabs")

        if petsKidsTabs then
            petsKidsTabs.Size = UDim2.new(0, 300, 0, 29)
            petsKidsTabs.Position = UDim2.new(0, 10, 0, 18)

            local uiListLayout = petsKidsTabs:FindFirstChildOfClass("UIListLayout")
            if uiListLayout then
                uiListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
                uiListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
            end
        end

        -- ====================================================================
        -- 3. GERENCIAMENTO E DESATIVAÇÃO DOS FRAMES
        -- ====================================================================
        local menusParaGerenciar = {
            NoResetGUIHandler:FindFirstChild("PetsKidsMenu"),
            NoResetGUIHandler:FindFirstChild("CharacterThemeMenu"),
            NoResetGUIHandler:FindFirstChild("CharacterNameMenu"),
            NoResetGUIHandler:FindFirstChild("CharacterJobMenu")
        }

        local function fecharTodosOsMenus()
            for _, menu in ipairs(menusParaGerenciar) do
                if menu then
                    menu.Visible = false
                end
            end
        end

        -- Variável para guardar o último menu ativado (Inicia com CharacterNameMenu como padrão)
        local ultimoMenuAtivo = NoResetGUIHandler:FindFirstChild("CharacterNameMenu")

        -- Monitora trocas de menu para salvar a última escolha
        for _, menu in ipairs(menusParaGerenciar) do
            if menu then
                menu:GetPropertyChangedSignal("Visible"):Connect(function()
                    if menu.Visible then
                        ultimoMenuAtivo = menu
                    end
                end)
            end
        end

        -- ====================================================================
        -- 4. ESTRUTURA DOS FRAMES (FramePaiCustom e FrameFilhoCustom)
        -- ====================================================================
        if MainButtons:FindFirstChild("FramePaiCustom") then
            MainButtons.FramePaiCustom:Destroy()
        end

        local FramePai = Instance.new("Frame")
        FramePai.Name = "FramePaiCustom"
        FramePai.Size = UDim2.new(1, 0, 1, 0)
        FramePai.Active = false
        FramePai.BackgroundTransparency = 1
        FramePai.Parent = MainButtons

        local FrameFilho = Instance.new("Frame")
        FrameFilho.Name = "FrameFilhoCustom"
        FrameFilho.Size = UDim2.new(0, 70, 0, 400)
        FrameFilho.AnchorPoint = Vector2.new(1, 0)
        FrameFilho.Position = UDim2.new(1, 0, 0, 0)
        FrameFilho.BackgroundTransparency = 1
        FrameFilho.Parent = FramePai

        -- ====================================================================
        -- 5. CLONAGEM DO SLIDE
        -- ====================================================================
        local SlideClonado = nil
        local targetSlide = newFrame 
            and newFrame:FindFirstChild("Frame") 
            and newFrame.Frame:FindFirstChild("Frame") 
            and newFrame.Frame.Frame:FindFirstChild("Slide")

        if targetSlide then
            SlideClonado = targetSlide:Clone()
            SlideClonado.Size = UDim2.new(0, 300, 0, 60)
            SlideClonado.Position = UDim2.new(0, 713, 0, 25)
            SlideClonado.Visible = false
            SlideClonado.Parent = FramePai

            local slideGridLayout = SlideClonado:FindFirstChildOfClass("UIGridLayout")
            if slideGridLayout then
                slideGridLayout.CellSize = UDim2.new(0, 70, 0, 50)
                slideGridLayout.FillDirection = Enum.FillDirection.Vertical
                slideGridLayout.FillDirectionMaxCells = 1
            end

            -- Botão vermelho no Slide
            local slideButton = Instance.new("ImageButton")
            slideButton.Name = "Z_LastSlideButton"
            slideButton.LayoutOrder = 999999
            slideButton.BackgroundColor3 = Color3.fromRGB(170, 0, 0)
            slideButton.BackgroundTransparency = 0.3
            slideButton.Parent = SlideClonado

            local slideBtnCorner = Instance.new("UICorner")
            slideBtnCorner.CornerRadius = UDim.new(0, 8)
            slideBtnCorner.Parent = slideButton

            local slideBtnIcon = Instance.new("ImageLabel")
            slideBtnIcon.Name = "Icon"
            slideBtnIcon.Size = UDim2.new(1, 0, 1, 0)
            slideBtnIcon.Position = UDim2.new(0, 0, 0, 0)
            slideBtnIcon.BackgroundTransparency = 1
            slideBtnIcon.Image = "rbxassetid://6893025659"
            slideBtnIcon.Parent = slideButton

            slideButton.MouseButton1Click:Connect(function()
                SlideClonado.Visible = false
                fecharTodosOsMenus()
            end)
        end

        -- ====================================================================
        -- 6. CLONAGEM DO BUTTONS E BOTÃO PRINCIPAL (CUSTOM)
        -- ====================================================================
        local targetButtons = newFrame 
            and newFrame:FindFirstChild("Frame") 
            and newFrame.Frame:FindFirstChild("Frame") 
            and newFrame.Frame.Frame:FindFirstChild("Buttons")

        if targetButtons then
            local ButtonsClonado = targetButtons:Clone()
            ButtonsClonado.Size = UDim2.new(1, 0, 1, 0)
            ButtonsClonado.Position = UDim2.new(0, 0, 0, 0)
            ButtonsClonado.Parent = FrameFilho

            local gridLayout = ButtonsClonado:FindFirstChildOfClass("UIGridLayout")
            if gridLayout then
                gridLayout.CellSize = UDim2.new(1, 0, 0, 65)
                gridLayout.FillDirection = Enum.FillDirection.Horizontal
                gridLayout.FillDirectionMaxCells = 1
            end

            -- Conecta os outros botões do Buttons para fechar o Slide e menus
            for _, child in ipairs(ButtonsClonado:GetChildren()) do
                if child:IsA("GuiButton") then
                    child.MouseButton1Click:Connect(function()
                        if SlideClonado then
                            SlideClonado.Visible = false
                        end
                        fecharTodosOsMenus()
                    end)
                end
            end

            -- Cria o NOSSO botão dentro do Buttons
            local customButton = Instance.new("ImageButton")
            customButton.Name = "CustomImageButton"
            customButton.BackgroundTransparency = 0.6
            customButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            customButton.Parent = ButtonsClonado

            local uiCorner = Instance.new("UICorner")
            uiCorner.CornerRadius = UDim.new(0, 8)
            uiCorner.Parent = customButton

            local imageLabel = Instance.new("ImageLabel")
            imageLabel.Name = "CustomIcon"
            imageLabel.Size = UDim2.new(0.85, 0, 0.85, 0)
            imageLabel.Position = UDim2.new(0, 5, 0, 5)
            imageLabel.BackgroundTransparency = 1
            imageLabel.Image = "rbxassetid://82364297327086"
            imageLabel.Parent = customButton

            -- Ação do nosso botão customizado
            customButton.MouseButton1Click:Connect(function()
                fecharTodosOsMenus()

                if SlideClonado then
                    SlideClonado.Visible = not SlideClonado.Visible
                    
                    if SlideClonado.Visible and ultimoMenuAtivo then
                        ultimoMenuAtivo.Visible = true
                    end
                end
            end)
        end
    end
})

TabScript:AddButton({
    Name = "Deletar Brookhaven News",
    Description = "Faz Muira Zuada",
    Callback = function()
        local obj = workspace:FindFirstChild("BrookavenNewsSign")

        if obj then
            obj:Destroy()
        else
        end
    end
})

TabScript:AddSection({ Name = "Scripts Universal" })

TabScript:AddButton({
    Name = "FE Emotes By SAGAZx",
    Description = "",
    Callback = function()
 loadstring(game:HttpGet("https://sagazxsitex.vercel.app/api/raw/fe-emotes-dois"))()
    end
})

TabScript:AddButton({
    Name = "Expand Hotbar",
    Description = "Expande Sua Hotbar de 10 Ate 20 Slots",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/psychoSAGAZ/SAGAZx-HUB/refs/heads/main/Expand%20Hotbar%20"))()
    end
})

local ChatConnections = {}
local ChatEnabled = false

TabScript:AddToggle({
    Name = "Oculta Chat Global ",
    Description = "Certifique de Colocar o Chat em ''Aqui'' ",
    CurrentValue = false,
    Callback = function(Value)
        ChatEnabled = Value

        -- Desconecta tudo ao desativar
        if not Value then
            for _, Connection in ipairs(ChatConnections) do
                if Connection then
                    Connection:Disconnect()
                end
            end
            table.clear(ChatConnections)
            return
        end

        local CoreGui = game:GetService("CoreGui")

        local function RemoveChatParts()
            if not ChatEnabled then return end

            local Chat = CoreGui:FindFirstChild("ExperienceChat")
            if not Chat then return end

            local AppLayout = Chat:FindFirstChild("appLayout")
            if not AppLayout then return end

            local TopPadding = AppLayout:FindFirstChild("topPadding")
            if TopPadding then
                TopPadding:Destroy()
            end

            local ChannelBar = AppLayout:FindFirstChild("channelBar")
            if ChannelBar then
                ChannelBar:Destroy()
            end
        end

        RemoveChatParts()

        table.insert(ChatConnections, CoreGui.ChildAdded:Connect(function(Child)
            if not ChatEnabled then return end

            if Child.Name == "ExperienceChat" then
                task.wait()
                RemoveChatParts()

                local AppLayout = Child:FindFirstChild("appLayout") or Child:WaitForChild("appLayout", 10)
                if AppLayout then
                    table.insert(ChatConnections, AppLayout.ChildAdded:Connect(function()
                        if ChatEnabled then
                            task.wait()
                            RemoveChatParts()
                        end
                    end))
                end
            end
        end))

        local Chat = CoreGui:FindFirstChild("ExperienceChat")
        if Chat then
            local AppLayout = Chat:FindFirstChild("appLayout")
            if AppLayout then
                table.insert(ChatConnections, AppLayout.ChildAdded:Connect(function()
                    if ChatEnabled then
                        task.wait()
                        RemoveChatParts()
                    end
                end))
            end
        end
    end
})

local FlyGui = loadstring(game:HttpGet("https://raw.githubusercontent.com/psychoSAGAZ/SAGAZx-HUB/refs/heads/main/FLY%20GUI%20V3"))()

TabScript:AddToggle({
    Name = "Fly GUI",
    Description = "Faz Você Voar",
    Default = false,
    Callback = function(Value)
        if FlyGui then
            FlyGui.Enabled = Value
        end
    end
})

TabScript:AddButton({
    Name = "Fly Car",
    Description = "Faz Você Voar Com o Carro",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/raelhubfunctions/Save-scripts/refs/heads/main/CarMobile.lua"))()
    end
})

loadstring(game:HttpGet("https://raw.githubusercontent.com/psychoSAGAZ/SAGAZx-HUB/refs/heads/main/DRONE"))()

TabScript:AddToggle({
  Name = "Drone",
  Default = false,
  Callback = function(Value)
    Frame.Visible = Value -- Se Value for true, aparece. Se for false, some.
  end
})

local InvisLoaded = false

TabScript:AddToggle({
    Name = "FE Invisível",
    Description = "Deixa Você Invisível",
    Default = false,
    Callback = function(Value)
        if Value then
            if not InvisLoaded then
                InvisLoaded = true
                loadstring(game:HttpGet("https://raw.githubusercontent.com/psychoSAGAZ/SAGAZx-HUB/refs/heads/main/FE%20Invisible%20"))()
            end

            game:GetService("CoreGui").InvisButtonGui.Enabled = true
        else
            if game:GetService("CoreGui"):FindFirstChild("InvisButtonGui") then
                game:GetService("CoreGui").InvisButtonGui.Enabled = false
            end
        end
    end
})

loadstring(game:HttpGet("https://raw.githubusercontent.com/psychoSAGAZ/SAGAZx-HUB/refs/heads/main/Shiftlock%20"))()

TabScript:AddToggle({
    Name = "Shiftlock",
    Default = true, -- Mudado para true para o design do toggle começar ativado
    Callback = function(Value)
        if getgenv().ToggleShiftlockButton then
            if Value == true then
                getgenv().ToggleShiftlockButton(true)
            else
                -- Força o botão a sumir imediatamente, independente do shiftlock estar ativo ou não
                local CoreGui = game:GetService("CoreGui")
                local gui = CoreGui:FindFirstChild("Shiftlock (CoreGui)")
                if gui then
                    gui.Enabled = false
                end
            end
        end
    end
})

TabScript:AddButton({
    Name = "Shaders V1",
    Description = "Deixa o Brookhaven Bonito",
    Callback = function()
        loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-HDR-GRAPHICS-29409"))()
    end
})

TabScript:AddButton({
    Name = "Shaders V2",
    Description = "Deixa o Brookhaven Bonito",
    Callback = function()
        loadstring(game:HttpGet("https://rawscripts.net/raw/Brookhaven-RP-BrookHaven-UltraFX-44718"))()
    end
})
