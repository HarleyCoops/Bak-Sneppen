# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a **Bak-Sneppen 3D Visualization Suite** - a comprehensive toolkit for exploring the Bak-Sneppen evolutionary model through 3D animations built with Manim (Mathematical Animation Engine). The project demonstrates self-organized criticality through multiple visualization modes, interactive simulation, and data analysis tools.

**Key Components:**
- 3D animated visualizations (Manim-based)
- Interactive real-time simulator (matplotlib)
- Configuration management system with 7 presets
- Data export and analysis pipeline

## Common Commands

### Rendering Animations

```bash
# Quick preview (480p, fast render)
manim -pql bak_sneppen_3d.py BakSneppenEvolution3D

# High quality (1080p, recommended)
manim -pqh bak_sneppen_3d.py BakSneppenEvolution3D

# 4K quality (slow but beautiful)
manim -pqk bak_sneppen_3d.py BakSneppenEvolution3D

# Enhanced version with data export
manim -pqh bak_sneppen_3d_enhanced.py BakSneppenEnhanced
```

### Available Scenes

- `BakSneppenEvolution3D` - Main rotating 3D visualization with all features
- `BakSneppenHistogram` - Fitness distribution evolution over time
- `BakSneppenAvalanche` - Close-up of single avalanche cascade
- `BakSneppenEnhanced` - Enhanced version with JSON data export

### PowerShell Launcher (Windows)

```powershell
# Basic usage
.\run_bak_sneppen.ps1 -Scene basic -Quality high

# Render all scenes
.\run_bak_sneppen.ps1 -Scene all -Quality low

# Export as GIF without preview
.\run_bak_sneppen.ps1 -Scene basic -ExportGif -NoPreview
```

### Interactive Simulator

```bash
# Automated demo with 30 species
python bak_sneppen_interactive.py basic

# Large system with 100 species
python bak_sneppen_interactive.py large

# Manual stepping (press SPACE to advance)
python bak_sneppen_interactive.py manual

# Compare different system sizes
python bak_sneppen_interactive.py compare
```

### Data Analysis

```bash
# Analyze most recent JSON export
python analyze_bak_sneppen_data.py --latest

# Analyze specific file
python analyze_bak_sneppen_data.py bak_sneppen_data_20250129_143022.json

# Generate specific plot types
python analyze_bak_sneppen_data.py --latest --plot fitness
python analyze_bak_sneppen_data.py --latest --plot avalanche
```

## Architecture

### Core Components

```
┌─────────────────────────────────────────────────┐
│         Configuration Layer                     │
│  bak_sneppen_config.py (7 presets)             │
│  - Controls all parameters centrally            │
│  - Validation and switching functions           │
└────────────────┬────────────────────────────────┘
                 │
        ┌────────┴────────┐
        │                 │
┌───────▼─────────┐  ┌────▼──────────────┐
│  Visualization  │  │  Interactive      │
│  Engine (Manim) │  │  Simulator        │
│                 │  │  (matplotlib)     │
│ • bak_sneppen   │  │                   │
│   _3d.py        │  │ • Real-time       │
│ • bak_sneppen   │  │   6-panel         │
│   _3d_enhanced  │  │   dashboard       │
│   .py           │  │ • Manual stepping │
└────────┬────────┘  │ • No render wait  │
         │           └───────────────────┘
         │ (JSON export)
         │
┌────────▼────────────────────┐
│  Data Analysis Pipeline     │
│  analyze_bak_sneppen_data   │
│  .py                        │
│                             │
│  • Fitness evolution plots  │
│  • Avalanche statistics     │
│  • Species trajectories     │
│  • Statistical summaries    │
└─────────────────────────────┘
```

### File Responsibilities

**bak_sneppen_3d.py** (537 lines)
- Main Manim visualization scenes
- Handles 3D rendering, camera rotation, animations
- Contains 3 scene classes: `BakSneppenEvolution3D`, `BakSneppenHistogram`, `BakSneppenAvalanche`

**bak_sneppen_3d_enhanced.py** (511 lines)
- Enhanced version integrating configuration system
- Automatic JSON data export with timestamps
- Statistical tracking during animation
- Production-ready for research use

**bak_sneppen_config.py** (322 lines)
- **Critical component**: All parameters are defined here
- 7 preset configurations (Default, QuickPreview, Detailed, LargeScale, Artistic, Minimalist, Educational)
- Validation functions and dynamic switching
- Color gradients and timing parameters

**bak_sneppen_interactive.py** (396 lines)
- Real-time matplotlib-based simulator
- 6-panel dashboard: circular arrangement, fitness evolution, histogram, heatmap, statistics, timeline
- 4 modes: `basic`, `large`, `manual`, `compare`
- Independent of Manim (no rendering required)

**analyze_bak_sneppen_data.py** (373 lines)
- Post-processing pipeline for exported JSON data
- Generates 4 plot types: fitness evolution, distributions, avalanche stats, species trajectories
- Statistical analysis and summary reports
- Outputs PNG plots + TXT summary

## Configuration System (Critical Understanding)

The configuration system in `bak_sneppen_config.py` is central to this codebase. **All modifications should go through this file rather than editing visualization code directly.**

### Switching Configurations

Edit `bak_sneppen_config.py` line 235:

```python
# Change this line to switch between configurations
ACTIVE_CONFIG = BakSneppenConfig  # Default
# or
ACTIVE_CONFIG = QuickPreviewConfig  # Fast rendering
ACTIVE_CONFIG = DetailedConfig      # High quality
ACTIVE_CONFIG = LargeScaleConfig    # 100 species, 200 iterations
ACTIVE_CONFIG = ArtisticConfig      # Purple→Pink→Orange colors
ACTIVE_CONFIG = MinimalistConfig    # Minimal aesthetic
ACTIVE_CONFIG = EducationalConfig   # Slower pace for teaching
```

### Key Configuration Parameters

**Simulation**: `NUM_SPECIES` (species count), `NUM_ITERATIONS` (evolution steps)

**Visual**: `CIRCLE_RADIUS`, `SPHERE_RADIUS`, `BAR_HEIGHT_SCALE`

**Camera**: `CAMERA_PHI` (vertical angle), `CAMERA_THETA` (horizontal angle), `AMBIENT_ROTATION_RATE`

**Timing**: `ITERATION_SPEED` (seconds per step), `HIGHLIGHT_DURATION`, `REPLACEMENT_DURATION`

**Colors**: `LOW_FITNESS_COLOR`, `MID_FITNESS_COLOR`, `HIGH_FITNESS_COLOR`

**Features**: `SHOW_SPECIES_LABELS`, `SHOW_FITNESS_GRAPH`, `ENABLE_AMBIENT_ROTATION`

### Creating Custom Configurations

```python
class MyCustomConfig(BakSneppenConfig):
    NUM_SPECIES = 40
    NUM_ITERATIONS = 75
    LOW_FITNESS_COLOR = PURPLE
    HIGH_FITNESS_COLOR = ORANGE
    ITERATION_SPEED = 0.6
```

## Scientific Model: Bak-Sneppen

The Bak-Sneppen model demonstrates self-organized criticality through simple rules:

1. N species arranged in a circle, each with random fitness [0, 1]
2. Find species with minimum fitness
3. Replace it AND its two neighbors with new random values
4. Repeat

**Emergent behavior**: System self-organizes to critical state (~0.667 fitness threshold) with power-law avalanche distributions.

**Key concept**: This is NOT a generic visualization tool. All scenes specifically implement the Bak-Sneppen evolutionary dynamics.

## Data Flow

### Research Workflow

1. **Configure**: Edit `bak_sneppen_config.py` to set `ACTIVE_CONFIG` (e.g., `LargeScaleConfig` for research)
2. **Render**: `manim -pqh bak_sneppen_3d_enhanced.py BakSneppenEnhanced`
3. **Export**: Creates `bak_sneppen_data_YYYYMMDD_HHMMSS.json` with:
   - Min/mean fitness at each iteration
   - Avalanche sizes
   - Full fitness snapshots
4. **Analyze**: `python analyze_bak_sneppen_data.py --latest`
5. **Output**: PNG plots + TXT statistical summary

### Educational Workflow

1. **Configure**: Use `EducationalConfig` (slower pace, more labels)
2. **Render**: `manim -pqh bak_sneppen_3d.py BakSneppenEvolution3D`
3. **Interactive demo**: `python bak_sneppen_interactive.py manual` for live exploration

## Design Patterns (Math-To-Manim)

This codebase follows 15 Math-To-Manim patterns documented in `MATH_TO_MANIM_PATTERNS.md`:

- **Progressive Disclosure**: Build complexity gradually
- **Meaningful Color Semantics**: Red (low fitness) → Yellow (medium) → Green (high)
- **Synchronized Multi-View**: Spatial + statistical + temporal views
- **Attention-Directing Animations**: Highlight minimum fitness species
- **Smooth Transformations**: Interpolation over discrete jumps
- **Strategic Camera Work**: 3D rotation for spatial understanding
- **Configuration-Driven**: Separation of visualization and parameters
- **Data Export**: Extended analysis beyond animation

These patterns are integral to the codebase design - new visualizations should follow them.

## Typical Modifications

### Change system size
Edit `bak_sneppen_config.py`:
```python
class MyConfig(BakSneppenConfig):
    NUM_SPECIES = 50
    NUM_ITERATIONS = 100
```

### Adjust colors
```python
class MyConfig(BakSneppenConfig):
    LOW_FITNESS_COLOR = BLUE
    MID_FITNESS_COLOR = WHITE
    HIGH_FITNESS_COLOR = RED
```

### Speed up/slow down
```python
class MyConfig(BakSneppenConfig):
    ITERATION_SPEED = 0.3  # Faster
    AMBIENT_ROTATION_RATE = 0.25  # Faster rotation
```

### Disable features
```python
class MyConfig(BakSneppenConfig):
    SHOW_SPECIES_LABELS = False
    SHOW_FITNESS_GRAPH = False
    ENABLE_AMBIENT_ROTATION = False
```

## Dependencies

**Core requirements** (from `requirements_bak_sneppen.txt`):
- `manim >= 0.18.0` - Animation engine
- `numpy >= 1.24.0` - Numerical computing

**Optional for full functionality**:
- `matplotlib >= 3.7.0` - Interactive simulator
- `pandas >= 2.0.0` - Data analysis
- `scipy >= 1.10.0` - Statistics

Install with: `pip install -r requirements_bak_sneppen.txt`

## Output Locations

- **Rendered videos**: `media/videos/[filename]/[quality]/[scene].mp4`
- **Exported data**: `bak_sneppen_data_YYYYMMDD_HHMMSS.json` (in current directory)
- **Analysis plots**: `[datafile]_fitness.png`, `[datafile]_avalanche.png`, etc.
- **Summary reports**: `[datafile]_summary.txt`

## Troubleshooting

**LaTeX errors**: Manim uses LaTeX for text rendering. If LaTeX is not installed, scenes will fail. Either install LaTeX or modify code to use `Text()` instead of `MathTex()`.

**Slow rendering**: Use `QuickPreviewConfig` or reduce `NUM_SPECIES`/`NUM_ITERATIONS` in configuration.

**Out of memory**: Reduce `SPHERE_RESOLUTION` and `CYLINDER_RESOLUTION` in configuration.

**PowerShell script blocked**: Enable script execution with `Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned`

## Important Notes

- **Configuration-first approach**: Always modify `bak_sneppen_config.py` rather than hardcoding values in visualization files
- **No formal tests**: This is a visualization project; validation is visual inspection and data analysis
- **3D performance**: Rendering time increases significantly with `NUM_SPECIES` and object resolution
- **Interactive vs. Rendered**: Use `bak_sneppen_interactive.py` for quick exploration; Manim for publication-quality videos
- **Data export**: Only `bak_sneppen_3d_enhanced.py` exports JSON data; other scenes are visualization-only
