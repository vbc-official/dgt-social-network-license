<#
.SYNOPSIS
PowerShell runner for standalone skill repository dgt-social-network-license.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/dgt-social-network-license'
)

$ErrorActionPreference = 'Stop'
$SkillId = '089'
$SkillSlug = 'dgt-social-network-license'
$RepoUrl = 'https://github.com/vbc-official/dgt-social-network-license.git'

$RequiredInputs = @(
    @{ Field = 'Thông số lưu lượng & mô hình'; Detail = 'Ước tính lượt truy cập thường xuyên (lớn hơn hay nhỏ hơn 10.000 lượt/tháng hoặc 1.000 người dùng thường xuyên) để xác định cấp phép hay thông báo.' },
    @{ Field = 'Hạ tầng kỹ thuật & máy chủ'; Detail = 'Hợp đồng thuê máy chủ đặt tại Việt Nam, hệ thống xác thực SĐT/VNeID, bộ lọc từ khóa và lưu trữ nhật ký.' },
    @{ Field = 'Thỏa thuận cung cấp dịch vụ MXH'; Detail = 'Điều khoản sử dụng mạng xã hội công khai, cơ chế báo cáo vi phạm và quy trình xử lý tài khoản vi phạm.' },
    @{ Field = 'Hồ sơ nhân sự quản trị'; Detail = 'Thông tin người chịu trách nhiệm quản lý nội dung (tốt nghiệp đại học trở lên) và nhân sự kỹ thuật vận hành 24/7.' }
)
$Checklist = @(
    'Đơn đề nghị và Đề án thiết lập Mạng xã hội theo Nghị định 147/2024/NĐ-CP.',
    'Văn bản Thỏa thuận cung cấp và sử dụng dịch vụ mạng xã hội công khai.',
    'Đặc tả kỹ thuật luồng xác thực SĐT/VNeID, lưu trữ IP/log tại Việt Nam và bộ lọc kiểm duyệt.',
    'Hồ sơ nhân sự chịu trách nhiệm nội dung/kỹ thuật và tài khoản kiểm thử phục vụ thẩm định.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Thủ tục xin Giấy phép thiết lập Mạng xã hội trực tuyến'
            Category = 'TMĐT, Nền tảng số & Bảo vệ Dữ liệu Cá nhân'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
