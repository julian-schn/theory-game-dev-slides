#!/bin/bash

# Create decks directory if it doesn't exist
mkdir -p decks

# Array of input files (in anki/) and corresponding output filenames (in decks/)
# Format: "InputBasenameWithoutExtension|OutputBasenameWithoutExtension"
files=(
    "ToGD_01_Game_Genres_Flashcards|ToGD_01_Game_Genres"
    "ToGD_02_History_Flashcards|ToGD_02_History"
    "ToGD_03_Developer_Publisher_Flashcards|ToGD_03_Developer_Publisher"
    "ToGD_04_Games_Business_Flashcards|ToGD_04_Games_Business"
    "ToGD_05_Youth_Protection_Flashcards|ToGD_05_Youth_Protection"
    "ToGD_06_Hardware_Flashcards|ToGD_06_Hardware"
    "ToGD_07_HID_Flashcards|ToGD_07_HID"
    "ToGD_08_VR_Flashcards|ToGD_08_VR"
    "ToGD_09_Game_Engines_1_Flashcards|ToGD_09_Engines_1"
    "ToGD_10_Game_Engines_2_Flashcards|ToGD_10_Engines_2"
    "ToGD_11_Game_Objects_Flashcards|ToGD_11_Objects"
    "ToGD_13_Rendering_Flashcards|ToGD_13_Rendering"
)

# Iterate through the files and generate decks
for item in "${files[@]}"; do
    input_base="${item%%|*}"
    output_base="${item##*|}"
    
    input_file="anki/${input_base}.md"
    output_file="decks/${output_base}.apkg"
    
    echo "Generating deck for ${input_base}..."
    npx -y mdanki "$input_file" "$output_file"
done

echo "Done! All decks generated in decks/ directory."
