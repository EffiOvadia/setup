# Set the dimensions of the gVIM window
$target = if ($Admin) { [System.EnvironmentVariableTarget]::Machine } else { [System.EnvironmentVariableTarget]::User }
if ([System.Environment]::GetEnvironmentVariable('VI_DIMENSIONS', $target) -eq $null) 
  {[System.Environment]::SetEnvironmentVariable('VI_DIMENSIONS', "205,34", $target)}

#==========================================================================

# Add adb-fastboot platform-tools to the PATH if the directory exists
$adbPath = "$HOME\adb-fastboot\platform-tools"

if ([System.IO.Directory]::Exists($adbPath)) 
  {
    $target = if ($Admin) { [System.EnvironmentVariableTarget]::Machine } else { [System.EnvironmentVariableTarget]::User }
    $currentPath = [System.Environment]::GetEnvironmentVariable('PATH', $target)

    if ($currentPath -notlike "*$adbPath*") {[System.Environment]::SetEnvironmentVariable('PATH', "$adbPath;$currentPath", $target)}
  }
