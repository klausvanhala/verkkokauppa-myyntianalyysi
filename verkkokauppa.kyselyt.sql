-- ================================================
-- Verkkokaupan myyntianalyysi — SQL-kyselyt
-- ================================================

-- Kysymys 1: Tuotekategorioiden kate
SELECT tuotteet.kategoria,
    SUM((tuotteet.myyntihinta - tuotteet.ostohinta) * tilaukset.maara) AS kate
FROM tuotteet
JOIN tilaukset ON tuotteet.id = tilaukset.tuote_id
GROUP BY tuotteet.kategoria
ORDER BY kate DESC;

-- Kysymys 2: Palautusprosentti per asiakassegmentti
SELECT asiakkaat.segmentti,
    COUNT(tilaukset.maara) AS tilauksia_yhteensa,
    SUM(CASE WHEN palautettu = 'kyllä' THEN 1 ELSE 0 END) AS palautuksia
FROM asiakkaat
JOIN tilaukset ON asiakkaat.id = tilaukset.asiakas_id
GROUP BY asiakkaat.segmentti
ORDER BY palautuksia DESC;

-- Kysymys 3: Kampanjoiden myynti
SELECT kampanjat.nimi,
    SUM(maara) AS tilauksia,
    SUM(yksikkohinta * maara * (1 - alennus_prosentti)) AS kokonaismyynti
FROM kampanjat
JOIN tilaukset ON kampanjat.id = tilaukset.kampanja_id
GROUP BY kampanjat.nimi
ORDER BY kokonaismyynti DESC;

-- Kysymys 4: Kuukausittainen myynti
SELECT SUBSTR(paivamaara, 1, 7) AS kuukausi,
    SUM(maara * yksikkohinta * (1 - alennus_prosentti)) AS kuukausimyynti
FROM tilaukset
GROUP BY kuukausi
ORDER BY kuukausi ASC;

-- Kysymys 5: Keskimääräinen tilauksen arvo per segmentti
SELECT asiakkaat.segmentti,
    AVG(maara * yksikkohinta * (1 - alennus_prosentti)) AS keskimaarainen_tilaus
FROM asiakkaat
JOIN tilaukset ON asiakkaat.id = tilaukset.asiakas_id
GROUP BY asiakkaat.segmentti
ORDER BY keskimaarainen_tilaus DESC;