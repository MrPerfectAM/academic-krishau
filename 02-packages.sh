#!/bin/bash
# Author: krishau (24BCE10942)
# Purpose: Use OS-detection to define the correct package name for Python. Check installation status and extract the exact version.
# Include a case statement printing philosophy notes for 4 FOSS tools (including Python).

echo "================================================================================"
echo "                   Python AUDIT - PACKAGE INSPECTOR                "
echo "================================================================================"

# Detect OS and define package name
if [ -f /etc/lsb-release ]; then
    # Ubuntu/Debian
    PACKAGE_NAME="python3"
elif [ -f /etc/redhat-release ]; then
    # RHEL/CentOS
    PACKAGE_NAME="python3"
else
    echo "Unsupported OS."
    exit 1
fi

# Check installation status
if dpkg -s $PACKAGE_NAME &> /dev/null; then
    echo "Status: $PACKAGE_NAME is INSTALLED on this system."
    # Extract version
    VERSION=$(dpkg -s $PACKAGE_NAME | grep Version)
    echo "Version: ${VERSION#*:}"
else
    echo "Status: $PACKAGE_NAME is NOT installed on this system."
fi

echo "--------------------------------------------------------------------------------"
echo "FOSS Philosophy Notes:"

case $PACKAGE_NAME in
    python3)
        echo " - Python: Python is a high-level, interpreted programming language that emphasizes code readability."
        echo " - Git: Git is a free and open source distributed version control system."
        echo " - Linux: Linux is an open-source operating system that provides a free alternative to proprietary systems."
        echo " - Vim: Vim is a highly configurable text editor that is widely used in the open-source community."
        ;;
    *)
        echo "No philosophy notes available for this package."
        ;;
esac
echo "================================================================================"