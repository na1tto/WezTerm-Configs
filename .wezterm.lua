local wezterm = require 'wezterm'
local act = wezterm.action
local config = wezterm.config_builder()

-- ==========================================
-- 1. Configuração da Fonte
-- ==========================================
config.font = wezterm.font 'Monaspace Krypton NF'
config.font_size = 11.0

-- ==========================================
-- 2. Customização: Tema Catppuccin Mocha
-- ==========================================

-- Captura o esquema 'Mocha' original que já vem no WezTerm
local custom_espresso = wezterm.color.get_builtin_schemes()['Catppuccin Mocha']

-- Aplica os overrides do Espresso (fundos pretos/super escuros)
custom_espresso.background = '#000000'

-- Ajusta as cores da barra de abas para combinar com o novo fundo escuro
custom_espresso.tab_bar.background = '#010101'
custom_espresso.tab_bar.inactive_tab.bg_color = '#010101'
custom_espresso.tab_bar.inactive_tab_hover.bg_color = '#020202'
custom_espresso.tab_bar.new_tab.bg_color = '#010101'
custom_espresso.tab_bar.new_tab_hover.bg_color = '#020202'

-- Registra a nossa variação na lista de temas do WezTerm
config.color_schemes = {
    ['Catppuccin Espresso'] = custom_espresso,
}

-- Define o nosso novo tema customizado como o ativo
config.color_scheme = 'Catppuccin Espresso'

-- ==========================================
-- 3. Transparência e Efeito Blur (Fundo)
-- ==========================================
-- Define o nível de transparência (0.0 é totalmente transparente, 1.0 é opaco)
config.window_background_opacity = 0.88

-- Ativa o efeito de desfoque nativo do Windows 11
-- Opções válidas: 'Acrylic', 'Mica' ou 'Tabbed'
config.win32_system_backdrop = 'Acrylic'

-- ==========================================
-- 4. Ajustes Visuais Extras (Recomendado)
-- ==========================================
-- Esconde a barra de abas se houver apenas uma aba aberta
config.hide_tab_bar_if_only_one_tab = true
-- Oculta o ponteiro do mouse enquanto você digita no terminal
config.hide_mouse_cursor_when_typing = true

-- ==========================================
-- 5. Configuração de Atalhos (Keybindings)
-- ==========================================

-- Define a Tecla Líder como CTRL + a
-- O 'timeout_milliseconds' significa que você tem 1 segundo para apertar a próxima tecla
config.leader = { key = 'a', mods = 'CTRL', timeout_milliseconds = 1000 }

config.keys = {

    -- ========================================
    -- DIVIDIR A TELA (Panes)
    -- ========================================
    -- Leader + - (hífen) = Divide a tela horizontalmente (em cima e embaixo)
    {
        key = '-',
        mods = 'LEADER',
        action = act.SplitVertical { domain = 'CurrentPaneDomain' },
    },
    -- Leader + | (barra em pé) = Divide a tela verticalmente (lado a lado)
    {
        key = '|',
        mods = 'LEADER|SHIFT',
        action = act.SplitHorizontal { domain = 'CurrentPaneDomain' },
    },

    -- ========================================
    -- NAVEGAR ENTRE AS DIVISÕES
    -- ========================================
    -- Leader + Setas do Teclado = Pula para a tela correspondente
    { key = 'LeftArrow',  mods = 'LEADER', action = act.ActivatePaneDirection 'Left' },
    { key = 'RightArrow', mods = 'LEADER', action = act.ActivatePaneDirection 'Right' },
    { key = 'UpArrow',    mods = 'LEADER', action = act.ActivatePaneDirection 'Up' },
    { key = 'DownArrow',  mods = 'LEADER', action = act.ActivatePaneDirection 'Down' },

    -- ========================================
    -- FECHAR E DELETAR
    -- ========================================
    -- Leader + x = Fecha a divisão atual (ele vai pedir uma confirmação [Y/n])
    {
        key = 'x',
        mods = 'LEADER',
        action = act.CloseCurrentPane { confirm = true },
    },

    -- ========================================
    -- ABAS (Tabs)
    -- ========================================
    -- Leader + c = Cria uma nova aba (c de 'create')
    {
        key = 'c',
        mods = 'LEADER',
        action = act.SpawnTab 'CurrentPaneDomain',
    },
    -- Leader + p = Vai para a aba Anterior (p de 'previous')
    { key = 'p', mods = 'LEADER', action = act.ActivateTabRelative(-1) },
    -- Leader + n = Vai para a Próxima aba (n de 'next')
    { key = 'n', mods = 'LEADER', action = act.ActivateTabRelative(1) },

    -- ========================================
    -- JANELAS (Windows)
    -- ========================================
    -- Cria uma nova janela do WezTerm solta no sistema
    -- Vamos usar o atalho padrão sem o Leader aqui, apenas CTRL + SHIFT + N
    {
        key = 'n',
        mods = 'CTRL|SHIFT',
        action = act.SpawnWindow,
    },
}

-- ==========================================
-- 6. Tamanho Inicial da Janela
-- ==========================================
-- Define a largura (colunas) e altura (linhas) padrão ao abrir
config.initial_cols = 110
config.initial_rows = 30

-- Define o Windows PowerShell padrão como o programa inicial
config.default_prog = { 'pwsh.exe', '-NoLogo' }

return config
