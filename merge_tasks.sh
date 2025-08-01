#!/bin/bash

# Ensure we're in the target directory
cd ~/AllTasksSafe || exit
git init

# Declare all the remote repos
declare -A repos=(
  [TASK1]="https://github.com/Gawish-hub/TASK1.git"
  [TASK2]="https://github.com/Gawish-hub/TASK2.git"
  [TASK3]="https://github.com/Gawish-hub/TASK3.git"
  [TASK4]="https://github.com/Gawish-hub/TASK4.git"
  [TASK5]="https://github.com/Gawish-hub/TASK5.git"
  [TASK6]="https://github.com/Gawish-hub/TASK6.git"
)

# Loop through and import each as a subtree
for TASK in "${!repos[@]}"; do
  echo "🔁 Processing $TASK..."

  # Add, fetch, and import
  git remote add "$TASK" "${repos[$TASK]}"
  git fetch "$TASK"

  # Use 'main' as the default branch (change to 'master' if needed)
  git subtree add --prefix="$TASK" "$TASK" main --squash

  # Clean up
  git remote remove "$TASK"
  echo "✅ $TASK merged successfully"
done

echo "🎉 All repositories have been merged into ~/AllTasksSafe"

