# The shard-count check, one home for both callers. Each family of shard children (setup-page-*, stack-lock-*) runs every case of its
# file in exactly one shard (test\shard.ps1): each shard counts the same cases, and the shards' ran and skipped cases add up to that
# count. test\run.ps1 calls it over its own children, and `test\run.ps1 -ShardCountFrom <folder>` calls it over the output files the
# CI shard-count job downloads (one <name>.out per suite job, named as the queue names it).

# A child's output file as text, in the console code page the child wrote it in. Read with the sharing a writer leaves open, so a
# process that still holds the file does not stop the read.
function Read-SuiteFile([string]$path) {
  if (-not (Test-Path -LiteralPath $path)) { return '' }
  $fs = [IO.File]::Open($path, [IO.FileMode]::Open, [IO.FileAccess]::Read, [IO.FileShare]::ReadWrite)
  try { $ms = New-Object IO.MemoryStream; $fs.CopyTo($ms); $bytes = $ms.ToArray() } finally { $fs.Dispose() }
  [Text.Encoding]::GetEncoding([Globalization.CultureInfo]::CurrentCulture.TextInfo.OEMCodePage).GetString($bytes)
}

# One result per family, in order: Name (the check's words), Skip (its SKIP line, or $null), Ok, and Detail (the counts, for a FAIL).
# $Children: objects with Name (the child's queue name) and Text (its output). $Queue: run.ps1's queue, one array per child, name first.
function Get-ShardCountResults($Children, $Queue) {
  foreach ($fam in @(@('setup-page-*', 'every page case runs in exactly one shard'), @('stack-lock-*', 'every stack-lock case runs in exactly one shard'))) {
    $shardRuns = @($Children | ? { $_.Name -like $fam[0] } | % { [regex]::Match($_.Text, 'cases shard (\d+) of (\d+) ran (\d+) of (\d+), skipped (\d+)(?:: ([^\r\n]*))?') } | ? { $_.Success })
    $shardTotals = @($shardRuns | % { [int]$_.Groups[4].Value } | Sort-Object -Unique)
    $total = if ($shardTotals.Count -eq 1) { $shardTotals[0] } else { 0 }
    $ranSum = (@($shardRuns | % { [int]$_.Groups[3].Value }) | Measure-Object -Sum).Sum
    $skipSum = (@($shardRuns | % { [int]$_.Groups[5].Value }) | Measure-Object -Sum).Sum
    $wantShards = @($Queue | ? { $_[0] -like $fam[0] }).Count
    $idle = @($shardRuns | ? { ([int]$_.Groups[3].Value + [int]$_.Groups[5].Value) -eq 0 }).Count
    $skip = $null
    if ($skipSum -gt 0) {
      $why = @($shardRuns | ? { $_.Groups[6].Success } | % { $_.Groups[6].Value }) | Select-Object -First 1
      $skip = "SKIP  $($fam[0] -replace '-\*$', ''): $skipSum of $total gates skipped ($why)"
    }
    $ok = ($shardRuns.Count -eq $wantShards -and $shardTotals.Count -eq 1 -and $total -gt 0 -and ($ranSum + $skipSum) -eq $total -and $idle -eq 0)
    [pscustomobject]@{ Name = $fam[1]; Skip = $skip; Ok = $ok
      Detail = "shards reporting: $($shardRuns.Count) of $wantShards; ran $ranSum + skipped $skipSum of total $($shardTotals -join '/'); shards that ran or skipped none: $idle" }
  }
}
