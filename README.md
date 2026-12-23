MISHED

A custom PowerShell terminal environment with an integrated web search client.

"Lets Get Started ~ DOOM"

MISHED is a personal terminal project built with Windows PowerShell. It adds a custom terminal interface, useful commands, file-management tools, and an integrated Google-style search experience powered by Firecrawl.

Features

Custom terminal interface — MISHED branding, colours, and a custom prompt.

Command system — built-in help and system information.

File management — list, create, read, and delete files.

Directory navigation — move between folders and inspect your current location.

Google search client — search the web from your terminal using Firecrawl.

Interactive results — display up to five results and open selected pages in your browser.

The YouTube option is present in the client menu, but its functionality is not implemented yet.

Requirements

Windows

Windows PowerShell 5.1

A Firecrawl account and API key for web search

Git (if installing by cloning the repository)

Installation

1. Clone the repository

git clone https://github.com/mishraisme/MISHED.git
cd MISHED

2. Configure your Firecrawl API key

The Google search client requires an API key stored in the FIRECRAWL_API_KEY environment variable.

Enter this in PowerShell:

$secureKey = Read-Host "Firecrawl API key" -AsSecureString
$ptr = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($secureKey)

try {
    $env:FIRECRAWL_API_KEY = [Runtime.InteropServices.Marshal]::PtrToStringBSTR($ptr)
}
finally {
    [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($ptr)
}

This loads the key into the current PowerShell session without displaying it while you type. You will need to enter it again in a new session.

Never publish your API key or commit it to this repository.

3. Launch MISHED

From inside the MISHED folder, run:

. .\main.ps1

The leading dot and space are intentional. This loads MISHED's functions into your current PowerShell session.

Commands

Command

Description

help

Display available commands

sysinfo

Display system information

refresh

Refresh the terminal

about

Display information about MISHED

home

Move to your home directory

back

Move up one directory

files

List files and folders

mcd <path>

Change directory

lost

Display the current directory

mread <filename>

Read a text file

mnew <filename>

Create a file

mdelete <filename>

Delete a file with confirmation

mfolder <name>

Create a folder

clients

Open the client environment

Using the Google Search Client

Run clients.

Select Google.

Enter your search query.

Choose a result number to open it in your browser.

Enter R to search again or Q to quit.

The search service uses the Firecrawl Search API and requires a valid API key.

Project Status

MISHED is an experimental project under active development.

The Google search client is implemented. The YouTube client is currently a placeholder.

Repository

https://github.com/mishraisme/MISHED

Made by Mishra.
