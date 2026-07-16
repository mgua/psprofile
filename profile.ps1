# this is my powershell alias file
# mgua@tomware.it
# feb 2026 release
#
# may 31 2024:
#	added la/ga aliases to show alias list
#	added ex alias to open file explorer in a specific path or in current path 
#
# jul 30 2024:
#	added lv: list python virtual env folders with *venv* name (with folder size)
#	added se: select and activate python virtualenv (with venv)
#
# aug 16 2024:
#	added lla: to somewhat replicate the linux ls -lah command that suitably 
#	shows filesizes in adequate units
#
# aug 19 2024:
#	add alias visualization in psmenu
# 
# oct 02 2024: mgua
#	add mc alias for GNU Midnight Commander (choco install mc)
#	add secd alias to choose environment and change current folder to project folder
#
# jan 20 2025: mgua
#	chenged default oh-my-posh prompt to have python environment correctly shown
#	(switchd to slimfat theme)
#
# jul 17 2025: mgua
# 	added support for cygwin launch within powershell session. this allows to run posix
# 	commands within the same CLI, with lots of flexibility
# 	(alias is cyg)
#
# 	update midnight commander default path for 64bit version *not x86*
#
# dec 26 2025: mgua
#	improved nvim invocation with two approaches:
#	  1. Launch-NvimLocal: runs in current shell, preserves venv/PATH, works over SSH
#	     (aliases: nv, nvim, vi, vim)
#	  2. Launch-NvimNew: opens in new window/tab for clean environment
#	     (aliases: nvim-new, nv-new)
#	proper argument forwarding using @Arguments for all nvim options
#	
#	because of an error in the env variable $env:POSH_THEMES_PATH, we resorted to
#	recommend to clone the whole oh-my-posh repo in the user home folder
#		mkdir c:\Users\<user>\oh-my-posh
#		cd c:\Users\<user>\oh-my-posh
#		git clone https://github.com/JanDeDobbeleer/oh-my-posh.git .
#
# jan 07 2026: mgua
#	improved Launch-MidnightCommander: if mc.exe not found, fallback to far.exe
#	both mc and far now launch in the current working directory
#
# jan 14 2026: starting to add chezmoi integrations
#		chezdiff: chezdiff <file> 
#	edits with neovim the local dotfile showing differences with
#	chezmoi repo version
# 
# jan 16 2026: considerations about powerhell profile locations
# jan 17 2026: adjusted secd and other code for compatibility with bot versions of powershell
# jan 22 2026: mgua - added oo/omp alias to toggle Oh My Posh on/off
#              Oh My Posh toggle support - allows deactivating/reactivating OMP prompt
#
# jan 27 2026: mgua - Fixed CONFIG NOT FOUND issue with Oh My Posh
#              Added Resolve-OmpThemePath function that searches multiple fallback locations:
#              $env:POSH_THEMES_PATH, AppData\Local\Programs, ~/oh-my-posh, Chocolatey, etc.
#              Now gracefully handles missing $env:POSH_THEMES_PATH environment variable
#
# jan 31 2026: kimi branch
#              mgua+kimi - some refactoring: code relocated in sections.
#              oo alias adjusted to restore venv prompt
#
# feb 10 2026: adjustment to theme from slimfat to slimfat2 with better venv management
#
# feb 13 2026: mgua - reworked pinstall (Profile-Install):
#              - symlink is now the default (git pull updates take effect immediately)
#              - use -Copy flag for old copy behavior
#              - installs git post-merge hook to auto Unblock-File after git pull
#              - unblocks .ps1 files in repo during install
#              - shows installation plan with confirmation prompt before proceeding
#              - when OneDrive redirection detected, user chooses target (default: local)
#              - added -Local / -OneDrive switches to skip the prompt
#              - symlink failure now suggests enabling Developer Mode
#              - stale profile detection adapts to chosen location
#              - UpgradePsProfile also unblocks before sourcing updated profile
#              - oo alias: venv prompt now rendered in green (matching Activate.ps1)
#
# mar 05 2026: mgua + claude: debug a subtle error happening at first installs, in some 
#			   circumstances. [Environment]::GetFolderPath('MyDocuments') can return an 
#			   empty string in some environments (non-standard shell context, certain 
#			   corporate setups, etc.)
#			   fixed an error in rendering menus with over 20 items
#
# jun 05 2026:	mgua, changed se to select venv in current folder and not in user home 
#				folder like secd
#
# jul 06 2026: mgua + claude: added fzf integrations aliases fzl fzv fzcd
#                             PSReadLine version check at init, 
#                             offers elevated update (omp issue #7152)

# jul 16 2026: mgua + claude: added wup (winget update all)
#	wup: runs winget upgrade, parses the available upgrades (both the main
#	table and the "require explicit targeting" one), lets the user choose
#	packages to EXCLUDE (fzf multi-select if available, numbered fallback
#	otherwise), then upgrades everything else unattended and prints a
#	final report of what succeeded / failed / was skipped.
#
#	notes:
#	- winget upgrade has no json output, so we parse the fixed-width table
#	  using the column offsets of the header line (Name Id Version ...)
#	- packages whose Id got truncated by winget (ellipsis) are reported
#	  and skipped, since upgrading a truncated id would fail anyway.
#	  (widen the terminal and rerun to catch them)
#	- some installers may still pop a UAC prompt if the shell is not
#	  elevated: that is between windows and the installer, not winget.
#
# see https://github.com/mgua/psprofile.git
#
# save it in the file name specified by the $PROFILE variable
# if the file does not exist, we need to create it
#	New-Item -ItemType File -Path $PROFILE -Force
#
# C:\Users\<username>\Documents\profile.ps1 
#	this has to be the path pointed by the $profile variable 
# and could be different, like
#	c:\Users\<username>\Onedrive\Documents\...
#
# to reload execute (from a powershell prompt)
#	. $profile
#	
# to reload the alias file from the current folder, execute
#	. .\profile.ps1
#
# to see which powershell is running (they have different profile locations): 
# $PSVersionTable.PSVersion
#	Windows PowerShell (`powershell.exe`) - v5.1 
#		~\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1
#	PowerShell Core (`pwsh.exe`) - v7+
#		~\Documents\PowerShell\Microsoft.PowerShell_profile.ps1
#
# Unauthorized access error may require execution of:
#	Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
# 	If you still get error you may need to execute 
#	Unblock-File -Path .\profile.ps1
#	from the <user>\psprofile folder
#
# to fix readline errors, execute the following as admin
# Install-Module -Name PSReadLine -Force -SkipPublisherCheck
# see https://github.com/JanDeDobbeleer/oh-my-posh/issues/7152
#
# see https://stackoverflow.com/questions/24914589/how-to-create-permanent-powershell-aliases
#
# check last access time of a folder/file
# Get-ChildItem | Where-Object {$_.psiscontainer} | ForEach-Object {"{0}`t{1}" -f $_.name,$_.lastaccesstime}
#
#
# WANT TO DO:
#   svenv:	select virtual environemnt: allows to choose among the different 
#		venv_* folders present in c:\users\<user>
#		the chosen penvironment is then activated, after deactivating current
#		active environment (if any)
#		
#    swsl:	select wsl: allow to choose the wsl to run among the available ones
#
#    srdi:	select and run docker image (integrates with docker running in the
#		default wsl, shows the available images and launches the chosen one)
#
#      rl:	run the specified command and pipes the output thru less pager
#
#    pspe:	Powershell profile edit: allow editing this file, and reloads 
#		its contents after the changes
#   
#
# Oh My Posh theme configuration with robust path resolution
$script:OmpThemeName = "slimfat2.omp.json"
$script:OmpThemePath = $null
$script:OmpEnabled = $true

# Function to resolve the Oh My Posh theme path with fallbacks
function Resolve-OmpThemePath {
    param([string]$ThemeName)
    
    # List of potential theme locations (in priority order)
    $themePaths = @(
        # 1. User psprofile folder (custom themes override)
        "$env:USERPROFILE\psprofile\$ThemeName",
        # 2. Environment variable path (if set and not empty)
        $(if ($env:POSH_THEMES_PATH) { "$env:POSH_THEMES_PATH\$ThemeName" } else { $null }),
        # 3. Standard winget/scoop install location
        "$env:USERPROFILE\AppData\Local\Programs\oh-my-posh\themes\$ThemeName",
        # 4. Cloned oh-my-posh repo in user home
        "$env:USERPROFILE\oh-my-posh\themes\$ThemeName",
        # 5. Alternative clone location
        "$env:USERPROFILE\oh-my-posh-repo\themes\$ThemeName",
        # 6. Chocolatey install location
        "$env:ChocolateyInstall\lib\oh-my-posh\tools\themes\$ThemeName",
        # 7. System-wide install
        "$env:ProgramFiles\oh-my-posh\themes\$ThemeName"
    )
    
    foreach ($path in $themePaths) {
        if ($path -and (Test-Path $path -PathType Leaf)) {
            return $path
        }
    }
    
    return $null
}

# Resolve the theme path
$script:OmpThemePath = Resolve-OmpThemePath -ThemeName $script:OmpThemeName

# If theme not found, warn the user
if (-not $script:OmpThemePath) {
    Write-Host "WARNING: Oh My Posh theme '$script:OmpThemeName' not found in any standard location." -ForegroundColor Yellow
    Write-Host "  Searched locations:" -ForegroundColor Yellow
    Write-Host "    - $env:USERPROFILE\psprofile\" -ForegroundColor DarkGray
    Write-Host "    - `$env:POSH_THEMES_PATH: $env:POSH_THEMES_PATH" -ForegroundColor DarkGray
    Write-Host "    - $env:USERPROFILE\AppData\Local\Programs\oh-my-posh\themes\" -ForegroundColor DarkGray
    Write-Host "    - $env:USERPROFILE\oh-my-posh\themes\" -ForegroundColor DarkGray
    Write-Host "  To fix: Place theme in ~/psprofile/ or install oh-my-posh" -ForegroundColor Yellow
    $script:OmpEnabled = $false
}

# as of jan 17 2025 the posh themes supporting 
#	the python environment
#	the git branch
#	the local path
#
#	are:
#		tonybaloney
#		space
#		smothie
#		rudolfs-dark
#		rudolfs-light
#		powerlevel10k_modern
#		poshmon
#		slim
#		slimfat		(slimfat.omp.json)

# PSReadLine version check + guarded oh-my-posh init
# jul 06 2026: mgua + claude
#
# oh-my-posh init registers PSReadLine key handlers using
# Get-PSReadLineKeyHandler -Chord, which requires PSReadLine >= 2.1.
# Windows PowerShell 5.1 ships PSReadLine 2.0.0 in-box, causing
# "positional parameter cannot be found that accepts argument 'Spacebar'"
# errors at every profile load. See oh-my-posh issue #7152.
#
# This check warns once at startup and offers to launch an elevated
# PowerShell running the module update. Until updated, omp still
# initializes but with its key-handler errors silenced (only the
# transient prompt features are lost).

# ======================================================================
# PART 1: add this function near the top, e.g. after Resolve-OmpThemePath
# ======================================================================

$script:PSReadLineOk = $true

function Test-PSReadLineVersion {
    # returns $true if the loaded (or newest available) PSReadLine
    # is recent enough for oh-my-posh key handler registration
    $minVersion = [version]'2.1.0'

    $psrl = Get-Module -Name PSReadLine
    if (-not $psrl) {
        # not loaded yet (rare at profile time): check what's installed
        $psrl = Get-Module -Name PSReadLine -ListAvailable |
                Sort-Object Version -Descending |
                Select-Object -First 1
    }

    if ($psrl -and $psrl.Version -ge $minVersion) {
        return $true
    }

    $curVer = if ($psrl) { $psrl.Version } else { 'not found' }
    Write-Host ''
    Write-Host "psprofile: PSReadLine $curVer detected, oh-my-posh needs >= $minVersion" -ForegroundColor Yellow
    Write-Host '           (old versions cause Get-PSReadLineKeyHandler errors at startup)' -ForegroundColor Yellow
    Write-Host '           fix: Install-Module -Name PSReadLine -Force -SkipPublisherCheck  (elevated)' -ForegroundColor Yellow

    $ans = Read-Host '           launch elevated PowerShell to update PSReadLine now? [y/N]'
    if ($ans -match '^[Yy]') {
        $cmd = 'Install-Module -Name PSReadLine -Force -SkipPublisherCheck; ' +
               'Write-Host ''PSReadLine updated. Close ALL PowerShell windows and reopen.'' -ForegroundColor Green; ' +
               'Read-Host ''press Enter to close'''
        try {
            Start-Process -FilePath 'powershell.exe' -Verb RunAs -ArgumentList '-NoProfile', '-Command', $cmd
            Write-Host '           after the update completes, close ALL PowerShell windows and reopen' -ForegroundColor Cyan
        } catch {
            Write-Host '           elevation cancelled or failed, run the command manually as admin' -ForegroundColor Yellow
        }
    }
    return $false
}


function Invoke-OmpInit {
    # runs the oh-my-posh init scriptblock; when PSReadLine is too old,
    # silence its non-terminating key-handler errors instead of spamming
    if (-not $script:OmpThemePath) { return }

    $ompInit = [ScriptBlock]::Create(
        (oh-my-posh init pwsh --config $script:OmpThemePath --print) -join "`n"
    )

    if ($script:PSReadLineOk) {
        & $ompInit
    } else {
        $oldEap = $ErrorActionPreference
        $ErrorActionPreference = 'SilentlyContinue'
        & $ompInit
        $ErrorActionPreference = $oldEap
    }
}



function Toggle-OhMyPosh {
    <#
    .SYNOPSIS
        Toggle Oh My Posh prompt on/off
    .DESCRIPTION
        Deactivates Oh My Posh and restores default PowerShell prompt, 
        or reactivates OMP with the configured theme (slimfat).
    .EXAMPLE
        oo          # Toggle OMP on/off
        omp         # Toggle OMP on/off
    #>
    if ($script:OmpEnabled) {
        # Deactivate OMP - restore prompt with venv support
        # Venv prefix is rendered in green via Write-Host (matching Activate.ps1 behavior)
        function global:prompt {
            if ($env:VIRTUAL_ENV) {
                $venvName = Split-Path $env:VIRTUAL_ENV -Leaf
                Write-Host -NoNewline -ForegroundColor Green "($venvName) "
            }
            "PS $($executionContext.SessionState.Path.CurrentLocation)$('>' * ($nestedPromptLevel + 1)) "
        }
        $script:OmpEnabled = $false
        Write-Host "Oh My Posh: OFF (default prompt with venv support)" -ForegroundColor Yellow
    } else {
        # Try to resolve theme path if not already set
        if (-not $script:OmpThemePath) {
            $script:OmpThemePath = Resolve-OmpThemePath -ThemeName $script:OmpThemeName
        }
        
        if ($script:OmpThemePath -and (Test-Path $script:OmpThemePath)) {
            # Reactivate OMP
            Invoke-OmpInit
            $script:OmpEnabled = $true
            Write-Host "Oh My Posh: ON ($($script:OmpThemePath | Split-Path -Leaf))" -ForegroundColor Green
        } else {
            Write-Host "Oh My Posh: Cannot enable - theme file not found" -ForegroundColor Red
            Write-Host "  Expected: $script:OmpThemeName" -ForegroundColor DarkGray
            Write-Host "  Run 'Resolve-OmpThemePath -ThemeName $script:OmpThemeName' to debug" -ForegroundColor DarkGray
        }
    }
}


########################### by hapylestat menu routines BEGIN ######################
# taken from https://gist.github.com/hapylestat/b940d13b7d272fb6105a1146ddcd4e2a
# by https://github.com/hapylestat
# referenced by https://stackoverflow.com/questions/17576015/powershell-menu-selection-like-grub-curses-etc
#
## USAGE #
# $bad = "Item1","Item2"
# $selection = Menu $bad "Select menu item"
# 
# Switch ($selection){
#     0 {
#         Write-Host "Menu item 0"
#     }
#     1 {
#      Write-Host "Menu item 1"
#     }
# }


function moveCursor{ param($position)
  $host.UI.RawUI.CursorPosition = $position
}


function RedrawMenuItems{ 
    param ([array]$menuItems, $oldMenuPos=0, $menuPosition=0, $currPos)
    
    # +1 comes from leading new line in the menu
    $menuLen = $menuItems.Count + 1
    $fcolor = $host.UI.RawUI.ForegroundColor
    $bcolor = $host.UI.RawUI.BackgroundColor
    $menuOldPos = New-Object System.Management.Automation.Host.Coordinates(0, ($currPos.Y - ($menuLen - $oldMenuPos)))
    $menuNewPos = New-Object System.Management.Automation.Host.Coordinates(0, ($currPos.Y - ($menuLen - $menuPosition)))
    
    moveCursor $menuOldPos
    Write-Host "`t" -NoNewLine
    Write-Host "$oldMenuPos. $($menuItems[$oldMenuPos])" -fore $fcolor -back $bcolor -NoNewLine

    moveCursor $menuNewPos
    Write-Host "`t" -NoNewLine
    Write-Host "$menuPosition. $($menuItems[$menuPosition])" -fore $bcolor -back $fcolor -NoNewLine

    moveCursor $currPos
}

function DrawMenu { param ([array]$menuItems, $menuPosition, $menuTitle)
    $fcolor = $host.UI.RawUI.ForegroundColor
    $bcolor = $host.UI.RawUI.BackgroundColor

    $menuwidth = $menuTitle.length + 4
    Write-Host "`t" -NoNewLine;    Write-Host ("=" * $menuwidth) -fore $fcolor -back $bcolor
    Write-Host "`t" -NoNewLine;    Write-Host " $menuTitle " -fore $fcolor -back $bcolor   # fixed: was $menuTitel (typo)
    Write-Host "`t" -NoNewLine;    Write-Host ("=" * $menuwidth) -fore $fcolor -back $bcolor
    Write-Host ""
    for ($i = 0; $i -lt $menuItems.Count; $i++) {   # fixed: was -le .length (off-by-one)
        Write-Host "`t" -NoNewLine
        if ($i -eq $menuPosition) {
            Write-Host "$i. $($menuItems[$i])" -fore $bcolor -back $fcolor -NoNewline
            Write-Host "" -fore $fcolor -back $bcolor
        } else {
            Write-Host "$i. $($menuItems[$i])" -fore $fcolor -back $bcolor
        }
    }
    Write-Host ""
}

function Menu { param ([array]$menuItems, $menuTitle = "MENU")
    # Robust menu: records start position BEFORE drawing, then uses full redraw
    # on each keypress.  Avoids the old partial-redraw cursor-math which broke
    # when the menu was taller than the visible viewport (e.g. 20+ venv items).
    # Returns the selected index, or -1 if the user pressed Escape.
    if ($menuItems.Count -eq 0) { return -1 }

    $pos = 0
    # $menuLines = header(3) + blank(1) + items(N) + trailing-blank(1) = N + 5
    $menuLines = $menuItems.Count + 5

    $oldCursorVisible = [Console]::CursorVisible
    [Console]::CursorVisible = $false

    DrawMenu $menuItems $pos $menuTitle
    # Cursor is now exactly $menuLines below where the menu started.

    $vkeycode = 0
    while ($vkeycode -ne 13) {                          # 13 = Enter
        $press = $host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
        $vkeycode = $press.VirtualKeyCode
        if ($vkeycode -eq 27) { break }                 # 27 = Escape: cancel

        $oldPos = $pos
        if ($vkeycode -eq 38 -and $pos -gt 0)                      { $pos-- }   # Up arrow
        if ($vkeycode -eq 40 -and $pos -lt ($menuItems.Count - 1)) { $pos++ }   # Down arrow

        if ($pos -ne $oldPos) {
            # Move cursor back to the top of the menu using buffer-consistent
            # [Console] API (avoids getter/setter mismatch in Windows Terminal).
            $topY = [Console]::CursorTop - $menuLines
            if ($topY -lt 0) { $topY = 0 }
            [Console]::SetCursorPosition(0, $topY)
            DrawMenu $menuItems $pos $menuTitle
        }
    }

    [Console]::CursorVisible = $oldCursorVisible
    if ($vkeycode -eq 27) {
        Write-Host ""
        return -1
    }
    Write-Output $pos
}

########################### by hapylestat menu routines END ######################






function Main-Menu {
    param (
        [string]$Title = 'Main Menu'
    )
    Write-Host "================ $Title ================"
    Write-Host "1: for Help"
    Write-Host "2: Install Options"
    Write-Host "3: Editor option"
    Write-Host "4: Show customized aliases"
    Write-Host "Q: quit"

    $selection = Read-Host "Please make a selection"
    switch ($selection) {
        '1' { psMenu-Help }
        '2' { psMenu-Install-Options }
        '3' { psMenu-Editor-Options }
        '4' { cat c:/users/mgua/psprofile/profile.ps1 | grep ^Set-Alias }
        'q' { return }  # Quit
    }
}

function psMenu-Help {
        Write-Host '================================================================== ' 
        Write-Host 'psprofile: a tool to manage powershell profile' 
        Write-Host '           see https://github.com/mgua/psprofile' 
        Write-Host ' ' 
        Write-Host 'Main commands:' 
        Write-Host '  pinstall: activates profile for next opened powershell' 
        Write-Host '  psmenu:   allows components installations'
        Write-Host '  pspe:     edit psprofile' 
        Write-Host ' ' 
        Write-Host 'Customizations:' 
        Write-Host '  See bottom part of the code in profile.ps1 to edit your aliases' 
        Write-Host '================================================================== ' 
}


function psMenu-Install-Options {
    param (
        [string]$Title = 'Install Options'
    )
    Write-Host "================ $Title ================"
    Write-Host "1: Upgrade PowerShell (winget)" 
    Write-Host "2: install NerdFonts (pwshell)"
    Write-Host "3: install/upgrade git (winget)"
    Write-Host "4: install/upgrade oh-my-posh (winget)"
    Write-Host "5: install/upgrade chocolatey (winget)"
    Write-Host "6: install/upgrade notepad++ (winget)"
    Write-Host "7: install/upgrade Microsoft vscode (winget)"
    Write-Host "8: install/upgrade neovim (winget)"
    Write-Host "="
    Write-Host "9: winget upgrade --all (possibly dangerous)"
    Write-Host "C: install chocolatey (pwshell)"
    Write-Host "T: choco install/upgrade bat curl fd fzf mingw make"
    Write-Host "U: upgrade psprofile (this tool) [possibly overwriting local mods]"
    Write-Host "W: install/upgrade wt Windows Terminal"
    Write-Host "X: install/upgrade wt Windows Terminal (ws2022)"
    Write-Host "="
    Write-Host "G: install/upgrade WINGET package installer (pwshell)"
    Write-Host "Q: to quit."

    $selection = Read-Host "Please make a selection"
    switch ($selection) {
        '1' { winget install Microsoft.Powershell }
        '2' { Install_HackNerdFonts }
        '3' { winget install git.git }
        '4' { winget install JanDeDobbeleer.OhMyPosh }
        '5' { winget install chocolatey.chocolatey }
        '6' { winget install notepad++.notepad++ }
        '7' { winget install vscode }
        '8' { winget install neovim.neovim }
	'9' { winget upgrade --all }
	'C' { Install_Chocolatey }
	'T' { choco install bat curl fd fzf mingw make }
	'U' { UpgradePsProfile }
	'W' { winget install --id Microsoft.WindowsTerminal }
	'X' { Install_WindowsTerminal_on_ws2022 }
	'G' { Add-AppxPackage -RegisterByFamilyName -MainPackage Microsoft.DesktopAppInstaller_8wekyb3d8bbwe }
        'q' { return }  # Quit
    }
}

function Install_HackNerdFonts {
	# another install option is choco install -y hack-nerd-font
	# Find-Module -name NerdFonts -AllVersions
	Install-Module -Name NerdFonts
	Import-Module -Name NerdFonts -DisableNameChecking
	# Install-Nerdfont -? to see all the available fonts
	#
	Install-NerdFont -Name Hack
}


function Install_Chocolatey {
	# from chocolatey.org website
	Set-ExecutionPolicy Bypass -Scope Process -Force; [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072; iex ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))
}


function Install_WindowsTerminal_on_ws2022 {
	# choco install microsoft.windows.terminal
	# from https://serverdecode.com/install-terminal-windows-server/
	#
	Invoke-WebRequest -Uri https://aka.ms/Microsoft.VCLibs.x64.14.00.Desktop.appx -outfile Microsoft.VCLibs.x86.14.00.Desktop.appx
 	Import-Module appx
	# Add-AppxPackage Microsoft.VCLibs.x86.14.00.Desktop.appx
	Invoke-WebRequest -Uri https://github.com/microsoft/terminal/releases/download/v1.18.3181.0/Microsoft.WindowsTerminal_1.18.3181.0_8wekyb3d8bbwe.msixbundle_Windows10_PreinstallKit.zip -outfile Microsoft.WindowsTerminal_1.18.3181.0_8wekyb3d8bbwe.msixbundle_Windows10_PreinstallKit.zip
 	# from inside this zip, the x64 preinstall object has to be installed with add-appxpackage
  	Add-AppxPackage Microsoft.UI.Xaml.2.8_8.2310.30001.0_x64__8wekyb3d8bbwe.appx
   	# then we download the actual terminal app
	Invoke-WebRequest -Uri https://github.com/microsoft/terminal/releases/download/v1.18.3181.0/Microsoft.WindowsTerminal_1.18.3181.0_8wekyb3d8bbwe.msixbundle -outfile Microsoft.WindowsTerminal_1.18.3181.0_8wekyb3d8bbwe.msixbundle
 	#not ok. sorry
	Add-AppxPackage Microsoft.WindowsTerminal_1.18.3181.0_8wekyb3d8bbwe.msixbundle
}


function psMenu-Editor-Options {
    param (
        [string]$Title = 'Install Options'
    )
    Write-Host "================ $Title ================"
    Write-Host "1: customize vscode"
    Write-Host "2: customize notepad++"
    Write-Host "3: customize neovim (mgua kickstart)"
    Write-Host "Q: to quit."

    $selection = Read-Host "Please make a selection"
    switch ($selection) {
        '1' { 
	      Write-Host "see https://code.visualstudio.com/docs/getstarted/settings" 
              Write-Host "you can sync your vscode settings to your github account" 
	    }
        '2' { 
	      Write-Host "see https://www.npp-user-manual.org/docs/preferences/#style-configurator" 
              Write-Host "default per user configs go in %AppData%\notepad++"
	    }
        '3' { 
	      Write-Host "cd ~/AppData/local/nvim"
	      Write-Host "you can execute git clone https://github.com/mgua/mg-nvim-2025"
	      }
        'q' { return }  # Quit
    }
}


function UpgradePsProfile {
	# upgrade this tool, downloading new version in current folder, via git
	# we expect that the folder from which the command is run is the one where the initial
	# git clone was performed
	# CAUTION. this overwrites local changes
	Write-Host "UpgradePsProfile: to be run from folder where psprofile was git-cloned"
	Write-Host "                  CAUTION: git pull may overwrite local changes not committed"
	pause "Press ENTER to continue, or CTRL-C to cancel"
	git add .
	git pull

	# Unblock files before sourcing (post-merge hook handles future pulls,
	# but on first run the hook may not exist yet)
	Write-Host "Unblocking .ps1 files..." -ForegroundColor Cyan
	Get-ChildItem -Path . -Filter "*.ps1" -Recurse | Unblock-File -ErrorAction SilentlyContinue

	. .\profile.ps1
	& pinstall
}


function Profile-Install {
	<#
	.SYNOPSIS
	Installs psprofile: symlinks profile.ps1 to both PowerShell profile locations,
	sets up git post-merge hook to auto-unblock files, and unblocks current files.
	
	.DESCRIPTION
	Full psprofile installation:
	- Unblocks all .ps1 files in the psprofile repo folder
	- Creates symbolic links from both PS 5.1 and PS 7+ profile paths to profile.ps1
	  (symlinks mean git pull updates take effect immediately, no reinstall needed)
	- Installs a git post-merge hook that auto-runs Unblock-File after git pull
	  (prevents Windows from blocking scripts downloaded via git)
	- When OneDrive Documents redirection is detected, lets user choose target location
	  (defaults to local Documents, not OneDrive)
	
	.PARAMETER Copy
	If specified, copies the file instead of creating symlinks.
	With copy mode, you must re-run pinstall after each git pull.
	
	.PARAMETER Local
	If specified, forces installation to local Documents path (skips OneDrive prompt).
	
	.PARAMETER OneDrive
	If specified, forces installation to OneDrive Documents path (skips prompt).
	
	.EXAMPLE
	pinstall              # Symlink install (recommended)
	pinstall -Copy        # Copy install (no admin/DevMode needed, but needs re-run after updates)
	pinstall -Local       # Force local Documents path
	pinstall -OneDrive    # Force OneDrive Documents path
	#>
	param (
		[switch]$Copy,
		[switch]$Local,
		[switch]$OneDrive
	)
	
	$currentFolder = Get-Location
	$newProfile = Join-Path $currentFolder "profile.ps1"
	
	if (-not (Test-Path $newProfile)) {
		Write-Host "Profile source not found: [$newProfile]" -ForegroundColor Red
		Write-Host "Run this command from the psprofile repo folder." -ForegroundColor Yellow
		return
	}
	
	# Detect Documents locations
	$oneDriveDocuments = [Environment]::GetFolderPath('MyDocuments')
	$localDocuments = Join-Path $env:USERPROFILE "Documents"
	$isOneDriveRedirected = (-not [string]::IsNullOrEmpty($oneDriveDocuments)) -and ($oneDriveDocuments -ne $localDocuments)
	
	# Determine target Documents folder
	$targetDocuments = $localDocuments  # default: local
	
	if ($isOneDriveRedirected) {
		if ($OneDrive) {
			$targetDocuments = $oneDriveDocuments
		} elseif ($Local) {
			$targetDocuments = $localDocuments
		} else {
			# Interactive choice
			Write-Host ""
			Write-Host ("=" * 70) -ForegroundColor Cyan
			Write-Host "  OneDrive Documents redirection detected" -ForegroundColor Yellow
			Write-Host ("=" * 70) -ForegroundColor Cyan
			Write-Host ""
			Write-Host "  L) Local path:    $localDocuments" -ForegroundColor Green
			Write-Host "  O) OneDrive path: $oneDriveDocuments" -ForegroundColor Gray
			Write-Host ""
			$locChoice = Read-Host "  Install to Local or OneDrive? [L/o]"
			if ($locChoice -match '^[Oo]') {
				$targetDocuments = $oneDriveDocuments
			} else {
				$targetDocuments = $localDocuments
			}
		}
	}
	
	# Define both profile paths
	$profilePaths = @{
		"Windows PowerShell 5.1" = Join-Path $targetDocuments "WindowsPowerShell\Microsoft.PowerShell_profile.ps1"
		"PowerShell Core 7+"     = Join-Path $targetDocuments "PowerShell\Microsoft.PowerShell_profile.ps1"
	}
	
	$installMethod = if ($Copy) { "COPY" } else { "SYMLINK (recommended)" }
	$hasGitRepo = Test-Path (Join-Path $currentFolder ".git")
	
	# === Show installation plan ===
	Write-Host ""
	Write-Host ("=" * 70) -ForegroundColor Cyan
	Write-Host "  psprofile installation plan" -ForegroundColor Cyan
	Write-Host ("=" * 70) -ForegroundColor Cyan
	Write-Host ""
	Write-Host "  Source:  $newProfile" -ForegroundColor Green
	Write-Host "  Method:  $installMethod" -ForegroundColor Green
	Write-Host "  Target:  $targetDocuments" -ForegroundColor Green
	Write-Host ""
	
	Write-Host "  Profile targets:" -ForegroundColor Yellow
	foreach ($psVersion in $profilePaths.Keys) {
		Write-Host "    [$psVersion]" -ForegroundColor Gray
		Write-Host "    $($profilePaths[$psVersion])" -ForegroundColor Gray
	}
	Write-Host ""
	
	Write-Host "  Actions:" -ForegroundColor Yellow
	Write-Host "    1. Unblock all .ps1 files in repo folder" -ForegroundColor Gray
	if (-not $Copy) {
		Write-Host "    2. Create symlinks to profile.ps1 (git pull updates take effect immediately)" -ForegroundColor Gray
	} else {
		Write-Host "    2. Copy profile.ps1 (must re-run pinstall after each git pull)" -ForegroundColor Gray
	}
	if ($hasGitRepo) {
		Write-Host "    3. Install git post-merge hook (auto Unblock-File after git pull)" -ForegroundColor Gray
	}
	Write-Host ""
	Write-Host ("=" * 70) -ForegroundColor Cyan
	Write-Host ""
	
	# === Confirmation ===
	$confirm = Read-Host "Proceed with installation? [Y/n]"
	if ($confirm -and $confirm -notmatch '^[Yy]') {
		Write-Host "Installation cancelled." -ForegroundColor Yellow
		return
	}
	
	# === Step 1: Unblock .ps1 files ===
	Write-Host ""
	Write-Host "Step 1: Unblocking .ps1 files..." -ForegroundColor Cyan
	$unblockedCount = 0
	Get-ChildItem -Path $currentFolder -Filter "*.ps1" -Recurse | ForEach-Object {
		Unblock-File -Path $_.FullName -ErrorAction SilentlyContinue
		$unblockedCount++
	}
	Write-Host "  Unblocked $unblockedCount file(s)" -ForegroundColor Green
	
	# === Step 2: Install profile to both PS locations ===
	Write-Host ""
	Write-Host "Step 2: Installing profile..." -ForegroundColor Cyan
	$symlinkFailed = $false
	
	foreach ($psVersion in $profilePaths.Keys) {
		$targetProfile = $profilePaths[$psVersion]
		$targetDir = Split-Path $targetProfile -Parent
		
		Write-Host "  $psVersion" -ForegroundColor Cyan
		Write-Host "    Target: $targetProfile"
		
		# Ensure target directory exists
		if (-not (Test-Path $targetDir)) {
			Write-Host "    Creating directory: $targetDir" -ForegroundColor Yellow
			New-Item -ItemType Directory -Path $targetDir -Force | Out-Null
		}
		
		# Remove existing file/link if present
		if (Test-Path $targetProfile) {
			$existingItem = Get-Item $targetProfile -Force
			$linkInfo = if ($existingItem.LinkType) { "symlink -> $($existingItem.Target)" } else { "file" }
			Write-Host "    Removing existing $linkInfo" -ForegroundColor Yellow
			Remove-Item $targetProfile -Force
		}
		
		if ($Copy) {
			Copy-Item $newProfile $targetProfile
			Write-Host "    Copied successfully" -ForegroundColor Green
		} else {
			try {
				New-Item -ItemType SymbolicLink -Path $targetProfile -Target $newProfile -ErrorAction Stop | Out-Null
				Write-Host "    Symlink created successfully" -ForegroundColor Green
			} catch {
				$symlinkFailed = $true
				Write-Host "    Symlink failed - falling back to copy" -ForegroundColor Red
				Copy-Item $newProfile $targetProfile
				Write-Host "    Copied successfully" -ForegroundColor Green
			}
		}
	}
	
	# Show symlink help if any failed
	if ($symlinkFailed) {
		Write-Host ""
		Write-Host "  Symlink hint: enable Windows Developer Mode to create symlinks without admin:" -ForegroundColor Yellow
		Write-Host "    Settings > System > For developers > Developer Mode: ON" -ForegroundColor Gray
		Write-Host "    Then re-run: pinstall" -ForegroundColor Gray
		Write-Host "    Or run PowerShell as Administrator" -ForegroundColor Gray
	}
	
	# === Step 3: Install git post-merge hook ===
	if ($hasGitRepo) {
		Write-Host ""
		Write-Host "Step 3: Installing git post-merge hook..." -ForegroundColor Cyan
		$hooksDir = Join-Path $currentFolder ".git\hooks"
		$hookFile = Join-Path $hooksDir "post-merge"
		
		if (-not (Test-Path $hooksDir)) {
			New-Item -ItemType Directory -Path $hooksDir -Force | Out-Null
		}
		
		# Hook script: unblocks .ps1 files after git merge/pull
		$hookContent = @"
#!/bin/sh
# psprofile: auto-unblock .ps1 files after git pull
# Installed by: pinstall (Profile-Install)
powershell.exe -NoProfile -Command "Get-ChildItem -Path '.' -Recurse -Filter '*.ps1' | Unblock-File"
"@
		
		# Check if hook already exists
		if (Test-Path $hookFile) {
			$existingHook = Get-Content $hookFile -Raw -ErrorAction SilentlyContinue
			if ($existingHook -match "psprofile") {
				Write-Host "    Post-merge hook already installed, updating" -ForegroundColor Yellow
			} else {
				Write-Host "    WARNING: existing post-merge hook found (not from psprofile)" -ForegroundColor Red
				Write-Host "    Backing up to: post-merge.bak" -ForegroundColor Yellow
				Copy-Item $hookFile "$hookFile.bak"
			}
		}
		
		Set-Content -Path $hookFile -Value $hookContent -NoNewline -Encoding utf8
		Write-Host "    Post-merge hook installed" -ForegroundColor Green
		Write-Host "    Future git pull will auto-unblock .ps1 files" -ForegroundColor Green
	}
	
	# === Step 4: Clean up stale profiles in the OTHER location ===
	if ($isOneDriveRedirected) {
		$otherDocuments = if ($targetDocuments -eq $localDocuments) { $oneDriveDocuments } else { $localDocuments }
		$otherLabel = if ($targetDocuments -eq $localDocuments) { "OneDrive" } else { "local" }
		if ([string]::IsNullOrEmpty($otherDocuments)) {
			Write-Host "  (skipping stale profile check: secondary Documents path unavailable)" -ForegroundColor DarkGray
		} else {
		$stalePaths = @(
			(Join-Path $otherDocuments "WindowsPowerShell\Microsoft.PowerShell_profile.ps1"),
			(Join-Path $otherDocuments "PowerShell\Microsoft.PowerShell_profile.ps1")
		)
		
		$foundStale = $false
		foreach ($stalePath in $stalePaths) {
			if (Test-Path $stalePath) {
				if (-not $foundStale) {
					Write-Host ""
					Write-Host "Note: Profile(s) also found in $otherLabel location:" -ForegroundColor Yellow
					$foundStale = $true
				}
				Write-Host "    $stalePath" -ForegroundColor Gray
			}
		}
		
		if ($foundStale) {
			Write-Host "    These may cause confusion. Consider deleting them." -ForegroundColor Yellow
		}
		} # end else (otherDocuments not empty)
	}
	
	# === Summary ===
	Write-Host ""
	Write-Host ("=" * 70) -ForegroundColor Cyan
	Write-Host "  Installation complete!" -ForegroundColor Green
	if (-not $Copy -and -not $symlinkFailed) {
		Write-Host "  Profile is symlinked: git pull updates take effect immediately." -ForegroundColor Green
	} elseif (-not $Copy -and $symlinkFailed) {
		Write-Host "  Profile was copied (symlink failed). Re-run after enabling Developer Mode." -ForegroundColor Yellow
	} else {
		Write-Host "  Profile was copied. Re-run pinstall after each git pull." -ForegroundColor Yellow
	}
	if ($hasGitRepo) {
		Write-Host "  Post-merge hook active: .ps1 files auto-unblocked after git pull." -ForegroundColor Green
	}
	Write-Host "  Restart PowerShell sessions to load the new profile." -ForegroundColor Cyan
	Write-Host ("=" * 70) -ForegroundColor Cyan
}




function Get-ExecutablePath {
	# given an executable name, finds the full path
	# you can also use where.exe executablename
	# (this was generated by bing)
    param (
        [Parameter(Mandatory=$true)]
        [string]$ExecutableName
    )
    $path = Get-Command $ExecutableName | Select-Object -ExpandProperty Path
    return $path
}


function Select-Identity {
    <#
    .SYNOPSIS
        Switch SSH and Git identity by selecting from available identity profiles.
    .DESCRIPTION
        Lists identity profiles where both ~/.gitconfig_<id> and ~/.ssh/config_<id> exist.
        Backs up current configs to .bak and copies selected identity configs in place.
        Also switches SSH keys: id_rsa_<id> -> id_rsa (and .pub files).
    .EXAMPLE
        sid              # Interactive menu to select identity
        Select-Identity  # Same as above
    #>
    
    $homeDir = $env:USERPROFILE
    $sshDir = Join-Path $homeDir ".ssh"
    
    # Find all .gitconfig_* files
    $gitconfigFiles = Get-ChildItem -Path $homeDir -Filter ".gitconfig_*" -File -Force -ErrorAction SilentlyContinue
    
    # Find all .ssh/config_* files  
    $sshConfigFiles = Get-ChildItem -Path $sshDir -Filter "config_*" -File -Force -ErrorAction SilentlyContinue
    
    if (-not $gitconfigFiles -or -not $sshConfigFiles) {
        Write-Host "No identity profiles found." -ForegroundColor Yellow
        Write-Host ""
        Write-Host "Expected file pairs:" -ForegroundColor Cyan
        Write-Host "  ~/.gitconfig_<identity>     (e.g., .gitconfig_work, .gitconfig_personal)"
        Write-Host "  ~/.ssh/config_<identity>    (e.g., config_work, config_personal)"
        Write-Host "  ~/.ssh/id_rsa_<identity>    (optional: e.g., id_rsa_work, id_rsa_personal)"
        Write-Host ""
        Write-Host "Create matching pairs to enable identity switching." -ForegroundColor Gray
        return
    }
    
    # Extract identity names from gitconfig files
    $gitIdentities = @{}
    foreach ($file in $gitconfigFiles) {
        $id = $file.Name -replace '^\.gitconfig_', ''
        $gitIdentities[$id] = $file.FullName
    }
    
    # Extract identity names from ssh config files
    $sshIdentities = @{}
    foreach ($file in $sshConfigFiles) {
        $id = $file.Name -replace '^config_', ''
        $sshIdentities[$id] = $file.FullName
    }
    
    # Find identities that exist in BOTH locations
    $validIdentities = @()
    $gitOnly = @()
    $sshOnly = @()
    
    foreach ($id in $gitIdentities.Keys) {
        if ($sshIdentities.ContainsKey($id)) {
            $validIdentities += $id
        } else {
            $gitOnly += $id
        }
    }
    
    foreach ($id in $sshIdentities.Keys) {
        if (-not $gitIdentities.ContainsKey($id)) {
            $sshOnly += $id
        }
    }
    
    # Report mismatches
    if ($gitOnly.Count -gt 0 -or $sshOnly.Count -gt 0) {
        Write-Host ""
        Write-Host "Warning: Some identity files are incomplete (missing pair):" -ForegroundColor Yellow
        foreach ($id in $gitOnly) {
            Write-Host "  .gitconfig_$id exists, but .ssh/config_$id is missing" -ForegroundColor Gray
        }
        foreach ($id in $sshOnly) {
            Write-Host "  .ssh/config_$id exists, but .gitconfig_$id is missing" -ForegroundColor Gray
        }
        Write-Host ""
    }
    
    if ($validIdentities.Count -eq 0) {
        Write-Host "No complete identity profiles found (need both .gitconfig_<id> and .ssh/config_<id>)." -ForegroundColor Red
        return
    }
    
    # Sort identities alphabetically
    $validIdentities = $validIdentities | Sort-Object
    
    # Show current identity info
    Write-Host ""
    Write-Host "Current Identity Configuration:" -ForegroundColor Cyan
    $currentGitconfig = Join-Path $homeDir ".gitconfig"
    $currentSshConfig = Join-Path $sshDir "config"
    $currentIdRsa = Join-Path $sshDir "id_rsa"
    
    if (Test-Path $currentGitconfig) {
        $gitUser = git config --global user.name 2>$null
        $gitEmail = git config --global user.email 2>$null
        if ($gitUser -or $gitEmail) {
            Write-Host "  Git: $gitUser <$gitEmail>" -ForegroundColor White
        } else {
            Write-Host "  Git: (configured, no user info)" -ForegroundColor Gray
        }
    } else {
        Write-Host "  Git: (no .gitconfig)" -ForegroundColor Gray
    }
    
    if (Test-Path $currentSshConfig) {
        Write-Host "  SSH config: exists" -ForegroundColor White
    } else {
        Write-Host "  SSH config: (no config)" -ForegroundColor Gray
    }
    
    if (Test-Path $currentIdRsa) {
        Write-Host "  SSH key: id_rsa exists" -ForegroundColor White
    } else {
        Write-Host "  SSH key: (no id_rsa)" -ForegroundColor Gray
    }
    
    Write-Host ""
    Write-Host "Available Identities:" -ForegroundColor Cyan
    
    # Show which identities have SSH keys available
    foreach ($id in $validIdentities) {
        $keyPath = Join-Path $sshDir "id_rsa_$id"
        $hasKey = Test-Path $keyPath
        if ($hasKey) {
            Write-Host "  $id (has SSH key)" -ForegroundColor Green
        } else {
            Write-Host "  $id (no SSH key)" -ForegroundColor Gray
        }
    }
    Write-Host ""
    
    # Use the Menu function for selection
    $selection = Menu $validIdentities "Select Identity"
    if ($selection -lt 0) { return }   # Escape pressed
    $selectedId = $validIdentities[$selection]
    
    Write-Host ""
    Write-Host "Switching to identity: $selectedId" -ForegroundColor Green
    
    # Define file paths for .gitconfig
    $gitconfigSource = Join-Path $homeDir ".gitconfig_$selectedId"
    $gitconfigTarget = Join-Path $homeDir ".gitconfig"
    $gitconfigBackup = Join-Path $homeDir ".gitconfig.bak"
    
    # Define file paths for SSH config
    $sshConfigSource = Join-Path $sshDir "config_$selectedId"
    $sshConfigTarget = Join-Path $sshDir "config"
    $sshConfigBackup = Join-Path $sshDir "config.bak"
    
    # Define file paths for SSH keys
    $idRsaSource = Join-Path $sshDir "id_rsa_$selectedId"
    $idRsaTarget = Join-Path $sshDir "id_rsa"
    $idRsaBackup = Join-Path $sshDir "id_rsa.bak"
    $idRsaPubSource = Join-Path $sshDir "id_rsa_$selectedId.pub"
    $idRsaPubTarget = Join-Path $sshDir "id_rsa.pub"
    $idRsaPubBackup = Join-Path $sshDir "id_rsa.pub.bak"
    
    # Backup and copy .gitconfig
    if (Test-Path $gitconfigTarget) {
        Copy-Item -Path $gitconfigTarget -Destination $gitconfigBackup -Force
        Write-Host "  Backed up .gitconfig -> .gitconfig.bak" -ForegroundColor Gray
    }
    Copy-Item -Path $gitconfigSource -Destination $gitconfigTarget -Force
    Write-Host "  Copied .gitconfig_$selectedId -> .gitconfig" -ForegroundColor White
    
    # Backup and copy SSH config
    if (Test-Path $sshConfigTarget) {
        Copy-Item -Path $sshConfigTarget -Destination $sshConfigBackup -Force
        Write-Host "  Backed up .ssh/config -> .ssh/config.bak" -ForegroundColor Gray
    }
    Copy-Item -Path $sshConfigSource -Destination $sshConfigTarget -Force
    Write-Host "  Copied .ssh/config_$selectedId -> .ssh/config" -ForegroundColor White
    
    # Backup and copy SSH private key (if exists)
    if (Test-Path $idRsaSource) {
        if (Test-Path $idRsaTarget) {
            Copy-Item -Path $idRsaTarget -Destination $idRsaBackup -Force
            Write-Host "  Backed up .ssh/id_rsa -> .ssh/id_rsa.bak" -ForegroundColor Gray
        }
        Copy-Item -Path $idRsaSource -Destination $idRsaTarget -Force
        Write-Host "  Copied .ssh/id_rsa_$selectedId -> .ssh/id_rsa" -ForegroundColor White
    } else {
        Write-Host "  Note: No id_rsa_$selectedId found, SSH key unchanged" -ForegroundColor Yellow
    }
    
    # Backup and copy SSH public key (if exists)
    if (Test-Path $idRsaPubSource) {
        if (Test-Path $idRsaPubTarget) {
            Copy-Item -Path $idRsaPubTarget -Destination $idRsaPubBackup -Force
            Write-Host "  Backed up .ssh/id_rsa.pub -> .ssh/id_rsa.pub.bak" -ForegroundColor Gray
        }
        Copy-Item -Path $idRsaPubSource -Destination $idRsaPubTarget -Force
        Write-Host "  Copied .ssh/id_rsa_$selectedId.pub -> .ssh/id_rsa.pub" -ForegroundColor White
    } else {
        if (Test-Path $idRsaSource) {
            Write-Host "  Note: No id_rsa_$selectedId.pub found, public key unchanged" -ForegroundColor Yellow
        }
    }
    
    # Show new identity
    Write-Host ""
    Write-Host "Identity switched successfully!" -ForegroundColor Green
    $newGitUser = git config --global user.name 2>$null
    $newGitEmail = git config --global user.email 2>$null
    if ($newGitUser -or $newGitEmail) {
        Write-Host "  Git identity: $newGitUser <$newGitEmail>" -ForegroundColor Cyan
    }
}



# the following snippet comes from bing codepilot
# 
# $env_path = "C:\path\to\env"
# $command = "python my_script.py"
# $activate_script = "$env_path\Scripts\activate.ps1"
# 
# Start-Process powershell -ArgumentList "-NoExit", "-Command", "& '$activate_script'; $command"
# 


function Launch-NvimLocal {
	# Launch nvim in the current shell context
	# This preserves Python venv, environment variables, and works over SSH
	# mgua - jan 2026
	
	param(
		[Parameter(ValueFromRemainingArguments=$true)]
		[string[]]$Arguments
	)
	
	# Get the actual nvim EXECUTABLE, explicitly looking for .exe files only
	# This avoids finding our own alias which would cause recursion
	$nvimCmd = Get-Command nvim.exe -CommandType Application -ErrorAction SilentlyContinue
	
	if (-not $nvimCmd) {
		# Fallback: search common installation paths
		$commonPaths = @(
			"$env:ProgramFiles\Neovim\bin\nvim.exe",
			"${env:ProgramFiles(x86)}\Neovim\bin\nvim.exe",
			"$env:LOCALAPPDATA\Programs\Neovim\bin\nvim.exe",
			"$env:USERPROFILE\scoop\shims\nvim.exe"
		)
		
		foreach ($path in $commonPaths) {
			if (Test-Path $path) {
				$nvimPath = $path
				break
			}
		}
		
		if (-not $nvimPath) {
			Write-Host "Error: nvim.exe not found in PATH or common locations" -ForegroundColor Red
			return
		}
	} else {
		$nvimPath = $nvimCmd.Source
	}
	
	# Execute nvim with arguments
	& $nvimPath @Arguments
}


function Launch-NvimNew {
	# Launch nvim in a new shell/window
	# Useful for clean environment, but won't work over SSH
	# mgua - jan 2026
	
	param(
		[Parameter(ValueFromRemainingArguments=$true)]
		[string[]]$Arguments
	)
	
	# Check if we're in an SSH session
	if ($env:SSH_CLIENT -or $env:SSH_CONNECTION -or $env:SSH_TTY) {
		Write-Host "Warning: SSH session detected. Cannot open new window." -ForegroundColor Yellow
		Write-Host "         Falling back to local invocation (use 'nv' or 'nvim' for SSH)." -ForegroundColor Yellow
		Write-Host ""
		Launch-NvimLocal @Arguments
		return
	}
	
	# Get the actual nvim EXECUTABLE, explicitly looking for .exe files only
	$nvimCmd = Get-Command nvim.exe -CommandType Application -ErrorAction SilentlyContinue
	
	if (-not $nvimCmd) {
		$commonPaths = @(
			"$env:ProgramFiles\Neovim\bin\nvim.exe",
			"${env:ProgramFiles(x86)}\Neovim\bin\nvim.exe",
			"$env:LOCALAPPDATA\Programs\Neovim\bin\nvim.exe",
			"$env:USERPROFILE\scoop\shims\nvim.exe"
		)
		
		foreach ($path in $commonPaths) {
			if (Test-Path $path) {
				$nvimPath = $path
				break
			}
		}
		
		if (-not $nvimPath) {
			Write-Host "Error: nvim.exe not found in PATH or common locations" -ForegroundColor Red
			return
		}
	} else {
		$nvimPath = $nvimCmd.Source
	}
	
	# Properly escape and quote arguments for passing to new shell
	$escapedArgs = @()
	foreach ($arg in $Arguments) {
		if ($arg -match '[\s"'']') {
			$escaped = $arg -replace '"', '`"'
			$escapedArgs += "`"$escaped`""
		} else {
			$escapedArgs += $arg
		}
	}
	$argString = $escapedArgs -join ' '
	
	# Try Windows Terminal first (if available)
	if (Get-Command wt.exe -ErrorAction SilentlyContinue) {
		Write-Host "Launching nvim in new Windows Terminal tab..." -ForegroundColor Green
		Start-Process wt.exe -ArgumentList "-w 0 nt pwsh.exe -NoExit -Command `"& '$nvimPath' $argString`""
	} 
	else {
		Write-Host "Launching nvim in new PowerShell window..." -ForegroundColor Green
		$command = "& '$nvimPath' $argString"
		Start-Process pwsh.exe -ArgumentList "-NoExit -Command `"$command`""
	}
}


function Launch-NotepadPlusPlus {
	$command = "`"c:\program files\notepad++\notepad++.exe`""
	$parameters = $args -join ' '
		if ($parameters) {
			Start-Process -FilePath $command -ArgumentList $parameters
		} else {
			Start-Process -FilePath $command
		}
}


function Launch-Explorer {
	$command = "`"c:\windows\explorer.exe`""
	$parameters = $args -join ' '
		if ($parameters) {
			Start-Process -FilePath $command -ArgumentList $parameters
		} else {
			# if no parameters are passed open current folder
			Start-Process -FilePath $command -ArgumentList "."
		}
}

function Launch-CygwinBash {
	$command = "`"c:\cygwin64\bin\bash`""
	$parameters = "-l" -join ' '
		if ($parameters) {
			Start-Process -FilePath $command -ArgumentList $parameters -NoNewWindow -Wait
		} else {
			# if no parameters are passed open current folder
			Start-Process -FilePath $command -ArgumentList "." -NoNewWindow -Wait
		}
}



function Launch-MidnightCommander {
	# jan 07 2026: mgua
	# improved to fallback to FAR Manager if mc.exe is not available
	# both mc and far now launch in the current working directory
	
	# Define possible paths for Midnight Commander
	$mcPaths = @(
		"C:\Program Files\Midnight Commander\mc.exe",
		"C:\Program Files (x86)\Midnight Commander\mc.exe"
	)
	
	# Define possible paths for FAR Manager
	$farPaths = @(
		"C:\Program Files\Far Manager\far.exe",
		"C:\Program Files (x86)\Far Manager\far.exe"
	)
	
	# Get current working directory
	$workingDir = (Get-Location).Path
	
	# Try to find mc.exe
	$mcExe = $null
	foreach ($path in $mcPaths) {
		if (Test-Path $path) {
			$mcExe = $path
			break
		}
	}
	
	# Also check if mc is in PATH
	if (-not $mcExe) {
		$mcCmd = Get-Command mc.exe -ErrorAction SilentlyContinue
		if ($mcCmd) {
			$mcExe = $mcCmd.Path
		}
	}
	
	# If mc found, use it
	if ($mcExe) {
		$parameters = $args -join ' '
		if ($parameters) {
			Start-Process -FilePath $mcExe -ArgumentList $parameters -WorkingDirectory $workingDir -NoNewWindow -Wait
		} else {
			Start-Process -FilePath $mcExe -WorkingDirectory $workingDir -NoNewWindow -Wait
		}
		return
	}
	
	# mc not found, try FAR Manager
	$farExe = $null
	foreach ($path in $farPaths) {
		if (Test-Path $path) {
			$farExe = $path
			break
		}
	}
	
	# Also check if far is in PATH
	if (-not $farExe) {
		$farCmd = Get-Command far.exe -ErrorAction SilentlyContinue
		if ($farCmd) {
			$farExe = $farCmd.Path
		}
	}
	
	# If FAR found, use it
	if ($farExe) {
		Write-Host "mc.exe not found, using FAR Manager instead" -ForegroundColor Yellow
		$parameters = $args -join ' '
		if ($parameters) {
			Start-Process -FilePath $farExe -ArgumentList $parameters -WorkingDirectory $workingDir -NoNewWindow -Wait
		} else {
			Start-Process -FilePath $farExe -WorkingDirectory $workingDir -NoNewWindow -Wait
		}
		return
	}
	
	# Neither found
	Write-Host "Error: Neither Midnight Commander (mc.exe) nor FAR Manager (far.exe) found." -ForegroundColor Red
	Write-Host "Install mc with: choco install mc" -ForegroundColor Yellow
	Write-Host "Install FAR with: choco install far" -ForegroundColor Yellow
}


function Admin-Edit-Hosts {
	# edit c:\windows\system32\drivers\etc\hosts from admin mode
	$command = "`"c:\program files\notepad++\notepad++.exe`""
	$parameters = "c:\windows\system32\drivers\etc\hosts" -join ' '
	Write-Host "Admin-Edit-Hosts: [$command] [$parameters]"
	#Start-Process -FilePath $command -ArgumentList "c:\windows\system32\drivers\etc\hosts" -Verb RunAs
	Start-Process -FilePath $command -ArgumentList $parameters -Verb RunAs 
}

function Admin-Run-HostEdit {
	# see https://github.com/mgua/hostedit
	$command = "powershell"
	$parameters = "c:\windows\system32\drivers\etc\hostedit.ps1" -join ' '
	Write-Host "Admin-Run-HostEdit: [$command] [$parameters] (see https://github.com/mgua/hostedit )"
	Start-Process -FilePath $command -ArgumentList $parameters -Verb RunAs 
}


function psProfileEdit {
	param()
	notepad.exe "$PROFILE"
}

# chezmoi integrations BEGIN ##################################################

function chezdiff {
    param(
        [Parameter(Mandatory=$true)]
        [string]$Path
    )
    $sourcePath = chezmoi source-path $Path
    nvim -d $Path $sourcePath
}

# chezmoi integrations END  ###################################################



function Alias-cdh {
    Set-Location -Path $env:USERPROFILE 
    Get-Location
}


function lsll {
   dir -Force
}


function Select-VirtualEnvironment {
    # Function to select and activate a Python virtual environment
    # Lists *venv* folders in the CURRENT folder
    # Uses the built-in Menu function for selection
    # Activates the selected environment

    # Resolve the current working directory (filesystem path)
    $currentPath = (Get-Location).Path

    # Find *venv* folders in the current folder
    $venvFolders = @(Get-ChildItem -Path $currentPath -Directory -Filter "*venv*" | Select-Object -ExpandProperty Name)

    if ($venvFolders.Count -eq 0) {
        Write-Host "No virtual environment folders found in $currentPath" -ForegroundColor Yellow
        return
    }

    # Use the Menu function for selection
    Write-Host ""
    Write-Host "Virtual Environments in $currentPath" -ForegroundColor Cyan
    $selection = Menu $venvFolders "Select Environment"
    if ($selection -lt 0) { return }   # Escape pressed

    # Get the selected folder name
    $selectedEnv = $venvFolders[$selection]
    # Use nested Join-Path for compatibility with both PS 5.1 and PS Core 7+
    $activateScript = Join-Path (Join-Path $currentPath $selectedEnv) "Scripts\Activate.ps1"

    if (Test-Path $activateScript) {
        # Deactivate current environment if one is active
        if ($env:VIRTUAL_ENV) {
            Write-Host "Deactivating current environment: $env:VIRTUAL_ENV" -ForegroundColor Yellow
            deactivate
        }
        
        Write-Host "Activating: $selectedEnv" -ForegroundColor Green
        & $activateScript
    } else {
        Write-Host "Activate script not found at: $activateScript" -ForegroundColor Red
    }
}


function Select-VirtualEnvironmentCd {
    # Function to select and activate a Python virtual environment
    # Lists venv_* folders in the user's home directory
    # Uses the built-in Menu function for selection
    # Activates the selected environment
    # changes current folder to the project folder if present

    # Find venv_* folders in user home directory (venv_prjname<N>)
    $venvFolders = @(Get-ChildItem -Path $env:USERPROFILE -Directory -Filter "venv_*" | Select-Object -ExpandProperty Name)

    if ($venvFolders.Count -eq 0) {
        Write-Host "No virtual environment (venv_*) folders found in $env:USERPROFILE" -ForegroundColor Yellow
        return
    }

    # Use the Menu function for selection
    Write-Host ""
    Write-Host "Virtual Environments venv_* in $env:USERPROFILE" -ForegroundColor Cyan
    $selection = Menu $venvFolders "Select Environment"
    if ($selection -lt 0) { return }   # Escape pressed

    # Get the selected folder name (venv_<envname>)
    $selectedEnv = $venvFolders[$selection]
    # Use nested Join-Path for compatibility with both PS 5.1 and PS Core 7+
    $activateScript = Join-Path (Join-Path $env:USERPROFILE $selectedEnv) "Scripts\Activate.ps1"
    $projFolder = $selectedEnv -replace 'venv_', ''
    $projFolderPath = Join-Path $env:USERPROFILE "$projFolder"

    if (Test-Path $activateScript) {
        # Deactivate current environment if one is active
        if ($env:VIRTUAL_ENV) {
            Write-Host "Deactivating current environment: $env:VIRTUAL_ENV" -ForegroundColor Yellow
            deactivate
        }
        
        Write-Host "Activating: $selectedEnv" -ForegroundColor Green
        & $activateScript
    } else {
        Write-Host "Activate script not found at: $activateScript" -ForegroundColor Red
    }
    if (Test-Path $projFolderPath) {
        Write-Host "Going to Project Folder: $projFolderPath" -ForegroundColor Green
        Set-Location -Path $projFolderPath 
        Get-Location
    } else {
        Write-Host "Project Folder not found: $projFolderPath" -ForegroundColor Red
    }
    
}

function ListVenvFolders {
    param (
        [string]$Path = $env:USERPROFILE
    )

    # Get all directories matching *venv* at the specified path
    $venvFolders = Get-ChildItem -Path $Path -Directory -Filter "*venv*" -ErrorAction SilentlyContinue

    if (-not $venvFolders) {
        Write-Host "No directories matching '*venv*' found at path: $Path"
        return
    }

    foreach ($folder in $venvFolders) {
        # Calculate the size of the folder
        $folderSize = (Get-ChildItem -Path $folder.FullName -Recurse -File -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum

        # Convert size to a human-readable format
        $sizeInMB = "{0:N2} MB" -f ($folderSize / 1MB)
        $sizeInGB = "{0:N2} GB" -f ($folderSize / 1GB)

        # Display the folder name and its size
        if ($folderSize -ge 1GB) {
            Write-Host "$($folder.Name): $sizeInGB"
        } else {
            Write-Host "$($folder.Name): $sizeInMB"
        }
    }
}


# Function to get file size in human-readable format
function Get-FileSizeString {
    param (
        [long]$sizeInBytes
    )

    $sizeKB = $sizeInBytes / 1KB
    $sizeMB = $sizeKB / 1024
    $sizeGB = $sizeMB / 1024

    if ($sizeGB -ge 1) {
        return "{0:N2} GB" -f $sizeGB
    } elseif ($sizeMB -ge 1) {
        return "{0:N2} MB" -f $sizeMB
    } else {
        return "{0:N0} KB" -f $sizeKB
    }
}


function Alias-lla {
    # mgua aug 16 2024
    Get-ChildItem -Force | Format-Table -AutoSize Name, @{Name="LastWriteTime";Expression={$_.LastWriteTime.ToString("yyyy/MM/dd HH:mm:ss")}}, @{Name="Size";Expression={Get-FileSizeString $_.Length}}, @{Name="Mode";Expression={$_.Mode}}
}


function Get-LinuxLs {
    param (
        [Parameter(ValueFromRemainingArguments=$true)]
        [string[]]$Arguments
    )
    
    # Initialize default parameters
    $showHidden = $false
    $detailed = $false
    $humanReadable = $false
    
    # Parse arguments if present
    if ($Arguments) {
        foreach ($arg in $Arguments) {
            # Handle combined or separate flags
            if ($arg -match '^-') {
                if ($arg -match 'l') { $detailed = $true }
                if ($arg -match 'a') { $showHidden = $true }
                if ($arg -match 'h') { $humanReadable = $true }
            }
        }
    }
    
    # Function to convert size to human readable format
    function Format-FileSize {
        param ([long]$size)
        $suffix = "B", "K", "M", "G", "T", "P", "E"
        $index = 0
        while ($size -gt 1024 -and $index -lt ($suffix.Count - 1)) {
            $size = $size / 1024
            $index++
        }
        
        # Format with proper rounding
        if ($index -eq 0) {
            return "{0,6}B" -f $size # Bytes don't need decimal places
        }
        else {
            return "{0,5:N1}{1}" -f $size, $suffix[$index]
        }
    }
    
    # Build Get-ChildItem parameters
    $params = @{}
    if ($showHidden) {
        $params.Force = $true  # Show hidden files
    }
    
    # Get items
    $items = Get-ChildItem @params
    
    # Display items
    if ($detailed) {
        $items | ForEach-Object {
            # Create Linux-style permission string
            $mode = switch ($_.Mode) {
                'd*' { 'd' }
                default { '-' }
            }
            $mode += if ($_.Mode -match 'r') {'r'} else {'-'}
            $mode += if ($_.Mode -match 'w') {'w'} else {'-'}
            $mode += if ($_.Mode -match 'x') {'x'} else {'-'}
            $mode += '------'  # Group and Others permissions (simplified)
            
            # Format size based on -h flag
            $size = if ($humanReadable) {
                Format-FileSize $_.Length
            }
            else {
                "{0,10}" -f $_.Length
            }
            
            # Format last write time
            $time = $_.LastWriteTime.ToString("MMM dd HH:mm")
            
            # Output in ls -l format
            "{0}  1 {1}  {2} {3}  {4} {5}" -f $mode, 
                                             $_.Owner, 
                                             $_.Group, 
                                             $size, 
                                             $time, 
                                             $_.Name
        }
    }
    else {
        # Simple listing
        $items | Select-Object -ExpandProperty Name
    }
}


function Set-AliasSafe {
    # Helper function to safely set aliases, handling AllScope and ReadOnly options
    param(
        [Parameter(Mandatory=$true)]
        [string]$Name,
        [Parameter(Mandatory=$true)]
        [string]$Value,
        [string]$Description = ""
    )
    
    # Check if alias already exists
    $existingAlias = Get-Alias -Name $Name -ErrorAction SilentlyContinue
    
    if ($existingAlias) {
        # Check if it has AllScope option
        if ($existingAlias.Options -match 'AllScope') {
            # Must preserve AllScope when redefining
            Set-Alias -Name $Name -Value $Value -Description $Description -Option AllScope -Force -Scope Global
        } else {
            # Normal alias, just force override
            Set-Alias -Name $Name -Value $Value -Description $Description -Force
        }
    } else {
        # New alias, set normally
        Set-Alias -Name $Name -Value $Value -Description $Description
    }
}


function Get-GitStatus {
    param(
        [Parameter(ValueFromRemainingArguments=$true)]
        $args
    )
    git status $args
}

# fzf layered search: fzl / fzv / fzcd
# jul 06 2026: mgua + claude
#
#   fzl [path]           layered fzf search on files, prints selection(s)
#                        (add -Multi to enable Tab multi-selection)
#   fzv [path] [-Viewer] layered fzf search + view selected file, then back to search
#                        viewer autodetected: less > bat > mcview > far > more
#   fzcd [path]          layered fzf search on folders, cd to selection
#
#   keys inside fzf:
#     type query         fzf extended syntax: foo  ^foo  foo$  'foo  !foo (AND between terms)
#     Ctrl-L             freeze current matches as a new layer, start clean query on top
#     Ctrl-B             back: drop last frozen layer
#     Ctrl-P             toggle preview window (bat/type for files, dir for folders)
#     Enter              accept (fzl: print, fzv: view and come back, fzcd: cd)
#     Esc                quit
#
#   requires fzf (choco install fzf), fd recommended (choco install fd)
#   fd is faster and respects .gitignore; fallback is Get-ChildItem -Recurse


function Invoke-FzfLayers {
    # Core engine: layered/incremental fzf search.
    # Each Ctrl-L freezes the current matches (via fzf --filter) as the new
    # input set, so following queries only search inside the survivors.
    # A breadcrumb of frozen queries is shown in the fzf header.
    param(
        [string]$Path = '.',
        [ValidateSet('File','Directory')]
        [string]$ItemType = 'File',
        [switch]$Multi,
        [scriptblock]$OnSelect,     # if given: invoked per selected item, loop continues
        [switch]$PreviewVisible     # start with preview window open
    )

    if (-not (Get-Command fzf -ErrorAction SilentlyContinue)) {
        Write-Host 'fzl: fzf not found. Install with: choco install fzf (see psmenu -> I -> T)' -ForegroundColor Yellow
        return
    }

    # ---- gather initial item list -------------------------------------
    $haveFd = [bool](Get-Command fd -ErrorAction SilentlyContinue)
    if ($haveFd) {
        if ($ItemType -eq 'File') { $items = @(fd --type f . $Path) }
        else                      { $items = @(fd --type d . $Path) }
    } else {
        if ($ItemType -eq 'File') {
            $items = @(Get-ChildItem -Path $Path -Recurse -File -ErrorAction SilentlyContinue |
                       ForEach-Object { $_.FullName })
        } else {
            $items = @(Get-ChildItem -Path $Path -Recurse -Directory -ErrorAction SilentlyContinue |
                       ForEach-Object { $_.FullName })
        }
    }
    if ($items.Count -eq 0) {
        Write-Host "fzl: no items found under '$Path'" -ForegroundColor Yellow
        return
    }

    # ---- preview command (fzf runs it through cmd.exe on windows) -----
    if ($ItemType -eq 'File') {
        if (Get-Command bat -ErrorAction SilentlyContinue) {
            $preview = 'bat --color=always --style=numbers --line-range=:200 {}'
        } else {
            $preview = 'type {}'
        }
    } else {
        $preview = 'dir {}'
    }
    if ($PreviewVisible) { $pwin = 'right,50%' } else { $pwin = 'right,50%,hidden' }

    # utf8 so accented filenames survive the pipe to/from fzf
    $oldEnc = [Console]::OutputEncoding
    [Console]::OutputEncoding = [Text.Encoding]::UTF8
    try {
        # layer stack: frozen queries + snapshot of items at each depth
        $stack = New-Object 'System.Collections.Generic.List[string]'
        $bases = New-Object 'System.Collections.Generic.List[object]'
        $bases.Add($items)

        while ($true) {
            if ($stack.Count -gt 0) { $crumb = $stack -join ' > ' } else { $crumb = '(none)' }
            $header = "layers: $crumb   [C-L freeze | C-B back | C-P preview | Enter pick | Esc quit]"
            $prompt = 'L{0}> ' -f $stack.Count

            $fzfArgs = @(
                '--print-query'
                '--expect=ctrl-l,ctrl-b'
                '--header', $header
                '--prompt', $prompt
                '--preview', $preview
                '--preview-window', $pwin
                '--bind', 'ctrl-p:toggle-preview'
            )
            if ($Multi) { $fzfArgs += '--multi' }

            $out  = @($items | fzf @fzfArgs)
            $code = $LASTEXITCODE

            if ($code -eq 130) { return }    # Esc / Ctrl-C: quit
            if ($code -eq 2) {
                Write-Host 'fzl: fzf reported an error' -ForegroundColor Red
                return
            }

            # output layout with --print-query + --expect:
            #   line 0: query, line 1: key pressed ('' = Enter), lines 2+: selection
            $query = ''; $key = ''; $sel = @()
            if ($out.Count -ge 1) { $query = $out[0] }
            if ($out.Count -ge 2) { $key   = $out[1] }
            if ($out.Count -ge 3) { $sel   = @($out[2..($out.Count - 1)]) }

            if ($key -eq 'ctrl-l') {
                # freeze: re-run current query non-interactively, matches become new base
                if ($query) {
                    $filtered = @($items | fzf --filter $query)
                    if ($filtered.Count -gt 0) {
                        $stack.Add($query)
                        $bases.Add($filtered)
                        $items = $filtered
                    }
                    # zero matches: silently ignore, freezing would leave nothing to search
                }
                continue
            }

            if ($key -eq 'ctrl-b') {
                # back: pop last layer, restore previous item snapshot
                if ($stack.Count -gt 0) {
                    $stack.RemoveAt($stack.Count - 1)
                    $bases.RemoveAt($bases.Count - 1)
                    $items = $bases[$bases.Count - 1]
                }
                continue
            }

            # Enter
            if ($sel.Count -eq 0) { continue }   # enter on empty match list: stay
            if ($OnSelect) {
                foreach ($s in $sel) { & $OnSelect $s }
                continue                          # come back for another selection
            }
            return $sel
        }
    }
    finally {
        [Console]::OutputEncoding = $oldEnc
    }
}


function Invoke-FzfView {
    # fzv: layered search, view the selected file, return to search on viewer exit.
    # Layer stack is preserved between viewings. Esc in fzf quits.
    param(
        [string]$Path = '.',
        [string]$Viewer = ''    # force a viewer command; default: autodetect
    )

    $viewCmd = $null
    if ($Viewer) {
        if (Get-Command $Viewer -ErrorAction SilentlyContinue) {
            $viewCmd = $Viewer
        } else {
            Write-Host "fzv: viewer '$Viewer' not found in PATH" -ForegroundColor Yellow
            return
        }
    } else {
        foreach ($cand in @('less', 'bat', 'mcview', 'far', 'more')) {
            if (Get-Command $cand -ErrorAction SilentlyContinue) { $viewCmd = $cand; break }
        }
    }
    if (-not $viewCmd) {
        Write-Host 'fzv: no viewer found (tried less, bat, mcview, far, more)' -ForegroundColor Yellow
        return
    }

    # closure so the scriptblock keeps $viewCmd when invoked inside the engine
    $onSel = {
        param($file)
        switch ($viewCmd) {
            'bat'   { bat --paging=always $file }
            'far'   { far /v $file }
            default { & $viewCmd $file }
        }
    }.GetNewClosure()

    Invoke-FzfLayers -Path $Path -ItemType File -OnSelect $onSel -PreviewVisible
}


function Invoke-FzfCd {
    # fzcd: layered search on folders, cd to the selected one
    param([string]$Path = '.')

    $sel = Invoke-FzfLayers -Path $Path -ItemType Directory
    if ($sel) {
        Set-Location -Path @($sel)[0]
    }
}


 
function Get-WingetUpgradeList {
    # Parses 'winget upgrade' output into objects: Name, Id, Version, Available, Explicit
    # Explicit = $true for packages listed under "require explicit targeting"
 
    $oldEnc = [Console]::OutputEncoding
    [Console]::OutputEncoding = [System.Text.Encoding]::UTF8
    try {
        $lines = @(winget upgrade 2>$null | ForEach-Object { $_ -replace "`r", '' })
    } finally {
        [Console]::OutputEncoding = $oldEnc
    }
 
    $pkgs = New-Object System.Collections.Generic.List[object]
    $explicitSection = $false
 
    for ($i = 0; $i -lt $lines.Count; $i++) {
        $line = $lines[$i]
 
        if ($line -match 'explicit targeting') { $explicitSection = $true; continue }
 
        # header line of a table: fixed columns Name Id Version Available Source
        if ($line -match '^Name\s+Id\s+Version\s+Available\s+Source') {
            $idCol  = $line.IndexOf('Id')
            $verCol = $line.IndexOf('Version')
            $avCol  = $line.IndexOf('Available')
            $srcCol = $line.IndexOf('Source')
 
            $i += 2     # skip the ----- separator line
            while ($i -lt $lines.Count) {
                $row = $lines[$i]
                # table ends at blank line or at the "NN upgrades available." summary
                if ($row -notmatch '\S' -or $row -match 'upgrade(s)? available') { break }
                if ($row.Length -gt $avCol) {
                    $avail = if ($row.Length -gt $srcCol) {
                        $row.Substring($avCol, $srcCol - $avCol).Trim()
                    } else {
                        $row.Substring($avCol).Trim()
                    }
                    $pkgs.Add([pscustomobject]@{
                        Name      = $row.Substring(0, $idCol).Trim()
                        Id        = $row.Substring($idCol, $verCol - $idCol).Trim()
                        Version   = $row.Substring($verCol, $avCol - $verCol).Trim()
                        Available = $avail
                        Explicit  = $explicitSection
                    })
                }
                $i++
            }
            # do not 'break': the explicit-targeting table (same header) may follow
        }
    }
    return $pkgs
}
 
 
function Invoke-WingetUpdateAll {
    # wup: interactive bulk winget upgrade with exclusions and final report
 
    Write-Host 'wup: querying winget for available upgrades ...' -ForegroundColor Cyan
    $pkgs = @(Get-WingetUpgradeList)
 
    if ($pkgs.Count -eq 0) {
        Write-Host 'wup: no upgrades available (or winget output not parseable).' -ForegroundColor Green
        return
    }
 
    # ids truncated by winget (narrow console) cannot be targeted reliably
    $truncated = @($pkgs | Where-Object { $_.Id -match ([char]0x2026) })   # ellipsis
    if ($truncated.Count -gt 0) {
        Write-Host 'wup: the following entries have a truncated Id and will be ignored' -ForegroundColor Yellow
        Write-Host '     (widen the terminal window and rerun wup to include them):' -ForegroundColor Yellow
        $truncated | ForEach-Object { Write-Host "       $($_.Name)  [$($_.Id)]" -ForegroundColor Yellow }
        $pkgs = @($pkgs | Where-Object { $_.Id -notmatch ([char]0x2026) })
        if ($pkgs.Count -eq 0) { return }
    }
 
    # ---- show list and choose exclusions -------------------------------------
    $nameW = (($pkgs | ForEach-Object { $_.Name.Length }) | Measure-Object -Maximum).Maximum
    $idW   = (($pkgs | ForEach-Object { $_.Id.Length })   | Measure-Object -Maximum).Maximum
    $menu  = for ($n = 0; $n -lt $pkgs.Count; $n++) {
        $p = $pkgs[$n]
        $tag = if ($p.Explicit) { ' (explicit)' } else { '' }
        '{0,3}  {1}  {2}  {3} -> {4}{5}' -f $n, $p.Name.PadRight($nameW), $p.Id.PadRight($idW), $p.Version, $p.Available, $tag
    }
 
    $excludedIdx = @()
    $haveFzf = [bool](Get-Command fzf -ErrorAction SilentlyContinue)
 
    if ($haveFzf) {
        $oldEnc = [Console]::OutputEncoding
        [Console]::OutputEncoding = [System.Text.Encoding]::UTF8
        try {
            $marked = @($menu | fzf --multi --layout=reverse --no-sort `
                --prompt 'exclude> ' `
                --header 'TAB: mark packages to SKIP | Enter: confirm | Esc: abort')
            $fzfCode = $LASTEXITCODE
        } finally {
            [Console]::OutputEncoding = $oldEnc
        }
        if ($fzfCode -eq 130) {     # Esc / ctrl-c in fzf
            Write-Host 'wup: aborted.' -ForegroundColor Yellow
            return
        }
        $excludedIdx = @($marked | ForEach-Object { [int]($_ -replace '^\s*(\d+).*', '$1') })
    } else {
        Write-Host ''
        Write-Host 'Available upgrades:' -ForegroundColor Cyan
        $menu | ForEach-Object { Write-Host "  $_" }
        Write-Host ''
        $ans = Read-Host 'Numbers to EXCLUDE (comma/space separated, empty = none, q = abort)'
        if ($ans -match '^\s*q') {
            Write-Host 'wup: aborted.' -ForegroundColor Yellow
            return
        }
        if ($ans -match '\d') {
            $excludedIdx = @($ans -split '[,\s]+' | Where-Object { $_ -match '^\d+$' } |
                ForEach-Object { [int]$_ } | Where-Object { $_ -lt $pkgs.Count })
        }
    }
 
    $skipped  = @($excludedIdx | ForEach-Object { $pkgs[$_] })
    $toUpdate = @()
    for ($n = 0; $n -lt $pkgs.Count; $n++) {
        if ($excludedIdx -notcontains $n) { $toUpdate += $pkgs[$n] }
    }
 
    if ($toUpdate.Count -eq 0) {
        Write-Host 'wup: everything excluded, nothing to do.' -ForegroundColor Yellow
        return
    }
 
    # ---- confirmation ---------------------------------------------------------
    Write-Host ''
    Write-Host ("wup: will upgrade {0} package(s):" -f $toUpdate.Count) -ForegroundColor Cyan
    $toUpdate | ForEach-Object { Write-Host ("  {0}  ({1} -> {2})" -f $_.Id, $_.Version, $_.Available) }
    if ($skipped.Count -gt 0) {
        Write-Host ("wup: skipping {0} package(s):" -f $skipped.Count) -ForegroundColor DarkGray
        $skipped | ForEach-Object { Write-Host ("  {0}" -f $_.Id) -ForegroundColor DarkGray }
    }
    $go = Read-Host 'Proceed? [Y/n]'
    if ($go -match '^\s*n') {
        Write-Host 'wup: aborted.' -ForegroundColor Yellow
        return
    }
 
    # ---- unattended upgrade loop ----------------------------------------------
    $ok = @(); $ko = @()
    $k = 0
    foreach ($p in $toUpdate) {
        $k++
        Write-Host ''
        Write-Host ("[{0}/{1}] upgrading {2} ({3} -> {4}) ..." -f $k, $toUpdate.Count, $p.Id, $p.Version, $p.Available) -ForegroundColor Cyan
        winget upgrade --id $p.Id --exact --silent `
            --accept-source-agreements --accept-package-agreements `
            --disable-interactivity
        $code = $LASTEXITCODE
        if ($code -eq 0) {
            $ok += $p
        } else {
            $ko += [pscustomobject]@{ Pkg = $p; Code = $code }
        }
    }
 
    # ---- final report -----------------------------------------------------------
    Write-Host ''
    Write-Host '================ wup report ================' -ForegroundColor Cyan
    Write-Host ("  upgraded ok : {0}" -f $ok.Count) -ForegroundColor Green
    if ($skipped.Count -gt 0) {
        Write-Host ("  skipped     : {0}  ({1})" -f $skipped.Count, (($skipped | ForEach-Object { $_.Id }) -join ', ')) -ForegroundColor DarkGray
    }
    if ($ko.Count -gt 0) {
        Write-Host ("  FAILED      : {0}" -f $ko.Count) -ForegroundColor Red
        foreach ($f in $ko) {
            Write-Host ("    {0}  ({1} -> {2})  exit code 0x{3:X8}" -f $f.Pkg.Id, $f.Pkg.Version, $f.Pkg.Available, $f.Code) -ForegroundColor Red
        }
        Write-Host '    (rerun individually with: winget upgrade --id <Id> for details)' -ForegroundColor Red
    } else {
        Write-Host '  no failures.' -ForegroundColor Green
    }
    Write-Host '============================================' -ForegroundColor Cyan
}
 


Set-Alias -Name fzl  -Value Invoke-FzfLayers -Description 'fzf layered search on files, prints selection'
Set-Alias -Name fzv  -Value Invoke-FzfView   -Description 'fzf layered search + view file (less/bat/mcview/far)'
Set-Alias -Name fzcd -Value Invoke-FzfCd     -Description 'fzf layered search on folders, cd to selection'

Set-Alias -Name pinstall -Value Profile-Install -Description "Install psprofile (symlink + git hook + unblock)"
Set-Alias -Name la -Value Get-Alias -Description "List command Aliases defined in Powershell"
Set-Alias -Name ga -Value Get-Alias -Description "List command Aliases defined in Powershell"
Set-Alias -Name hed -Value Admin-Edit-Hosts -Description "Edit hosts file in admin mode"
Set-Alias -Name her -Value Admin-Run-HostEdit -Description "Launch hostedit in admin mode"
# Local nvim invocation (preserves context, works over SSH) - using Set-AliasSafe to handle AllScope
Set-AliasSafe -Name vi -Value Launch-NvimLocal -Description "Launch neovim locally (preserves context)"
Set-AliasSafe -Name vim -Value Launch-NvimLocal -Description "Launch neovim locally (preserves context)"
Set-AliasSafe -Name nvim -Value Launch-NvimLocal -Description "Launch neovim locally (preserves context)"
Set-AliasSafe -Name nv -Value Launch-NvimLocal -Description "Launch neovim locally (preserves context)"
# New window nvim invocation (clean environment, won't work over SSH)
Set-AliasSafe -Name nvim-new -Value Launch-NvimNew -Description "Launch neovim in new window/tab"
Set-AliasSafe -Name nv-new -Value Launch-NvimNew -Description "Launch neovim in new window/tab"
Set-Alias -Name mc -Value Launch-MidnightCommander -Description "Launch GNU Midnight Commander (fallback: FAR Manager)"
Set-Alias -Name npp -Value Launch-NotepadPlusPlus -Description "Launch Notepad++"
Set-Alias -Name np -Value Launch-NotepadPlusPlus -Description "Launch Notepad++"
Set-Alias -Name ex -Value Launch-Explorer

Set-Alias -Name cyg -Value Launch-CygwinBash -Description "Launch Cygwin BASH from c:/cygwin64/bin/bash"

#Set-Alias -Name cdh -Value Alias-cdh -Description "Alias cdh: go to current user home directory"
Set-Alias -Name cdh -Value Alias-cdh -Description "cd to current user home folder" 
Set-Alias -Name ll -Value lsll -Description " dir "
Set-Alias -Name lv -Value "ListVenvFolders" -Description "show venv folders and related sizes"
Set-Alias -Name pspe -Value psProfileEdit -Description "edit the powershell profile"
Set-Alias -Name psmenu -Value Main-Menu -Description "show Main Menu"
Set-Alias -Name se -Value Select-VirtualEnvironment -Description "choose & activate *venv*"
Set-Alias -Name secd -Value Select-VirtualEnvironmentCd -Description "choose & activate venv_* and cd to prj folder"
Set-Alias -Name lla -Value Alias-lla -Description "shows file size in suitable units like ls -lah"

Set-Alias -Name ls -Value Get-LinuxLs -Option AllScope -Description "emulates *nix ls [-l -a -h]"

Set-Alias -Name gst -Value Get-GitStatus -Option AllScope -Description "shortcut for git status [-s]"

Set-Alias -Name cmdiff -Value chezdiff -Description "Edit specific file diffing w/chezmoi version"

Set-Alias -Name oo -Value Toggle-OhMyPosh -Description "Toggle Oh My Posh prompt on/off"
Set-Alias -Name omp -Value Toggle-OhMyPosh -Description "Toggle Oh My Posh prompt on/off"

Set-Alias -Name sid -Value Select-Identity -Description "Switch SSH and Git identity profiles"

Set-Alias -Name wup -Value Invoke-WingetUpdateAll -Description "winget update all: choose exclusions, unattended upgrade, final report"


# the following line invokes oh-my-posh
# see https://ohmyposh.dev/
# would be nice to perform installation of omp via a initial config menu thru which several
# ancillary packets could be added
#
# oh-my-posh init pwsh | Invoke-Expression
# & ([ScriptBlock]::Create((oh-my-posh init pwsh --config "$env:POSH_THEMES_PATH\jandedobbeleer.omp.json" --print) -join "`n"))
#
# C:\Users\<user>\AppData\Local\Programs\oh-my-posh\themes\
# "$env:USERPROFILE\AppData\Local\Programs\oh-my-posh\themes\slimfat.omp.json"
# & ([ScriptBlock]::Create((oh-my-posh init pwsh --config "$env:USERPROFILE\AppData\Local\Programs\oh-my-posh\themes\slimfat.omp.json" --print) -join "`n"))
#
# we assume that oh-my-posh has been cloned in ~/oh-my-posh/ from https://github.com/JanDeDobbeleer/oh-my-posh.git
# & ([ScriptBlock]::Create((oh-my-posh init pwsh --config "$env:USERPROFILE\oh-my-posh\themes\slimfat.omp.json" --print) -join "`n"))
#


$script:PSReadLineOk = Test-PSReadLineVersion

# Initialize Oh My Posh with the selected theme (only if theme was found)
if ($script:OmpEnabled -and $script:OmpThemePath) {
    Invoke-OmpInit
} else {
    $script:OmpEnabled = $false
}



Write-Host 'psprofile: Powershell profile manager. psmenu for help. See: https://github.com/mgua/psprofile'

#

