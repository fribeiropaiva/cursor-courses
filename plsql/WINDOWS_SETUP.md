# Windows Development Setup Guide

## Git Installation & Configuration

### Step 1: Install Git for Windows

1. **Download Git**: Visit https://git-scm.com/download/win
2. **Run the installer** with these recommended settings:
   - ✅ Use Git from the command line and also from 3rd-party software
   - ✅ Use the OpenSSL library
   - ✅ Checkout Windows-style, commit Unix-style line endings
   - ✅ Use Windows' default console window
   - ✅ Enable file system caching
   - ✅ Enable Git Credential Manager

### Step 2: Configure Git Globally

After installation, open PowerShell (or your preferred terminal) and run:

```powershell
# Set your name (use your actual name)
git config --global user.name "Your Name"

# Set your email (use your actual email)
git config --global user.email "your.email@example.com"

# Set default branch name to 'main' (modern standard)
git config --global init.defaultBranch main

# Set default editor (optional - VS Code example)
git config --global core.editor "code --wait"

# Enable helpful color output
git config --global color.ui auto

# Set default push behavior (pushes current branch to upstream)
git config --global push.default simple

# Verify your configuration
git config --global --list
```

### Step 3: Verify Installation

```powershell
git --version
```

---

## Terminal Recommendations for Mac Users

### Option 1: Windows Terminal + Git Bash (Recommended for Git users)
**Best for**: Quick setup, Unix-like commands, comes with Git

- **Install**: Comes bundled with Git for Windows
- **Pros**: 
  - Unix-like commands (`ls`, `grep`, `cat`, etc.)
  - Familiar bash environment
  - Integrated with Windows Terminal
- **Cons**: Not a full Linux environment

**Setup**:
1. Install Git for Windows (includes Git Bash)
2. Install Windows Terminal from Microsoft Store
3. Add Git Bash as a profile in Windows Terminal

### Option 2: Windows Terminal + PowerShell 7 (Modern PowerShell)
**Best for**: Native Windows experience with modern features

- **Install**: `winget install Microsoft.PowerShell` or from Microsoft Store
- **Pros**:
  - Cross-platform (works on Mac/Linux too)
  - Modern syntax, better than legacy PowerShell
  - Great for Windows-specific tasks
- **Cons**: Different syntax from bash

### Option 3: Windows Terminal + WSL2 (Closest to Mac/Linux)
**Best for**: Full Linux experience, Docker, Node.js, Python development

- **Install**: 
  ```powershell
  wsl --install
  ```
  Then restart your computer
- **Pros**:
  - Full Linux environment (Ubuntu by default)
  - Run Linux commands natively
  - Best for cross-platform development
  - Can use `apt`, `brew` equivalents, etc.
- **Cons**: Requires more setup, uses more resources

**After WSL install**:
```bash
# Inside WSL, install Git
sudo apt update
sudo apt install git

# Configure Git
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
```

### Option 4: Windows Terminal (Just the Terminal)
**Best for**: Better terminal experience with any shell

- **Install**: Microsoft Store → "Windows Terminal"
- **Pros**: 
  - Modern, customizable terminal
  - Multiple tabs, panes
  - Better font rendering
  - Works with PowerShell, CMD, Git Bash, WSL

---

## Quick Comparison

| Terminal | Mac-like Feel | Setup Time | Best For |
|----------|--------------|------------|----------|
| Git Bash | ⭐⭐⭐⭐ | 5 min | Git workflows |
| PowerShell 7 | ⭐⭐ | 5 min | Windows-native dev |
| WSL2 | ⭐⭐⭐⭐⭐ | 15-30 min | Full Linux experience |
| Windows Terminal | N/A | 2 min | Better terminal UI |

---

## My Recommendation

**For a senior engineer transitioning from Mac:**

1. **Start with**: Windows Terminal + Git Bash (comes with Git install)
   - Quickest path to productivity
   - Familiar commands
   - Good for Git workflows

2. **Consider WSL2** if you:
   - Work with Docker
   - Use Node.js, Python, or other Linux-based tools
   - Want the closest Mac/Linux experience
   - Have time for setup

3. **PowerShell 7** is great for Windows-specific automation and scripting

---

## Additional Tips

### Set Git Bash as Default in Windows Terminal
1. Open Windows Terminal
2. Click dropdown → Settings
3. Under "Startup" → Default profile → Select "Git Bash"

### Useful Aliases (add to `~/.bashrc` in Git Bash or WSL)
```bash
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'
alias ..='cd ..'
alias ...='cd ../..'
```

### VS Code Integration
- Install "Remote - WSL" extension if using WSL
- Git integration works seamlessly in VS Code regardless of terminal

