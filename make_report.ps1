# Running LauLaTex on report.tex twice, to properly implement references
# within the document.

lualatex report.tex

if ($? -eq $False) {
	Write-Output "LuaLaTex report.tex first pass failed."
	Write-Output "Check report.log for errors."
	Read-Host -Prompt "Press Enter to exit..."
	Exit
}

lualatex report.tex

if ($? -eq $False) {
	Write-Output "LuaLaTex report.tex second pass failed."
	Write-Output "Check report.log for errors."
	Read-Host -Prompt "Press Enter to exit..."
}

