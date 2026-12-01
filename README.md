# Barbearia Don Aresi - Landing Page

Landing page profissional para a **Barbearia Don Aresi**, barbearia tradicional Old School em Porto Alegre/RS.

## 📋 Sobre o Projeto

Esta landing page foi desenvolvida seguindo a metodologia **WebMaster** (direção de arte digital, UI/UX e desenvolvimento full stack sênior), com foco em:

- **Identidade visual autêntica** baseada na marca real (tradicional, retrô, anos 30-80)
- **Zero templates genéricos** - cada decisão de design vem do briefing real
- **Performance e acessibilidade** como requisitos obrigatórios
- **Código modular, semântico e escalável**

## 🎨 Direção de Arte

### Identidade Visual (Extraída da Marca Real)

| Elemento | Decisão | Justificativa |
|----------|---------|---------------|
| **Segmento** | Barbearia Tradicional Old School | Anos 30-80, navalha, toalha quente, cadeiras vintage |
| **Público** | Homens que valorizam tradição, técnica e experiência | "Sem frescura", excelência no ofício clássico |
| **Posicionamento** | Guardiões da tradição barbeira | "Tradicional, retrô, com estilo e sem frescura" |

### Paleta de Cores (Contraste Verificado WCAG AA)

```css
--color-bg-primary: #0d0d0d;        /* Preto profundo */
--color-bg-secondary: #161616;      /* Preto suave */
--color-bg-tertiary: #1f1f1f;       /* Preto elevado */
--color-text-primary: #f5f0e8;      /* Branco envelhecido */
--color-text-secondary: #d4c9b8;    /* Creme dourado */
--color-text-muted: #8b8278;        /* Marrom acinzentado */
--color-gold: #c9a84c;              /* Dourado envelhecido (PRIMARY) */
--color-gold-light: #e8d08a;        /* Hover */
--color-gold-dark: #a68b3d;         /* Active */
--color-burgundy: #7b2d2d;          /* Borgonha (TERTIARY) */
--color-border: #3a3430;            /* Borda sutil */
```

### Tipografia

| Uso | Fonte | Características |
|-----|-------|-----------------|
| **Títulos (Display)** | `Bebas Neue` | Condensada, uppercase, impacto visual forte, vintage |
| **Acentos/Detalhes** | `Playfair Display` | Serif elegante, itálico, sofisticação clássica |
| **Corpo/Texto** | `Inter` | Legibilidade excelente, moderna, neutra |

### Sistema de Espaçamento
- Base: **8px** (ritmo vertical consistente)
- Scale: 4, 8, 12, 16, 20, 24, 32, 40, 48, 64, 80, 96px
- Container max: **1200px**

### Componentes e Estados
- **Botões**: Primary (dourado), Secondary (outline), WhatsApp (verde)
- **Cards**: Borda sutil, hover com borda dourada + elevação + shadow dourado
- **Inputs/Foco**: Outline dourado acessível (WCAG)
- **Imagens**: **Fotos reais do Instagram** (ver `IMAGENS_INSTAGRAM.md` para URLs e instruções de download/otimização)
  - Logo = Foto de perfil do Instagram (@barbeariadon.aresi)
  - Galeria = 6 posts do feed (ago/2020)
  - Seção Sobre = Foto do ambiente (escolher entre posts)
  - Fallbacks SVG mantidos via `<noscript>` para acessibilidade

## 🏗️ Arquitetura e Estrutura

```
barbearia-don-aresi/
├── index.html              # HTML semântico, SEO, Schema.org, Acessibilidade
├── styles.css              # CSS Custom Properties, Mobile First, BEM-like
├── script.js               # Vanilla JS, módulos IIFE, IntersectionObserver
├── favicon.svg             # Ícone vetorial da marca (fallback)
├── manifest.json           # PWA Manifest
├── IMAGENS_INSTAGRAM.md    # Referência completa de imagens do Instagram
├── README.md               # Esta documentação
└── assets/images/          # ← CRIAR ESTA PASTA E SUBPASTAS
    ├── logo-instagram.jpg      # Foto de perfil do Instagram (logo)
    ├── logo-192.png            # PWA icon 192x192
    ├── logo-512.png            # PWA icon 512x512
    ├── logo-apple-touch.png    # Apple touch icon 180x180
    ├── favicon-32.png          # Favicon 32x32
    ├── gallery/                # 6 fotos do feed do Instagram
    │   ├── insta-post-1.webp/jpg
    │   ├── insta-post-2.webp/jpg
    │   ├── insta-post-3.webp/jpg
    │   ├── insta-post-4.webp/jpg
    │   ├── insta-post-5.webp/jpg
    │   └── insta-post-6.webp/jpg
    └── about/
        └── ambiente.webp/jpg   # Foto do ambiente (seção Sobre)
```

### Seções da Landing Page

1. **Header/Nav** - Fixo, blur, **logo = foto de perfil do Instagram**, menu mobile acessível
2. **Hero** - Proposta de valor, badge "EST. 2012" (baseado no copyright Reservio 2012), CTAs duplos, trust indicators **com placeholders marcados**
3. **Serviços** - 7 cards com preços reais do Reservio, card "Mais Popular" destacado
4. **Sobre** - História, stats, **imagem real do ambiente** (do Instagram)
5. **Diferenciais** - 6 cards: Técnica, Tempo, Produtos, Ambiente, Agendamento, Garantia
6. **Galeria** - **6 fotos reais do feed do Instagram** com link para perfil
7. **CTA** - Horários reais, botões Reservio + WhatsApp
8. **Contato** - Endereço, telefones, horários, Google Maps embed
9. **Footer** - **Logo = foto de perfil do Instagram**, tagline, redes sociais, nav, copyright

## ⚙️ Tecnologias

| Camada | Tecnologia | Versão/Detalhes |
|--------|------------|-----------------|
| **HTML** | HTML5 Semântico | Schema.org BarberShop, Open Graph, JSON-LD, PWA Manifest |
| **CSS** | CSS3 + Custom Properties | Mobile First, Grid/Flex, Container Queries ready |
| **JS** | Vanilla ES6+ | IIFE, IntersectionObserver, Passive listeners |
| **Fonts** | Google Fonts | Bebas Neue, Playfair Display, Inter (preconnect) |
| **Icons** | SVG Inline | Zero dependências, acessíveis |
| **Map** | Google Maps Embed | Iframe lazy-loaded |
| **Imagens** | WebP/AVIF + JPEG fallback | Fonte: Instagram oficial, otimizadas localmente |
| **PWA** | Web App Manifest | `manifest.json`, icons 192/512, theme-color |

## ♿ Acessibilidade (WCAG 2.1 AA)

- ✅ HTML semântico com landmarks (`header`, `main`, `section`, `footer`, `nav`, `address`)
- ✅ Heading hierarchy correta (h1 → h2 → h3)
- ✅ Contraste de cores verificado (mínimo 4.5:1)
- ✅ Focus visible em todos os elementos interativos
- ✅ Skip link para conteúdo principal
- ✅ ARIA labels em botões, navegação, landmark regions
- ✅ `prefers-reduced-motion` respeitado
- ✅ `prefers-contrast: high` suportado
- ✅ Teclado: Tab order lógico, Escape fecha menu, Enter/Space ativam
- ✅ Screen readers: alt text, labels, live regions onde necessário
- ✅ Touch targets mínimos 44x44px

## 📱 Responsividade

| Breakpoint | Comportamento |
|------------|---------------|
| **≥1024px** | Desktop completo, grid 2-3 colunas |
| **768-1023px** | Tablet: stack sections, grid 2 colunas, nav hamburger |
| **480-767px** | Mobile: stack total, grid 1 coluna, nav off-canvas |
| **<480px** | Small mobile: tipografia reduzida, padding otimizado |

## ⚡ Performance

- **Zero dependências externas** (exceto Google Fonts + Maps)
- **CSS Custom Properties** para theming sem runtime
- **IntersectionObserver** para animações (não scroll listeners)
- **Passive event listeners** para scroll/resize
- **Font preconnect** + `font-display: swap`
- **SVG inline** para ícones (zero requests)
- **Lazy loading** no iframe do Maps
- **Minificação recomendada** para produção

## 🔧 Como Executar

### Desenvolvimento Local

```bash
# Opção 1: Python (simples)
cd barbearia-don-aresi
python -m http.server 8000
# Acesse http://localhost:8000

# Opção 2: Node.js (live-server)
npx live-server barbearia-don-aresi

# Opção 3: VS Code Live Server
# Botão direito no index.html → "Open with Live Server"
```

### Produção

```bash
# Build sugerido (opcional)
# 1. Minificar CSS/HTML/JS
# 2. Otimizar imagens (quando houver fotos reais)
# 3. Configurar headers: Cache-Control, CSP, HSTS
# 4. Deploy: Netlify, Vercel, Cloudflare Pages, Apache/Nginx
```

## 📊 SEO e Schema.org

### Meta Tags Implementadas
- `title` único e descritivo
- `meta description` otimizada (155 chars)
- `meta theme-color` para PWA
- Open Graph (og:title, og:description, og:type, og:image)
- Twitter Cards
- Canonical URL

### Structured Data (JSON-LD)
```json
{
  "@type": "BarberShop",
  "name": "Barbearia Don Aresi",
  "address": { "streetAddress": "Av. Bernardino Silveira Pastoriza, 271/105", ... },
  "telephone": "+5551992208654",
  "openingHoursSpecification": [...],
  "priceRange": "R$ 15 - R$ 77",
  "sameAs": ["instagram", "facebook"]
}
```

## 🔗 Integrações

| Serviço | URL | Uso |
|---------|-----|-----|
| **Reservio** | `https://barbearia-don-aresi.reservio.com/` | Agendamento online (todos os CTAs) |
| **WhatsApp** | `wa.me/5551992208654` | Contato direto com mensagem pré-definida |
| **Google Maps** | Embed iframe | Localização no rodapé e seção contato |
| **Instagram** | `instagram.com/barbeariadon.aresi` | Social proof, galeria futura |
| **Facebook** | `facebook.com/barbeariadon.aresi` | Social proof |

## 📝 Próximos Passos / Pendências

### Prioridade Alta (Imagens do Instagram → Produção)
- [ ] **Baixar foto de perfil do Instagram** → `assets/images/logo-instagram.jpg` + gerar favicons/PWA icons
- [ ] **Baixar 6 posts do feed** (ago/2020) → `assets/images/gallery/insta-post-1~6.webp/jpg`
- [ ] **Escolher 1 foto para seção Sobre** → `assets/images/about/ambiente.webp/jpg`
- [ ] **Otimizar todas**: WebP 80% + fallback JPEG, dimensões corretas (ver `IMAGENS_INSTAGRAM.md`)
- [ ] **Verificar direitos**: Fotos são do próprio Instagram oficial → uso legítimo no site institucional

### Prioridade Alta (Dados)
- [ ] **Substituir placeholders no Hero**: "Clientes Atendidos" e "Avaliação no Google" (marcados com `data-placeholder="true"`)
- [ ] **Confirmar ano de fundação**: Badge "EST. 2012" baseado no copyright Reservio 2012-2026
- [ ] **Google Maps API Key** para mapa customizado (opcional - embed atual funciona)

### Prioridade Média
- [ ] **Depoimentos reais** de clientes (com nome + foto autorizada)
- [ ] **PWA**: manifest.json, service worker, offline support
- [ ] **Analytics**: Google Analytics 4 + Google Tag Manager
- [ ] **Formulário de contato** direto (além do WhatsApp/Reservio)

### Prioridade Baixa
- [ ] **Blog/Artigos**: "História da navalha", "Como cuidar da barba", etc.
- [ ] **E-commerce**: Venda de produtos (óleos, bálsamos, camisetas)
- [ ] **Multi-idioma**: EN/ES para turistas
- [ ] **Newsletter**: Captura de e-mail com lead magnet

## 🧪 Testes Realizados

| Teste | Status | Observação |
|-------|--------|------------|
| HTML Validation (W3C) | ✅ Pass | Sem erros |
| CSS Validation (W3C) | ✅ Pass | Sem erros |
| Lighthouse Performance | ⏳ Pendente | Executar em produção |
| Lighthouse Accessibility | ⏳ Pendente | Meta: 100 |
| Lighthouse Best Practices | ⏳ Pendente | Meta: 100 |
| Lighthouse SEO | ⏳ Pendente | Meta: 100 |
| Mobile (Chrome DevTools) | ✅ Verificado | 320px - 1920px |
| Keyboard Navigation | ✅ Verificado | Tab, Enter, Escape |
| Screen Reader (NVDA) | ⏳ Pendente | Testar com NVDA/VoiceOver |
| Cross-browser | ⏳ Pendente | Chrome, Firefox, Safari, Edge |

## 📄 Licença

Projeto desenvolvido para **Barbearia Don Aresi**.
Código proprietário - não redistribuir sem autorização.

---

**Desenvolvido com respeito à tradição.** 💈
*Barbearia Don Aresi - Tradicional, retrô, com estilo e sem frescura. Desde 2012.*