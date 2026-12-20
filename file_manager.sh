#!/bin/bash

while true
do
    echo "========================================="
    echo "       FILE MANAGEMENT SYSTEM            "
    echo "========================================="
    echo "1. Create a New File"
    echo "2. Write / Append Text to a File"
    echo "3. Read / View a File"
    echo "4. Rename a File"
    echo "5. Copy a File"
    echo "6. Delete a File"
    echo "7. Create a New Folder (Directory)"
    echo "8. List All Files & Folders"
    echo "9. Search a File"
    echo "10. Exit"
    echo "========================================="
    read -p "Enter your choice (1-10): " choice

    case $choice in
        1)
            read -p "Enter new file name (e.g., data.txt): " fname
            touch "$fname"
            echo "File '$fname' created successfully!"
            ;;
        2)
            read -p "Enter file name to write into: " fname
            if [ -f "$fname" ]; then
                read -p "Enter text to add: " text
                echo "$text" >> "$fname"
                echo "Text added to '$fname'!"
            else
                echo "Error: File does not exist!"
            fi
            ;;
        3)
            read -p "Enter file name to read: " fname
            if [ -f "$fname" ]; then
                echo "--- Content of $fname ---"
                cat "$fname"
                echo "-------------------------"
            else
                echo "Error: File does not exist!"
            fi
            ;;
        4)
            read -p "Enter current file name: " oldname
            if [ -f "$oldname" ]; then
                read -p "Enter new file name: " newname
                mv "$oldname" "$newname"
                echo "File renamed to '$newname'!"
            else
                echo "Error: File does not exist!"
            fi
            ;;
        5)
            read -p "Enter source file name: " src
            if [ -f "$src" ]; then
                read -p "Enter destination file name: " dest
                cp "$src" "$dest"
                echo "File copied to '$dest'!"
            else
                echo "Error: Source file does not exist!"
            fi
            ;;
        6)
            read -p "Enter file name to delete: " fname
            if [ -f "$fname" ]; then
                rm "$fname"
                echo "File '$fname' deleted!"
            else
                echo "Error: File does not exist!"
            fi
            ;;
        7)
            read -p "Enter new folder name: " dname
            mkdir -p "$dname"
            echo "Folder '$dname' created!"
            ;;
        8)
            echo "--- Files and Folders in Current Directory ---"
            ls -la
            ;;
        9)
            read -p "Enter file name to search: " sname
            find . -name "$sname"
            ;;
        10)
            echo "Exiting File Management System. Goodbye!"
            break
            ;;
        *)
            echo "Invalid choice! Please enter a number between 1 and 10."
            ;;
    esac
    echo ""
done
