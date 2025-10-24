# ========================================
# MAKE_DATASET_ZIP.PS1 (versi minimal)
# ========================================

$source      = "F:\habib\Project\Database\data_StyleGan3\SurfaceDefects"
$dest        = "F:\habib\Project\Database\data_StyleGan3\SurfaceDefects256.zip"
$resolution  = 256
$datasetTool = "F:\habib\Project\StyleGan3\stylegan3ada_pytorch\dataset_tool.py"

Write-Host "============================================================"
Write-Host "Membuat dataset ZIP untuk StyleGAN3"
Write-Host "Source folder : $source"
Write-Host "Output ZIP    : $dest"
Write-Host "Resolusi      : ${resolution}x${resolution}"
Write-Host "============================================================"

try {
    python $datasetTool `
    --source=$source `
    --dest=$dest `
    --resolution=256x256 

    Write-Host "Dataset ZIP berhasil dibuat!"
    Write-Host "Lokasi output: $dest"
}
catch {
    Write-Host "Terjadi kesalahan saat membuat dataset ZIP."
    Write-Host "Pesan error: $($_.Exception.Message)"
}

Write-Host ""
Write-Host "Gunakan file ini untuk training StyleGAN3:"
Write-Host "   --data=""$dest"""
Write-Host "============================================================"
