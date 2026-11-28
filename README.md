# Norane Victory Project TN

Pre-tuned `VIctory-NVIDIA` runtime setup for 4 GB VRAM NVIDIA laptops (RTX 3050 / RTX 2050 / GTX 1650) with Series S (`720p`), DLSS Performance, FSR 3 Frame Generation, and a Steam `.exe` builder.

No copyrighted game files or proprietary SDK DLLs are included.

## Quick Start
1. Build the runtime: `cargo build --release --locked -p victory`
2. Build your launcher: `.\build-launcher.ps1 -GameDir "D:\Path\To\Your\GTA6"`
3. Add `Launch-Norane-Victory-TN.exe` to Steam as a Non-Steam Game with blank Launch Options.




What Norane Victory Project TN is (a 4 GB VRAM preset, launcher builder, and setup guide built on VIctory-NVIDIA).

What users need to download: Rust (rustup / cargo), Windows PowerShell, current NVIDIA drivers + Streamline SDK (bin\x64), their own local game folder, and Steam (optional).

How to set their game directory: Run .\build-launcher.ps1 -GameDir "D:\Path\To\Your\GameFolder" and add Launch-Norane-Victory-TN.exe to Steam with blank Launch Options.

A clear note that no copyrighted game files or proprietary NVIDIA DLLs are included.

How Users Use the Target Path, .cmd, and .exe After Downloading the ZIP
Extract Norane-Victory-Project-TN-v1.0.0.zip to a folder on their PC (for example, C:\Tools\Norane-Victory-Project-TN).

Set the target game folder and build/run the .exe:

From Command Prompt (cmd), pass the target game directory as the argument:

DOS
launch-norane-victory-tn.cmd "D:\Path\To\Your\GameFolder"
Or from PowerShell, run:

PowerShell
.\launch-norane-victory-tn.ps1 -GameDir "D:\Path\To\Your\GameFolder"
Add to Steam: Once Launch-Norane-Victory-TN.exe is generated in the folder, add it via Steam -> Games -> Add a Non-Steam Game to My Library... with blank Launch Options.
