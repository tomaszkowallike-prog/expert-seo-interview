# Expert SEO Interview
1. W Supabase SQL Editor uruchom supabase.sql jeden raz. Nie usuwa istniejących tabel. Jeśli nazwy już istnieją, przerwij i sprawdź konflikt.
2. W Authentication > Users utwórz użytkownika administratora (email i hasło). Polityka pozwala każdemu zalogowanemu użytkownikowi tworzyć i odczytywać własne wywiady, nie cudze. W projekcie współdzielonym nie jest to ścisła lista administratorów; przed produkcją dodaj osobną autoryzację administratorów.
3. Wgraj index.html do katalogu głównego repozytorium. Settings > Pages > main > / (root) > Save.
4. Zaloguj się, wpisz klucz OpenRouter w panelu. Klucz pozostaje w pamięci strony do wylogowania lub odświeżenia. Nie publikuj go w repozytorium.
5. Wygeneruj pytania, popraw je, utwórz link, otwórz go w osobnej przeglądarce i wyślij odpowiedzi. Odśwież listę administratora.
Link klienta jest poufnym tokenem dostępu; nie publikuj go. Odpowiedzi są przesyłane do OpenRouter przy generowaniu artykułu. Nie wpisuj danych wrażliwych. Brak automatycznej analizy Google; wklej materiały konkurencji. Prototyp nie był testowany na żywo z Supabase/OpenRouter. Przed produkcją sprawdź RLS, uprawnienia istniejącego projektu, limity i obsługę danych.
