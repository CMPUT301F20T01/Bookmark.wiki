#! /bin/bash
mdFileName=generated.md

# Remove the existing
if [ -f $mdFileName ]; then
    rm $mdFileName
fi

# Rename all the files to have hyphens instead of spaces
for f in *.png; do
    case "$f" in
        *\ * ) # Has space in name
            filename=${f// /-}
            mv "$f" "$filename"
            ;;
        *)
            filename=$f
            ;;
    esac

    echo "[${f%.*}](ui-imgs/$filename)" >> $mdFileName
done;


