#!/bin/bash
# Author: krishau (24BCE10942)
# Purpose: Use 'read -p' to ask 3 interactive questions, construct a paragraph injecting the answers, and append it to a .txt file named after the user.

echo "================================================================================"
echo "                   Python AUDIT - MANIFESTO GENERATOR             "
echo "================================================================================"

read -p "What is your name? " name
read -p "What is your favorite programming language? " language
read -p "What is your favorite open-source project? " project

echo "Hello, my name is $name and I am passionate about $language. I believe in the power of open-source software and my favorite project is $project. I will continue to contribute to the open-source community and promote the values of freedom, collaboration, and innovation."

# Append to a .txt file named after the user
filename="$name.txt"
echo "Hello, my name is $name and I am passionate about $language. I believe in the power of open-source software and my favorite project is $project. I will continue to contribute to the open-source community and promote the values of freedom, collaboration, and innovation." >> $filename
echo "Manifesto saved to $filename"
echo "================================================================================"