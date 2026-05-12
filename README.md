# Verkkokaupan myyntianalyysi

SQL-portfolioprojekti | SQLite · DB Browser for SQLite · VS Code

## Projektin kuvaus

Tässä projektissa analysoidaan kuvitteellisen verkkokaupan myyntidataa SQL-kyselyillä.
Projekti sisältää asiakassegmentointia, kampanja-analyysiä ja sesonkivaihtelun tunnistamista.

## Tietomalli

Tähtimalli (star schema) — 1 faktataulukko, 3 dimensiotaulukkoa

- `tilaukset` — faktataulukko (myyntitapahtumat, alennukset, palautukset)
- `asiakkaat` — asiakasdata ja segmentointi (uusi/kanta/vip)
- `tuotteet` — tuotteiden tiedot ja katteet
- `kampanjat` — kampanjatyypit ja alennukset

## Analyysikysymykset ja löydökset

- ✅ Tuotekategorioiden kate → Elektroniikka 2 280 €, Huonekalut 1 539 €, Kodinkoneet 332 €
- ✅ Palautusprosentti per segmentti → VIP 0%, Kanta 20%, Uudet 25%
- ✅ Kampanjoiden myynti → Black Friday tuottaa eniten per tilaus (302 €)
- ✅ Kuukausittainen myynti → Lokakuu huippu (1 243 €), toukokuu heikoin (247 €)
- ✅ Keskimääräinen tilaus per segmentti → VIP 308 €, Uudet 287 €, Kanta 282 €

## Työkalut

- SQLite
- DB Browser for SQLite
- VS Code

## Tekijä

Klaus Vanhala — kokemusta CRM:stä, asiakaskokemuksesta ja prosessikehityksestä.
Laajennan osaamistani data-analytiikkaan ja BI:hin.
[LinkedIn](https://www.linkedin.com/in/klausvanhala/)
