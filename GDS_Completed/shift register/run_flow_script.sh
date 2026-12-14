#!/bin/bash

# Complete Design Flow Runner for Universal Shift Register
# Compatible with Cadence 21.15
# Author: Design Team
# Date: $(date)

# Color codes for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Design configuration
DESIGN_NAME="universal_shift_register"
PROJECT_DIR=$(pwd)

# Log file
LOG_FILE="flow_run.log"

# Function to print colored messages
print_msg() {
    echo -e "${BLUE}[INFO]${NC} $1" | tee -a $LOG_FILE
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1" | tee -a $LOG_FILE
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1" | tee -a $LOG_FILE
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1" | tee -a $LOG_FILE
}

# Function to check if command succeeded
check_status() {
    if [ $? -eq 0 ]; then
        print_success "$1 completed successfully"
        return 0
    else
        print_error "$1 failed"
        return 1
    fi
}

# Function to setup environment
setup_environment() {
    print_msg "Setting up Cadence environment..."
    
    # Source Cadence tools (adjust paths as needed)
    # export CDSHOME=/tools/cadence
    # source $CDSHOME/tools.csh
    
    # Check if tools are available
    which genus > /dev/null 2>&1
    if [ $? -eq 0 ]; then
        print_success "Genus is available"
    else
        print_warning "Genus not found in PATH"
    fi
    
    which innovus > /dev/null 2>&1
    if [ $? -eq 0 ]; then
        print_success "Innovus is available"
    else
        print_warning "Innovus not found in PATH"
    fi
    
    which xrun > /dev/null 2>&1
    if [ $? -eq 0 ]; then
        print_success "Xcelium is available"
    else
        print_warning "Xcelium not found in PATH"
    fi
}

# Function to create project structure
create_structure() {
    print_msg "Creating project directory structure..."
    
    directories=(
        "src"
        "testbench" 
        "constraints"
        "scripts"
        "synthesis"
        "pnr"
        "simulation"
        "reports"
        "outputs"
        "pnr_reports"
        "pnr_outputs"
        "sta_reports"
        "docs"
    )
    
    for dir in "${directories[@]}"; do
        if [ ! -d "$dir" ]; then
            mkdir -p "$dir"
            print_msg "Created directory: $dir"
        fi
    done
}

# Function to copy design files
copy_files() {
    print_msg "Setting up design files..."
    
    # Note: In a real flow, you would copy your actual design files
    # This assumes the artifacts have been saved to appropriate locations
    
    # Create file list for reference
    cat > file_list.txt << EOF
Design Files for $DESIGN_NAME:
================================
RTL Files:
- src/universal_shift_register.v

Testbench Files:
- testbench/tb_universal_shift_register.v

Constraint Files:
- constraints/shift_register.sdc

Script Files:
- scripts/genus_synthesis.tcl
- scripts/innovus_pnr.tcl
- scripts/power_analysis.tcl
- scripts/sta_analysis.tcl

Build Files:
- Makefile
- run_flow.sh (this file)
EOF
    
    print_success "File list created"
}

# Function to run RTL simulation
run_simulation() {
    print_msg "Starting RTL simulation..."
    
    cd simulation
    
    # Run simulation using make
    make simulate
    check_status "RTL Simulation"
    
    cd ..
}

# Function to run synthesis
run_synthesis() {
    print_msg "Starting logic synthesis..."
    
    cd synthesis
    
    # Run synthesis using Genus
    genus -files ../scripts/genus_synthesis.tcl -log genus_run.log
    check_status "Logic Synthesis"
    
    # Check if netlist was generated
    if [ -f "../outputs/${DESIGN_NAME}_syn.v" ]; then
        print_success "Synthesized netlist generated"
    else
        print_error "Synthesized netlist not found"
        return 1
    fi
    
    cd ..
}

# Function to run place and route
run_pnr() {
    print_msg "Starting place and route..."
    
    cd pnr
    
    # Run P&R using Innovus
    innovus -files ../scripts/innovus_pnr.tcl -log innovus_run.log
    check_status "Place and Route"
    
    # Check if final files were generated
    if [ -f "../pnr_outputs/${DESIGN_NAME}_final.v" ]; then
        print_success "Final netlist generated"
    else
        print_error "Final netlist not found"
        return 1
    fi
    
    cd ..
}

# Function to run static timing analysis
run_sta() {
    print_msg "Starting static timing analysis..."
    
    # Run STA using Tempus (if available)
    if which tempus > /dev/null 2>&1; then
        tempus -files scripts/sta_analysis.tcl -log sta_run.log
        check_status "Static Timing Analysis"
    else
        print_warning "Tempus not available, skipping STA"
    fi
}

# Function to run power analysis
run_power_analysis() {
    print_msg "Starting power analysis..."
    
    cd synthesis
    
    # Run power analysis script
    genus -files ../scripts/power_analysis.tcl -log power_analysis.log
    check_status "Power Analysis"
    
    cd ..
}

# Function to generate final reports
generate_reports() {
    print_msg "Generating final summary reports..."
    
    # Create summary report
    cat > final_summary.rpt << EOF
========================================
Universal Shift Register Design Summary
========================================
Date: $(date)
Design: $DESIGN_NAME

Flow Status:
-----------
EOF
    
    # Check which steps completed
    if [ -f "simulation/simulation.log" ]; then
        echo "✓ RTL Simulation: COMPLETED" >> final_summary.rpt
    else
        echo "✗ RTL Simulation: FAILED" >> final_summary.rpt
    fi
    
    if [ -f "outputs/${DESIGN_NAME}_syn.v" ]; then
        echo "✓ Logic Synthesis: COMPLETED" >> final_summary.rpt
    else
        echo "✗ Logic Synthesis: FAILED" >> final_summary.rpt
    fi
    
    if [ -f "pnr_outputs/${DESIGN_NAME}_final.v" ]; then
        echo "✓ Place & Route: COMPLETED" >> final_summary.rpt
    else
        echo "✗ Place & Route: FAILED" >> final_summary.rpt
    fi
    
    cat >> final_summary.rpt << EOF

Key Files Generated:
-------------------
- Synthesized Netlist: outputs/${DESIGN_NAME}_syn.v
- Final Netlist: pnr_outputs/${DESIGN_NAME}_final.v
- Timing Constraints: outputs/${DESIGN_NAME}_syn.sdc
- SDF File: pnr_outputs/${DESIGN_NAME}_final.sdf
- Layout DEF: pnr_outputs/${DESIGN_NAME}_final.def

Reports Location:
----------------
- Synthesis Reports: reports/
- P&R Reports: pnr_reports/
- STA Reports: sta_reports/

========================================
EOF

    print_success "Final summary report generated: final_summary.rpt"
}

# Function to cleanup temporary files
cleanup() {
    print_msg "Cleaning up temporary files..."
    
    # Clean up tool temporary files
    find . -name "*.log.*" -delete 2>/dev/null
    find . -name ".nfs*" -delete 2>/dev/null
    find . -name "fv" -type d -exec rm -rf {} + 2>/dev/null
    
    print_success "Cleanup completed"
}

# Function to display usage
usage() {
    echo "Usage: $0 [options]"
    echo "Options:"
    echo "  -s, --sim-only      Run simulation only"
    echo "  -y, --syn-only      Run synthesis only" 
    echo "  -p, --pnr-only      Run place & route only"
    echo "  -a, --all           Run complete flow (default)"
    echo "  -c, --clean         Clean all outputs"
    echo "  -h, --help          Show this help message"
}

# Main flow function
main_flow() {
    print_msg "========================================="
    print_msg "Universal Shift Register Design Flow"
    print_msg "========================================="
    
    # Setup
    setup_environment
    create_structure
    copy_files
    
    case $1 in
        "sim")
            run_simulation
            ;;
        "syn") 
            run_synthesis
            ;;
        "pnr")
            run_pnr
            ;;
        "clean")
            make clean
            cleanup
            print_success "Project cleaned"
            return 0
            ;;
        "all"|*)
            # Complete flow
            run_simulation || exit 1
            run_synthesis || exit 1  
            run_pnr || exit 1
            run_sta
            run_power_analysis
            ;;
    esac
    
    generate_reports
    
    print_msg "========================================="
    print_success "Design flow completed!"
    print_msg "Check final_summary.rpt for results"
    print_msg "========================================="
}

# Parse command line arguments
case $1 in
    -s|--sim-only)
        main_flow "sim"
        ;;
    -y|--syn-only)
        main_flow "syn"
        ;;
    -p|--pnr-only)
        main_flow "pnr"
        ;;
    -c|--clean)
        main_flow "clean"
        ;;
    -h|--help)
        usage
        ;;
    -a|--all|"")
        main_flow "all"
        ;;
    *)
        echo "Unknown option: $1"
        usage
        exit 1
        ;;
esac

exit 0