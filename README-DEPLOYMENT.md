# Wdrożenie na Netlify - Instrukcja

## Przygotowanie projektu

### 1. Konfiguracja TinaCMS

1. Zarejestruj się na [TinaCMS Cloud](https://app.tina.io/)
2. Utwórz nowy projekt
3. Skopiuj `Client ID` i `Token` z panelu TinaCMS
4. Utwórz plik `.env.local` w katalogu głównym:

```env
NEXT_PUBLIC_TINA_CLIENT_ID=your-client-id-here
NEXT_PUBLIC_TINA_BRANCH=main
TINA_TOKEN=your-token-here
```

### 2. Konfiguracja Netlify

#### Opcja A: Wdrożenie przez Git (Zalecane)

1. Wypchnij kod do repozytorium GitHub/GitLab
2. W Netlify:
   - Kliknij "New site from Git"
   - Wybierz swoje repozytorium
   - Ustaw:
     - Build command: `npm run build-static`
     - Publish directory: `out`
     - Node version: `18`

#### Opcja B: Wdrożenie przez drag & drop

1. Uruchom lokalnie:
```bash
npm install
npm run build-static
```

2. Przeciągnij folder `out` do Netlify

### 3. Zmienne środowiskowe w Netlify

W panelu Netlify → Site settings → Environment variables dodaj:

- `NEXT_PUBLIC_TINA_CLIENT_ID` = twój Client ID
- `NEXT_PUBLIC_TINA_BRANCH` = `main`
- `TINA_TOKEN` = twój Token

### 4. Konfiguracja domeny

1. W Netlify → Domain settings
2. Dodaj swoją domenę
3. Skonfiguruj DNS zgodnie z instrukcjami Netlify

## Dostęp do panelu administracyjnego

Po wdrożeniu:
- Strona główna: `https://twoja-domena.com`
- Panel admin: `https://twoja-domena.com/admin`

## Rozwój lokalny

```bash
# Instalacja zależności
npm install

# Uruchomienie w trybie deweloperskim
npm run dev

# Budowanie statycznej wersji
npm run build-static
```

## Struktura plików

```
moja-strona/
├── netlify.toml          # Konfiguracja Netlify
├── _redirects            # Przekierowania dla SPA
├── public/admin/         # Panel administracyjny
├── content/              # Treści TinaCMS
├── tina/                 # Konfiguracja TinaCMS
└── out/                  # Zbudowana strona (po npm run build-static)
```

## Rozwiązywanie problemów

### Problem: TinaCMS nie ładuje się
- Sprawdź czy zmienne środowiskowe są poprawnie ustawione
- Upewnij się, że `TINA_TOKEN` ma odpowiednie uprawnienia

### Problem: Strona nie wyświetla się poprawnie
- Sprawdź czy `_redirects` jest w katalogu głównym
- Upewnij się, że `output: 'export'` jest w `next.config.ts`

### Problem: Obrazy się nie ładują
- Sprawdź konfigurację `images.unoptimized: true` w `next.config.ts`
- Upewnij się, że obrazy są w folderze `public/`

## Wsparcie

- [Dokumentacja TinaCMS](https://tina.io/docs/)
- [Dokumentacja Netlify](https://docs.netlify.com/)
- [Dokumentacja Next.js](https://nextjs.org/docs)
