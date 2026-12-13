#requires -Version 5.1
param([string]$WorkDir = "$HOME\GeekBrain-Migration", [switch]$Push)
$ErrorActionPreference = 'Stop'
function G { & git @args; if ($LASTEXITCODE -ne 0) { throw "Git failed: $args" } }
$owner = 'Sublustrum007ru'
$groups = [ordered]@{
 'Git' = @('GitInstructionWorkshop_2023-10-08')
 'C#/FinalProjects' = @('Final_control_1')
 'Python' = @('Seminar8_file_system')
 'Java' = @('Leason4','Java_Certification','OOP','gb-notebook','solid-principle-first-seminar','Calculator','Exceptions','JavaCore_Homework_2','JavaCore_Homework_3','Java_core_seminar3_Terekhov','JavaCore_Homework_4','JavaDevelopment_Seminar_1','JavaDevelopment_Seminar_2','JavaDevelopment_Seminar_3','JavaDevelopment_Seminar_4','JavaDevelopment_Seminar_5','JavaDevelopment_Seminar_6')
 'Databases' = @('MS_SQL_Seminar_5')
 'Unclassified' = @('Excample1','Children_goods_store')
}
if (Test-Path $WorkDir) { throw 'WorkDir already exists. Choose a new directory.' }
New-Item -ItemType Directory -Path $WorkDir | Out-Null
$WorkDir = (Resolve-Path $WorkDir).Path
$dest = Join-Path $WorkDir 'GeekBrain'
$backup = Join-Path $WorkDir 'Backups'
New-Item -ItemType Directory -Path $backup | Out-Null
G clone "https://github.com/$owner/GeekBrain.git" $dest
G clone --mirror "https://github.com/$owner/GeekBrain.git" (Join-Path $backup 'GeekBrain.git')
Push-Location $dest
try {
 G switch -c 'migration/consolidate-education'
 foreach ($group in $groups.Keys) {
  foreach ($repo in $groups[$group]) {
   $url = "https://github.com/$owner/$repo.git"
   $mirror = Join-Path $backup "$repo.git"
   G clone --mirror $url $mirror
   $head = (G --git-dir=$mirror symbolic-ref HEAD).Trim()
   $prefix = "Imported/$group/$repo"
   if (Test-Path $prefix) { throw "Path collision: $prefix" }
   G fetch --no-tags $mirror $head
   $sha = (G rev-parse FETCH_HEAD).Trim()
   # Create a merge commit with both histories, placing the source tree under its own directory.
   G merge -s ours --no-commit --allow-unrelated-histories $sha
   G read-tree --prefix="$prefix/" -u $sha
   G commit -m "Import $repo into $prefix"
   $sourceTree = (G rev-parse "${sha}^{tree}").Trim()
   $targetTree = (G rev-parse "HEAD:$prefix").Trim()
   if ($sourceTree -ne $targetTree) { throw "Tree verification failed: $repo" }
   Write-Host "Verified: $repo ($sourceTree)" -ForegroundColor Green
  }
 }
 G status --short
 G log --oneline --first-parent -25
 if ($Push) { G push -u origin migration/consolidate-education }
 else { Write-Host 'Local migration complete. No remote changes. Review before pushing.' }
} finally { Pop-Location }
