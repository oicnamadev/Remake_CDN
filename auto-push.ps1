while ($true) {
    $status = git status --porcelain
    if ($status) {
        git add .
        git commit -m "Atualizacao automatica: $(Get-Date -Format 'dd/MM/yyyy HH:mm')"
        git push
    }
    Start-Sleep -Seconds 30
}