param(
    [Parameter(Mandatory=$true)]
    [string]$Message
)

git add .
git commit -m $Message

if ($LASTEXITCODE -eq 0) {
    git pull
    git push
}
