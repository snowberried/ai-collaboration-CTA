param(
  [Parameter(Mandatory)][ValidateSet('codex','agy')][string]$Kind,
  [Parameter(Mandatory)][string]$Executable,
  [Parameter(Mandatory)][string]$Digest
)

# Keep the verified executables open for reading until the parent closes stdin.
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
$handles = [Collections.Generic.List[IO.FileStream]]::new()
try {
  $local = [Environment]::GetFolderPath('LocalApplicationData')
  $folder = [IO.Path]::GetDirectoryName($Executable)
  if ($env:LOCALAPPDATA -ne $local) { throw 'PROFILE' }
  if ($Kind -eq 'codex') {
    if ([IO.Path]::GetDirectoryName($folder) -ne "$local\OpenAI\Codex\bin") { throw 'PATH' }
    $publisher = 'OpenAI OpCo, LLC'
    $files = 'codex.exe','codex-command-runner.exe','codex-windows-sandbox-setup.exe','codex-code-mode-host.exe'
  } else {
    if ($folder -ne "$local\agy\bin") { throw 'PATH' }
    $publisher = 'Google LLC'
    $files = @('agy.exe')
  }
  if ($Executable -ne (Join-Path $folder $files[0])) { throw 'PATH' }
  for ($p = $folder; $p -ne $local; $p = [IO.Path]::GetDirectoryName($p)) {
    if ([IO.File]::GetAttributes($p) -band [IO.FileAttributes]::ReparsePoint) { throw 'LINK' }
  }
  foreach ($name in $files) {
    $path = Join-Path $folder $name
    if ([IO.File]::GetAttributes($path) -band [IO.FileAttributes]::ReparsePoint) { throw 'LINK' }
    $stream = [IO.File]::Open($path, 'Open', 'Read', 'Read')
    $handles.Add($stream)
    $reader = [IO.BinaryReader]::new($stream)
    $stream.Position = 60
    $stream.Position = $reader.ReadInt32()
    if ($reader.ReadUInt32() -ne 0x4550 -or $reader.ReadUInt16() -ne 0x8664) { throw 'ARCH' }
    $sig = Get-AuthenticodeSignature -LiteralPath $path
    if ($sig.Status -ne 'Valid' -or $sig.SignerCertificate.GetNameInfo('SimpleName',$false) -cne $publisher) {
      throw 'SIGNATURE'
    }
  }
  $handles[0].Position = 0
  if ((Get-FileHash -InputStream $handles[0] -Algorithm SHA256).Hash -ne $Digest) { throw 'HASH' }
  [Console]::WriteLine('{"verified":true}')
  [void][Console]::ReadLine()
} catch {
  [Console]::WriteLine('{"verified":false}')
  exit 1
} finally {
  foreach ($handle in $handles) { $handle.Dispose() }
}
