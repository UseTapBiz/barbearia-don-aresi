/* ==========================================================================
   Barbearia Don Aresi - JavaScript
   Funcionalidades: Mobile Nav, Scroll Effects, Smooth Scroll, Analytics
   ========================================================================== */

(function() {
  'use strict';

  // ==========================================================================
  // Configuração e Estado
  // ==========================================================================
  const state = {
    isNavOpen: false,
    lastScrollY: 0,
    header: null,
    navToggle: null,
    navMenu: null,
    navLinks: [],
    scrollThreshold: 50
  };

  // ==========================================================================
  // Inicialização
  // ==========================================================================
  function init() {
    // Aguarda DOM estar pronto
    if (document.readyState === 'loading') {
      document.addEventListener('DOMContentLoaded', onDOMReady);
    } else {
      onDOMReady();
    }
  }

  function onDOMReady() {
    cacheElements();
    bindEvents();
    initSmoothScroll();
    initScrollEffects();
    initIntersectionObserver();
    initWhatsAppTracking();
    console.log('Barbearia Don Aresi - Site carregado com sucesso');
  }

  // ==========================================================================
  // Cache de Elementos
  // ==========================================================================
  function cacheElements() {
    state.header = document.querySelector('.header');
    state.navToggle = document.querySelector('.nav-toggle');
    state.navMenu = document.querySelector('.nav-menu');
    state.navLinks = document.querySelectorAll('.nav-link, .nav-cta');
  }

  // ==========================================================================
  // Event Listeners
  // ==========================================================================
  function bindEvents() {
    // Mobile Navigation Toggle
    if (state.navToggle && state.navMenu) {
      state.navToggle.addEventListener('click', toggleNav);
      state.navToggle.addEventListener('keydown', handleNavToggleKeydown);
    }

    // Close nav on link click
    state.navLinks.forEach(link => {
      link.addEventListener('click', closeNav);
    });

    // Close nav on escape
    document.addEventListener('keydown', handleEscapeKey);

    // Close nav on outside click
    document.addEventListener('click', handleOutsideClick);

    // Handle resize
    window.addEventListener('resize', handleResize, { passive: true });
  }

  // ==========================================================================
  // Mobile Navigation
  // ==========================================================================
  function toggleNav() {
    state.isNavOpen = !state.isNavOpen;
    state.navToggle.setAttribute('aria-expanded', state.isNavOpen);
    state.navMenu.classList.toggle('open', state.isNavOpen);

    // Previne scroll do body quando menu aberto
    document.body.style.overflow = state.isNavOpen ? 'hidden' : '';

    // Foco no primeiro link quando abre
    if (state.isNavOpen) {
      const firstLink = state.navMenu.querySelector('.nav-link, .nav-cta');
      if (firstLink) {
        setTimeout(() => firstLink.focus(), 100);
      }
    }
  }

  function closeNav() {
    if (state.isNavOpen) {
      state.isNavOpen = false;
      state.navToggle.setAttribute('aria-expanded', 'false');
      state.navMenu.classList.remove('open');
      document.body.style.overflow = '';
      state.navToggle.focus();
    }
  }

  function handleNavToggleKeydown(event) {
    if (event.key === 'Enter' || event.key === ' ') {
      event.preventDefault();
      toggleNav();
    }
  }

  function handleEscapeKey(event) {
    if (event.key === 'Escape' && state.isNavOpen) {
      closeNav();
    }
  }

  function handleOutsideClick(event) {
    if (state.isNavOpen &&
        !state.navMenu.contains(event.target) &&
        !state.navToggle.contains(event.target)) {
      closeNav();
    }
  }

  function handleResize() {
    // Fecha menu se redimensionar para desktop
    if (window.innerWidth > 768 && state.isNavOpen) {
      closeNav();
    }
  }

  // ==========================================================================
  // Smooth Scroll para Anchors
  // ==========================================================================
  function initSmoothScroll() {
    document.querySelectorAll('a[href^="#"]').forEach(anchor => {
      anchor.addEventListener('click', function(event) {
        const targetId = this.getAttribute('href');
        if (targetId === '#') return;

        const target = document.querySelector(targetId);
        if (target) {
          event.preventDefault();
          const headerHeight = state.header?.offsetHeight || 80;
          const targetPosition = target.getBoundingClientRect().top + window.pageYOffset - headerHeight;

          window.scrollTo({
            top: targetPosition,
            behavior: 'smooth'
          });

          // Atualiza URL sem recarregar
          history.pushState(null, '', targetId);

          // Foco para acessibilidade
          target.setAttribute('tabindex', '-1');
          target.focus({ preventScroll: true });
        }
      });
    });
  }

  // ==========================================================================
  // Scroll Effects (Header, Parallax)
  // ==========================================================================
  function initScrollEffects() {
    let ticking = false;

    function onScroll() {
      if (!ticking) {
        requestAnimationFrame(updateScrollEffects);
        ticking = true;
      }
    }

    function updateScrollEffects() {
      const scrollY = window.pageYOffset;

      // Header scrolled state
      if (state.header) {
        if (scrollY > state.scrollThreshold) {
          state.header.classList.add('scrolled');
        } else {
          state.header.classList.remove('scrolled');
        }
      }

      // Hide header on scroll down, show on scroll up (opcional)
      // if (scrollY > state.lastScrollY && scrollY > 200) {
      //   state.header.style.transform = 'translateY(-100%)';
      // } else {
      //   state.header.style.transform = 'translateY(0)';
      // }

      state.lastScrollY = scrollY;
      ticking = false;
    }

    window.addEventListener('scroll', onScroll, { passive: true });
  }

  // ==========================================================================
  // Intersection Observer para Animações
  // ==========================================================================
  function initIntersectionObserver() {
    // Verifica suporte e preferência de motion reduzido
    const prefersReducedMotion = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
    if (prefersReducedMotion) return;

    const observerOptions = {
      root: null,
      rootMargin: '0px 0px -10% 0px',
      threshold: 0.1
    };

    const observer = new IntersectionObserver((entries) => {
      entries.forEach(entry => {
        if (entry.isIntersecting) {
          entry.target.classList.add('is-visible');
          // Para de observar após animar
          observer.unobserve(entry.target);
        }
      });
    }, observerOptions);

    // Elementos para animar
    const animatedElements = document.querySelectorAll(
      '.service-card, .feature-card, .gallery-item, .contact-card, .about-content, .about-image'
    );

    animatedElements.forEach((el, index) => {
      // Adiciona delay escalonado via CSS custom property
      el.style.setProperty('--animation-delay', `${index * 100}ms`);
      observer.observe(el);
    });
  }

  // ==========================================================================
  // WhatsApp Tracking (Analytics)
  // ==========================================================================
  function initWhatsAppTracking() {
    const whatsappLinks = document.querySelectorAll('a[href*="wa.me"], a[href*="whatsapp"]');

    whatsappLinks.forEach(link => {
      link.addEventListener('click', function() {
        // Evento para Google Analytics / GTM
        if (typeof gtag !== 'undefined') {
          gtag('event', 'click_whatsapp', {
            event_category: 'engagement',
            event_label: 'whatsapp_contact',
            value: 1
          });
        }

        // Evento personalizado para outros trackers
        window.dispatchEvent(new CustomEvent('donaresi:whatsapp_click', {
          detail: { source: this.closest('section')?.id || 'unknown' }
        }));

        console.log('WhatsApp click tracked');
      });
    });

    // Tracking para agendamento online
    const bookingLinks = document.querySelectorAll('a[href*="reservio.com"]');
    bookingLinks.forEach(link => {
      link.addEventListener('click', function() {
        if (typeof gtag !== 'undefined') {
          gtag('event', 'click_booking', {
            event_category: 'conversion',
            event_label: 'online_booking',
            value: 1
          });
        }

        window.dispatchEvent(new CustomEvent('donaresi:booking_click', {
          detail: { source: this.closest('section')?.id || 'unknown' }
        }));

        console.log('Booking click tracked');
      });
    });
  }

  // ==========================================================================
  // Utilitários
  // ==========================================================================

  // Debounce
  function debounce(func, wait) {
    let timeout;
    return function executedFunction(...args) {
      const later = () => {
        clearTimeout(timeout);
        func(...args);
      };
      clearTimeout(timeout);
      timeout = setTimeout(later, wait);
    };
  }

  // Throttle
  function throttle(func, limit) {
    let inThrottle;
    return function(...args) {
      if (!inThrottle) {
        func.apply(this, args);
        inThrottle = true;
        setTimeout(() => inThrottle = false, limit);
      }
    };
  }

  // ==========================================================================
  // Inicializa
  // ==========================================================================
  init();

  // ==========================================================================
  // API Pública (para debug/testes)
  // ==========================================================================
  window.DonAresi = {
    closeNav,
    toggleNav,
    state: () => ({ ...state })
  };

})();