SELECT * FROM zamowienia LIMIT 1;
SELECT * FROM klienci LIMIT 1;

-- 1.
SELECT 
    z.id, 
    z.data_zamowienia, 
    z.status, 
    k.imie, 
    k.nazwisko
FROM zamowienia z
INNER JOIN klienci k ON z.klient_id = k.id;

-- 2.
SELECT 
    kat.nazwa AS kategoria, 
    ROUND(AVG(p.cena), 2) AS srednia_cena
FROM kategorie kat
LEFT JOIN produkty p ON p.kategoria_id = kat.id
GROUP BY kat.id, kat.nazwa;

-- 3.
SELECT 
    k.id, 
    k.imie, 
    k.nazwisko, 
    SUM(pz.ilosc * pz.cena_jednostkowa) AS laczna_kwota
FROM klienci k
INNER JOIN zamowienia z ON z.klient_id = k.id
INNER JOIN pozycje_zamowien pz ON pz.zamowienie_id = z.id
GROUP BY k.id, k.imie, k.nazwisko
ORDER BY laczna_kwota DESC
LIMIT 5;

-- 4.
SELECT 
    kat.nazwa AS kategoria, 
    COUNT(p.id) AS liczba_produktow
FROM kategorie kat
INNER JOIN produkty p ON p.kategoria_id = kat.id
GROUP BY kat.id, kat.nazwa
HAVING COUNT(p.id) > 5;

-- 5.
SELECT 
    p.id, 
    p.nazwa
FROM produkty p
LEFT JOIN pozycje_zamowien pz ON pz.produkt_id = p.id
WHERE pz.id IS NULL;

-- 6.
SELECT 
    status, 
    COUNT(*) AS liczba_zamowien
FROM zamowienia
GROUP BY status;

-- 7.
SELECT 
    pr.id, 
    pr.imie, 
    pr.nazwisko, 
    COUNT(z.id) AS obsluzone_zamowienia
FROM pracownicy pr
INNER JOIN zamowienia z ON z.pracownik_id = pr.id
GROUP BY pr.id, pr.imie, pr.nazwisko
ORDER BY obsluzone_zamowienia DESC
LIMIT 1;

-- 8.
SELECT 
    k.id, 
    k.imie, 
    k.nazwisko, 
    COUNT(z.id) AS liczba_zamowien
FROM klienci k
LEFT JOIN zamowienia z ON z.klient_id = k.id
GROUP BY k.id, k.imie, k.nazwisko
ORDER BY liczba_zamowien DESC;

-- 9.
SELECT 
    kat.nazwa AS kategoria, 
    SUM(pz.ilosc * pz.cena_jednostkowa) AS wartosc_sprzedazy
FROM pozycje_zamowien pz
INNER JOIN produkty p ON pz.produkt_id = p.id
INNER JOIN kategorie kat ON p.kategoria_id = kat.id
GROUP BY kat.id, kat.nazwa
ORDER BY wartosc_sprzedazy DESC
LIMIT 5;

-- 10.
SELECT 
    p1.id, 
    p1.nazwa, 
    p1.cena, 
    p1.kategoria_id
FROM produkty p1
WHERE p1.cena > (
    SELECT AVG(p2.cena)
    FROM produkty p2
    WHERE p2.kategoria_id = p1.kategoria_id
);

-- 11.
SELECT 
    k.id, 
    k.imie, 
    k.nazwisko
FROM klienci k
LEFT JOIN zamowienia z ON z.klient_id = k.id
WHERE z.id IS NULL;

-- 12.
SELECT 
    kat.nazwa AS kategoria, 
    SUM(pz.ilosc) AS sprzedane_sztuki
FROM pozycje_zamowien pz
INNER JOIN produkty p ON pz.produkt_id = p.id
INNER JOIN kategorie kat ON p.kategoria_id = kat.id
GROUP BY kat.id, kat.nazwa
ORDER BY sprzedane_sztuki DESC;

-- 13.
SELECT 
    pr.id, 
    pr.imie, 
    pr.nazwisko, 
    COUNT(z.id) AS liczba_zamowien
FROM pracownicy pr
LEFT JOIN zamowienia z ON z.pracownik_id = pr.id
GROUP BY pr.id, pr.imie, pr.nazwisko
HAVING COUNT(z.id) < (
    SELECT AVG(liczba)
    FROM (
        SELECT COUNT(z2.id) AS liczba
        FROM pracownicy pr2
        LEFT JOIN zamowienia z2 ON z2.pracownik_id = pr2.id
        GROUP BY pr2.id
    ) AS statystyki_pracownikow
);

-- 14. 
SELECT 
    p.id, 
    p.nazwa, 
    COUNT(pz.id) AS liczba_wystapien
FROM produkty p
INNER JOIN pozycje_zamowien pz ON pz.produkt_id = p.id
GROUP BY p.id, p.nazwa
ORDER BY liczba_wystapien DESC
LIMIT 3;