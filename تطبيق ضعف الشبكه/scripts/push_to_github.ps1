Param(
  [string]$RepoUrl
)

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
  Write-Error "Git is not installed. Install Git from https://git-scm.com/ and try again."
  exit 1
}

if (-not $RepoUrl -or $RepoUrl -eq "") {
  $RepoUrl = Read-Host "Enter GitHub repo URL (e.g. https://github.com/username/repo.git)"
}

if (-not $RepoUrl -or $RepoUrl -eq "") {
  Write-Host "No repository URL provided. Aborting."
  exit 1
}

# Initialize repo if needed
if (-not (Test-Path .git)) {
  git init
  git add .
  git commit -m "Initial commit - NetMind AI Ultra"
} else {
  git add .
  try {
    git commit -m "Update project - NetMind AI Ultra" -q
  } catch {
    Write-Host "No new changes to commit."
  }
}

# Ensure main branch
try {
  git branch -M main
} catch {
  # ignore
}

# Set remote and push
try {
  git remote remove origin -q
} catch {
  # ignore
}

git remote add origin $RepoUrl

git push -u origin main --force

# Print expected GitHub Pages URL
if ($RepoUrl -match "github.com/([^/]+)/([^/.]+)($|.git)") {
  $user = $matches[1]
  $repo = $matches[2]
  Write-Host "\nPushed. After Actions completes, site will be available at: https://$user.github.io/$repo/"
} else {
  Write-Host "Pushed. Open your repository on GitHub to check Actions and Pages." 
}
