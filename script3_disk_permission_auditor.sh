#!/bin/bash
#Script 3: Disk and Permission Auditor
#Author: SHUBH TYAGI | Reg No: 24BCY10016
#Course: Open Source Software
#Description: Loops through important Linux system directories,
#             reports their permissions, owner, group, and disk
#             usage. Then separately checks VLC's config directory.

#List of standard system directories to audit
#These are the directories that matter most on a Linux system.
#Stored in a Bash array, we iterate on them with a for loop.

DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp" "/usr/share" "/var/lib")

#VLC-SPECIFIC config directory 
#VLC stores per-user settings in ~/.config/vlc
#The tilde ~ expands to the current user's home directory
VLC_CONFIG_DIR="$HOME/.config/vlc"


echo "DISK AND PERMISSION AUDITOR"

printf "  %-20s %-30s %s\n" "DIRECTORY" "PERMISSIONS (type owner group)" "SIZE"


#Main loop: iterate over each directory in the array
#"${DIRS[@]}" expands every element of the array safely,
# even if a path had spaces in it
for DIR in "${DIRS[@]}"; do
    #-d checks whether the path exists and is a directory
    if [ -d "$DIR" ]; then

        #ls -ld lists the directory itself (not its contents)
        #awk '{print $1, $3, $4}' extracts:
        #   $1 = permission string  
        #   $3 = owner username    
        #   $4 = group name       
        PERMS=$(ls -ld "$DIR" | awk '{print $1, $3, $4}')

        #du -sh gives human-readable size
        #2>/dev/null suppresses "permission denied" errors for dirs we can't read
        #cut -f1 takes only the first tab-separated field (the size, not the path)
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)

        #If du couldn't read the directory at all, SIZE might be empty
        if [ -z "$SIZE" ]; then
            SIZE="N/A"
        fi

        printf "  %-20s %-30s %s\n" "$DIR" "$PERMS" "$SIZE"

    else
        #Directory doesn't exist on this system 
        printf "  %-20s %s\n" "$DIR" "[does not exist on this system]"
    fi

done

echo "VLC MEDIA PLAYER (CONFIG DIRECTORY CHECK)"

#Check VLC's user config directory 
#VLC creates this directory automatically on first launch.

if [ -d "$VLC_CONFIG_DIR" ]; then
    echo "VLC config directory found: $VLC_CONFIG_DIR"

    #Show the permissions of the config directory itself
    VLC_PERMS=$(ls -ld "$VLC_CONFIG_DIR" | awk '{print $1, $3, $4}')
    echo "Permissions: $VLC_PERMS"

    #List what's inside the config directory
    #This usually includes vlcrc (the main config file) and a few others
    echo "Contents of $VLC_CONFIG_DIR :"

    #ls -lh shows a detailed listing with human-readable sizes
    #2>/dev/null suppresses errors if somehow the directory became unreadable
    ls -lh "$VLC_CONFIG_DIR" 2>/dev/null | \
        awk 'NR>1 {printf "    %-12s %-6s %s\n", $1, $5, $9}'

    echo ""

    #Check specifically for vlcrc (the main settings file)
    if [ -f "$VLC_CONFIG_DIR/vlcrc" ]; then
        VLCRC_SIZE=$(du -sh "$VLC_CONFIG_DIR/vlcrc" | cut -f1)
        echo "vlcrc (main config file) size: $VLCRC_SIZE"
        echo "This file stores all your VLC preferences and recent media history."
    else
        echo "vlcrc not found"
    fi

else
    echo "VLC config directory NOT found at: $VLC_CONFIG_DIR"
    echo "This usually means VLC hasn't been launched yet for this user,"
    echo "or it was installed but never opened because VLC creates this directory"
    echo "automatically on first run."
    echo "Expected path: $VLC_CONFIG_DIR"
    echo "To create it: launch VLC once with 'vlc' in the terminal."
fi

echo "Script 3 Ends here..."
