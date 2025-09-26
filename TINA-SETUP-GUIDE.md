# 🔧 Przewodnik konfiguracji TinaCMS Cloud

## Krok 1: Połączenie z Git

1. **W TinaCMS Cloud kliknij "Connect to Git"**
2. **Wybierz GitHub lub GitLab**
3. **Autoryzuj dostęp do swojego repozytorium**
4. **Wybierz repozytorium z projektem**

## Krok 2: Konfiguracja projektu

1. **Nazwa projektu:** `moja-strona` (lub dowolna)
2. **Branch:** `main` (lub `master`)
3. **Base path:** zostaw puste (lub `/` jeśli potrzebne)

## Krok 3: Znalezienie Client ID i Token

### Client ID
- Po utworzeniu projektu przejdź do **Project Settings**
- W sekcji **API** znajdziesz **Client ID**
- Skopiuj ten identyfikator

### Token
- W **Project Settings** → **API** → **Generate Token**
- Kliknij **Generate New Token**
- Skopiuj wygenerowany token (zapisz go, bo nie będzie widoczny ponownie!)

## Krok 4: Konfiguracja lokalna

Utwórz plik `.env.local` w katalogu głównym:

```env
NEXT_PUBLIC_TINA_CLIENT_ID=twoj-client-id-tutaj
NEXT_PUBLIC_TINA_BRANCH=main
TINA_TOKEN=twoj-token-tutaj
```

## Krok 5: Test lokalny

```bash
npm install
npm run dev
```

Otwórz `http://localhost:3000/admin` - powinien załadować się panel TinaCMS.

## Krok 6: Wdrożenie na Netlify

1. **Wypchnij kod do Git** (jeśli jeszcze nie)
2. **W Netlify:**
   - New site from Git
   - Wybierz repozytorium
   - Build command: `npm run build-static`
   - Publish directory: `out`

3. **Dodaj zmienne środowiskowe w Netlify:**
   - `NEXT_PUBLIC_TINA_CLIENT_ID` = twój Client ID
   - `NEXT_PUBLIC_TINA_BRANCH` = `main`
   - `TINA_TOKEN` = twój Token

## 🔍 Gdzie znaleźć Client ID?

Jeśli nie widzisz Client ID:

1. **Sprawdź czy projekt jest w pełni skonfigurowany**
2. **Przejdź do Project Settings** (ikona koła zębatego)
3. **Sekcja "API" lub "Configuration"**
4. **Szukaj "Client ID" lub "App ID"**

## ⚠️ Ważne uwagi

- **Token jest jednorazowy** - zapisz go od razu!
- **Client ID** jest publiczny (może być w kodzie)
- **Token** jest prywatny (tylko w zmiennych środowiskowych)
- **Branch** musi odpowiadać głównej gałęzi w Git

## 🆘 Jeśli nadal nie działa

1. **Sprawdź czy repozytorium jest publiczne** (lub masz odpowiednie uprawnienia)
2. **Upewnij się, że TinaCMS ma dostęp do repozytorium**
3. **Sprawdź czy branch nazywa się `main` lub `master`**
4. **Spróbuj wygenerować nowy token**

## 📞 Wsparcie

- [Dokumentacja TinaCMS](https://tina.io/docs/)
- [TinaCMS Discord](https://discord.gg/zumN63Ybpf)
- [GitHub Issues](https://github.com/tinacms/tinacms/issues)
