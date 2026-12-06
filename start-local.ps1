# Start both Once Upon a Time Backend (port 8000) and Frontend (port 5173) locally on Windows
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
Write-Host "Starting Once Upon a Time Backend on http://127.0.0.1:8000 ..." -ForegroundColor Cyan
Start-Process -FilePath "$root\backend\.venv\Scripts\python.exe" `
  -ArgumentList "-m", "uvicorn", "app.main:app", "--host", "127.0.0.1", "--port", "8000" `
  -WorkingDirectory "$root\backend"

Write-Host "Starting Once Upon a Time Frontend on http://127.0.0.1:5173 ..." -ForegroundColor Magenta
Start-Process -FilePath "npm.cmd" `
  -ArgumentList "run", "dev", "--", "--host", "127.0.0.1", "--port", "5173" `
  -WorkingDirectory "$root\frontend"

Write-Host "Open http://127.0.0.1:5173 in your browser." -ForegroundColor Green
