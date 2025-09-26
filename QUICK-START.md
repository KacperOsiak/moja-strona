# 🚀 Szybki Start - Wdrożenie na Netlify

## Krok 1: Konfiguracja TinaCMS

1. **Zarejestruj się na [TinaCMS Cloud](https://app.tina.io/)**
2. **Utwórz nowy projekt**
3. **Skopiuj dane z panelu:**
   - Client ID
   - Token

## Krok 2: Konfiguracja lokalna

1. **Utwórz plik `.env.local`:**
```env
NEXT_PUBLIC_TINA_CLIENT_ID=twoj-client-id
NEXT_PUBLIC_TINA_BRANCH=main
TINA_TOKEN=twoj-token
```

2. **Zainstaluj zależności:**
```bash
npm install
```

3. **Przetestuj lokalnie:**
```bash
npm run dev
```

## Krok 3: Wdrożenie na Netlify

### Opcja A: Przez Git (Zalecane)

1. **Wypchnij kod do GitHub/GitLab**
2. **W Netlify:**
   - New site from Git
   - Wybierz repozytorium
   - Build command: `npm run build-static`
   - Publish directory: `out`
   - Node version: `18`

### Opcja B: Drag & Drop

1. **Zbuduj projekt:**
```bash
npm run build-static
```

2. **Przeciągnij folder `out` do Netlify**

## Krok 4: Zmienne środowiskowe w Netlify

W Netlify → Site settings → Environment variables:

- `NEXT_PUBLIC_TINA_CLIENT_ID` = twój Client ID
- `NEXT_PUBLIC_TINA_BRANCH` = `main`
- `TINA_TOKEN` = twój Token

## Krok 5: Dostęp do panelu

- **Strona:** `https://twoja-domena.com`
- **Panel admin:** `https://twoja-domena.com/admin`

## 🔧 Rozwiązywanie problemów

### TinaCMS nie ładuje się
- Sprawdź zmienne środowiskowe
- Upewnij się, że token ma odpowiednie uprawnienia

### Strona nie wyświetla się
- Sprawdź czy `_redirects` jest w katalogu głównym
- Upewnij się, że `output: 'export'` jest w `next.config.ts`

## 📁 Ważne pliki

- `netlify.toml` - konfiguracja Netlify
- `_redirects` - przekierowania dla SPA
- `public/admin/index.html` - panel administracyjny
- `out/` - zbudowana strona (po `npm run build-static`)

## 🆘 Wsparcie

- [Dokumentacja TinaCMS](https://tina.io/docs/)
- [Dokumentacja Netlify](https://docs.netlify.com/)
- [Dokumentacja Next.js](https://nextjs.org/docs)
