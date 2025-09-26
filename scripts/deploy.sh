#!/bin/bash

# Skrypt do wdrożenia na Netlify
echo "🚀 Rozpoczynam wdrożenie na Netlify..."

# Sprawdź czy jesteś w odpowiednim katalogu
if [ ! -f "package.json" ]; then
    echo "❌ Błąd: Uruchom skrypt z katalogu głównego projektu"
    exit 1
fi

# Instaluj zależności
echo "📦 Instaluję zależności..."
npm install

# Sprawdź czy istnieją zmienne środowiskowe
if [ -z "$NEXT_PUBLIC_TINA_CLIENT_ID" ] || [ -z "$TINA_TOKEN" ]; then
    echo "⚠️  Ostrzeżenie: Zmienne środowiskowe TinaCMS nie są ustawione"
    echo "   Upewnij się, że masz plik .env.local z odpowiednimi wartościami"
fi

# Buduj statyczną wersję
echo "🔨 Buduję statyczną wersję strony..."
npm run build-static

# Sprawdź czy build się powiódł
if [ $? -eq 0 ]; then
    echo "✅ Build zakończony pomyślnie!"
    echo "📁 Zbudowana strona znajduje się w folderze 'out'"
    echo ""
    echo "🌐 Aby wdrożyć na Netlify:"
    echo "   1. Przeciągnij folder 'out' do Netlify"
    echo "   2. Lub połącz z Git i ustaw build command: npm run build-static"
    echo ""
    echo "🔧 Pamiętaj o ustawieniu zmiennych środowiskowych w Netlify:"
    echo "   - NEXT_PUBLIC_TINA_CLIENT_ID"
    echo "   - NEXT_PUBLIC_TINA_BRANCH (main)"
    echo "   - TINA_TOKEN"
else
    echo "❌ Błąd podczas budowania!"
    exit 1
fi
