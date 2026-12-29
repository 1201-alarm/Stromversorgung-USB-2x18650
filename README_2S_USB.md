# 2S-USB-Akkubox – Konstruktionsentwurf V0.1
Stand 29.12.2026 • Projekt Notfallkommunikation

## 1. Vorgesehene Bauteile

| Teil | Referenz | Abmessungen L × B × H |
|---|---|---:|
| Geschlossener 2×18650-Akkuhalter | KUOQIY K029QY01, ASIN B0C713QZRF | 92 × 42 × 22 mm |
| BMS für 2S-Li-Ion | HX-2S-JH20 | 47,5 × 24 × 3,6 mm |
| Konverter 6–40 V → 5 V, max. 3 A gesamt | Eclipzion HJ-412, ASIN B0HPP18GVZ | 49,8 × 35,9 × ca. 12 mm |

Der Konverter hat zwei nebeneinander angeordnete USB-A-Buchsen (1 A / 2 A markiert), einen Schraubklemmeneingang und eine DC-Hohlbuchse als **Eingang**. Letztere ist kein Ladeanschluss für das Akkupaket.

Grundlagen:
- Akkuhalter: https://www.amazon.de/dp/B0C713QZRF – Maße im Produktbild.
- Konverter: https://www.amazon.de/dp/B0HPP18GVZ – Maße und Aufbau aus den bereitgestellten Screenshots.
- BMS: https://www.hestore.eu/de/prod_10046818.html – dokumentierte Modulvariante und Abmessungen.
- Die Lage der drei HJ-412-Befestigungsbohrungen und der USB-A-Buchsen wurde aus dem Maßbild angenähert, nicht am tatsächlichen Modul vermessen.

## 2. Konstruktion

Außenmaß geschlossen: **130 × 114 × 36 mm**, ohne Schraubenköpfe.
Unterschale 33 mm hoch; Deckel 3 mm; Boden 3 mm; Außenwände und Trennwand 2,8 mm.
- Links: Akkuhalter-Aufnahme mit segmentierten Anschlägen und Kabelraum. Der bestehende Deckel des Halters bleibt erhalten.
- Rechts: Elektronikfach mit herausnehmbarem, isolierendem Platinenträger.
- Getrennt herausnehmbare, verschraubte Deckel. Die Elektronik muss beim Akkutausch nicht freigelegt werden.
- Im Elektronikdeckel sind Luftschlitze vorgesehen. Keine Schutzart gegen Wasser oder Staub.
- Eingeschobene Wechsel-Stirnplatte für USB-Ausgang. Im eingebauten Zustand hält der Elektronikdeckel diese in der Führung.
- Drahtdurchführung in der Trennwand und eine kleine optionale Kabelausführung am Ende des Elektronikfachs. Keine Ladebuchse und kein zusätzlicher Schalter fest dimensioniert – Typen und Maße sind noch nicht vorgegeben.
- Der Halter wird durch Anschläge positioniert, aber nicht kraftschlüssig festgeklemmt. Zusätzlich anhand der realen Halterung mechanisch sichern (vorhandene Montagepunkte nachmessen, geeignete nichtleitende Befestigung).

## 3. Druckdateien (Maßeinheit Millimeter)

| Datei | Verwendung |
|---|---|
| 01_Unterschale.stl | Grundkörper inklusive Trennwand und Anschlägen |
| 02_Akkufach_Deckel.stl | Separater Deckel über Akkuhalter |
| 03_Elektronik_Deckel.stl | Deckel mit Lüftung |
| 04_Platinentraeger.stl | Herausnehmbarer Träger für BMS und Konverter |
| 05_USB_Stirnplatte.stl | Vorgesehene Stirnplatte mit zwei USB-A-Fenstern |
| 06_USB_Stirnplatte_breit.stl | Alternative mit gemeinsamem USB-Fenster (Stecker mit breitem Griff) |
| 07_Stirnplatte_unbearbeitet.stl | Reserveplatte ohne Öffnung (für individuelle Anpassung) |
| Gehaeuse_2S_USB.scad | Parametrisches, veränderbares OpenSCAD-Modell |

Es wird **eine** der drei Stirnplatten benötigt. Die erste Variante hat zwei Fenster à 15,8 × 9,2 mm, geschätzter Mittenabstand 17,1 mm. Die gemeinsame Öffnung misst 36 × 9,2 mm. Die tatsächliche Lage der Metallgehäuse und die Steckerpassung müssen vor dem Einsetzen der Akkus am gelieferten Wandler überprüft werden.

Alle STL-Dateien wurden mit OpenSCAD exportiert, einzeln topologisch geprüft und werden in ihrer vorgesehenen Druckorientierung geliefert. Das Modell ist ein Prototyp, kein physisch getestetes Fertigprodukt.

## 4. Druckempfehlung

- PETG als praktikabler Werkstoff für den mechanischen Prototyp. Für einen späteren Dauerbetrieb Werkstoff mit geeigneter Temperaturbeständigkeit/Flammwidrigkeit wählen und dessen Eignung überprüfen.
- Düse 0,4 mm; Schichthöhe 0,2 mm; 4 Außenlinien; mindestens 5 Boden- und Deckschichten; 20–30 % Fülldichte, angepasst an Material und Drucker.
- Unterschale mit Boden nach unten, Deckel und Platinenträger flach, Stirnplatten flach drucken. Im Slicer prüfen, ob eine lokale Stützstruktur benötigt wird; das Modell ist auf weitgehend stützfreien Druck ausgelegt.
- Nicht ohne vorherige Prüfung skalieren: Maßstab 100 %, Einheit mm.
- Erst die kleine Stirnplatte und den Platinenträger als Passprobe drucken. Die Toleranz der Stirnplattenführung beträgt nominal 0,25 mm je Seite; ggf. im OpenSCAD-Modell an den eigenen Drucker anpassen.

## 5. Vorgeschlagene Befestigung

- 8 × M3 × 10 mm (Deckel), die 2,5-mm-Kernbohrungen entsprechend Druckmaß prüfen/behutsam nacharbeiten oder passende Gewinde schneiden; keine überlangen Schrauben.
- 4 × M3 × 6 mm Senkkopfschrauben (Platinenträger); Köpfe bündig.
- 3 × elektrisch isolierende PCB-Befestigungen (z.B. M2,5-Nylon-Schraube, passende Mutter, Unterlegscheibe und nominal 3-mm-Abstandshalter) am HJ-412. Tatsächlicher Lochdurchmesser und Lochabstand sowie Schraubenlänge vor Einsatz messen. Die Langlöcher des Trägers ermöglichen Anpassung in gewissen Grenzen.
- BMS: sichere nichtleitende Befestigung auf Abstandshaltern bzw. geeigneter Isolierauflage. Am Träger sind vier Schlitze für zwei schmale Bänder vorgesehen. Nicht über heiße Bauteile führen und nicht auf Lötstellen/Komponenten drücken.
- Leitungen mit ausreichender Isolation, mechanischer Entlastung und Kantenschutz an Durchführungen. Keine Metallteile oder Schrauben mit Anschluss-, Zell- oder Lötflächen in Berührung bringen.

Montage der Stirnplatte: Platte von oben in die Nut schieben, Konverter auf Träger so positionieren, dass die USB-Buchsen unmittelbar hinter den Öffnungen liegen, USB-Stecker trocken prüfen, dann Deckel montieren. Die Platine erhält damit keine Druckbelastung durch die Stirnplatte.

## 6. Elektrische Voraussetzungen und Grenzen

**Achtung: Die gezeigte KUOQIY-Box besitzt nach Produktbeschreibung nur zwei Anschlussleitungen und einen eingebauten Schalter.** Ein externes 2S-BMS benötigt einen zugänglichen, permanent korrekt angeschlossenen Mittelabgriff zwischen den Zellen und die beiden Paketpole. Die vorhandene interne Verschaltung, Schalterposition und der Schalter-/Leitungsstrom müssen am realen Halter geprüft werden. Der ursprüngliche Schalter ist nicht ohne Prüfung zum Abschalten vor dem BMS geeignet; eine getrennte Abschaltung auf der geschützten Lastseite ist vorzuziehen.

Der mechanische Entwurf stellt keine elektrische Freigabe dar. Vor dem Anschluss gelieferte BMS-Variante (Li-Ion 4,2 V/Zelle, nicht LiFePO4), Anschlussreihenfolge, Polung, Ladeverfahren und Grenzströme anhand der Unterlagen prüfen. Für Arbeiten am Halter Akkus entnehmen. Nur identische, unbeschädigte, geeignete Zellen verwenden; erforderliche Sicherung und Überstromschutz passend zur am schwächsten belastbaren Komponente dimensionieren.
- Ein 2S-Pack hat 7,4 V nominal und 8,4 V voll geladen. Der Wandler ist für mindestens 6 V Eingang angegeben; die 5-V-Regelung kann bei sinkender Akkuspannung deshalb vor dem Abschalten des BMS aussetzen.
- 5 V × 3 A = 15 W Ausgangsleistung. Bei 6 V Eingang kann der Eingangsstrom beispielsweise bei 90 % Wirkungsgrad rund 2,8 A betragen. Das belegt keine Eignung des KUOQIY-Halters für diese Last; der Halterstrom und die Temperaturentwicklung sind zu prüfen. Die 10-A-Angabe des BMS ist nicht die Belastbarkeit des Gesamtaufbaus.
- Das BMS ist kein Ladegerät. Für Laden im 2S-Verbund ist ein geeignetes, strom- und spannungsgeregeltes 8,4-V-Li-Ion-Ladegerät mit geprüfter Ladeverschaltung erforderlich. Nicht den Hohlsteckereingang des Step-down-Konverters zum Laden der Zellen verwenden.
- Keine feuchte, unbeaufsichtigte oder brandgefährdete Umgebung. Gehäuse ist nicht feuerbeständig, nicht nach IP-Schutzart oder für Notfallbetrieb zertifiziert. Vor Verwendung Belastung, korrekte Schutzfunktion und Temperatur bei ungünstigster Betriebslage unter Aufsicht prüfen. Erst ohne eingesetzte Zellen mechanische Pass- und Kurzschlussprüfung vornehmen.

## 7. Änderung mit OpenSCAD

Quellmodell öffnen, Parameter anpassen, bei „part“ den gewünschten Einzelteil auswählen, F6 (Rendern), Datei → Exportieren → STL. Der Modus „assembly“ zeigt eine schematische Innenansicht mit Komponenten-Ersatzkörpern und abgelegten Deckeln. Nicht „assembly“ als Druckdatei exportieren.

Zur Finalisierung nach Wareneingang sind am HJ-412 noch die USB-Gehäusebreite/-höhe und -mittenabstand, die Lage ihrer Stirnflächen zum PCB-Rand, die drei Lochmittelpunkte und der Lochdurchmesser zu prüfen. Ggf. nur Stirnplatte oder Platinenträger nachdrucken.
