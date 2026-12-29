# Stromversorgung-USB-2x18650
Stromversorgung für USB-Geräte aus zwei 18650 Akku-Zellen.
3D-Druckgehäuse für einen 2S-Akku mit 2x18650 Akku in Batteriehalter "KUOQIY K029QY01" mit USB-Wandler "Eclipzion DC-DC Step Down Wandler mit zwei USB-A-Ausgängen" und BMS "HX-2S-JH20 B0GY5VXMYC"

## Varianten und Downloads

| Version | Ausführung | Download |
|---|---|---|
| v0.1 | Gehäuse mit Schraubdeckel | [Release v0.1](https://github.com/1201-alarm/2S-USB-Gehaeuse/releases/tag/v0.1) |
| v0.2 | Gehäuse mit Klemmdeckel ohne Schrauben | [Release v0.2](https://github.com/1201-alarm/2S-USB-Gehaeuse/releases/tag/v0.2) |

Die Dateien einer Version können auf der jeweiligen Release-Seite unter „Assets“ über „Source code (zip)“ heruntergeladen werden.

Der Branch `main` enthält den aktuellen Entwicklungsstand. Die Releases kennzeichnen die gespeicherten Versionsstände.

## Vorschaubilder – V0.2 mit Klemmdeckel

### Geschlossenes Gehäuse

![Geschlossenes Gehäuse mit Klemmdeckeln](Vorschau_V02_geschlossen.png)

### Rastzungen der Klemmdeckel

![Detailansicht der Rastzungen](Vorschau_V02_Rastzungen.png)

## Vorgesehene Komponenten

- Zwei 18650-Akkuzellen in 2S-Konfiguration
- Batteriehalter KUOQY K029QY01
- 2S-BMS HX-2S-JH20, Artikelkennung B0GY5VXMYC
- Eclipzion DC-DC-Step-down-Wandler mit zwei USB-A-Ausgängen

Vor dem Druck die Abmessungen der tatsächlich verwendeten Komponenten mit den Konstruktionsdaten vergleichen.

## Hinweise zum 3D-Druck

Die Druckeinstellungen müssen an Drucker, Material und Bauteil angepasst werden. Verbindlich erprobte Druckparameter sind hier noch nicht dokumentiert.

Besonders bei der Klemmdeckel-Version beeinflussen Material und Maßhaltigkeit den Sitz der Deckel. Die Passung deshalb vor dem endgültigen Zusammenbau prüfen. Rastzungen beim Einsetzen nicht überdehnen.

## Montage

1. Druckteile auf Maßhaltigkeit prüfen und störende Druckreste entfernen.
2. Komponenten zunächst ohne eingesetzte Akkuzellen probeweise einpassen.
3. Elektrische Anschlüsse und Leitungen gegen Kurzschluss sichern.
4. Vor dem Schließen prüfen, dass keine Leitungen eingeklemmt werden.
5. Deckel entsprechend der gewählten Variante verschrauben oder einklemmen.

## Elektrische Hinweise

Das gedruckte Gehäuse übernimmt keine elektrische Schutzfunktion. Für den 2S-Akku sind eine geeignete Schutzbeschaltung und ein zur Akkukonfiguration passendes Ladeverfahren erforderlich.

Ein BMS ersetzt kein Ladegerät. Aus der Verwendung eines Step-down-Wandlers folgt keine Ladefunktion über die USB-Ausgänge.
