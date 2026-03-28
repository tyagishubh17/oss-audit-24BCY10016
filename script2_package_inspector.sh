#!/bin/bash
#Script 2: FOSS Package Inspector
#Author: SHUBH TYAGI | Reg No: 24BCY10016
#Course: Open Source Software
#Description: Checks if a given FOSS package is installed,
#             prints its version and license, then uses a
#             case statement to display a note about
#             each supported package.


#For this audit we are checking VLC MEDIA PLAYER.
#On Ubuntu system, the package name is simply "vlc".

PACKAGE="vlc"
echo "FOSS PACKAGE INSPECTOR"
echo "Checking package: $PACKAGE"

#Check if the package is installed
#We try dpkg first (Ubuntu), then rpm (Fedora).
#The &>/dev/null sends both stdout and stderr to /dev/null
#so we don't see noisy output, we only care about the exit code.

INSTALLED=false

if command -v dpkg &>/dev/null; then
    #dpkg -l lists installed packages 
    #grep -w matches the exact package name
    if dpkg -l "$PACKAGE" 2>/dev/null | grep -qw "^ii"; then
        INSTALLED=true
        PKG_MANAGER="dpkg"
    fi
elif command -v rpm &>/dev/null; then
    #rpm -q returns exit code 0, only if the package is installed
    if rpm -q "$PACKAGE" &>/dev/null; then
        INSTALLED=true
        PKG_MANAGER="rpm"
    fi
fi

#Branch on whether the package is installed
if [ "$INSTALLED" = true ]; then
    echo "STATUS: $PACKAGE is INSTALLED on this system."
    
    #If package is present, pull version and license info depending on package manager 
    #FOR UBUNTU
    if [ "$PKG_MANAGER" = "dpkg" ]; then
        echo " Package details (from dpkg):"

        #dpkg -s gives the full status entry
        #The -E flag allows extended regex so we can use | to match multiple fields
        dpkg -s "$PACKAGE" 2>/dev/null | grep -E "^(Package|Version|Maintainer|Architecture|Homepage):" | \
            while IFS=: read -r key value; do
                #Trim leading whitespace from value before printing
                printf "    %-15s: %s\n" "$key" "$(echo $value | xargs)"
            done

    #FOR FEDORA
    elif ["$PKG_MANAGER" = "rpm" ]; then
        echo "Package details (from rpm):"
        rpm -qi "$PACKAGE" | grep -E "^(Name|Version|License|Summary|URL)" | \
            while IFS=: read -r key value; do
                printf "    %-15s: %s\n" "$key" "$(echo $value | xargs)"
            done
    fi

    #Try to find the installed binary and show its location
    BINARY_PATH=$(which "$PACKAGE" 2>/dev/null)
    if [ -n "$BINARY_PATH" ]; then
        echo "Binary location : $BINARY_PATH"
    fi

    #Show the version directly from the binary if it supports --version
    VERSION_OUTPUT=$("$PACKAGE" --version 2>/dev/null | head -1)
    if [ -n "$VERSION_OUTPUT" ]; then
        echo "Version (binary): $VERSION_OUTPUT"
    fi

else
    echo "STATUS: $PACKAGE is NOT installed on this system."
    echo "To install it, run one of the following according to your package manager:"
    echo "    Ubuntu : sudo apt install $PACKAGE"
    echo "    Fedora : sudo dnf install $PACKAGE"
    echo "    Arch Linux : sudo pacman -S $PACKAGE"
fi


echo "OPEN SOURCE DESCRIPTION NOTE"
echo "Case statement based description of package managers (based on availability in system)"

#Case statement:
#A case statement checks the value of $PACKAGE against patterns.

case $PACKAGE in
    vlc)
        echo "VLC Media Player:"
        echo "    Born in a university dorm room, VLC proved that a group"
        echo "    of students with no budget could out-build an entire money hungry industry."
        echo "    It’s the quiet hero that just works, opening every file"
        echo "    without ever asking for money or login."
        ;;

    httpd | apache2)
        echo "Apache HTTP Server:"
        echo "    The invisible engine that powered the early web. Apache democratized the internet"
        echo "    by giving everyone with computer, a voice. It turned private servers into public "
        echo "    squares, built by everyone for everyone"
        ;;

    firefox)
        echo "  Firefox:"
        echo "    A non-profit browser fighting for an open web in a world"
        echo "    where one company's engine increasingly dominates. It stands"
        echo "    as a living reminder that our online privacy shouldn't be a luxury."
        ;;

    python3 | python)
        echo "  Python:"
        echo "    A language shaped entirely by its community over decades."
        echo "    Python's permissive PSF license and emphasis on readability"
        echo "    made it the language that opened programming to everyone."
        ;;

    *)
        #Default case: runs if $PACKAGE doesn't match any pattern above
        echo "  $PACKAGE:"
        echo "    Every open-source tool has a story, usually someone who"
        echo "    needed something that didn't exist and decided to build it"
        echo "    in the open so others wouldn't face the same problem."
        ;;

esac

echo "End of Script 2"
