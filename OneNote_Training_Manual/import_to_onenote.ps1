param(
    [string]$NotebookName = "",
    [string]$SectionName = "MAP Day-1 Training Manual"
)

$ErrorActionPreference = "Stop"
$jsonPath = Join-Path $PSScriptRoot "pages_data.json"
$pages = Get-Content -Path $jsonPath -Raw -Encoding UTF8 | ConvertFrom-Json

$on = New-Object -ComObject OneNote.Application
[string]$xmlStr = ""
$on.GetHierarchy("", [Microsoft.Office.Interop.OneNote.HierarchyScope]::hsNotebooks, [ref]$xmlStr) 2>$null
if (-not $xmlStr) {
    $on.GetHierarchy("", 2, [ref]$xmlStr)
}

[xml]$doc = $xmlStr
$ns = New-Object System.Xml.XmlNamespaceManager($doc.NameTable)
$ns.AddNamespace("one", $doc.DocumentElement.NamespaceURI)
$notebooks = $doc.SelectNodes("//one:Notebook", $ns)

if ($notebooks.Count -eq 0) {
    throw "No open OneNote notebooks found. Please open OneNote Desktop and sign in first."
}

$targetNb = $null
if ($NotebookName) {
    foreach ($nb in $notebooks) {
        if ($nb.name -eq $NotebookName) { $targetNb = $nb; break }
    }
    if (-not $targetNb) {
        Write-Host "Available notebooks:"
        $notebooks | ForEach-Object { Write-Host "  - $($_.name)" }
        throw "Notebook '$NotebookName' not found."
    }
} else {
    $targetNb = $notebooks[0]
    Write-Host "Using first open notebook: $($targetNb.name)"
}

# Open or create a dedicated new section inside the notebook
[string]$secId = ""
try {
    # Relative filename with Notebook ID works cleanly for both local & OneDrive notebooks
    $on.OpenHierarchy("$SectionName.one", $targetNb.ID, [ref]$secId, 3) # 3 = cftSection
} catch {
    # Fallback: full path with empty relative ID for local folder notebooks
    $fullSec = Join-Path $targetNb.path "$SectionName.one"
    $on.OpenHierarchy($fullSec, "", [ref]$secId, 3)
}
Write-Host "Target Section ID: $secId ($SectionName)"

function Escape-Html([string]$s) {
    if ($null -eq $s) { return "" }
    return [System.Net.WebUtility]::HtmlEncode($s)
}

$oneNs = $doc.DocumentElement.NamespaceURI

foreach ($p in $pages) {
    [string]$pageId = ""
    $on.CreateNewPage($secId, [ref]$pageId, 0)

    # Build rich OneNote XML body with native To-Do checkboxes, styled headers, scripts & pitfalls
    $sb = New-Object System.Text.StringBuilder
    [void]$sb.AppendLine("<one:Page xmlns:one='$oneNs' ID='$pageId' pageLevel='$($p.level)'>")
    [void]$sb.AppendLine("  <one:TagDef index='0' type='0' symbol='3' name='To Do'/>")
    [void]$sb.AppendLine("  <one:Title><one:OE><one:T><![CDATA[$(Escape-Html $p.title)]]></one:T></one:OE></one:Title>")
    [void]$sb.AppendLine("  <one:Outline><one:Position x='36.0' y='86.4' z='0'/><one:Size width='620.0' height='600.0'/><one:OEChildren>")

    # Metadata banner
    [void]$sb.AppendLine("    <one:OE><one:T><![CDATA[<span style='font-weight:bold;color:#0D2454;font-size:11pt'>Phase: $(Escape-Html $p.phase)  |  Priority: $(Escape-Html $p.priority)  |  Owner: $(Escape-Html $p.owner)  |  Target SLA: $(Escape-Html $p.sla)</span>]]></one:T></one:OE>")
    [void]$sb.AppendLine("    <one:OE><one:T><![CDATA[]]></one:T></one:OE>")
    [void]$sb.AppendLine("    <one:OE><one:T><![CDATA[<span style='font-weight:bold;color:#00828A'>Goal:</span> $(Escape-Html $p.goal)]]></one:T></one:OE>")
    [void]$sb.AppendLine("    <one:OE><one:T><![CDATA[<span style='font-weight:bold;color:#00828A'>Why This Matters:</span> $(Escape-Html $p.why)]]></one:T></one:OE>")
    [void]$sb.AppendLine("    <one:OE><one:T><![CDATA[]]></one:T></one:OE>")

    # Step-by-Step Checklist with NATIVE OneNote To-Do Checkboxes
    [void]$sb.AppendLine("    <one:OE><one:T><![CDATA[<span style='font-weight:bold;color:#0D2454;font-size:13pt'>Step-by-Step Day-1 Checklist</span>]]></one:T></one:OE>")
    $idx = 1
    foreach ($step in $p.steps) {
        $stepClean = ((Escape-Html $step) -replace "`r?`n", "<br/>")
        [void]$sb.AppendLine("    <one:OE><one:Tag index='0' completed='false'/><one:T><![CDATA[<span style='font-weight:bold;color:#0D2454'>Step ${idx}:</span> $stepClean]]></one:T></one:OE>")
        $idx++
    }

    # Reference Table (if any)
    if ($p.table_title) {
        [void]$sb.AppendLine("    <one:OE><one:T><![CDATA[]]></one:T></one:OE>")
        [void]$sb.AppendLine("    <one:OE><one:T><![CDATA[<span style='font-weight:bold;color:#0D2454;font-size:12.5pt'>$(Escape-Html $p.table_title)</span>]]></one:T></one:OE>")
        [void]$sb.AppendLine("    <one:OE><one:Table bordersVisible='true'><one:Columns>")
        $cIdx = 0
        $colW = [Math]::Round(580.0 / [Math]::Max(1, $p.table_headers.Count), 1)
        foreach ($h in $p.table_headers) {
            [void]$sb.AppendLine("      <one:Column index='$cIdx' width='$colW'/>")
            $cIdx++
        }
        [void]$sb.AppendLine("    </one:Columns>")
        [void]$sb.AppendLine("    <one:Row>")
        foreach ($h in $p.table_headers) {
            [void]$sb.AppendLine("      <one:Cell shadingColor='#0D2454'><one:OEChildren><one:OE><one:T><![CDATA[<span style='font-weight:bold;color:#FFFFFF'>$(Escape-Html $h)</span>]]></one:T></one:OE></one:OEChildren></one:Cell>")
        }
        [void]$sb.AppendLine("    </one:Row>")
        foreach ($row in $p.table_rows) {
            [void]$sb.AppendLine("    <one:Row>")
            foreach ($cell in $row) {
                [void]$sb.AppendLine("      <one:Cell><one:OEChildren><one:OE><one:T><![CDATA[$(Escape-Html $cell)]]></one:T></one:OE></one:OEChildren></one:Cell>")
            }
            [void]$sb.AppendLine("    </one:Row>")
        }
        [void]$sb.AppendLine("    </one:Table></one:OE>")
    }

    # Script box (if any)
    if ($p.script) {
        $sClean = ((Escape-Html $p.script) -replace "`r?`n", "<br/>")
        [void]$sb.AppendLine("    <one:OE><one:T><![CDATA[]]></one:T></one:OE>")
        [void]$sb.AppendLine("    <one:OE><one:T><![CDATA[<span style='font-weight:bold;color:#0072BC;font-size:12.5pt'>$(Escape-Html $p.script_title)</span>]]></one:T></one:OE>")
        [void]$sb.AppendLine("    <one:OE><one:T><![CDATA[<span style='font-style:italic;color:#3A3000'>$sClean</span>]]></one:T></one:OE>")
    }

    # Common Pitfalls
    if ($p.pitfalls) {
        [void]$sb.AppendLine("    <one:OE><one:T><![CDATA[]]></one:T></one:OE>")
        [void]$sb.AppendLine("    <one:OE><one:T><![CDATA[<span style='font-weight:bold;color:#9B1C1C;font-size:12.5pt'>Common Pitfalls &amp; When to Escalate</span>]]></one:T></one:OE>")
        foreach ($pf in $p.pitfalls) {
            [void]$sb.AppendLine("    <one:OE><one:T><![CDATA[<span style='font-weight:bold;color:#9B1C1C'>• $(Escape-Html $pf[0]):</span> $(Escape-Html $pf[1])]]></one:T></one:OE>")
        }
    }

    [void]$sb.AppendLine("  </one:OEChildren></one:Outline>")
    [void]$sb.AppendLine("</one:Page>")

    $on.UpdatePageContent($sb.ToString())
    Write-Host "  Imported: $($p.title)"
}

Write-Host "`nAll $($pages.Count) pages imported into OneNote section '$SectionName'!"
