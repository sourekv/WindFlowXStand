# Renders the stand STL and preview images from stand.scad
$scad = "C:\Program Files\OpenSCAD\openscad.exe"
$src  = Join-Path $PSScriptRoot "stand.scad"
$out  = Join-Path $PSScriptRoot "output"
New-Item -ItemType Directory -Force $out | Out-Null
$img  = @("--imgsize=1400,1050", "--viewall", "--autocenter", "--colorscheme=Tomorrow")

function Invoke-Scad([string[]]$a) {
    # Windows PowerShell 5.1 (and pwsh before 7.3) drop embedded quotes from native
    # arguments, so part="arm_left" would arrive as part=arm_left and render everything
    if ($PSVersionTable.PSVersion -lt [version]"7.3") { $a = $a | ForEach-Object { $_ -replace '"', '\"' } }
    $log = & $scad @a 2>&1 | Out-String
    if ($LASTEXITCODE -ne 0 -or $log -match "ERROR|WARNING") { Write-Host $log }
}

# library version the outputs were made from; compare with: git -C ..\OpenscadPrintLib log <commit>..HEAD -- holes chamfers
$lib = Join-Path $PSScriptRoot "..\OpenscadPrintLib"
$libCommit = git -C $lib rev-parse HEAD
$libDirty = if (git -C $lib status --porcelain -- holes chamfers fillets) { " (uncommitted changes)" } else { "" }
Set-Content (Join-Path $out "library_version.txt") "OpenscadPrintLib $libCommit$libDirty"

foreach ($pt in "arm_right", "arm_left", "sleeve") { Invoke-Scad @("-o", (Join-Path $out "$pt.stl"), "-D", "part=`"$pt`"", $src) }
foreach ($h in "socket", "countersunk") {
    Invoke-Scad @("-o", (Join-Path $out "base_$h.stl"), "-D", 'part="base"', "-D", "head_type=`"$h`"", $src)
    Invoke-Scad @("-o", (Join-Path $out "print_all_$h.stl"), "-D", 'part="print_all"', "-D", "head_type=`"$h`"", $src)
}
# square base with pockets for M10 ballast nuts, and the test plate with one pocket
Invoke-Scad @("-o", (Join-Path $out "base_square.stl"), "-D", 'part="base"', "-D", 'base_shape="square"', $src)
Invoke-Scad @("-o", (Join-Path $out "nut_test.stl"), (Join-Path $PSScriptRoot "nut_test.scad"))
Invoke-Scad (@("-o", (Join-Path $out "preview_base_square.png"), "-D", 'part="base_open"', "-D", 'base_shape="square"', "--render") + $img + @("--camera=0,0,0,35,0,60,0", $src))
# plain counterbores for slicers that bridge them ("Bridge counterbore holes" in OrcaSlicer / Bambu Studio)
Invoke-Scad @("-o", (Join-Path $out "base_socket_slicer_bridge.stl"), "-D", 'part="base"', "-D", 'head_type="socket"', "-D", "bridge_in_model=false", $src)
Invoke-Scad @("-o", (Join-Path $out "print_all_socket_slicer_bridge.stl"), "-D", 'part="print_all"', "-D", 'head_type="socket"', "-D", "bridge_in_model=false", $src)
Invoke-Scad (@("-o", (Join-Path $out "preview_assembly.png"), "-D", 'part="assembly"') + $img + @("--camera=0,0,0,62,0,38,0", $src))
Invoke-Scad (@("-o", (Join-Path $out "preview_parts.png"), "-D", 'part="arms"') + $img + @("--camera=0,0,0,62,0,38,0", $src))
Invoke-Scad (@("-o", (Join-Path $out "preview_side_down.png"), "-D", 'part="assembly"', "-D", "tilt=30") + $img + @("--camera=0,0,0,90,0,0,0", "--projection=ortho", $src))
Invoke-Scad (@("-o", (Join-Path $out "preview_side_up.png"), "-D", 'part="assembly"', "-D", "tilt=-30") + $img + @("--camera=0,0,0,90,0,0,0", "--projection=ortho", $src))
Invoke-Scad (@("-o", (Join-Path $out "preview_front.png"), "-D", 'part="assembly"', "-D", "tilt=0") + $img + @("--camera=0,0,0,90,0,90,0", "--projection=ortho", $src))
Invoke-Scad (@("-o", (Join-Path $out "preview_stand_only.png"), "-D", 'part="assembly"', "-D", "show_device=false") + $img + @("--camera=0,0,0,62,0,38,0", $src))
Invoke-Scad (@("-o", (Join-Path $out "preview_side_0.png"), "-D", 'part="assembly"', "-D", "tilt=0") + $img + @("--camera=0,0,0,90,0,0,0", "--projection=ortho", $src))
Invoke-Scad (@("-o", (Join-Path $out "preview_usb_side.png"), "-D", 'part="assembly"', "-D", "tilt=0") + $img + @("--camera=0,0,0,65,0,140,0", $src))
Invoke-Scad (@("-o", (Join-Path $out "preview_close_assembly.png"), "-D", 'part="assembly"', "-D", 'config="close"', "-D", "tilt=30") + $img + @("--camera=0,0,0,62,0,218,0", $src))
Invoke-Scad (@("-o", (Join-Path $out "preview_close_side.png"), "-D", 'part="assembly"', "-D", 'config="close"', "-D", "tilt=30") + $img + @("--camera=0,0,0,90,0,0,0", "--projection=ortho", $src))
Invoke-Scad (@("-o", (Join-Path $out "preview_bottom.png"), "-D", 'part="base_flipped"') + $img + @("--camera=0,0,0,30,0,20,0", $src))
Invoke-Scad (@("-o", (Join-Path $out "preview_sleeve.png"), "-D", 'part="sleeve"') + $img + @("--camera=0,0,0,55,0,30,0", $src))
Invoke-Scad (@("-o", (Join-Path $out "preview_print_all.png"), "-D", 'part="print_all"') + $img + @("--camera=0,0,0,45,0,30,0", $src))
