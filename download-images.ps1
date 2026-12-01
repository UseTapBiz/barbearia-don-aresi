<# 
.SYNOPSIS
    Baixa e otimiza todas as imagens do Instagram para a Barbearia Don Aresi
.DESCRIPTION
    Script PowerShell para Windows. Requer ImageMagick instalado.
    As URLs do Instagram CDN sao assinadas e expiram (horas/dias).
.NOTES
    Autor: WebMaster
    Data: 2026-11-30
#>

# ============================================================================
# CONFIGURACAO - URLs ATUALIZADAS EM 30/11/2026
# ============================================================================
# EXTRAIDAS DIRETAMENTE DO INSTAGRAM VIA PLAYWRIGHT
#
# IMPORTANTE: As URLs do Instagram CDN sao ASSINADAS e EXPIRAM (horas/dias).
# Estas URLs foram extraidas agora e devem funcionar por algumas horas/dias.
# Se falharem, rode o script de extracao novamente ou pegue no DevTools.
#
$Urls = @{
    # Foto de perfil (logo) - URL completa assinada
    Logo = "https://instagram.fpoa12-1.fna.fbcdn.net/v/t51.2885-19/112888460_282317909541702_7308387634343889960_n.jpg?stp=dst-jpg_s150x150_tt6&efg=eyJ2ZW5jb2RlX3RhZyI6InByb2ZpbGVfcGljLmRqYW5nby40NDAuYzIifQ&_nc_ht=instagram.fpoa12-1.fna.fbcdn.net&_nc_cat=106&_nc_oc=Q6cZ2gF_lWx5vOjXBfEqiiU5P2SoQ_-PTaPaHqr3BD2qtHc0aXXRD8E_DhWWZC-n0uU8_4s&_nc_ohc=xyuLe3coFrEQ7kNvwGSE-q_&_nc_gid=JRzEv5c9UCn4BcuaPDNT9A&edm=ALQROFkBAAAA&ccb=7-5&_nc_ct=RQAsPBUCFQIAAAA&oh=00_AQXIQV789ybnpsbCmynsjPNSsRj8zOBM_S3dnGwa6BLfwg&oe=6B13CB3C&_nc_sid=fc8dfb"
    
    # Posts do feed (6 primeiros posts) - URLs completas assinadas
    Post1 = "https://instagram.fpoa12-1.fna.fbcdn.net/v/t51.82787-15/618521226_18081774005225645_1192423799227608773_n.jpg?stp=dst-jpg_e35_tt6&_nc_cat=105&_nc_map=urlgen_bucketless&ig_cache_key=MjM3NzA3MTg5NzIzOTU4NTAzOQ%3D%3D.3-ccb7-5&ccb=7-5&_nc_sid=58cdad&efg=eyJ2ZW5jb2RlX3RhZyI6IkZFRUQueHBpZHMuMTA4MC5zZHIucmVndWxhcl9waG90by5DMyJ9&_nc_ohc=oiKr47eqZ1cQ7kNvwHnJ7FO&_nc_oc=Adr7SwK1Y4Y-qf6A3xI8cjJ9DSdTw4tuguxP6YxSSD4_WzfI9p6XWyGfoJr-11Jo8Bw&_nc_zt=23&_nc_ht=instagram.fpoa12-1.fna&_nc_gid=Y9ReGW0T4rJliQMLsgWyQw&_nc_ss=7b7a8&_nc_ct=RQosPBUIFQIlBAAAAA&oh=00_AQX0iOPm6-DfTWpOW8jnceMHEbp5Bp9wCCAN1nXw7Gbz0w&oe=6B13E778"
    Post2 = "https://instagram.fpoa12-1.fna.fbcdn.net/v/t51.82787-15/619675655_18084149575925876_3966239283904000736_n.jpg?stp=dst-jpg_e35_tt6&_nc_cat=100&_nc_map=urlgen_bucketless&ig_cache_key=MjM3NTA3NTQ4NDEzMzY5MjIzMA%3D%3D.3-ccb7-5&ccb=7-5&_nc_sid=58cdad&efg=eyJ2ZW5jb2RlX3RhZyI6IkZFRUQueHBpZHMuMTA4MC5zZHIucmVndWxhcl9waG90by5DMyJ9&_nc_ohc=m7uIFa1tc3cQ7kNvwHcwyea&_nc_oc=AdrGcDf58Dyb7l2meid9i6Q9qPn7BxC8v6MPRHXJDfr_G_D43vUZKKvEaUfhxEtIa8Q&_nc_zt=23&_nc_ht=instagram.fpoa12-1.fna&_nc_gid=Y9ReGW0T4rJliQMLsgWyQw&_nc_ss=7b7a8&_nc_ct=RQosPBUIFQIlBAAAAA&oh=00_AQWt9BCdEQnJPoxw2CWOAlDCsrWk1l43zJFwUGv1o30qRA&oe=6B13E2B4"
    Post3 = "https://instagram.fpoa12-1.fna.fbcdn.net/v/t51.82787-15/625148436_18102150025655376_5475544671876466556_n.jpg?stp=dst-jpg_e35_tt6&_nc_cat=105&_nc_map=urlgen_bucketless&ig_cache_key=MjM3NDU3NDI4NTM0OTI2NTE2MA%3D%3D.3-ccb7-5&ccb=7-5&_nc_sid=58cdad&efg=eyJ2ZW5jb2RlX3RhZyI6IkZFRUQueHBpZHMuMTA4MC5zZHIucmVndWxhcl9waG90by5DMyJ9&_nc_ohc=fG0dfY6_8T0Q7kNvwEIb1ad&_nc_oc=Adp_Dvc96RJF14gKCg0e0aNm3K4kEYQ8_0goMfdFPGQXrX1fTDIc5ftkRG2Z7yW5h2w&_nc_zt=23&_nc_ht=instagram.fpoa12-1.fna&_nc_gid=vJ9E1giBSJEkRsWDwM4RVg&_nc_ss=7b7a8&_nc_ct=RQosPBUIFQIlBAAAAA&oh=00_AQVTwdvl_FanscRgg1xL5KJiNB62fNteskzYPURqEgqA1A&oe=6B13D8F8"
    Post4 = "https://instagram.fpoa12-1.fna.fbcdn.net/v/t51.82787-15/627647130_18308480113253963_2685332946187485289_n.jpg?stp=dst-jpg_e35_tt6&_nc_cat=110&_nc_map=urlgen_bucketless&ig_cache_key=MjM3MTY3NjU2MzQ4MzEwOTU4Ng%3D%3D.3-ccb7-5&ccb=7-5&_nc_sid=58cdad&efg=eyJ2ZW5jb2RlX3RhZyI6IkZFRUQueHBpZHMuMTA4MC5zZHIucmVndWxhcl9waG90by5DMyJ9&_nc_ohc=_KXJn45TTBwQ7kNvwEnlbNg&_nc_oc=AdpwQ6fohUAH-37Gdr7mu61NOgNwYOiDC6wOGj5z5vR9ylCioAULDjFxoRXxmspMiME&_nc_zt=23&_nc_ht=instagram.fpoa12-1.fna&_nc_gid=vJ9E1giBSJEkRsWDwM4RVg&_nc_ss=7b7a8&_nc_ct=RQosPBUIFQIlBAAAAA&oh=00_AQW4cMzymuspEIFl3SGfiBt7PN-0CylflJqhKYldWdQLjg&oe=6B13E2CF"
    Post5 = "https://instagram.fpoa12-1.fna.fbcdn.net/v/t51.82787-15/622050324_18133049833507513_787922990464188938_n.jpg?stp=dst-jpg_e35_tt6&_nc_cat=100&_nc_map=urlgen_bucketless&ig_cache_key=MjM3MTY3NDQ0MjY0MTU0NTQ4NQ%3D%3D.3-ccb7-5&ccb=7-5&_nc_sid=58cdad&efg=eyJ2ZW5jb2RlX3RhZyI6IkZFRUQueHBpZHMuMTA4MC5zZHIucmVndWxhcl9waG90by5DMyJ9&_nc_ohc=A22U7o0Wv6QQ7kNvwEEggWt&_nc_oc=Adr08hki9-1B_JLUT0y-3624IfktmUgwc2-ZouHwNKzyI4Asc9eRcI_jRsi6wW8Hog0&_nc_zt=23&_nc_ht=instagram.fpoa12-1.fna&_nc_gid=KMcSz5NuDjZVzj9SNph0pQ&_nc_ss=7b7a8&_nc_ct=RQosPBUIFQIlBAAAAA&oh=00_AQViFde9T1E0OplD5gQpeqX2QPJQct1s3n2-as-7pWjnAg&oe=6B13C86F"
    Post6 = "https://instagram.fpoa12-1.fna.fbcdn.net/v/t51.82787-15/627515251_18347873167230444_1845063033326749884_n.jpg?stp=dst-jpg_e35_tt6&_nc_cat=101&_nc_map=urlgen_bucketless&ig_cache_key=MjM3MTY2Nzk5OTM2MDIwNTYwMQ%3D%3D.3-ccb7-5&ccb=7-5&_nc_sid=58cdad&efg=eyJ2ZW5jb2RlX3RhZyI6IkZFRUQueHBpZHMuMTA4MC5zZHIucmVndWxhcl9waG90by5DMyJ9&_nc_ohc=CvRgXgnzwtcQ7kNvwHbS9OY&_nc_oc=AdpUqp7L3uQFs3LpbnRVh7AJy8MYw8vkB3im6MuDSdtYysm-CQHCkYhzpCBK877lU00&_nc_zt=23&_nc_ht=instagram.fpoa12-1.fna&_nc_gid=pGrJkBZrazVR7_dMI6AS3A&_nc_ss=7b7a8&_nc_ct=RQosPBUIFQIlBAAAAA&oh=00_AQWJ2nMGbxz0xXvm3Yf95yrFHIZe5QpDdK-xB29JWzwNKA&oe=6B13CF18"
}

# ============================================================================
# VERIFICACOES INICIAIS
# ============================================================================
Write-Host "=== Barbearia Don Aresi - Download e Otimizacao de Imagens ===" -ForegroundColor Cyan
Write-Host ""

# Verifica ImageMagick
$magickPath = Get-Command magick -ErrorAction SilentlyContinue
if (-not $magickPath) {
    Write-Error "ImageMagick nao encontrado! Instale: winget install ImageMagick.ImageMagick"
    Write-Host "Ou baixe em: https://imagemagick.org/script/download.php#windows" -ForegroundColor Yellow
    exit 1
}
Write-Host "OK ImageMagick encontrado: $($magickPath.Source)" -ForegroundColor Green

# Verifica pasta do projeto
$projectRoot = Split-Path $PSScriptRoot
$assetsDir = Join-Path $projectRoot "assets\images"
Write-Host "OK Pasta do projeto: $projectRoot" -ForegroundColor Green

# ============================================================================
# CRIA ESTRUTURA DE PASTAS
# ============================================================================
$folders = @(
    "logo",
    "gallery",
    "about"
)

foreach ($folder in $folders) {
    $path = Join-Path $assetsDir $folder
    if (-not (Test-Path $path)) {
        New-Item -ItemType Directory -Path $path -Force | Out-Null
        Write-Host "Criado: $path" -ForegroundColor Gray
    }
}

# ============================================================================
# FUNCOES AUXILIARES
# ============================================================================
function Download-Image {
    param(
        [string]$Url,
        [string]$OutputPath,
        [string]$Description
    )
    
    Write-Host "  Baixando $Description..." -NoNewline
    try {
        # Headers para parecer um navegador real
        $headers = @{
            "User-Agent" = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36"
            "Accept" = "image/avif,image/webp,image/apng,image/*,*/*;q=0.8"
            "Referer" = "https://www.instagram.com/"
        }
        
        Invoke-WebRequest -Uri $Url -OutFile $OutputPath -Headers $headers -TimeoutSec 30 -ErrorAction Stop
        $size = (Get-Item $OutputPath).Length / 1KB
        Write-Host " OK ($([math]::Round($size, 1)) KB)" -ForegroundColor Green
        return $true
    }
    catch {
        Write-Host " FALHOU" -ForegroundColor Red
        Write-Warning "  Erro: $($_.Exception.Message)"
        return $false
    }
}

function Optimize-Image {
    param(
        [string]$InputPath,
        [string]$OutputPath,
        [int]$Width,
        [int]$Height,
        [int]$Quality = 80,
        [string]$Format = "webp"
    )
    
    $ext = if ($Format -eq "webp") { ".webp" } else { ".jpg" }
    if ($Format -eq "png") { $ext = ".png" }
    $finalPath = [System.IO.Path]::ChangeExtension($OutputPath, $ext)
    
    $args = @(
        $InputPath,
        "-resize", "${Width}x${Height}^",
        "-gravity", "center",
        "-extent", "${Width}x${Height}",
        "-quality", $Quality.ToString(),
        $finalPath
    )
    
    try {
        & magick @args
        if (Test-Path $finalPath) {
            $size = (Get-Item $finalPath).Length / 1KB
            $fileName = [System.IO.Path]::GetFileName($finalPath)
            Write-Host "    OK $fileName ($([math]::Round($size, 1)) KB)" -ForegroundColor DarkGreen
            return $true
        }
        return $false
    }
    catch {
        Write-Warning "    Erro ao otimizar: $($_.Exception.Message)"
        return $false
    }
}

# ============================================================================
# DOWNLOAD DAS IMAGENS
# ============================================================================
Write-Host "`n=== BAIXANDO IMAGENS DO INSTAGRAM ===" -ForegroundColor Cyan

$downloads = @(
    @{ Url = $Urls.Logo;  Path = Join-Path $assetsDir "logo\logo-instagram.jpg";       Desc = "Logo (foto de perfil)" },
    @{ Url = $Urls.Post1; Path = Join-Path $assetsDir "gallery\insta-post-1.jpg";       Desc = "Post 1 - Cadeiras vintage" },
    @{ Url = $Urls.Post2; Path = Join-Path $assetsDir "gallery\insta-post-2.jpg";       Desc = "Post 2 - Espelhos bisotados" },
    @{ Url = $Urls.Post3; Path = Join-Path $assetsDir "gallery\insta-post-3.jpg";       Desc = "Post 3 - Barber pole" },
    @{ Url = $Urls.Post4; Path = Join-Path $assetsDir "gallery\insta-post-4.jpg";       Desc = "Post 4 - Ritual da barba" },
    @{ Url = $Urls.Post5; Path = Join-Path $assetsDir "gallery\insta-post-5.jpg";       Desc = "Post 5 - Produtos" },
    @{ Url = $Urls.Post6; Path = Join-Path $assetsDir "gallery\insta-post-6.jpg";       Desc = "Post 6 - Detalhes de epoca" }
)

$successCount = 0
foreach ($item in $downloads) {
    if (Download-Image $item.Url $item.Path $item.Desc) {
        $successCount++
    }
}

Write-Host "`nResultado: $successCount / $($downloads.Count) downloads bem-sucedidos" -ForegroundColor $(if ($successCount -eq $downloads.Count) { "Green" } else { "Yellow" })

if ($successCount -lt $downloads.Count) {
    Write-Warning "Algumas URLs expiraram. Pegue URLs novas no DevTools do Instagram (Network > Img > Copy link address)"
}

# ============================================================================
# OTIMIZACAO - LOGO (gera multiplos tamanhos)
# ============================================================================
$logoSource = Join-Path $assetsDir "logo\logo-instagram.jpg"
if (Test-Path $logoSource) {
    Write-Host "`n=== OTIMIZANDO LOGO (multiplos tamanhos) ===" -ForegroundColor Cyan
    
    # PWA Icons
    Optimize-Image $logoSource (Join-Path $assetsDir "logo\logo-512") 512 512 80 "png"
    Optimize-Image $logoSource (Join-Path $assetsDir "logo\logo-192") 192 192 80 "png"
    Optimize-Image $logoSource (Join-Path $assetsDir "logo\logo-apple-touch") 180 180 80 "png"
    Optimize-Image $logoSource (Join-Path $assetsDir "logo\favicon-32") 32 32 80 "png"
    
    # Logo para header (JPG alta qualidade)
    Optimize-Image $logoSource (Join-Path $assetsDir "logo\logo-instagram") 512 512 85 "jpg"
    
    Write-Host "OK Logo otimizado em 5 tamanhos" -ForegroundColor Green
}

# ============================================================================
# OTIMIZACAO - GALERIA (6 posts -> WebP 800x600 + JPEG fallback)
# ============================================================================
Write-Host "`n=== OTIMIZANDO GALERIA (6 imagens) ===" -ForegroundColor Cyan

for ($i = 1; $i -le 6; $i++) {
    $src = Join-Path $assetsDir "gallery\insta-post-$i.jpg"
    if (Test-Path $src) {
        Write-Host "  Processando insta-post-$i.jpg..."
        Optimize-Image $src (Join-Path $assetsDir "gallery\insta-post-$i") 800 600 80 "webp"
        Optimize-Image $src (Join-Path $assetsDir "gallery\insta-post-$i") 800 600 85 "jpg"
    }
    else {
        Write-Warning "  Pulando insta-post-$i.jpg (arquivo nao encontrado)"
    }
}

# ============================================================================
# OTIMIZACAO - SECAO SOBRE (ambiente 600x750)
# ============================================================================
Write-Host "`n=== OTIMIZANDO SECAO SOBRE ===" -ForegroundColor Cyan

# Tenta usar o post 1 como foto do ambiente (melhor composicao)
$aboutSource = Join-Path $assetsDir "gallery\insta-post-1.jpg"
if (Test-Path $aboutSource) {
    Copy-Item $aboutSource (Join-Path $assetsDir "about\ambiente.jpg") -Force
    Write-Host "  Usando post 1 como foto do ambiente" -ForegroundColor Gray
    
    Optimize-Image (Join-Path $assetsDir "about\ambiente.jpg") (Join-Path $assetsDir "about\ambiente") 600 750 80 "webp"
    Optimize-Image (Join-Path $assetsDir "about\ambiente.jpg") (Join-Path $assetsDir "about\ambiente") 600 750 85 "jpg"
}
else {
    Write-Warning "  Nenhuma imagem disponivel para secao Sobre. Baixe manualmente."
}

# ============================================================================
# RESUMO FINAL
# ============================================================================
Write-Host "`n=== RESUMO ===" -ForegroundColor Cyan
Write-Host "Pasta de assets: $assetsDir" -ForegroundColor Gray
Write-Host ""
Write-Host "Estrutura gerada:" -ForegroundColor White
tree $assetsDir /F | ForEach-Object { Write-Host "  $_" -ForegroundColor Gray }

Write-Host "`nProximos passos:" -ForegroundColor Yellow
Write-Host "1. Verifique se todas as imagens abriram corretamente"
Write-Host "2. Teste o site: python -m http.server 8000 (na pasta do projeto)"
Write-Host "3. Se alguma URL falhou, pegue a nova no Instagram e rode novamente"
Write-Host ""
Write-Host "Concluido!" -ForegroundColor Green