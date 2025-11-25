# Bazy_danych_L2_Database

Opis projektu – Bazy danych (L2 Database)
1. Cel projektu

Celem projektu było zaprojektowanie i utworzenie relacyjnej bazy danych zgodnie z założeniami zadania laboratoryjnego L2 – Database. Projekt miał na celu:

modelowanie danych,

tworzenie struktury tabel,

definiowanie relacji,

zastosowanie kluczy głównych i obcych,

wykonanie zapytań SQL zgodnych z wymaganiami ćwiczenia.

2. Zakres projektu

W ramach projektu wykonano:

Analizę wymagań systemu i danych.

Stworzenie modelu ERD (Entity Relationship Diagram).

Zaprojektowanie tabel w oparciu o zasady normalizacji.

Implementację struktury bazy danych w SQL.

Dodanie przykładowych danych (INSERT).

Przygotowanie zapytań SELECT, UPDATE, DELETE oraz JOIN.

3. Model danych (ERD)

W projekcie wyróżniono główne encje (przykład — możesz podać swoje, а ja заменю):

Użytkownik (User)

Zamówienie (Order)

Produkt (Product)

Kategoria (Category)

Relacje:

1:N między Użytkownik → Zamówienie

N:M między Zamówienie → Produkt poprzez tabelę pośrednią

1:N między Kategoria → Produkt

4. Struktura bazy danych

Dla każdej tabeli zdefiniowano:

klucz główny (PRIMARY KEY),

klucze obce (FOREIGN KEY),

typy danych zgodne z założeniami (INT, VARCHAR, DATE, DECIMAL itd.),

ograniczenia (NOT NULL, UNIQUE),

indeksy (jeżeli wymagane).
