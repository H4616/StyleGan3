# ============================================================
# 🚀 STYLEGAN3 TRAINING LAUNCHER (Optimized for RTX 3070 Ti)
# ============================================================

# ========================================
# 1️⃣ Aktivasi Virtual Environment & CUDA Setup
# ========================================

# Aktifkan virtual environment proyek StyleGAN3


# Atur path CUDA Toolkit sesuai lokasi instalasi (pastikan versi cocok)
$env:CUDA_HOME = "C:\Program Files\NVIDIA GPU Computing Toolkit\CUDA\v12.6"

# Batasi kompilasi ke arsitektur RTX 3070 Ti (Compute Capability 8.6)
# Tujuannya: mempercepat kompilasi plugin (upfirdn2d, bias_act, dll)
$env:TORCH_CUDA_ARCH_LIST = "8.6"

# Tempat penyimpanan hasil build plugin CUDA (cache)
$env:TORCH_EXTENSIONS_DIR = "F:\habib\_torch_extensions_cache"

# ========================================
# 2️⃣ Optimasi Performa Training
# ========================================

# Aktifkan TF32 agar training lebih cepat di GPU Ampere (3070 Ti)
# TF32 hampir secepat FP16 namun tetap memiliki presisi FP32 untuk GAN
$env:TORCH_ALLOW_TF32_CUBLAS = "1"
$env:TORCH_ALLOW_TF32_CUDNN = "1"
$env:NVIDIA_TF32_OVERRIDE = "1"

# Nonaktifkan cuDNN benchmark (biar hasil training lebih deterministik)
$env:TORCH_BACKEND_CUDNN_BENCHMARK = "0"

# Tampilkan status environment
Write-Host "✅ Environment siap untuk RTX 3070 Ti"
Write-Host "🧠 Virtual env aktif: F:\habib\Project\StyleGan3\stylegan3ada_project\.env"
Write-Host "🧩 CUDA_HOME              = $($env:CUDA_HOME)"
Write-Host "🧩 TORCH_CUDA_ARCH_LIST  = $($env:TORCH_CUDA_ARCH_LIST)"
Write-Host "🧩 TORCH_EXTENSIONS_DIR  = $($env:TORCH_EXTENSIONS_DIR)"

# ========================================
# 3️⃣ Pindah ke folder kode StyleGAN3
# ========================================
Set-Location ".\stylegan3ada_pytorch"

# ========================================
# 4️⃣ (Opsional) Jalankan TensorBoard di background
#    Untuk memantau metrik dan progress training
#    Akses di browser: http://localhost:6006
# ========================================
Start-Process -NoNewWindow -FilePath "tensorboard" -ArgumentList @(
  "--logdir=""F:\habib\Project\Database\data_StyleGan3\training_runs"""
)

# ========================================
# 5️⃣ Jalankan Training StyleGAN3 (TF32 Mode)
# ========================================
# Penjelasan parameter:
#  --outdir : Lokasi penyimpanan hasil training (snapshot, log, dll)
#  --cfg    : Gunakan arsitektur 'stylegan3-t' (translationally equivariant)
#  --data   : Dataset ZIP (256x256)
#  --batch  : Ukuran batch (12 bisa OOM, turunkan ke 8 bila error)
#  --gamma  : Nilai regularisasi R1 (8.2 sesuai rekomendasi untuk 256x256)
#  --mirror : Aktifkan augmentasi flip horizontal
#  --kimg   : Total gambar (dalam ribuan) untuk training
#  --snap   : Interval penyimpanan snapshot
#  --nobench: Nonaktifkan benchmark CUDNN (lebih stabil)
#  --workers: Jumlah worker DataLoader (2 aman di Windows)
#  --desc   : Label deskripsi run (untuk nama folder)
# ========================================
python train.py `
  --outdir="F:\habib\Project\Database\data_StyleGan3\training_runs\Cracks256" `
  --cfg=stylegan3-t `
  --data="F:\habib\Project\Database\data_StyleGan3\Patch256.zip" `
  --gpus=1 `
  --batch=8 `
  --gamma=8.2 `
  --mirror=1 `
  --kimg=1000 `
  --snap=30 `
  --nobench=True `
  --workers=2 `
  --desc="RTX3070Ti_TF32_opt" `

# ========================================
# 6️⃣ Pesan selesai
# ========================================
Write-Host "`n🎉 Training StyleGAN3-T selesai dijalankan!"
Write-Host "📊 Lihat hasil di: F:\habib\Project\Database\data_StyleGan3\training_runs\Cracks256"
Write-Host "📈 Buka TensorBoard di: http://localhost:6006"
