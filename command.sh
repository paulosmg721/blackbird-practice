
#!/bin/bash

# REPO_URL https://github.com/paulosmg721/blackbird-practice

# Step 1: Create React application
npx create-react-app blackbird-practice
cd blackbird-practice

# Step 2: Commit initial code and create GitHub repository
git add .
git commit -m "Initial commit"
gh repo create blackbird-practice --private --source=. --remote=origin
git push -u origin main

# Step 3: Create and switch to update_logo
git clone https://github.com/paulosmg721/blackbird-practice.git blackbird-learning
cd blackbird-learning
git branch update_logo
git switch update_logo

# Step 4: Replace React logo with Propeller logo
# Downloaded the Propeller logo and updated App.js using VS Code.

# Step 5: Replace the existing link with the DirtMate link
# Updated App.js using VS Code.

# Step 6: Commit and push the changes
git add src/
git commit -m "Update logo and website link to Propeller"
git push -u origin update_logo

# Prepare the required master branch
git branch -m main master
git push -u origin master
gh repo edit --default-branch master
git remote set-head origin -a
git push origin --delete main

# Step 7: Create pull request
gh pr create --base master --head update_logo --title "Update application logo and link" --body "Replace the React logo with the Propeller logo and update the link to DirtMate."

# Step 8: Merge pull request
gh pr merge --merge

# Synchronize local master
git switch master
git pull

# Make repository public
gh repo edit --visibility public --accept-visibility-change-consequences
