#the thingy 

$Host.UI.RawUI.WindowTitle = "Mished"

$Host.UI.RawUI.BackgroundCOlor = "Black"
$Host.UI.RawUI.ForegroundCOlor = "Gray"

Clear-Host

Write-Host ""
Write-Host " M I S H E D" -ForegroundColor Magenta
Write-Host " Custom Terminal Environment" -ForegroundColor DarkGray
Write-Host ""
Write-Host "Lets Get Started ~ DOOM" -ForegroundColor DarkGreen
Write-Host " Type 'help' to get started :D" -ForegroundColor Magenta
Write-Host ""

function prompt {
    Write-Host "MISHED" -ForegroundColor Magenta -NoNewline
    Write-Host " :: " -ForegroundCOlor DarkGray -NoNewline
    Write-Host (Get-Location) -ForegroundColor Gray -NoNewline

    return "`n> "

}

function sysinfo {
    Write-Host "" -ForegroundColor Magenta
    Write-Host "----- This bit shows your AWESOME system informashun----" -ForegroundColor Magenta

    Write-Host "Computer : $env:COMPUTERNAME"
    Write-Host "User: $env:USERNAME"
    Write-Host "OS: $([Environment]::OSVersion.VersionString)"
    Write-Host "Shell: Powershell $($PSVersionTable.PSVersion)"

    Write-Host "----Bippity Boppity Boo knowledge of your systenm is avaliable to YOU!----" -ForegroundColor Magenta
    Write-Host ""
}

function help {
    Write-Host ""
    Write-Host "----THE BEAUTIFUL HELP SECTION----" -ForegroundColor Magenta
    Write-Host ""

    foreach ($command in $MishedCommands.Keys) {
        
        Write-Host (" {0,12}" -f $command) -ForegroundColor Cyan -NoNewline

        Write-Host $MishedCommands[$command]
    }

    Write-Host ""
    Write-Host "------------" -ForegroundColor Magenta
    Write-Host ""
}

function mclear {
    Clear-Host

    Write-Host ""
    Write-Host " M I S H E D" -ForegroundColor Magenta
    Write-Host "Custom Terminal Environment" -ForegroundColor DarkGray
    Write-Host "You see Susan, I am the flood but I am also the Ark ~ DOOM" -ForegroundColor DarkGreen
    Write-Host " Type 'help' to get started :D" -ForegroundColor Magenta
    Write-Host ""

}

function mheader {

    param(
        [string]$Client = "MISHED",
        [string]$Status = "ONLINE"
    )

    Write-Host ""
    Write-Host "  M I S H E D" -ForegroundColor Magenta
    Write-Host "  $Client" -ForegroundColor Cyan
    Write-Host ""

    Write-Host "  [$Status]" -ForegroundColor Green
    Write-Host "  --------------------------------" -ForegroundColor DarkGray
    Write-Host ""
}

function mdivider {
    param(
        [string]$Title = ""
    )

    if ($Title) {
        Write-Host ""
        Write-Host "  ===== $Title =====" -ForegroundColor Magenta
    }
    else {
        Write-Host "  --------------------------------" -ForegroundColor DarkGray
    }
}

Set-Alias refresh mclear

$MishedCommands = [ordered]@{
    "sysinfo" = "     -Displays your system information"
    "help"    = "     -Display Avaliable Commands"
    "refresh" = "     -Refreshes the terminal"
    "home"    = "     -Moves to the HOME directory"
    "back"    = "     -Moves up one directory"
    "about" = "     -Displays MISHED information"
    "files" = "     -List files and folders"
    "mcd" = "     -Change the current directory"
    "lost" = "     -Show the current directory"
    "mread" = "     -Read a text file in the terminal"
    "mnew" = "     -Create a new file"
    "mdelete" = "     -Delete a file with confirmation"
    "mfolder" = "     -Create a new folder"
    "clients" = "     -Open the MISHED client environment (REQUIRES A FIRECRAWL API KEY)"
}    
Set-Alias folder mfolder
Set-Alias home mhome
Set-Alias back mback
Set-Alias files mls
Set-Alias lost mwhere
Set-Alias read mread
Set-Alias new mnew
Set-Alias delete mdelete
function about {
    Write-Host""
    Write-Host "----MISHED INFORMATION----" -ForegroundColor Magenta
    Write-Host""

    Write-Host "MISHED is a custom teminal environment made by me, Mishra :D."
    Write-Host "I knew nothing about how this worked before but now i do :D"
    Write-Host ""

    Write-Host "Shell    : Powershell $($PSVersionTable.PSVersion)"
    Write-Host "Author   : Mishra"
    Write-Host ""

    write-host "----------------------------------" -foregroundcolor Magenta
    write-host""
}


function mhome {
    Set-Location $HOME
    write-host "Moved to the HOME directory."  -ForegroundColor Green
}

function mback {
    Set-Location ..
    write-Host "Moved up ONE directory." -ForegroundColor Green
}

function mls {
    Write-Host ""
    Write-Host "-----THE FILE$----" -foregoundcolor magenta

    Get-ChildItem | ForEach-Object {
        if ($_.PSIsContainer){
            Write-Host (" [DIR] " + $_.Name) -ForegroundColor Cyan
        
        }
    
        else {
            Write-Host (" [FILE] " +$_.Name) -ForegroundColor Gray
        }
    }

    Write-Host ""
}

function mcd{
    param(
        [string]$Path
    )

    if (-not $Path) {
        Write-Host "Usage :mcd <folder>" -ForegroundColor Yellow
        return
    }

    if (Test-Path -LiteralPath $Path -PathType Container) {
        Set-Location -LiteralPath $Path
    }
    else{
        Write-Host "Directory not found: $Path" -ForegroundColor Red
    }
}

function mwhere {
    Write-Host ""
    Write-Host "-----SO YOU WANT TO KNOW WHERE YOU ARE----" -ForegroundColor Magenta
    Write-Host (Get-Location).Path -ForegroundColor Cyan
    Write-Host "-------------------------------------" -ForegroundColor Magenta
    Write-Host ""

}


function mread{
    param(
        [string]$Path
    )

    if (-not $Path) {
        Write-Host "Usage :mread <filename>" -ForegroundColor Yellow
        return
    }

    if (Test-Path -LiteralPath $Path -PathType Leaf) {
        Write-Host""
        Write-Host "------THE COOL FILE READER------" -ForegroundColor Magenta
        Get-Content -LiteralPath $Path
        Write-Host "---------------------------" -ForegroundColor Magenta
        Write-Host""
    }
    else {
        Write-Host "File not found:" $Path -ForegroundColor Red

    }
}


function mnew {
    param(
        [string]$Name
    )

    if (-not $Name) {
        Write-Host "Usage: mnew <filename>" -ForegroundColor Yellow
        return
    }

    if (Test-Path -LiteralPath $Name) {
        Write-Host "That file already exists." -ForegroundColor Yellow
        return
    }

    New-Item -ItemType File -Path $Name | Out-Null

    Write-Host "Created: $Name" -ForegroundColor Green
}
function mdelete {
    param(
        [string]$Path
    )

    if (-not $Path) {
        Write-Host "Usage: mdelete <filename>" -ForegroundColor Yellow
        return
    }

    if (-not (Test-Path -LiteralPath $Path -PathType Leaf)) {
        Write-Host "File not found." -ForegroundColor Red
        return
    }

    $confirm = Read-Host "Delete $Path? (y/n)"

    if ($confirm -eq "y") {
        Remove-Item -LiteralPath $Path
        Write-Host "File deleted." -ForegroundColor Green
    }
    else {
        Write-Host "Deletion cancelled." -ForegroundColor Yellow
    }
}

function mfolder {
    param(
        [string]$Name
    )

    if (not -$Name) {
        Write-Host "Usage : mfolder <foldername>" -ForegroundColor Yellow
        return
    }

    if (Test-Path -LiteralPath $Name) {
        Write-Host "That name already exists." -ForegroundColor Yellow
        return
    }

    New-Item -ItemType Directory -Path $Name | Out-Null

    Write-Host "Folder created: $Name" -ForegroundColor Green

}

function clients {

    Clear-Host

    Write-Host ""
    Write-Host " M I S H E D" -ForegroundColor Magenta
    Write-Host " CLIENT ENVIRONMENT" -ForegroundColor DarkGray
    Write-Host ""

    Write-Host " [1] Google" -ForegroundColor Cyan
    Write-Host " [2] Youtube" -ForegroundColor Red
    Write-Host " [3] Return to MISHED" -Foreground Gray

    Write-Host ""

    $choice = Read-Host "Select a client"

    switch ($choice) {

        "1" {
            write-host "Google Client has been selected." -ForegroundColor Green
            mgoogle
        }

        "2" {
            write-host "Youtube Client has been selected." -ForegroundColor Red

        }

        "3" {
            return
        }

        default{
            Write-Host "Invalid Selection please pick one of the above." -ForegroundColor Yellow
        }
    }
}





function mgoogle {

    while ($true) {

        Clear-Host

        Write-Host ""
        Write-Host "  M I S H E D" -ForegroundColor Magenta
        Write-Host "  GOOGLE SEARCH CLIENT" -ForegroundColor Cyan
        Write-Host ""

        $query = Read-Host "  What do you want to search? (Q to quit)"

        if ($query -match '^(q|quit)$') {
            mclear
            return
        }

        if ([string]::IsNullOrWhiteSpace($query)) {
            Write-Host "  No search query entered." -ForegroundColor Yellow
            Start-Sleep -Seconds 1
            continue
        }

        Write-Host ""
        Write-Host "  Searching the web..." -ForegroundColor DarkGray

        $headers = @{
            Authorization = "Bearer $env:FIRECRAWL_API_KEY"
            "Content-Type" = "application/json"
        }

        $body = @{
            query = $query
            limit = 5
        } | ConvertTo-Json

        try {

            $response = Invoke-RestMethod `
                -Uri "https://api.firecrawl.dev/v2/search" `
                -Method Post `
                -Headers $headers `
                -Body $body

            $results = $response.data.web

            Write-Host ""
            Write-Host "  ===== SEARCH RESULTS =====" -ForegroundColor Magenta

            for ($i = 0; $i -lt $results.Count; $i++) {

                Write-Host ""
                Write-Host "  [$($i + 1)] $($results[$i].title)" -ForegroundColor Cyan
                Write-Host "      $($results[$i].url)" -ForegroundColor DarkGray
            }

            Write-Host ""
            Write-Host "  ==========================" -ForegroundColor Magenta
            Write-Host ""

            $selection = Read-Host "  Enter number to open | R to search again | Q to quit"

            if ($selection -match '^(q|quit)$') {
                mclear
                return
            }

            if ($selection -match '^(r|retry)$') {
                continue
            }

            if ($selection -match '^\d+$') {

                $number = [int]$selection

                if ($number -ge 1 -and $number -le $results.Count) {

                    $url = $results[$number - 1].url

                    Write-Host ""
                    Write-Host "  Opening selected result..." -ForegroundColor Green

                    Start-Process $url

                    Start-Sleep -Seconds 2
                }
                else {
                    Write-Host "  Invalid result number." -ForegroundColor Yellow
                    Start-Sleep -Seconds 1
                }
            }
            else {
                Write-Host "  Invalid selection." -ForegroundColor Yellow
                Start-Sleep -Seconds 1
            }

        }
        catch {
            Write-Host "  Search failed: $($_.Exception.Message)" -ForegroundColor Red
            Start-Sleep -Seconds 2
        }
    }
}

Write-Host ""
Write-Host "MISHED commands loaded." -ForegroundColor Green