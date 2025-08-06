# 🖥️ Windows Boot & Shutdown History Viewer

This PowerShell script displays the most recent system boot and shutdown events from the Windows Event Log using a simple graphical interface (Windows Forms).

## 📋 Features

- Reads event log entries for:
  - **Event ID 6005**: System startup ("The Event log service was started.")
  - **Event ID 6006**: System shutdown ("The Event log service was stopped.")
- Combines both types of events and displays them in a readable format
- Uses a graphical **Windows Forms window** with a scrollable text box
- Fully read-only display (safe to use)
- Quick overview of up to 15 recent boot/shutdown times

## 🧾 Example Output

```
TimeCreated               Typ
------------              ----------------
08/05/2025 08:10:23       Hochfahren
07/05/2025 18:02:11       Herunterfahren
07/05/2025 07:58:45       Hochfahren
...
```

## 🚀 How to Use

1. Open **PowerShell** as Administrator (recommended for reading the event log).
2. Run the script:

   ```powershell
   .\View-BootShutdownHistory.ps1
   ```

3. A graphical window will appear showing the latest system boot/shutdown times.

## ⚙️ Configuration

| Variable   | Description                          | Default |
|------------|--------------------------------------|---------|
| `$anzahl`  | Number of events to show (total)     | 15      |

You can increase the value of `$anzahl` in the script to show more entries.

## 🛠️ Requirements

- Windows OS
- PowerShell 5.1 or newer (included with Windows)
- No external dependencies
- Admin rights (recommended for full access to event logs)

---

## ✍️ Author

Created by GentleBerry – contributions and suggestions welcome!
