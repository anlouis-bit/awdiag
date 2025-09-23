#!/bin/bash

# AutoWriter Development Helper Script
# Automatically detects and fixes common webpack corruption issues

echo "🔧 AutoWriter Development Helper"
echo "================================"

# Function to check if dev server is running
check_dev_server() {
    if pgrep -f "npm run dev" > /dev/null; then
        echo "✅ Development server is running"
        return 0
    else
        echo "❌ Development server is not running"
        return 1
    fi
}

# Function to check for webpack corruption
check_webpack_corruption() {
    if [ -d ".next" ]; then
        # Check for common corruption indicators
        if [ -f ".next/server/webpack-runtime.js" ]; then
            # Check if the file contains corruption indicators
            if grep -q "Cannot find module" ".next/server/webpack-runtime.js" 2>/dev/null; then
                echo "⚠️  Webpack corruption detected in webpack-runtime.js"
                return 1
            fi
        fi
        
        # Check for missing vendor chunks
        if [ ! -d ".next/server/vendor-chunks" ]; then
            echo "⚠️  Vendor chunks directory missing"
            return 1
        fi
        
        echo "✅ Webpack build appears healthy"
        return 0
    else
        echo "ℹ️  No .next directory found (first run)"
        return 0
    fi
}

# Function to clear corrupted build cache
clear_cache() {
    echo "🧹 Clearing corrupted build cache..."
    if [ -d ".next" ]; then
        rm -rf .next
        echo "✅ Build cache cleared"
    else
        echo "ℹ️  No build cache to clear"
    fi
}

# Function to restart dev server
restart_dev_server() {
    echo "🔄 Restarting development server..."
    pkill -f "npm run dev" 2>/dev/null
    sleep 2
    npm run dev &
    echo "✅ Development server restarted"
}

# Function to show usage
show_usage() {
    echo ""
    echo "Usage:"
    echo "  ./scripts/dev-helper.sh [command]"
    echo ""
    echo "Commands:"
    echo "  check     - Check for webpack corruption"
    echo "  fix       - Automatically fix corruption and restart"
    echo "  clear     - Clear build cache only"
    echo "  restart   - Restart dev server only"
    echo "  help      - Show this help message"
    echo ""
    echo "Examples:"
    echo "  ./scripts/dev-helper.sh check    # Check for issues"
    echo "  ./scripts/dev-helper.sh fix      # Fix issues automatically"
    echo "  ./scripts/dev-helper.sh clear    # Clear cache only"
}

# Main logic
case "${1:-check}" in
    "check")
        echo "🔍 Checking for webpack corruption..."
        if check_webpack_corruption; then
            echo "✅ No issues detected"
            exit 0
        else
            echo "❌ Issues detected - run './scripts/dev-helper.sh fix' to resolve"
            exit 1
        fi
        ;;
    "fix")
        echo "🛠️  Auto-fixing webpack corruption..."
        if check_dev_server; then
            echo "🛑 Stopping development server..."
            pkill -f "npm run dev" 2>/dev/null
            sleep 2
        fi
        
        clear_cache
        restart_dev_server
        echo "✅ Auto-fix completed!"
        ;;
    "clear")
        clear_cache
        ;;
    "restart")
        restart_dev_server
        ;;
    "help"|"--help"|"-h")
        show_usage
        ;;
    *)
        echo "❌ Unknown command: $1"
        show_usage
        exit 1
        ;;
esac
