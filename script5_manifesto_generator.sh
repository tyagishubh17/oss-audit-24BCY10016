#!/bin/bash
#Script 5: The Open Source Manifesto Generator
#Author: SHUBH TYAGI | Reg No: 24BCY10016
#Course: Open Source Software
#Description: Asks the user three questions interactively,
#              then composes and saves a personalised open
#              source philosophy statement to a .txt file.


#Alias concept (demonstrated via comment)
#In a real shell session you might define:
#   alias gen_manifesto='bash script5_manifesto_generator.sh'
#That lets you type just 'gen_manifesto' instead of the full command.
#Aliases are shell shortcuts, they don't persist across scripts,

#Terminal colour codes for a nicer view
BOLD='\e[1m'
CYAN='\e[1;36m'
GREEN='\e[1;32m'
YELLOW='\e[1;33m'
RESET='\e[0m'

#Helper function to print a Styled section header 
#Functions in bash are defined like this(given below) and called just by their name
print_header() {
    echo -e "${CYAN}$1${RESET}"
}


#WELCOME SCREEN

echo -e "  ${BOLD}THE OPEN SOURCE MANIFESTO GENERATOR${RESET}"
echo "This script will ask you three short questions."
echo "Based on your answers, it will generate a personal"
echo "philosophy statement and save it as a .txt file."

#read with -p and no variable just waits for Enter
read -rp "  Press ENTER when you are ready... " </dev/tty

#INTERACTIVE INPUT
print_header "  QUESTION 1 of 3"
echo "Think of software you genuinely use and rely on"
echo "something you would miss if it disappeared tomorrow."

#read -p prints the prompt and waits for the user to type something
#The answer is stored in the variable TOOL
read -rp "Name one open-source tool you use every day: " TOOL </dev/tty

#Fallback: if the user just pressed Enter without typing anything
if [ -z "$TOOL" ]; then
    TOOL="VLC Media Player"
fi

print_header "  QUESTION 2 of 3"
echo "Open source is built on the idea of freedom, but"
echo "freedom means different things to different people."
read -rp "In one word, what does 'freedom' mean to you? " FREEDOM </dev/tty

if [ -z "$FREEDOM" ]; then
    FREEDOM="choice"
fi

#Ensure it's lowercase for smoother paragraph flow
#${FREEDOM,,} is bash syntax for converting a string to lowercase
FREEDOM="${FREEDOM,,}"

print_header "  QUESTION 3 of 3"
echo "Imagine you had the skills to build anything."
echo "What would you create and then share freely with the world?"
read -rp "  Name one thing you would build and share freely: " BUILD </dev/tty

if [ -z "$BUILD" ]; then
    BUILD="a tool to help students learn programming"
fi


#GATHER ADATA

#date '+%d %B %Y' formats the date like: 28 March 2026
DATE=$(date '+%d %B %Y')

#date '+%H:%M' gives the current time like: 14:35
TIME=$(date '+%H:%M')

#whoami gives the current Linux username
AUTHOR=$(whoami)

#The output filename includes the username so multiple users can run this
#on the same system without overwriting each other's manifestos
OUTPUT="manifesto_${AUTHOR}.txt"


#COMPOSE THE MANIFESTO
#> creates the file (or overwrites it if it already exists)
#>> appends to the file, we use >> for every line after the first
#This way the file is clean each time the script runs

{
    # String concatenation in bash: variables placed directly in double quotes
    # are expanded — no special operator needed, unlike other languages

    echo "MY OPEN SOURCE MANIFESTO"
    echo "Generated on : $DATE at $TIME"
    echo "Author       : $AUTHOR"
    echo "STATEMENT"

    # The manifesto paragraph, built by embedding the three answers
    # into a hand-written template using string concatenation.
    # Each variable ($TOOL, $FREEDOM, $BUILD) expands inline.

    echo "Every day I rely on $TOOL — software that someone"
    echo "built, polished, and then gave away freely. That act of"
    echo "generosity is not naïve; it is a deliberate statement"
    echo "about how knowledge should move through the world."
    echo ""
    echo "To me, freedom in software means $FREEDOM. Not free as in"
    echo "free beer — but free as in the ability to look inside,"
    echo "understand what is happening, change it if needed, and"
    echo "pass it on without restriction. That kind of freedom is"
    echo "rare and worth protecting."
    echo ""
    echo "If I could build anything and share it freely, I would"
    echo "build $BUILD. I would open-source it because I know"
    echo "that the tools I depend on today existed because someone"
    echo "before me made the same choice."
    echo ""
    echo "Open source is not just a licensing model."
    echo "It is a philosophy that says: the things we build"
    echo "together are stronger than the things we build alone."
    echo ""
    echo "Thoughts By: $AUTHOR"
    echo "Date  : $DATE"


# } > $OUTPUT redirects everything printed inside the block to the file
} > "$OUTPUT"

# DISPLAY RESULT

echo -e "  ${GREEN}Done!${RESET} Your manifesto has been saved."
echo "  File: $OUTPUT"
echo "  Size: $(du -sh "$OUTPUT" | cut -f1)"

# cat prints the file contents to the terminal
# The user gets to see what was saved immediately
cat "$OUTPUT"

echo -e "  ${YELLOW}TIP:${RESET} To view it again later, run:"
echo "    cat $OUTPUT"

echo "Script 5 Ends here..."
