Set-Location "$PSScriptRoot/../.."

# Paths
$pathMainScript = Resolve-Path "Scripts/Main/Menu.ps1"

# Startup scripts

    <# dot sourcing #>
    . "Scripts/Config/Git-Branch.ps1"

    <# call operator #>
    & "Scripts/Config/DefaultFolders.ps1"

# Startup Modules
try {
    Import-Module "./Scripts/Config/Modules/Tab.psm1"
}
catch {
    Write-Host "    Erro ao carregar módulos" -ForegroundColor Red
    exit
}

# Set aliases
Set-Alias tab4 Write-Tab4
Set-Alias tab8 Write-Tab8

# Scripts Blocks
[scriptblock]$BackToMainMenu = {
    . $pathMainScript
}

[scriptblock]$InvalidResponse = {
    Clear-Host
        Write-Host ""
    Write-Host "    Resposta Inválida" -ForegroundColor Red
        Write-Host ""

        Start-Sleep -Seconds 1

    Clear-Host
    . $pathMainScript
}

[scriptblock]$ExitTerminalSession = {
    Clear-Host
    Start-Sleep -Milliseconds 250
    (Get-Process -Id $PID).CloseMainWindow()
}

[scriptblock]$PressAnyKey = {
    $null = [System.Console]::ReadKey($true)
}

[scriptblock]$MakeLog = {
    $GetLog = $true
    . "Scripts/Config/Log-Generator.ps1"
}

# Menu [GUI]
Clear-Host

    Write-Host ""
Write-Host "                    WinTools " -NoNewline
Write-Host "[${currentBranch}]" -ForegroundColor DarkGray
    Write-Host ""

    Start-Sleep -Milliseconds 500

# Options

    Write-Host ""
Write-Host "    Opções:"
    Write-Host ""

    Start-Sleep -Seconds 1
    
    Write-Host ""
Write-Host "        [1] Reparação do Windows"
Write-Host "        [2] Procurar por atualizações de Software"
Write-Host "        [3] Limpar arquivos temporários"
Write-Host "        [4] Otimizar unidades (Em breve)"
Write-Host "        [5] Acessar BIOS"
    Write-Host ""
Write-Host "    [X] Sair"
    Write-Host ""

$switchSelectOptions = Read-Host
switch ($switchSelectOptions) {
    # Options
    "1" {. "Scripts/Tools/SelectRepairType.ps1"}
    "2" {. "Scripts/Tools/SearchUpdateApps.ps1"}
    "3" {. "Scripts/Tools/Cleaning/TempClean.ps1"}
    "4" {. "Scripts/Tools/Defrag.ps1"}
    "5" {. "Scripts/Tools/Access-BIOS.ps1"}

    # Debug
    "exit" {exit}

    # Exit
    "X" {. $ExitTerminalSession}

    Default {. $InvalidResponse}
}