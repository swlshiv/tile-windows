# Cases for the shard-count check (test\shard-count.ps1), each run through `test\run.ps1 -ShardCountFrom` on a committed folder of shard
# output under test\shard-count. The sound folder passes both families. Each broken folder FAILs its family, one per way a count can
# break: a shard that counts short of its share, a missing shard, no output at all, and an idle shard that ran and skipped nothing.
# A shard that skipped its gates still passes, and the run prints its SKIP line. A 0-byte shard file reports nothing and FAILs its family.
# Exit 1 when a case fails, so run.ps1 reads it.
$ErrorActionPreference = 'Stop'
$run = Join-Path $PSScriptRoot 'run.ps1'
$fails = 0
function Case([string]$folder, [int]$wantExit, [string[]]$wantLines) {
  $out = @(& powershell -NoProfile -ExecutionPolicy Bypass -File $run -ShardCountFrom (Join-Path $PSScriptRoot "shard-count\$folder") | % { "$_" })
  $rc = $LASTEXITCODE
  $miss = @()
  foreach ($w in $wantLines) { if (-not @($out | ? { $_ -like "$w*" }).Count) { $miss += $w } }
  if ($rc -eq $wantExit -and -not $miss.Count) { "PASS  shard-count folder ${folder}: exit $rc" }
  else { $script:fails++; "FAIL  shard-count folder ${folder}: exit $rc, want $wantExit; not printed: $($miss -join ' | ')" }
}
$page = 'FAIL  every page case runs in exactly one shard'; $pageOk = 'PASS  every page case runs in exactly one shard'
$lock = 'FAIL  every stack-lock case runs in exactly one shard'; $lockOk = 'PASS  every stack-lock case runs in exactly one shard'
Case 'good' 0 @($pageOk, $lockOk)
Case 'short' 1 @($page, $lockOk)
Case 'missing' 1 @($pageOk, $lock)
Case 'none' 1 @($page, $lock)
# The idle shard ran 0 and skipped 0, and the other shards still add up to the total. Only the idle term fails it.
$pageIdle = 'FAIL  every page case runs in exactly one shard  shards reporting: 3 of 3; ran 193 + skipped 0 of total 193; shards that ran or skipped none: 1'
Case 'idle' 1 @($pageIdle, $lockOk)
# A shard that skipped gates (no Microsoft Edge) still adds up to the total, so the family passes and prints the SKIP line.
$pageSkip = 'SKIP  setup-page: 30 of 193 gates skipped (no Microsoft Edge)'
Case 'skipped' 0 @($pageOk, $lockOk, $pageSkip)
# A 0-byte shard file is read as a shard that reported no count: its family FAILs, and the run still prints the other family.
$lockEmpty = 'FAIL  every stack-lock case runs in exactly one shard  shards reporting: 2 of 3; ran 174 + skipped 0 of total 291; shards that ran or skipped none: 0'
Case 'empty' 1 @($pageOk, $lockEmpty)
if ($fails) { "$fails shard-count case(s) failed."; exit 1 } else { 'All shard-count cases passed.'; exit 0 }
# proof run of the edited-tests job
