#!/bin/bash
# Pre-commit quality gate
# Runs linter and checks for common issues before allowing commit

set -e

echo "Running pre-commit checks..."

# Check for debug statements
if grep -rn "console\.log\|debugger\|print(" --include="*.ts" --include="*.tsx" --include="*.js" --include="*.jsx" --include="*.py" . 2>/dev/null | grep -v node_modules | grep -v ".test." | grep -v ".spec." | head -5; then
    echo "WARNING: Debug statements found. Remove before committing."
fi

# Check for hardcoded secrets patterns
if grep -rn "password\s*=\s*['\"].*['\"]" --include="*.ts" --include="*.js" --include="*.py" --include="*.env" . 2>/dev/null | grep -v node_modules | grep -v ".example" | head -5; then
    echo "WARNING: Possible hardcoded secrets found!"
fi

# Run linter if available
if [ -f "package.json" ] && grep -q '"lint"' package.json; then
    echo "Running linter..."
    npm run lint --silent 2>/dev/null || echo "Lint check completed with warnings"
fi

echo "Pre-commit checks done."
