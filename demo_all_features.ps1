# Bak-Sneppen 3D - Complete Feature Demonstration
# ================================================
# This script demonstrates all features of the Bak-Sneppen visualization suite

Write-Host "`n╔════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║   BAK-SNEPPEN 3D VISUALIZATION - FEATURE DEMONSTRATION     ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════════════════╝`n" -ForegroundColor Cyan

Write-Host "This demo will showcase all features of the project.`n" -ForegroundColor Yellow

# Function to display section header
function Show-Section {
    param($Title)
    Write-Host "`n═══════════════════════════════════════════════════════════" -ForegroundColor Green
    Write-Host " $Title" -ForegroundColor Green
    Write-Host "═══════════════════════════════════════════════════════════`n" -ForegroundColor Green
}

# Function to ask user to continue
function Ask-Continue {
    param($Message = "Continue to next demonstration?")
    Write-Host "`n$Message (Y/n): " -ForegroundColor Yellow -NoNewline
    $response = Read-Host
    if ($response -eq 'n' -or $response -eq 'N') {
        Write-Host "`nDemo stopped by user.`n" -ForegroundColor Yellow
        exit 0
    }
}

# Check dependencies
Show-Section "1. CHECKING DEPENDENCIES"

Write-Host "Checking for Python..." -ForegroundColor White
try {
    $pythonVersion = python --version 2>&1
    Write-Host "✓ Found: $pythonVersion" -ForegroundColor Green
} catch {
    Write-Host "✗ Python not found. Please install Python 3.8+" -ForegroundColor Red
    exit 1
}

Write-Host "`nChecking for Manim..." -ForegroundColor White
try {
    $manimVersion = manim --version 2>&1
    Write-Host "✓ Found: $manimVersion" -ForegroundColor Green
} catch {
    Write-Host "✗ Manim not found. Install with: pip install manim" -ForegroundColor Red
    Write-Host "  Run: pip install -r requirements_bak_sneppen.txt`n" -ForegroundColor Yellow
    exit 1
}

Write-Host "`nChecking Python packages..." -ForegroundColor White
$packages = @("numpy", "matplotlib")
foreach ($pkg in $packages) {
    $check = python -c "import $pkg; print('OK')" 2>&1
    if ($check -like "*OK*") {
        Write-Host "✓ $pkg installed" -ForegroundColor Green
    } else {
        Write-Host "! $pkg not found (optional for some features)" -ForegroundColor Yellow
    }
}

Ask-Continue

# ═══════════════════════════════════════════════════════════
# Feature 1: Quick Preview Rendering
# ═══════════════════════════════════════════════════════════

Show-Section "2. QUICK PREVIEW RENDERING (Low Quality)"

Write-Host "Rendering a quick preview of the main scene..." -ForegroundColor White
Write-Host "Quality: Low (480p) - Fast rendering for testing`n" -ForegroundColor Gray

Write-Host "Command: " -ForegroundColor Cyan -NoNewline
Write-Host "manim -pql bak_sneppen_3d.py BakSneppenEvolution3D`n" -ForegroundColor White

Ask-Continue "Render quick preview?"

manim -pql bak_sneppen_3d.py BakSneppenEvolution3D

if ($LASTEXITCODE -eq 0) {
    Write-Host "`n✓ Preview rendered successfully!" -ForegroundColor Green
} else {
    Write-Host "`n✗ Rendering failed. Check error messages above." -ForegroundColor Red
}

Ask-Continue

# ═══════════════════════════════════════════════════════════
# Feature 2: Interactive Simulator
# ═══════════════════════════════════════════════════════════

Show-Section "3. INTERACTIVE REAL-TIME SIMULATOR"

Write-Host "Launching interactive matplotlib simulator..." -ForegroundColor White
Write-Host "Features:" -ForegroundColor Gray
Write-Host "  • Real-time fitness updates" -ForegroundColor Gray
Write-Host "  • 6-panel dashboard" -ForegroundColor Gray
Write-Host "  • Live statistics`n" -ForegroundColor Gray

Write-Host "Command: " -ForegroundColor Cyan -NoNewline
Write-Host "python bak_sneppen_interactive.py basic`n" -ForegroundColor White

Write-Host "The simulator will run for 100 iterations automatically." -ForegroundColor Yellow
Write-Host "Close the window when finished viewing.`n" -ForegroundColor Yellow

Ask-Continue "Launch interactive simulator?"

python bak_sneppen_interactive.py basic

Write-Host "`n✓ Interactive demo completed!" -ForegroundColor Green

Ask-Continue

# ═══════════════════════════════════════════════════════════
# Feature 3: Configuration System
# ═══════════════════════════════════════════════════════════

Show-Section "4. CONFIGURATION SYSTEM DEMO"

Write-Host "Available configuration presets:" -ForegroundColor White
Write-Host "  1. BakSneppenConfig      - Default (30 species, 50 iter)" -ForegroundColor Gray
Write-Host "  2. QuickPreviewConfig    - Fast (15 species, 20 iter)" -ForegroundColor Gray
Write-Host "  3. DetailedConfig        - High quality (50 species, 100 iter)" -ForegroundColor Gray
Write-Host "  4. LargeScaleConfig      - Large system (100 species, 200 iter)" -ForegroundColor Gray
Write-Host "  5. ArtisticConfig        - Beautiful colors (Purple→Orange)" -ForegroundColor Gray
Write-Host "  6. MinimalistConfig      - Clean minimal style" -ForegroundColor Gray
Write-Host "  7. EducationalConfig     - Slow pace, more labels`n" -ForegroundColor Gray

Write-Host "Let's view the configuration validation:" -ForegroundColor White
Write-Host "`nCommand: " -ForegroundColor Cyan -NoNewline
Write-Host "python -c 'from bak_sneppen_config import ACTIVE_CONFIG; ACTIVE_CONFIG.validate_config()'`n" -ForegroundColor White

Ask-Continue "Check configuration?"

python -c "from bak_sneppen_config import ACTIVE_CONFIG; print(f'\nActive Config: {ACTIVE_CONFIG.__name__}'); print(f'Species: {ACTIVE_CONFIG.NUM_SPECIES}'); print(f'Iterations: {ACTIVE_CONFIG.NUM_ITERATIONS}'); print(f'Validation: {ACTIVE_CONFIG.validate_config()}')"

Write-Host "`n✓ Configuration system working!" -ForegroundColor Green

Ask-Continue

# ═══════════════════════════════════════════════════════════
# Feature 4: Enhanced Scene with Data Export
# ═══════════════════════════════════════════════════════════

Show-Section "5. ENHANCED SCENE WITH DATA EXPORT"

Write-Host "The enhanced scene includes:" -ForegroundColor White
Write-Host "  • All standard visualization features" -ForegroundColor Gray
Write-Host "  • Automatic JSON data export" -ForegroundColor Gray
Write-Host "  • Statistical overlays" -ForegroundColor Gray
Write-Host "  • Full configuration integration`n" -ForegroundColor Gray

Write-Host "Command: " -ForegroundColor Cyan -NoNewline
Write-Host "manim -pql bak_sneppen_3d_enhanced.py BakSneppenEnhanced`n" -ForegroundColor White

Write-Host "This will create a JSON data file for analysis.`n" -ForegroundColor Yellow

Ask-Continue "Render enhanced scene with data export?"

manim -pql bak_sneppen_3d_enhanced.py BakSneppenEnhanced

if ($LASTEXITCODE -eq 0) {
    Write-Host "`n✓ Enhanced scene rendered!" -ForegroundColor Green
    Write-Host "  Look for bak_sneppen_data_*.json file in current directory" -ForegroundColor Gray
} else {
    Write-Host "`n✗ Rendering failed" -ForegroundColor Red
}

Ask-Continue

# ═══════════════════════════════════════════════════════════
# Feature 5: Data Analysis
# ═══════════════════════════════════════════════════════════

Show-Section "6. DATA ANALYSIS & PLOTTING"

Write-Host "Analyzing exported simulation data..." -ForegroundColor White
Write-Host "This will generate:" -ForegroundColor Gray
Write-Host "  • Fitness evolution plot" -ForegroundColor Gray
Write-Host "  • Distribution histograms" -ForegroundColor Gray
Write-Host "  • Avalanche statistics" -ForegroundColor Gray
Write-Host "  • Species trajectories" -ForegroundColor Gray
Write-Host "  • Summary report`n" -ForegroundColor Gray

# Check if data file exists
$dataFiles = Get-ChildItem -Path . -Filter "bak_sneppen_data_*.json" -ErrorAction SilentlyContinue

if ($dataFiles) {
    Write-Host "Found data file(s):" -ForegroundColor Green
    foreach ($file in $dataFiles) {
        Write-Host "  • $($file.Name)" -ForegroundColor Gray
    }
    Write-Host ""
    
    Write-Host "Command: " -ForegroundColor Cyan -NoNewline
    Write-Host "python analyze_bak_sneppen_data.py --latest`n" -ForegroundColor White
    
    Ask-Continue "Analyze data and generate plots?"
    
    python analyze_bak_sneppen_data.py --latest
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host "`n✓ Analysis complete! Check generated PNG files." -ForegroundColor Green
    }
} else {
    Write-Host "! No data files found. Run enhanced scene first to generate data." -ForegroundColor Yellow
    Write-Host "  Skipping data analysis demo.`n" -ForegroundColor Gray
}

Ask-Continue

# ═══════════════════════════════════════════════════════════
# Feature 6: Multiple Scene Types
# ═══════════════════════════════════════════════════════════

Show-Section "7. ADDITIONAL SCENE TYPES"

Write-Host "The project includes multiple scene types:" -ForegroundColor White
Write-Host "  1. BakSneppenEvolution3D - Main rotating 3D scene" -ForegroundColor Gray
Write-Host "  2. BakSneppenHistogram   - Fitness distribution evolution" -ForegroundColor Gray
Write-Host "  3. BakSneppenAvalanche   - Close-up cascade visualization`n" -ForegroundColor Gray

Write-Host "Let's render the histogram scene:" -ForegroundColor White
Write-Host "Command: " -ForegroundColor Cyan -NoNewline
Write-Host "manim -pql bak_sneppen_3d.py BakSneppenHistogram`n" -ForegroundColor White

Ask-Continue "Render histogram scene?"

manim -pql bak_sneppen_3d.py BakSneppenHistogram

if ($LASTEXITCODE -eq 0) {
    Write-Host "`n✓ Histogram scene rendered!" -ForegroundColor Green
}

Ask-Continue

# ═══════════════════════════════════════════════════════════
# Feature 7: PowerShell Launcher
# ═══════════════════════════════════════════════════════════

Show-Section "8. POWERSHELL LAUNCHER SCRIPT"

Write-Host "The PowerShell launcher provides convenient rendering:" -ForegroundColor White
Write-Host "`nExample commands:" -ForegroundColor Gray
Write-Host "  .\run_bak_sneppen.ps1                                    " -ForegroundColor Cyan
Write-Host "  .\run_bak_sneppen.ps1 -Scene enhanced -Quality medium    " -ForegroundColor Cyan
Write-Host "  .\run_bak_sneppen.ps1 -Scene all -Quality low            " -ForegroundColor Cyan
Write-Host "  .\run_bak_sneppen.ps1 -Scene basic -ExportGif            " -ForegroundColor Cyan
Write-Host ""

Write-Host "Let's test the launcher:" -ForegroundColor White
Write-Host "Command: " -ForegroundColor Cyan -NoNewline
Write-Host ".\run_bak_sneppen.ps1 -Scene avalanche -Quality low`n" -ForegroundColor White

Ask-Continue "Test PowerShell launcher?"

.\run_bak_sneppen.ps1 -Scene avalanche -Quality low

if ($LASTEXITCODE -eq 0) {
    Write-Host "`n✓ Launcher script working!" -ForegroundColor Green
}

Ask-Continue

# ═══════════════════════════════════════════════════════════
# Feature 8: Manual Interactive Mode
# ═══════════════════════════════════════════════════════════

Show-Section "9. MANUAL STEPPING MODE"

Write-Host "Manual stepping mode allows keyboard control:" -ForegroundColor White
Write-Host "  • Press SPACE to advance one step" -ForegroundColor Gray
Write-Host "  • Press Q to quit" -ForegroundColor Gray
Write-Host "  • Perfect for teaching and demonstrations`n" -ForegroundColor Gray

Write-Host "Command: " -ForegroundColor Cyan -NoNewline
Write-Host "python bak_sneppen_interactive.py manual`n" -ForegroundColor White

Write-Host "Try pressing SPACE a few times to advance the simulation." -ForegroundColor Yellow
Write-Host "Press Q to quit when done.`n" -ForegroundColor Yellow

Ask-Continue "Launch manual stepping mode?"

python bak_sneppen_interactive.py manual

Write-Host "`n✓ Manual mode demo completed!" -ForegroundColor Green

# ═══════════════════════════════════════════════════════════
# Summary
# ═══════════════════════════════════════════════════════════

Show-Section "10. DEMONSTRATION COMPLETE!"

Write-Host "You have seen all major features:" -ForegroundColor White
Write-Host "  ✓ Quick preview rendering" -ForegroundColor Green
Write-Host "  ✓ Interactive real-time simulator" -ForegroundColor Green
Write-Host "  ✓ Configuration system" -ForegroundColor Green
Write-Host "  ✓ Enhanced scene with data export" -ForegroundColor Green
Write-Host "  ✓ Data analysis and plotting" -ForegroundColor Green
Write-Host "  ✓ Multiple scene types" -ForegroundColor Green
Write-Host "  ✓ PowerShell launcher" -ForegroundColor Green
Write-Host "  ✓ Manual stepping mode" -ForegroundColor Green

Write-Host "`n" -NoNewline
Write-Host "Next Steps:" -ForegroundColor Yellow
Write-Host "  1. Read QUICK_REFERENCE.md for command cheat sheet" -ForegroundColor White
Write-Host "  2. Explore README_BAK_SNEPPEN_COMPLETE.md for full documentation" -ForegroundColor White
Write-Host "  3. Customize bak_sneppen_config.py for your needs" -ForegroundColor White
Write-Host "  4. Render high-quality version: manim -pqh bak_sneppen_3d.py BakSneppenEvolution3D" -ForegroundColor White
Write-Host "  5. Share your amazing visualizations!`n" -ForegroundColor White

Write-Host "Output Files Located:" -ForegroundColor Yellow
Write-Host "  • Videos: media/videos/bak_sneppen_*/" -ForegroundColor Gray
Write-Host "  • Data: bak_sneppen_data_*.json" -ForegroundColor Gray
Write-Host "  • Plots: bak_sneppen_data_*_*.png" -ForegroundColor Gray
Write-Host "  • Reports: bak_sneppen_data_*_report.txt`n" -ForegroundColor Gray

Write-Host "═══════════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "   Thank you for exploring the Bak-Sneppen 3D Suite!" -ForegroundColor Cyan
Write-Host "═══════════════════════════════════════════════════════════`n" -ForegroundColor Cyan

Write-Host "Enjoy creating beautiful mathematical animations! 🌀✨`n" -ForegroundColor Magenta


