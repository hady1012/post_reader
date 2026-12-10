@echo off
REM Creates a Git repo for this project and pushes it to GitHub.
REM Run from inside the post_reader folder:  .\push_to_github.bat

if not exist .git (
  git init
  git branch -M main
)
git add .
git commit -m "Post Reader lab: REST API with Flutter (GET, POST, FutureBuilder, Ask AI)"

where gh >nul 2>nul
if %errorlevel%==0 (
  gh repo create post_reader --public --source . --remote origin --push
  if %errorlevel%==0 (
    echo.
    echo Done. Your repo link:
    gh repo view --json url -q .url
    goto :eof
  )
)

echo.
echo GitHub CLI not available. Do this instead:
echo  1. Go to https://github.com/new , name it post_reader , click Create repository
echo  2. Copy the repo URL, then run:
echo     git remote add origin https://github.com/YOUR_USERNAME/post_reader.git
echo     git push -u origin main
