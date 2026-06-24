$deployDir = "chongqing-deploy"
New-Item -ItemType Directory -Force -Path $deployDir | Out-Null

$files = @(
    "index.html",
    "3.mp4",
    "hongya.glb",
    "1a8052f4da19aa9cc972bed2198b5c55.jpg",
    "赛博云端(1).png",
    "超分辨率-4K-极致-vr地图.jpg",
    "41ff5a110b55e54fd8dc7f2dfb67c713.png",
    "54df8bc6517e3fd5b238a0ea7d2496ee.jpg",
    "银翼杀手风格.png",
    "eb3e49063a587c1cf970710c58535c4c.jpg",
    "a769a328a4c4dd0537d87ad2adc2273c.jpg",
    "dba836010c569d2d987775d67776f3b8.jpg",
    "f3978d55fa1547a8f7cac254d14de005.jpg",
    "c97c312d9fc32720bab5c0fa4f035375.jpg",
    "f8d51b0b09a6811dff43ba3f022b8c72.jpg",
    "来福4.jpg",
    "2a178896a0e4489f4d6acfe6de6cea81.png",
    "夜景解放碑.png",
    "9a2ff4885c70f281eda65fb24707bf2f.png",
    "8a540209b99d4c4fe009fce9b3f6d2f1.png"
)

$count = 0
foreach ($file in $files) {
    if (Test-Path $file) {
        Copy-Item $file "$deployDir\" -Force
        $count++
        Write-Host "已复制: $file"
    } else {
        Write-Host "未找到: $file" -ForegroundColor Yellow
    }
}

Write-Host ""
Write-Host "已复制 $count / $($files.Count) 个文件"
Write-Host ""

# 压缩
$zipPath = "chongqing-cyberpunk.zip"
Compress-Archive -Path "$deployDir\*" -DestinationPath $zipPath -Force
Write-Host "已生成压缩包: $zipPath"
Write-Host "文件大小: $([math]::Round((Get-Item $zipPath).Length / 1MB, 2)) MB"
Write-Host ""
Write-Host "部署文件夹: $deployDir\"
