<#
    This script will be creating a schedule ob with triggers & custom options
#>

# 
# Register-ScheduledJob uses the 'Name' paramter to create the 'Archive-Scripts' scheduled job
# ScriptBlock parameter runs 'Get-ChildItem' which searches the '$HOME' directory ...
# ... recursively for the .ps1 files
# Copy-Item cmdlet copies files to a directory specified b the 'Destination' param
Register-ScheduledJob - Name "Daily-Loading-RFL-Stuff" -ScriptBlock {
    Get-ChildItem $HOME\*.ps1 - Recurse |
    Copy-Item -Destination "\\Server\Share\PSSScriptArchive"
}