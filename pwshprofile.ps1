# digitar notepad $PROFILE no seu terminal e colar isso

# Importa o módulo responsável por ler a linha de comando
Import-Module PSReadLine

# Ativa as cores para diferentes tokens da sintaxe
Set-PSReadLineOption -Colors @{
    Command            = 'Blue'       # Ex: git, docker, go
    Parameter          = 'Magenta'    # Ex: -Force, --version
    String             = 'Yellow'     # Ex: "meu texto"
    Operator           = 'Cyan'       # Ex: >, |, &&
    Variable           = 'Green'      # Ex: $MinhaVariavel
    Number             = 'DarkGray'   # Ex: 123
    Comment            = 'DarkGreen'  # Ex: # Isso é um comentário
}

Invoke-Expression (&starship init powershell)

# Corrige o fastfetch com imagem: ele desenha a imagem e depois sobe o cursor um número fixo
# de linhas para escrever as informações. Se a imagem fizer a janela rolar, as informações
# sobem demais e cobrem o prompt. Solução: reservar o espaço antes (rolar agora), voltar o
# cursor e então rodar o fastfetch de verdade.
function fastfetch {
    $rows = 18  # as informações têm 16 linhas e a imagem 14 (12 + 2 de padding); com uma folga
    $esc = [char]27
    [Console]::Write(("`n" * $rows) + "$esc[${rows}A")
    & (Get-Command fastfetch -CommandType Application | Select-Object -First 1).Source @args
}
