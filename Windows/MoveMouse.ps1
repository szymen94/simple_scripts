# Load the necessary assembly for mouse manipulation
Add-Type -AssemblyName System.Windows.Forms

# Function to move the mouse
function Move-Mouse {
    # Get current mouse position
    $currentPos = [System.Windows.Forms.Cursor]::Position

    # Calculate new position (move 100 pixels to the right and down)
    $newX = $currentPos.X + 100
    $newY = $currentPos.Y + 100

    # Move the mouse
    [System.Windows.Forms.Cursor]::Position = New-Object System.Drawing.Point($newX, $newY)
    
    Write-Output "Mouse moved to ($newX, $newY)"
}

# Move the mouse every 2 minutes (120,000 milliseconds)
while ($true) {
    Move-Mouse
    Start-Sleep -Milliseconds 120000
}
