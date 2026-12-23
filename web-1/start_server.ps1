# Starts a local web server in D:\practicals-2\web so XML/XSL pages (Ex 7 & 8)
# load cleanly in Chrome/Edge without file:// CORS restrictions.
# Press Ctrl+C in the terminal to stop the server.

$port = 8000
Write-Host "Serving D:\practicals-2\web at http://localhost:$port/" -ForegroundColor Cyan
Write-Host "  Program 1: http://localhost:$port/program1/index.html"
Write-Host "  Program 2: http://localhost:$port/program2/world.html"
Write-Host "  Program 3: http://localhost:$port/program3/index.html"
Write-Host "  Program 4: http://localhost:$port/program4/hospital.html"
Write-Host "  Program 5: http://localhost:$port/program5/index.html"
Write-Host "  Program 6: http://localhost:$port/program6/index.html"
Write-Host "  Program 7: http://localhost:$port/program7/customers.xml"
Write-Host "  Program 8: http://localhost:$port/program8/students.xml"
Write-Host "`nPress Ctrl+C to stop." -ForegroundColor Yellow

Set-Location $PSScriptRoot
python -m http.server $port
