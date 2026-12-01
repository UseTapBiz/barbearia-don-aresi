#!/usr/bin/env bash
# ============================================================================
# Barbearia Don Aresi - Download & Otimização de Imagens do Instagram
# ============================================================================
# Uso: bash download-images.sh
# Requisitos: curl, ImageMagick (magick)
# As URLs do Instagram CDN são temporárias - se falharem, pegue URLs novas no DevTools
# ============================================================================

set -euo pipefail

# Cores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
GRAY='\033[0;90m'
NC='\033[0m' # No Color

# ============================================================================
# CONFIGURAÇÃO - URLs ATUALIZADAS EM $(date +"%d/%m/%Y %H:%M")
# ============================================================================
# EXTRAÍDAS DIRETAMENTE DO INSTAGRAM VIA PLAYWRIGHT
#
# IMPORTANTE: As URLs do Instagram CDN são ASSINADAS e EXPIRAM (horas/dias).
# Estas URLs foram extraídas agora e devem funcionar por algumas horas/dias.
# Se falharem, rode o script de extração novamente ou pegue no DevTools.
#
declare -A URLS=(
    # Foto de perfil (logo) - URL completa assinada
    ["logo"]="https://instagram.fpoa12-1.fna.fbcdn.net/v/t51.2885-19/112888460_282317909541702_7308387634343889960_n.jpg?stp=dst-jpg_s150x150_tt6&efg=eyJ2ZW5jb2RlX3RhZyI6InByb2ZpbGVfcGljLmRqYW5nby40NDAuYzIifQ&_nc_ht=instagram.fpoa12-1.fna.fbcdn.net&_nc_cat=106&_nc_oc=Q6cZ2gF_lWx5vOjXBfEqiiU5P2SoQ_-PTaPaHqr3BD2qtHc0aXXRD8E_DhWWZC-n0uU8_4s&_nc_ohc=xyuLe3coFrEQ7kNvwGSE-q_&_nc_gid=JRzEv5c9UCn4BcuaPDNT9A&edm=ALQROFkBAAAA&ccb=7-5&_nc_ct=RQAsPBUCFQIAAAA&oh=00_AQXIQV789ybnpsbCmynsjPNSsRj8zOBM_S3dnGwa6BLfwg&oe=6B13CB3C&_nc_sid=fc8dfb"
    
    # Posts do feed (6 primeiros posts) - URLs completas assinadas
    ["post1"]="https://instagram.fpoa12-1.fna.fbcdn.net/v/t51.82787-15/618521226_18081774005225645_1192423799227608773_n.jpg?stp=dst-jpg_e35_tt6&_nc_cat=105&_nc_map=urlgen_bucketless&ig_cache_key=MjM3NzA3MTg5NzIzOTU4NTAzOQ%3D%3D.3-ccb7-5&ccb=7-5&_nc_sid=58cdad&efg=eyJ2ZW5jb2RlX3RhZyI6IkZFRUQueHBpZHMuMTA4MC5zZHIucmVndWxhcl9waG90by5DMyJ9&_nc_ohc=oiKr47eqZ1cQ7kNvwHnJ7FO&_nc_oc=Adr7SwK1Y4Y-qf6A3xI8cjJ9DSdTw4tuguxP6YxSSD4_WzfI9p6XWyGfoJr-11Jo8Bw&_nc_zt=23&_nc_ht=instagram.fpoa12-1.fna&_nc_gid=Y9ReGW0T4rJliQMLsgWyQw&_nc_ss=7b7a8&_nc_ct=RQosPBUIFQIlBAAAAA&oh=00_AQX0iOPm6-DfTWpOW8jnceMHEbp5Bp9wCCAN1nXw7Gbz0w&oe=6B13E778"
    ["post2"]="https://instagram.fpoa12-1.fna.fbcdn.net/v/t51.82787-15/619675655_18084149575925876_3966239283904000736_n.jpg?stp=dst-jpg_e35_tt6&_nc_cat=100&_nc_map=urlgen_bucketless&ig_cache_key=MjM3NTA3NTQ4NDEzMzY5MjIzMA%3D%3D.3-ccb7-5&ccb=7-5&_nc_sid=58cdad&efg=eyJ2ZW5jb2RlX3RhZyI6IkZFRUQueHBpZHMuMTA4MC5zZHIucmVndWxhcl9waG90by5DMyJ9&_nc_ohc=m7uIFa1tc3cQ7kNvwHcwyea&_nc_oc=AdrGcDf58Dyb7l2meid9i6Q9qPn7BxC8v6MPRHXJDfr_G_D43vUZKKvEaUfhxEtIa8Q&_nc_zt=23&_nc_ht=instagram.fpoa12-1.fna&_nc_gid=Y9ReGW0T4rJliQMLsgWyQw&_nc_ss=7b7a8&_nc_ct=RQosPBUIFQIlBAAAAA&oh=00_AQWt9BCdEQnJPoxw2CWOAlDCsrWk1l43zJFwUGv1o30qRA&oe=6B13E2B4"
    ["post3"]="https://instagram.fpoa12-1.fna.fbcdn.net/v/t51.82787-15/625148436_18102150025655376_5475544671876466556_n.jpg?stp=dst-jpg_e35_tt6&_nc_cat=105&_nc_map=urlgen_bucketless&ig_cache_key=MjM3NDU3NDI4NTM0OTI2NTE2MA%3D%3D.3-ccb7-5&ccb=7-5&_nc_sid=58cdad&efg=eyJ2ZW5jb2RlX3RhZyI6IkZFRUQueHBpZHMuMTA4MC5zZHIucmVndWxhcl9waG90by5DMyJ9&_nc_ohc=fG0dfY6_8T0Q7kNvwEIb1ad&_nc_oc=Adp_Dvc96RJF14gKCg0e0aNm3K4kEYQ8_0goMfdFPGQXrX1fTDIc5ftkRG2Z7yW5h2w&_nc_zt=23&_nc_ht=instagram.fpoa12-1.fna&_nc_gid=vJ9E1giBSJEkRsWDwM4RVg&_nc_ss=7b7a8&_nc_ct=RQosPBUIFQIlBAAAAA&oh=00_AQVTwdvl_FanscRgg1xL5KJiNB62fNteskzYPURqEgqA1A&oe=6B13D8F8"
    ["post4"]="https://instagram.fpoa12-1.fna.fbcdn.net/v/t51.82787-15/627647130_18308480113253963_2685332946187485289_n.jpg?stp=dst-jpg_e35_tt6&_nc_cat=110&_nc_map=urlgen_bucketless&ig_cache_key=MjM3MTY3NjU2MzQ4MzEwOTU4Ng%3D%3D.3-ccb7-5&ccb=7-5&_nc_sid=58cdad&efg=eyJ2ZW5jb2RlX3RhZyI6IkZFRUQueHBpZHMuMTA4MC5zZHIucmVndWxhcl9waG90by5DMyJ9&_nc_ohc=_KXJn45TTBwQ7kNvwEnlbNg&_nc_oc=AdpwQ6fohUAH-37Gdr7mu61NOgNwYOiDC6wOGj5z5vR9ylCioAULDjFxoRXxmspMiME&_nc_zt=23&_nc_ht=instagram.fpoa12-1.fna&_nc_gid=vJ9E1giBSJEkRsWDwM4RVg&_nc_ss=7b7a8&_nc_ct=RQosPBUIFQIlBAAAAA&oh=00_AQW4cMzymuspEIFl3SGfiBt7PN-0CylflJqhKYldWdQLjg&oe=6B13E2CF"
    ["post5"]="https://instagram.fpoa12-1.fna.fbcdn.net/v/t51.82787-15/622050324_18133049833507513_787922990464188938_n.jpg?stp=dst-jpg_e35_tt6&_nc_cat=100&_nc_map=urlgen_bucketless&ig_cache_key=MjM3MTY3NDQ0MjY0MTU0NTQ4NQ%3D%3D.3-ccb7-5&ccb=7-5&_nc_sid=58cdad&efg=eyJ2ZW5jb2RlX3RhZyI6IkZFRUQueHBpZHMuMTA4MC5zZHIucmVndWxhcl9waG90by5DMyJ9&_nc_ohc=A22U7o0Wv6QQ7kNvwEEggWt&_nc_oc=Adr08hki9-1B_JLUT0y-3624IfktmUgwc2-ZouHwNKzyI4Asc9eRcI_jRsi6wW8Hog0&_nc_zt=23&_nc_ht=instagram.fpoa12-1.fna&_nc_gid=KMcSz5NuDjZVzj9SNph0pQ&_nc_ss=7b7a8&_nc_ct=RQosPBUIFQIlBAAAAA&oh=00_AQViFde9T1E0OplD5gQpeqX2QPJQct1s3n2-as-7pWjnAg&oe=6B13C86F"
    ["post6"]="https://instagram.fpoa12-1.fna.fbcdn.net/v/t51.82787-15/627515251_18347873167230444_1845063033326749884_n.jpg?stp=dst-jpg_e35_tt6&_nc_cat=101&_nc_map=urlgen_bucketless&ig_cache_key=MjM3MTY2Nzk5OTM2MDIwNTYwMQ%3D%3D.3-ccb7-5&ccb=7-5&_nc_sid=58cdad&efg=eyJ2ZW5jb2RlX3RhZyI6IkZFRUQueHBpZHMuMTA4MC5zZHIucmVndWxhcl9waG90by5DMyJ9&_nc_ohc=CvRgXgnzwtcQ7kNvwHbS9OY&_nc_oc=AdpUqp7L3uQFs3LpbnRVh7AJy8MYw8vkB3im6MuDSdtYysm-CQHCkYhzpCBK877lU00&_nc_zt=23&_nc_ht=instagram.fpoa12-1.fna&_nc_gid=pGrJkBZrazVR7_dMI6AS3A&_nc_ss=7b7a8&_nc_ct=RQosPBUIFQIlBAAAAA&oh=00_AQWJ2nMGbxz0xXvm3Yf95yrFHIZe5QpDdK-xB29JWzwNKA&oe=6B13CF18"
)

# ============================================================================
# VERIFICAÇÕES INICIAIS
# ============================================================================
echo -e "${CYAN}=== Barbearia Don Aresi - Download & Otimização de Imagens ===${NC}"
echo ""

# Verifica dependências
for cmd in curl magick; do
    if ! command -v $cmd &> /dev/null; then
        echo -e "${RED}Erro: $cmd não encontrado!${NC}"
        case $cmd in
            curl) echo "  Instale: sudo apt install curl  |  brew install curl" ;;
            magick) echo "  Instale: sudo apt install imagemagick  |  brew install imagemagick" ;;
        esac
        exit 1
    fi
done
echo -e "${GREEN}✓ Dependências OK: curl, ImageMagick${NC}"

# Diretório do projeto
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ASSETS_DIR="$SCRIPT_DIR/assets/images"
echo -e "${GREEN}✓ Pasta do projeto: $SCRIPT_DIR${NC}"

# ============================================================================
# CRIA ESTRUTURA DE PASTAS
# ============================================================================
mkdir -p "$ASSETS_DIR"/{logo,gallery,about}
echo -e "${GRAY}📁 Estrutura de pastas criada em $ASSETS_DIR${NC}"

# ============================================================================
# FUNÇÕES AUXILIARES
# ============================================================================
download_image() {
    local url="$1"
    local output="$2"
    local desc="$3"
    
    echo -ne "  ${GRAY}↓ Baixando $desc...${NC} "
    
    # Headers para parecer navegador real
    if curl -f -L -s \
        -H "User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36" \
        -H "Accept: image/avif,image/webp,image/apng,image/*,*/*;q=0.8" \
        -H "Referer: https://www.instagram.com/" \
        --max-time 30 \
        -o "$output" \
        "$url"; then
        
        local size_kb=$(du -k "$output" | cut -f1)
        echo -e "${GREEN}OK (${size_kb} KB)${NC}"
        return 0
    else
        echo -e "${RED}FALHOU${NC}"
        return 1
    fi
}

optimize_image() {
    local input="$1"
    local output_base="$2"  # sem extensão
    local width="$3"
    local height="$4"
    local quality="${5:-80}"
    local format="${6:-webp}"
    
    local ext="webp"
    [[ "$format" == "jpg" || "$format" == "jpeg" ]] && ext="jpg"
    [[ "$format" == "png" ]] && ext="png"
    
    local output="${output_base}.${ext}"
    
    if magick "$input" \
        -resize "${width}x${height}^" \
        -gravity center \
        -extent "${width}x${height}" \
        -quality "$quality" \
        "$output" 2>/dev/null; then
        
        local size_kb=$(du -k "$output" | cut -f1)
        echo -e "    ${GREEN}✓ $(basename "$output") (${size_kb} KB)${NC}"
        return 0
    else
        echo -e "    ${RED}Erro ao otimizar${NC}"
        return 1
    fi
}

# ============================================================================
# DOWNLOAD DAS IMAGENS
# ============================================================================
echo -e "\n${CYAN}=== BAIXANDO IMAGENS DO INSTAGRAM ===${NC}"

declare -A DOWNLOADS=(
    ["logo"]="$ASSETS_DIR/logo/logo-instagram.jpg|Logo (foto de perfil)"
    ["post1"]="$ASSETS_DIR/gallery/insta-post-1.jpg|Post 1 - Cadeiras vintage"
    ["post2"]="$ASSETS_DIR/gallery/insta-post-2.jpg|Post 2 - Espelhos bisotados"
    ["post3"]="$ASSETS_DIR/gallery/insta-post-3.jpg|Post 3 - Barber pole"
    ["post4"]="$ASSETS_DIR/gallery/insta-post-4.jpg|Post 4 - Ritual da barba"
    ["post5"]="$ASSETS_DIR/gallery/insta-post-5.jpg|Post 5 - Produtos"
    ["post6"]="$ASSETS_DIR/gallery/insta-post-6.jpg|Post 6 - Detalhes de época"
)

success=0
total=0

for key in "${!DOWNLOADS[@]}"; do
    IFS='|' read -r path desc <<< "${DOWNLOADS[$key]}"
    total=$((total + 1))
    if download_image "${URLS[$key]}" "$path" "$desc"; then
        success=$((success + 1))
    fi
done

echo -e "\n${GRAY}Resultado: $success / $total downloads bem-sucedidos${NC}"

if [[ $success -lt $total ]]; then
    echo -e "${YELLOW}⚠ Algumas URLs expiraram. Pegue URLs novas no DevTools do Instagram:${NC}"
    echo -e "   Network > Filter: Img > Right-click > Copy > Copy link address"
fi

# ============================================================================
# OTIMIZAÇÃO - LOGO (múltiplos tamanhos)
# ============================================================================
LOGO_SRC="$ASSETS_DIR/logo/logo-instagram.jpg"
if [[ -f "$LOGO_SRC" ]]; then
    echo -e "\n${CYAN}=== OTIMIZANDO LOGO (múltiplos tamanhos) ===${NC}"
    
    # PWA Icons (PNG)
    optimize_image "$LOGO_SRC" "$ASSETS_DIR/logo/logo-512" 512 512 80 png
    optimize_image "$LOGO_SRC" "$ASSETS_DIR/logo/logo-192" 192 192 80 png
    optimize_image "$LOGO_SRC" "$ASSETS_DIR/logo/logo-apple-touch" 180 180 80 png
    optimize_image "$LOGO_SRC" "$ASSETS_DIR/logo/favicon-32" 32 32 80 png
    
    # Logo para header (JPG alta qualidade)
    optimize_image "$LOGO_SRC" "$ASSETS_DIR/logo/logo-instagram" 512 512 85 jpg
    
    echo -e "${GREEN}✓ Logo otimizado em 5 tamanhos${NC}"
fi

# ============================================================================
# OTIMIZAÇÃO - GALERIA (6 posts → WebP 800x600 + JPEG fallback)
# ============================================================================
echo -e "\n${CYAN}=== OTIMIZANDO GALERIA (6 imagens) ===${NC}"

for i in {1..6}; do
    src="$ASSETS_DIR/gallery/insta-post-${i}.jpg"
    if [[ -f "$src" ]]; then
        echo -e "  ${GRAY}Processando insta-post-${i}.jpg...${NC}"
        optimize_image "$src" "$ASSETS_DIR/gallery/insta-post-${i}" 800 600 80 webp
        optimize_image "$src" "$ASSETS_DIR/gallery/insta-post-${i}" 800 600 85 jpg
    else
        echo -e "  ${YELLOW}⊘ Pulando insta-post-${i}.jpg (não encontrado)${NC}"
    fi
done

# ============================================================================
# OTIMIZAÇÃO - SEÇÃO SOBRE (ambiente 600x750)
# ============================================================================
echo -e "\n${CYAN}=== OTIMIZANDO SEÇÃO SOBRE ===${NC}"

# Usa post 1 como foto do ambiente (melhor composição)
ABOUT_SRC="$ASSETS_DIR/gallery/insta-post-1.jpg"
if [[ -f "$ABOUT_SRC" ]]; then
    cp "$ABOUT_SRC" "$ASSETS_DIR/about/ambiente.jpg"
    echo -e "  ${GRAY}Usando post 1 como foto do ambiente${NC}"
    
    optimize_image "$ASSETS_DIR/about/ambiente.jpg" "$ASSETS_DIR/about/ambiente" 600 750 80 webp
    optimize_image "$ASSETS_DIR/about/ambiente.jpg" "$ASSETS_DIR/about/ambiente" 600 750 85 jpg
else
    echo -e "  ${YELLOW}⊘ Nenhuma imagem disponível para seção Sobre${NC}"
fi

# ============================================================================
# RESUMO FINAL
# ============================================================================
echo -e "\n${CYAN}=== RESUMO ===${NC}"
echo -e "${GRAY}Pasta de assets: $ASSETS_DIR${NC}"
echo ""
echo -e "${GRAY}Estrutura gerada:${NC}"
find "$ASSETS_DIR" -type f | sort | while read -r file; do
    size_kb=$(du -k "$file" | cut -f1)
    rel_path="${file#$ASSETS_DIR/}"
    echo -e "  ${GRAY}$rel_path (${size_kb} KB)${NC}"
done

echo -e "\n${YELLOW}Próximos passos:${NC}"
echo "1. Verifique se todas as imagens abriram corretamente"
echo "2. Teste o site: python3 -m http.server 8000 (na pasta do projeto)"
echo "3. Se alguma URL falhou, pegue a nova no Instagram e rode novamente"
echo ""
echo -e "${GREEN}✅ Concluído!${NC}"