# Delete all temporary files created when editing files with vim
# and when running lualatex

Remove-Item -Path "*.tex~"
Remove-Item -Path "*.cls~"
Remove-Item -Path "*.log"
Remove-Item -Path "*.out"
Remove-Item -Path "*.un~"
Remove-Item -Path "*.aux"
Remove-Item -Path "*.synctex.gz\*"
Remove-Item -Path "*.synctex.gz"
