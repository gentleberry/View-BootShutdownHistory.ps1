# Windows Forms Assemblies laden, um GUI-Elemente zu verwenden
Add-Type -AssemblyName "System.Windows.Forms"

# Anzahl der anzuzeigenden Start-/Shutdown-Ereignisse
$anzahl = 15

# Abrufen der letzten $anzahl Systemstart-Ereignisse (Event ID 6005)
$boots = Get-WinEvent -FilterHashtable @{LogName='System'; ID=6005} -MaxEvents $anzahl |
    Select-Object TimeCreated, @{Name='Typ'; Expression = {'Hochfahren'}}

# Abrufen der letzten $anzahl Systemabschalt-Ereignisse (Event ID 6006)
$shutdowns = Get-WinEvent -FilterHashtable @{LogName='System'; ID=6006} -MaxEvents $anzahl |
    Select-Object TimeCreated, @{Name='Typ'; Expression = {'Herunterfahren'}}

# Kombinieren beider Ereignislisten und sortieren nach Zeit absteigend
$alleEvents = $boots + $shutdowns | Sort-Object TimeCreated -Descending | Select-Object -First $anzahl

# Formatieren der Ereignisse als Texttabelle
$ereignisText = $alleEvents | Format-Table TimeCreated, Typ | Out-String

# Neues Fenster (Form) erstellen
$window = New-Object System.Windows.Forms.Form
$window.Text = "Hoch- und Herunterfahrzeiten"
$window.Width = 600
$window.Height = 400

# RichTextBox zur Anzeige der Ereignisse erstellen und konfigurieren
$textBox = New-Object System.Windows.Forms.RichTextBox
$textBox.Dock = 'Fill'         # Füllt das ganze Fenster
$textBox.Text = $ereignisText  # Text einfügen
$textBox.ReadOnly = $true      # Nur Anzeige, kein Editieren

# TextBox zum Fenster hinzufügen
$window.Controls.Add($textBox)

# Fenster anzeigen (blockierend, bis es geschlossen wird)
[void]$window.ShowDialog()
