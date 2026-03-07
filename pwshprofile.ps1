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