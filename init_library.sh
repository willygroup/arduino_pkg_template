#!/usr/bin/env bash
set -euo pipefail

echo "=== Arduino Library Template Initializer ==="
echo ""

# 1. Gather user input
read -rp "Library Name (CamelCase, no spaces or 'library'/'arduino', e.g. SmartSensor): " LIB_NAME
if [[ -z "$LIB_NAME" ]]; then
    echo "Error: Library Name cannot be empty."
    exit 1
fi

DEFAULT_REPO=$(basename "$PWD")
read -rp "GitHub Repository Name [${DEFAULT_REPO}]: " REPO_NAME
REPO_NAME=${REPO_NAME:-$DEFAULT_REPO}

read -rp "GitHub Username [willygroup]: " GITHUB_USER
GITHUB_USER=${GITHUB_USER:-willygroup}

read -rp "Author Name: " AUTHOR_NAME
AUTHOR_NAME=${AUTHOR_NAME:-Your Name}

read -rp "Author Email: " AUTHOR_EMAIL
AUTHOR_EMAIL=${AUTHOR_EMAIL:-your.email@example.com}

echo "Allowed categories: Display, Communication, Signal Input/Output, Sensors, Device Control, Timing, Data Storage, Data Processing, Other"
read -rp "Category [Other]: " CATEGORY
CATEGORY=${CATEGORY:-Other}

read -rp "One-line sentence description: " SENTENCE
SENTENCE=${SENTENCE:-A brief one-line description of what the component does.}

# Convert CamelCase to UPPER_SNAKE_CASE for C++ include guards
INCLUDE_GUARD=$(echo "$LIB_NAME" | sed -E 's/([a-z0-9])([A-Z])/\1_\2/g' | tr '[:lower:]' '[:upper:]')_H
CURRENT_DATE=$(date +%Y-%m-%d)

echo ""
echo "Summary of configuration:"
echo "  Library Class : ${LIB_NAME}"
echo "  Include Guard : ${INCLUDE_GUARD}"
echo "  Repository    : ${GITHUB_USER}/${REPO_NAME}"
echo "  Author        : ${AUTHOR_NAME} <${AUTHOR_EMAIL}>"
echo "  Category      : ${CATEGORY}"
echo ""
read -rp "Proceed with initialization? (y/N): " CONFIRM
if [[ ! "$CONFIRM" =~ ^[Yy]$ ]]; then
    echo "Aborted."
    exit 0
fi

# Helper for cross-platform sed in-place (Linux & macOS)
sed_inplace() {
    if [[ "$OSTYPE" == "darwin"* ]]; then
        sed -i '' "$@"
    else
        sed -i "$@"
    fi
}

# 2. Rename source files
if [[ -f "src/TemplateCore.h" ]]; then
    git mv "src/TemplateCore.h" "src/${LIB_NAME}.h" 2>/dev/null || mv "src/TemplateCore.h" "src/${LIB_NAME}.h"
fi
if [[ -f "src/TemplateCore.cpp" ]]; then
    git mv "src/TemplateCore.cpp" "src/${LIB_NAME}.cpp" 2>/dev/null || mv "src/TemplateCore.cpp" "src/${LIB_NAME}.cpp"
fi

# 3. Replace identifiers across source, examples, keywords, and docs
FILES_TO_UPDATE=(
    "src/${LIB_NAME}.h"
    "src/${LIB_NAME}.cpp"
    "examples/BasicUsage/BasicUsage.ino"
    "keywords.txt"
    "library.properties"
    "README.md"
    "CHANGELOG.md"
    "LICENSE"
)

for file in "${FILES_TO_UPDATE[@]}"; do
    if [[ -f "$file" ]]; then
        sed_inplace "s/TEMPLATE_CORE_H/${INCLUDE_GUARD}/g" "$file"
        sed_inplace "s/TemplateCore/${LIB_NAME}/g" "$file"
        sed_inplace "s/arduino_pkg_template/${REPO_NAME}/g" "$file"
        sed_inplace "s/willygroup/${GITHUB_USER}/g" "$file"
        sed_inplace "s/Your Name/${AUTHOR_NAME}/g" "$file"
        sed_inplace "s/your\.email@example\.com/${AUTHOR_EMAIL}/g" "$file"
        sed_inplace "s/2026-12-28/${CURRENT_DATE}/g" "$file"
    fi
done

# 4. Clean template-specific sections from README.md
if [[ -f "README.md" ]]; then
    awk '
        /^- Interactive initialization script \(`init_library\.sh`\)/ { next }
        /^## Using This Template/ { skip=1; next }
        /^## Installation/ { skip=0 }
        !skip { print }
    ' README.md > README.md.tmp && mv README.md.tmp README.md
fi

# 5. Update specific fields in library.properties
if [[ -f "library.properties" ]]; then
    sed_inplace "s/^category=.*/category=${CATEGORY}/" "library.properties"
    sed_inplace "s|^sentence=.*|sentence=${SENTENCE}|" "library.properties"
fi

# 6. Reset CHANGELOG.md for the new library
cat << EOF > CHANGELOG.md
# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog][keep-a-changelog],
and this project adheres to [Semantic Versioning][semver].

## [Unreleased]

### Added
- Initial architecture with \`${LIB_NAME}\` class.
- \`BasicUsage\` example sketch.
- GitHub Actions CI workflow for \`arduino-lint\` and AVR/ESP32 compilation.
- Local \`Makefile\` tooling for setup, linting, and compilation.

[keep-a-changelog]: URL_KEEP_CHANGELOG
[semver]: URL_SEMVER
[Unreleased]: URL_COMPARE_HEAD
EOF

# Populate reference URLs safely without direct literals
sed_inplace "s|URL_KEEP_CHANGELOG|https://keepachangelog.com|" CHANGELOG.md
sed_inplace "s|URL_SEMVER|https://semver.org|" CHANGELOG.md
sed_inplace "s|URL_COMPARE_HEAD|https://github.com{GITHUB_USER}/${REPO_NAME}/compare/main...HEAD|" CHANGELOG.md

# 7. Ensure 'dev' branch exists locally
if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    if ! git show-ref --verify --quiet refs/heads/dev; then
        git checkout -b dev
    fi
fi

# 8. Self-remove the initialization script
rm -- "$0"

echo ""
echo "Initialization complete! Next steps:"
echo "  1. Run 'make setup && make lint && make compile-all' to verify everything."
echo "  2. Review README.md and library.properties."
echo "  3. Commit your initialized library on branch 'dev'."
