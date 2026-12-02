# Baixa as imagens da seção Grupo HSA do site da Tailler para a pasta assets/
# Uso (PowerShell, dentro da pasta do site):  .\baixar-imagens.ps1
$base = "https://tailler.com.br/wp-content/uploads"
$files = @(
  "2022/05/31-Rodape-Simbolo-min.png",
  "2026/03/Group-311.png",
  "2026/03/ganhos-1.png",
  "2026/03/Group-374-1.png",
  "2026/03/Group-267.png",
  "2026/03/Group-268.png",
  "2026/03/Group-269.png",
  "2026/03/Rectangle-128-1.png",
  "2026/03/Group-372.png",
  "2026/03/Asset-62-1.png",
  "2026/03/Camada-1.png",
  "2026/03/Asset-39-1.png",
  "2026/03/Mask-group-20.png"
)
New-Item -ItemType Directory -Force -Path "assets" | Out-Null
foreach ($f in $files) {
  $name = Split-Path $f -Leaf
  Invoke-WebRequest -Uri "$base/$f" -OutFile "assets/$name"
  Write-Host "OK  $name"
}
Write-Host "Pronto. Abra o index.html no navegador para conferir."
