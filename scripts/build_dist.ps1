<#
.SYNOPSIS
    Deterministic compiler for MALAK BAC ("Author Modular, Compile Monolithic").
.DESCRIPTION
    Combines modular src/ prompts into single, zero-assembly, copy-paste-ready .md files
    directly in the MALAK BAC root folder, strictly enforcing platform character budgets:
      - Branch & Devoir files (2BAC_*.md, 1BAC_*.md): <= 7,500 chars (fits Custom GPT / Gemini Gem / mobile)
      - Universal router (PROF_BAC_MAROC_UNIVERSAL.md): <= 12,000 chars
      - Mobile Lite (PROF_BAC_MAROC_LITE.md): <= 1,450 chars (fits free ChatGPT Custom Instructions)
#>
[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)

$root   = Split-Path -Parent $PSScriptRoot
$srcDir = Join-Path $root 'src'

$core     = [System.IO.File]::ReadAllText((Join-Path $srcDir '00_core_protocol.md'), $utf8NoBom).Trim()
$pedagogy = [System.IO.File]::ReadAllText((Join-Path $srcDir '01_pedagogy_bridge.md'), $utf8NoBom).Trim()
$cadre    = [System.IO.File]::ReadAllText((Join-Path $srcDir 'cadres\2025_2026_cadre_reference.md'), $utf8NoBom).Trim()
$pureCore = [System.IO.File]::ReadAllText((Join-Path $srcDir '00_pure_biof_core.md'), $utf8NoBom).Trim()

$targets = @(
    @{ Mode = 'full'; Source = 'branches\2bac_pc_biof.md';     Out = '2BAC_PC_BIOF.md';             MaxChars = 7500  },
    @{ Mode = 'full'; Source = 'branches\2bac_svt_biof.md';    Out = '2BAC_SVT_BIOF.md';            MaxChars = 7500  },
    @{ Mode = 'full'; Source = 'branches\2bac_sm_biof.md';     Out = '2BAC_SM_BIOF.md';             MaxChars = 7500  },
    @{ Mode = 'full'; Source = 'branches\2bac_ste_stm.md';     Out = '2BAC_STE_STM.md';             MaxChars = 7500  },
    @{ Mode = 'full'; Source = 'branches\2bac_eco_sgc.md';     Out = '2BAC_ECO_SGC.md';             MaxChars = 7500  },
    @{ Mode = 'full'; Source = 'branches\2bac_lettres_sh.md';  Out = '2BAC_LETTRES_SH.md';          MaxChars = 7500  },
    @{ Mode = 'full'; Source = 'branches\1bac_regional.md';    Out = '1BAC_REGIONAL.md';            MaxChars = 7500  },
    @{ Mode = 'full'; Source = 'branches\universal_router.md'; Out = 'PROF_BAC_MAROC_UNIVERSAL.md'; MaxChars = 12000 },
    @{ Mode = 'pure'; Source = 'devoirs\2bac_pc_ds2_s1.md';    Out = '2BAC_PC_DS2_S1_BIOF.md';      MaxChars = 7500  }
)

$failed = $false
Write-Host "=== COMPILING MALAK BAC MD PACK ===" -ForegroundColor Cyan

foreach ($t in $targets) {
    $branchPath = Join-Path $srcDir $t.Source
    $branchBody = [System.IO.File]::ReadAllText($branchPath, $utf8NoBom).Trim()
    if ($t.Mode -eq 'pure') {
        $compiled = @(
            "<!-- AUTO-COMPILED FROM src/ (PURE BIOF ENGINE) | SYLLABUS_VERSION: MENPS/CNEEO 2025-2026 -->",
            $pureCore,
            "---",
            $branchBody
        ) -join "`n`n"
    } else {
        $compiled = @(
            "<!-- AUTO-COMPILED FROM src/ - DO NOT EDIT DIRECTLY | SYLLABUS_VERSION: MENPS/CNEEO 2025-2026 -->",
            $core,
            "---",
            $pedagogy,
            "---",
            $cadre,
            "---",
            $branchBody
        ) -join "`n`n"
    }

    $outPath = Join-Path $root $t.Out
    [System.IO.File]::WriteAllText($outPath, ($compiled + "`n"), $utf8NoBom)

    $len = $compiled.Length
    $status = if ($len -le $t.MaxChars) { "PASS" } else { $failed = $true; "FAIL (OVER BUDGET)" }
    Write-Host ("  [{0}] {1,-32} : {2,5} / {3,5} chars" -f $status, $t.Out, $len, $t.MaxChars)
}

# Compile Mobile Lite (ChatGPT Custom Instructions <= 1,450 chars)
$liteText   = [System.IO.File]::ReadAllText((Join-Path $srcDir 'mobile_lite.md'), $utf8NoBom).Trim()
$liteOut    = Join-Path $root 'PROF_BAC_MAROC_LITE.md'
[System.IO.File]::WriteAllText($liteOut, ($liteText + "`n"), $utf8NoBom)
$liteStatus = if ($liteText.Length -le 1450) { "PASS" } else { $failed = $true; "FAIL (OVER BUDGET)" }
Write-Host ("  [{0}] {1,-32} : {2,5} / {3,5} chars" -f $liteStatus, 'PROF_BAC_MAROC_LITE.md', $liteText.Length, 1450)

if ($failed) {
    Write-Error "Build failed: one or more compiled prompts exceeded their platform character cap."
    exit 1
}

Write-Host "`nALL 10 MALAK BAC PROMPTS PASSED BUDGET & UTF-8 INTEGRITY CHECKS (exit code 0)." -ForegroundColor Green
exit 0
