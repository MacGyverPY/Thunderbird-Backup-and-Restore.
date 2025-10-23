📦 Thunderbird Backup & Restore Manager
=============================================

**Author:** [MAC]
**Version:** 1.0  
**Script Type:** PowerShell  
**Compatible With:** Windows 10 / 11 (including Enterprise LTSC editions)  
**Purpose:** Quickly back up and restore all Thunderbird profiles, accounts, mail, and saved passwords in one click.

🧠 Overview
-----------
This PowerShell script allows you to **back up** and **restore** your entire Mozilla Thunderbird configuration — including:
- Multiple email accounts and profiles  
- Stored passwords (logins.json + key4.db)  
- Local mail folders and settings  
- Add-ons and preferences  

It’s especially useful when migrating to a new system (like **Windows 10 Enterprise LTSC**) or performing a clean OS reinstall.

⚙️ Features
------------
✅ Backup:
- Creates timestamped backups automatically  
- Closes Thunderbird gracefully before copying  
- Stores backups in your chosen destination (default: `C:\Backups\Thunderbird`)  

✅ Restore:
- Lists all available backups for selection  
- Renames existing profiles for safety  
- Restores all accounts, messages, and credentials seamlessly  

✅ Extra:
- Uses color-coded output for clarity  
- Compatible with all Thunderbird versions  
- Works offline — no dependencies required  

🧩 Usage
--------
**1️⃣ Backup Thunderbird**
1. Save the script as `Thunderbird_Manager.ps1`  
2. Right-click → **Run with PowerShell**  
3. Choose option `[1] Backup Thunderbird`  
4. The script will:
   - Stop Thunderbird  
   - Copy `%APPDATA%\Thunderbird`  
   - Create a timestamped backup under `C:\Backups\Thunderbird`

**2️⃣ Restore Thunderbird**
1. Install Thunderbird on your new system (run it once, then close it).  
2. Run the same script again → choose `[2] Restore Thunderbird`.  
3. Select your backup from the list.  
4. Done — your profiles, mail, and passwords are restored automatically.

📁 Default Paths
----------------
| Purpose | Path |
|----------|------|
| Backup Source | `%APPDATA%\Thunderbird` |
| Backup Destination | `C:\Backups\Thunderbird` |
| Example Backup | `C:\Backups\Thunderbird\Thunderbird_Backup_20251022_203045` |

> You can edit these paths at the top of the script to fit your system.

🧱 Example Output
-----------------
=============================================
   Thunderbird Backup & Restore Manager
=============================================

[1] Backup Thunderbird
[2] Restore Thunderbird
[3] Exit

Select an option (1-3): 1

[1/3] Preparing to back up Thunderbird...
[2/3] Copying profile files...
[3/3] Backup complete!
Saved to: C:\Backups\Thunderbird\Thunderbird_Backup_20251022_203045

⚠️ Important Notes
------------------
- Close Thunderbird before using this script.  
- Always keep at least one backup copy on an external drive or cloud folder.  
- Do not rename the internal folder structure inside the backup.  
- Running as Administrator is recommended for smoother access to user directories.

🧰 Requirements
----------------
- PowerShell 5.1 or higher  
- Windows 10 or newer  
- Thunderbird installed  

🧑‍💻 Contributors
-----------------
- **MAC** – Developer & Maintainer  
- Inspired by Phr0sTByTe utility script framework

📜 License
-----------
This project is licensed under the **MIT License** — feel free to use, modify, and share it as long as proper credit is given.

MIT License © 2025 MAC
