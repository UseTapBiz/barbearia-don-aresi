# Referência de Imagens do Instagram - Barbearia Don Aresi

> **IMPORTANTE**: As URLs do CDN do Instagram (`scontent.cdninstagram.com`) são **temporárias e assinadas**. Elas expiram em dias/horas e têm restrições de CORS. **Não use diretamente em produção**.
>
> **Fluxo correto**: Baixe → Otimize (WebP/AVIF) → Hospede localmente em `assets/images/` → Referencie no HTML.

---

## 📸 1. Foto de Perfil (Logo)

**Usar como:** Logo no header, footer, favicon, PWA icons

| Item | URL Completa (Assinada - Extraída em 30/11/2026) | Destino Local | Especificações |
|------|--------------------------------------------------|---------------|----------------|
| **Logo Principal** | `https://instagram.fpoa12-1.fna.fbcdn.net/v/t51.2885-19/112888460_282317909541702_7308387634343889960_n.jpg?stp=dst-jpg_s150x150_tt6&efg=eyJ2ZW5jb2RlX3RhZyI6InByb2ZpbGVfcGljLmRqYW5nby40NDAuYzIifQ&_nc_ht=instagram.fpoa12-1.fna.fbcdn.net&_nc_cat=106&_nc_oc=Q6cZ2gF_lWx5vOjXBfEqiiU5P2SoQ_-PTaPaHqr3BD2qtHc0aXXRD8E_DhWWZC-n0uU8_4s&_nc_ohc=xyuLe3coFrEQ7kNvwGSE-q_&_nc_gid=JRzEv5c9UCn4BcuaPDNT9A&edm=ALQROFkBAAAA&ccb=7-5&_nc_ct=RQAsPBUCFQIAAAA&oh=00_AQXIQV789ybnpsbCmynsjPNSsRj8zOBM_S3dnGwa6BLfwg&oe=6B13CB3C&_nc_sid=fc8dfb` | `assets/images/logo-instagram.jpg` | 512x512px, quadrado, WebP 80% |

> ✅ **URL ATUALIZADA E PRONTA PARA USO** - Extraída via Playwright em 30/11/2026
| **Favicon 32x32** | (derivada da acima) | `assets/images/favicon-32.png` | 32x32px, PNG |
| **Favicon 192x192** | (derivada da acima) | `assets/images/logo-192.png` | 192x192px, PNG (PWA) |
| **Favicon 512x512** | (derivada da acima) | `assets/images/logo-512.png` | 512x512px, PNG (PWA) |
| **Apple Touch Icon** | (derivada da acima) | `assets/images/logo-apple-touch.png` | 180x180px, PNG |

> **Nota**: A foto de perfil do Instagram aparece circular no app, mas o arquivo original é quadrado. Use a versão quadrada completa.

---

## 🖼️ 2. Posts do Feed (Galeria)

**Usar na seção:** `#gallery` (6 imagens)

> ✅ **URLS ATUALIZADAS E PRONTAS PARA USO** - Extraídas via Playwright em 30/11/2026

| # | URL Completa (Assinada) | Data Original | Destino Local | Sugestão de Legenda |
|---|-------------------------|---------------|---------------|---------------------|
| 1 | `https://instagram.fpoa12-1.fna.fbcdn.net/v/t51.82787-15/618521226_18081774005225645_1192423799227608773_n.jpg?stp=dst-jpg_e35_tt6&_nc_cat=105&_nc_map=urlgen_bucketless&ig_cache_key=MjM3NzA3MTg5NzIzOTU4NTAzOQ%3D%3D.3-ccb7-5&ccb=7-5&_nc_sid=58cdad&efg=eyJ2ZW5jb2RlX3RhZyI6IkZFRUQueHBpZHMuMTA4MC5zZHIucmVndWxhcl9waG90by5DMyJ9&_nc_ohc=oiKr47eqZ1cQ7kNvwHnJ7FO&_nc_oc=Adr7SwK1Y4Y-qf6A3xI8cjJ9DSdTw4tuguxP6YxSSD4_WzfI9p6XWyGfoJr-11Jo8Bw&_nc_zt=23&_nc_ht=instagram.fpoa12-1.fna&_nc_gid=Y9ReGW0T4rJliQMLsgWyQw&_nc_ss=7b7a8&_nc_ct=RQosPBUIFQIlBAAAAA&oh=00_AQX0iOPm6-DfTWpOW8jnceMHEbp5Bp9wCCAN1nXw7Gbz0w&oe=6B13E778` | 16/08/2020 | `assets/images/gallery/insta-post-1.jpg` | Ambiente clássico - cadeiras vintage |
| 2 | `https://instagram.fpoa12-1.fna.fbcdn.net/v/t51.82787-15/619675655_18084149575925876_3966239283904000736_n.jpg?stp=dst-jpg_e35_tt6&_nc_cat=100&_nc_map=urlgen_bucketless&ig_cache_key=MjM3NTA3NTQ4NDEzMzY5MjIzMA%3D%3D.3-ccb7-5&ccb=7-5&_nc_sid=58cdad&efg=eyJ2ZW5jb2RlX3RhZyI6IkZFRUQueHBpZHMuMTA4MC5zZHIucmVndWxhcl9waG90by5DMyJ9&_nc_ohc=m7uIFa1tc3cQ7kNvwHcwyea&_nc_oc=AdrGcDf58Dyb7l2meid9i6Q9qPn7BxC8v6MPRHXJDfr_G_D43vUZKKvEaUfhxEtIa8Q&_nc_zt=23&_nc_ht=instagram.fpoa12-1.fna&_nc_gid=Y9ReGW0T4rJliQMLsgWyQw&_nc_ss=7b7a8&_nc_ct=RQosPBUIFQIlBAAAAA&oh=00_AQWt9BCdEQnJPoxw2CWOAlDCsrWk1l43zJFwUGv1o30qRA&oe=6B13E2B4` | 13/08/2020 | `assets/images/gallery/insta-post-2.jpg` | Espelhos bisotados e bancada |
| 3 | `https://instagram.fpoa12-1.fna.fbcdn.net/v/t51.82787-15/625148436_18102150025655376_5475544671876466556_n.jpg?stp=dst-jpg_e35_tt6&_nc_cat=105&_nc_map=urlgen_bucketless&ig_cache_key=MjM3NDU3NDI4NTM0OTI2NTE2MA%3D%3D.3-ccb7-5&ccb=7-5&_nc_sid=58cdad&efg=eyJ2ZW5jb2RlX3RhZyI6IkZFRUQueHBpZHMuMTA4MC5zZHIucmVndWxhcl9waG90by5DMyJ9&_nc_ohc=fG0dfY6_8T0Q7kNvwEIb1ad&_nc_oc=Adp_Dvc96RJF14gKCg0e0aNm3K4kEYQ8_0goMfdFPGQXrX1fTDIc5ftkRG2Z7yW5h2w&_nc_zt=23&_nc_ht=instagram.fpoa12-1.fna&_nc_gid=vJ9E1giBSJEkRsWDwM4RVg&_nc_ss=7b7a8&_nc_ct=RQosPBUIFQIlBAAAAA&oh=00_AQVTwdvl_FanscRgg1xL5KJiNB62fNteskzYPURqEgqA1A&oe=6B13D8F8` | 12/08/2020 | `assets/images/gallery/insta-post-3.jpg` | Barber pole na fachada |
| 4 | `https://instagram.fpoa12-1.fna.fbcdn.net/v/t51.82787-15/627647130_18308480113253963_2685332946187485289_n.jpg?stp=dst-jpg_e35_tt6&_nc_cat=110&_nc_map=urlgen_bucketless&ig_cache_key=MjM3MTY3NjU2MzQ4MzEwOTU4Ng%3D%3D.3-ccb7-5&ccb=7-5&_nc_sid=58cdad&efg=eyJ2ZW5jb2RlX3RhZyI6IkZFRUQueHBpZHMuMTA4MC5zZHIucmVndWxhcl9waG90by5DMyJ9&_nc_ohc=_KXJn45TTBwQ7kNvwEnlbNg&_nc_oc=AdpwQ6fohUAH-37Gdr7mu61NOgNwYOiDC6wOGj5z5vR9ylCioAULDjFxoRXxmspMiME&_nc_zt=23&_nc_ht=instagram.fpoa12-1.fna&_nc_gid=vJ9E1giBSJEkRsWDwM4RVg&_nc_ss=7b7a8&_nc_ct=RQosPBUIFQIlBAAAAA&oh=00_AQW4cMzymuspEIFl3SGfiBt7PN-0CylflJqhKYldWdQLjg&oe=6B13E2CF` | 08/08/2020 | `assets/images/gallery/insta-post-4.jpg` | Ritual da barba: toalha quente |
| 5 | `https://instagram.fpoa12-1.fna.fbcdn.net/v/t51.82787-15/622050324_18133049833507513_787922990464188938_n.jpg?stp=dst-jpg_e35_tt6&_nc_cat=100&_nc_map=urlgen_bucketless&ig_cache_key=MjM3MTY3NDQ0MjY0MTU0NTQ4NQ%3D%3D.3-ccb7-5&ccb=7-5&_nc_sid=58cdad&efg=eyJ2ZW5jb2RlX3RhZyI6IkZFRUQueHBpZHMuMTA4MC5zZHIucmVndWxhcl9waG90by5DMyJ9&_nc_ohc=A22U7o0Wv6QQ7kNvwEEggWt&_nc_oc=Adr08hki9-1B_JLUT0y-3624IfktmUgwc2-ZouHwNKzyI4Asc9eRcI_jRsi6wW8Hog0&_nc_zt=23&_nc_ht=instagram.fpoa12-1.fna&_nc_gid=KMcSz5NuDjZVzj9SNph0pQ&_nc_ss=7b7a8&_nc_ct=RQosPBUIFQIlBAAAAA&oh=00_AQViFde9T1E0OplD5gQpeqX2QPJQct1s3n2-as-7pWjnAg&oe=6B13C86F` | 08/08/2020 | `assets/images/gallery/insta-post-5.jpg` | Produtos artesanais |
| 6 | `https://instagram.fpoa12-1.fna.fbcdn.net/v/t51.82787-15/627515251_18347873167230444_1845063033326749884_n.jpg?stp=dst-jpg_e35_tt6&_nc_cat=101&_nc_map=urlgen_bucketless&ig_cache_key=MjM3MTY2Nzk5OTM2MDIwNTYwMQ%3D%3D.3-ccb7-5&ccb=7-5&_nc_sid=58cdad&efg=eyJ2ZW5jb2RlX3RhZyI6IkZFRUQueHBpZHMuMTA4MC5zZHIucmVndWxhcl9waG90by5DMyJ9&_nc_ohc=CvRgXgnzwtcQ7kNvwHbS9OY&_nc_oc=AdpUqp7L3uQFs3LpbnRVh7AJy8MYw8vkB3im6MuDSdtYysm-CQHCkYhzpCBK877lU00&_nc_zt=23&_nc_ht=instagram.fpoa12-1.fna&_nc_gid=pGrJkBZrazVR7_dMI6AS3A&_nc_ss=7b7a8&_nc_ct=RQosPBUIFQIlBAAAAA&oh=00_AQWJ2nMGbxz0xXvm3Yf95yrFHIZe5QpDdK-xB29JWzwNKA&oe=6B13CF18` | 08/08/2020 | `assets/images/gallery/insta-post-6.jpg` | Detalhes de época e decoração |

> **Especificações de saída**: 800x600px (4:3), WebP qualidade 80%, fallback JPEG.

---

## 🏪 3. Foto do Ambiente (Seção Sobre)

**Usar na seção:** `#sobre` → `.about-image`

| Item | Origem | Destino Local | Especificações |
|------|--------|---------------|----------------|
| **Foto do interior** | Escolher a melhor dos posts acima ou buscar no Instagram Stories/Highlights | `assets/images/about/ambiente.jpg` | 600x750px (4:5), WebP 80% |

> **Sugestão**: O post #1 ou #2 funcionam bem para mostrar o ambiente geral.

---

## 🎯 4. Highlights Covers (Opcional)

**Usar como:** Ícones decorativos ou seção "Destaques"

| Highlight | URL Cover (Temporária) | Tema |
|-----------|------------------------|------|
| Hot wheels | `https://scontent.cdninstagram.com/v/t51.71878-15/561978269_1123006770017641_8779004302889785157_n.jpg?stp=c0.5x0.5f_dst-jpg_e35_p150x150_tt6_u&_nc_cat=104&...` | Carros/clássicos |
| Horário | `https://scontent.cdninstagram.com/v/t51.82787-15/550678367_18287802034275839_7743406661611548711_n.jpg?stp=c0.5x0.5f_dst-jpg_e35_p150x150_tt6_u&_nc_cat=100&...` | Horários |
| Como Agendar | `https://scontent.cdninstagram.com/v/t51.71878-15/551258578_1349101983411367_5149273394931231916_n.jpg?stp=c0.5x0.5f_dst-jpg_e35_p150x150_tt6_u&_nc_cat=100&...` | Agendamento |
| Cortes | `https://scontent.cdninstagram.com/v/t51.82787-15/552414276_18278994355263575_1453666251065171007_n.jpg?stp=c0.5x0.5f_dst-jpg_e35_p150x150_tt6_u&_nc_cat=101&...` | Cortes |
| Barbearia | `https://scontent.cdninstagram.com/v/t51.82787-15/556614534_18388144024120541_703099377537837696_n.jpg?stp=c0.5x0.5f_dst-jpg_e35_p150x150_tt6_u&_nc_cat=102&...` | Ambiente |
| Política | `https://scontent.cdninstagram.com/v/t51.82787-15/555827452_18325490887214447_1407281985539132794_n.jpg?stp=c0.5x0.5f_dst-jpg_e35_p150x150_tt6_u&_nc_cat=111&...` | Políticas |

---

## 🛠️ Script de Download e Otimização (Referência)

```bash
# 1. Criar estrutura de pastas
mkdir -p assets/images/{logo,gallery,about}

# 2. Baixar foto de perfil (logo)
curl -L "https://scontent.cdninstagram.com/v/t51.2885-19/112888460_282317909541702_7308387634343889960_n.jpg?stp=dst-jpg_s150x150_tt6&_nc_cat=103&..." \
  -o assets/images/logo-instagram.jpg

# 3. Baixar posts da galeria (exemplo para o primeiro)
curl -L "https://scontent.cdninstagram.com/v/t51.82787-15/618521226_18081774005225645_1192423799227608773_n.jpg?stp=dst-jpg_e35_s640x640_tt6&_nc_cat=105&..." \
  -o assets/images/gallery/insta-post-1.jpg

# ... repetir para os 6 posts

# ============================================================================
# SCRIPT ATUALIZADO - USE OS ARQUIVOS download-images.ps1 (Windows) OU download-images.sh (Linux/Mac)
# ============================================================================
# 
# Os scripts já incluem:
# - Download com headers de navegador real
# - Otimização automática (WebP + JPEG fallback)
# - Geração de todos os tamanhos de logo (PWA, favicon, Apple touch)
# - Estrutura de pastas automática
#
# ANTES DE RODAR: Edite as URLs nos scripts (variáveis Logo, Post1-Post6)
# Pegue as URLs no DevTools: F12 > Network > Img > Role a página > Copy Request URL
#
# Windows PowerShell:
#   .\download-images.ps1
#
# Linux/Mac/WSL:
#   bash download-images.sh
#
# ============================================================================
# COMANDOS MANUAIS (referência) - USE OS SCRIPTS ACIMA EM VEZ DISSO
# ============================================================================
# Logo - gerar múltiplos tamanhos
magick assets/images/logo-instagram.jpg -resize 512x512^ -gravity center -extent 512x512 assets/images/logo-512.png
magick assets/images/logo-instagram.jpg -resize 192x192^ -gravity center -extent 192x192 assets/images/logo-192.png
magick assets/images/logo-instagram.jpg -resize 180x180^ -gravity center -extent 180x180 assets/images/logo-apple-touch.png
magick assets/images/logo-instagram.jpg -resize 32x32^ -gravity center -extent 32x32 assets/images/favicon-32.png

# Galeria - otimizar para WebP 800x600
for i in {1..6}; do
  magick assets/images/gallery/insta-post-$i.jpg \
    -resize 800x600^ -gravity center -extent 800x600 \
    -quality 80 assets/images/gallery/insta-post-$i.webp
  # Fallback JPEG
  magick assets/images/gallery/insta-post-$i.jpg \
    -resize 800x600^ -gravity center -extent 800x600 \
    -quality 85 assets/images/gallery/insta-post-$i.jpg
done

# About - otimizar 600x750
magick assets/images/about/ambiente.jpg \
  -resize 600x750^ -gravity center -extent 600x750 \
  -quality 80 assets/images/about/ambiente.webp
magick assets/images/about/ambiente.jpg \
  -resize 600x750^ -gravity center -extent 600x750 \
  -quality 85 assets/images/about/ambiente.jpg
```

---

## ✅ Checklist de Implementação

- [ ] Baixar foto de perfil do Instagram (logo)
- [ ] Gerar favicons: 32x32, 192x192, 512x512, 180x180 (Apple)
- [ ] Baixar 6 posts do feed para galeria
- [ ] Escolher 1 foto para seção "Sobre" (ambiente)
- [ ] Otimizar todas para WebP + fallback JPEG
- [ ] Salvar em `assets/images/` com nomes corretos
- [ ] Testar carregamento no site local
- [ ] Verificar `loading="lazy"` nas imagens da galeria
- [ ] Verificar `fetchpriority="high"` no logo do header
- [ ] Atualizar `manifest.json` se caminhos mudarem

---

## ⚠️ Notas Legais

- **Direitos autorais**: As fotos pertencem à Barbearia Don Aresi (postadas no próprio Instagram oficial)
- **Uso autorizado**: Como é o próprio negócio usando suas próprias fotos, o uso no site institucional é legítimo
- **Não use**: Fotos de outros perfis, clientes sem autorização, ou imagens de banco de imagens genéricas
- **LGPD**: Se houver rostos reconhecíveis de clientes nas fotos, obtenha autorização por escrito

---

## 🔗 Links Úteis

- **Instagram Oficial**: https://www.instagram.com/barbeariadon.aresi/
- **Reservio (Serviços/Preços)**: https://barbearia-don-aresi.reservio.com/
- **Google Maps**: https://goo.gl/maps/... (Av. Bernardino Silveira Pastoriza, 271/105)
- **Facebook**: https://www.facebook.com/barbeariadon.aresi/