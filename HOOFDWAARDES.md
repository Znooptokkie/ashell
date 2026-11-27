# Hoofdwaardes parent-tekening

Alle maten komen van één getal: `rootScale` in `panels/menu/MainMenu.qml`.

## 1. De node (MenuNode)
- Basis: `150` px
- `hexScale = panel.rootScale = 2`
- `width = height = 150 × 2 = 300` px

## 2. De art (ParentArt)
- De `Loader` in MenuNode en `ParentArt` zijn `anchors.fill: parent`: beide **300 × 300** px.
- Berekend in `ParentArt.qml`:
  - `cx = width / 2` = **150** px
  - `cy = height / 2` = **150** px
  - `radius = min(width, height) / 2` = **150** px

## 3. Ringen en bogen

| Element | Straal | Stroke | Hoeken (°) |
|---|---|---|---|
| Dunne ring (`outerCircle`) | `radius - 50` = 100 | 3 | 0–360 |
| Dikke bogen (`outerCircle`) | `radius - 45.5` = 104.5 | 6 | 50–90 en 200–240 |
| Draaiende ring (`spinner`) | `radius - 75` = 75 | 10 | 0–360 |
| Draaiende bogen (`spinner`) | `radius - 85` = 65 | 10 | 0–90, 120–210, 240–330 |

De `spinner` draait continu: 360° in 60 seconden.

## Let op
- De offsets (50, 45.5, 75, 85) zijn vaste pixels en schalen niet mee met `rootScale`. Bij `rootScale = 1` (radius 75) wordt `radius - 85` negatief.
- Hoeken in `PathAngleArc` zijn in graden, 0° op 3 uur. De draairichting van een positieve sweep is niet gecontroleerd.
- De rode testlijnen gebruiken absolute coördinaten (bijv. `x: 280; y: 230`) en zijn niet schaalbaar.
- Lokale coördinaten: `(0,0)` is de linkerbovenhoek van de parent. Het middelpunt op het scherm is `node.x + 150`, `node.y + 150` binnen `menuArea`.

## 4. Positie op het scherm
- `menuArea` = het panel (scherm minus marges: 100 boven/onder, 300 links/rechts).
- Parent gecentreerd: `x = (menuArea.width - 300) / 2`, `y = (menuArea.height - 300) / 2`.
