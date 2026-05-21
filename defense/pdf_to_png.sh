#!/bin/bash

SOURCE_DIR="../figures"
TARGET_DIR="./figures"

# Create the target base directory if it doesn't exist
mkdir -p "$TARGET_DIR"

# Find all PDF files in SOURCE_DIR and its subdirectories
find "$SOURCE_DIR" -type f -name "*.pdf" -print0 | while IFS= read -r -d $'\0' pdf_path; do
    # Get the path relative to SOURCE_DIR (e.g., chapter1/diagram.pdf)
    relative_path="${pdf_path#$SOURCE_DIR/}"

    # Get the base filename without extension (e.g., chapter1/diagram)
    base_name_no_ext="${relative_path%.pdf}"

    # Construct the full path for the output prefix in the TARGET_DIR
    # pdftoppm will append -NNN.png for each page
    output_prefix="$TARGET_DIR/$base_name_no_ext"

    # Create the necessary subdirectory in TARGET_DIR if it doesn't exist
    mkdir -p "$(dirname "$output_prefix")"

    echo "Converting '$pdf_path' to '$output_prefix-NNN.png'..."
    # Convert PDF to PNG. -png specifies PNG format.
    # The output will be named e.g., diagram-001.png, diagram-002.png for multi-page PDFs.
    pdftoppm -png "$pdf_path" "$output_prefix"
done

echo "Conversion complete."
