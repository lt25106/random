$answer = Get-Random -Minimum 0 -Maximum 101
$attempts = 0
while ($true) {
    [Console]::Write("Guess a number between 0 and 100: ")
    $line = [Console]::ReadLine()
    if ($null -eq $line) { break }
    if ($line -notmatch '^[0-9]{1,3}$') { continue }
    $guess = [int]$line
    if ($guess -gt 100) { continue }
    $attempts++
    if ($guess -eq $answer) {
        Write-Output "Correct! Guesses taken: $attempts"
        break
    }
    if ($guess -lt $answer) { Write-Output "Too low!" }
    else { Write-Output "Too high!" }
}
