param([Parameter(Mandatory=$true)][string]$OutputFile)
$ErrorActionPreference='Stop'
Add-Type -AssemblyName System.Drawing
function Write-Palette([string]$file){
  if(Test-Path -LiteralPath $file){throw "palette already exists"}
  $bmp=[Drawing.Bitmap]::new(256,32,[Drawing.Imaging.PixelFormat]::Format24bppRgb)
  $colors=@('f8ecd4','d8bf95','be823c','ffbc42','176963','b23832','955032','fff5da')
  for($x=0;$x -lt 256;$x++){ $c=[Drawing.ColorTranslator]::FromHtml('#'+$colors[($x -shr 5)])
    for($y=0;$y -lt 32;$y++){
      $factor=1.0-0.11*$y/31.0+0.027*[Math]::Sin($x*4.374+$y*1.645)
      $bmp.SetPixel($x,$y,[Drawing.Color]::FromArgb([Math]::Min(255,[int]($c.R*$factor)),[Math]::Min(255,[int]($c.G*$factor)),[Math]::Min(255,[int]($c.B*$factor))))
    }
  }
  $bmp.Save($file,[Drawing.Imaging.ImageFormat]::Png);$bmp.Dispose()
}
Write-Palette ([IO.Path]::GetFullPath($OutputFile))
