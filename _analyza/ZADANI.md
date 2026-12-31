# Anotace motivů a narativu písní budovatel.cz

Výsledek patří do front matter písně hned za `zeme:` jako pole `motivy`, `hlavni_motiv`, `mluvci`, `vyzva`, `cas`,
`nepritel` (vynech, je-li prázdné), `vzory` (jen oslavované osoby a vzory, ne nepřátelé; vynech, je-li prázdné) a `obraz`;
víceslovné hodnoty s podtržítkem (`valecni_stvaci`, `cari_a_slechta`). Vstup pro hromadnou anotaci dá `python3 _analyza/texty.py`,
souhrny `python3 _analyza/motivy.py`. Níže původní zadání hromadné anotace (výstup JSONL se pak převádí do front matter).

Vstup: JSONL, jeden řádek = píseň {id, title, obdobi, zeme, text}. Text je hlavní (český, výjimečně slovenský nebo jen originální) text písně.
Přečti KAŽDOU píseň celou (ne jen začátek) a zapiš za ni do výstupního JSONL jeden řádek:

{"id": "...", "motivy": [...], "hlavni": "...", "mluvci": "...", "vyzva": true/false, "cas": [...], "nepritel": [...], "vudci": [...], "obraz": "..."}

- `motivy` – všechny motivy, které v textu skutečně zaznějí (aspoň celý verš), jen z tohoto seznamu:
  prace (práce, stavba, budování, úderníci, plán, pětiletka), prumysl (továrna, důl, huť, stroje, elektrárna), vesnice (pole, žně, družstvo, traktor, kolektivizace),
  armada (vojsko, stráž, hranice, obrana), boj (válka, odboj, partyzáni, revoluční boj, barikády), mir (mír, boj za mír, proti válce),
  vudce (oslava konkrétního vůdce), strana (komunistická strana, KSČ, VKS…), sssr (Sovětský svaz, Moskva, přátelství s ním, Rudá armáda jako osvoboditel),
  solidarita (internacionalismus, bratrství národů, dělníci světa), mladez (mládež, svazáci, mladí), deti (děti, pionýři, škola),
  revoluce (Říjen, Únor 1948, Komuna, husité a jiná historická revoluční tradice), vlast (vlast, rodná země, krajina, republika), priroda (příroda, jaro, slunce jako obraz, ne jen metafora v jednom slově),
  laska (milostný motiv), zena (žena jako pracovnice, matka, hrdinka), svatek (1. máj, výročí, oslava, festival), budoucnost (zítřek, šťastná budoucnost, komunismus jako cíl),
  bida (minulost bídy, útlaku, pánů), obet (smrt, padlí, oběť, památka mrtvých), radost (zpěv, veselí, tanec, píseň o písni), nepritel (výslovně jmenovaný nepřítel).
- `hlavni` – jediný nejdůležitější motiv z téhož seznamu.
- `mluvci` – kdo píseň „mluví“: "my" (kolektivní my), "ja" (lyrický subjekt já), "treti_osoba" (vypráví o někom ve 3. osobě, mluvčí sám nevystupuje), "dialog", "smiseny".
- `vyzva` – true, pokud píseň vyzývá rozkazovacím způsobem (pojďte, vstaňte, vpřed, budujte…) aspoň v jednom verši refrénu nebo opakovaně.
- `cas` – které časové roviny text obsahuje: "minulost" (zlá minulost, útlak, válka za námi), "pritomnost" (teď budujeme/bojujeme), "budoucnost" (zítřek, co bude).
- `nepritel` – kdo je nepřítel, krátká obecná označení: "fasiste", "imperialiste", "kapitaliste" (páni, buržoazie, vykořisťovatelé), "valecni stvaci", "kulaci", "zradci" (titovci, škůdci, sabotéři), "kolonialiste", "cari a slechta", "okupanti" (jiní), jinak prázdný seznam.
- `vudci` – jména osob, které píseň oslavuje nebo jmenuje jako vzor (Stalin, Gottwald, Lenin, Mao, Kim Ir-sen, Tito, Čapajev, Fučík…), příjmením.
- `obraz` – jedna krátká věta vlastními slovy (max. 15 slov), co se v písni děje nebo jaký je ústřední obraz. NECITUJ verše.

Pravidla: hodnoť text, ne název ani zemi. Jen to, co v textu opravdu je. Žádný komentář navíc, výstup přesně jeden platný JSON objekt na řádek pro každé vstupní id (kontrola: počet řádků výstupu = vstupu). Ověř nakonec skriptem (python3), že každý řádek je platný JSON, id odpovídají a hodnoty motivů jsou ze seznamu.
