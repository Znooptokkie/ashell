# Tutorial: QML-basis en het tekenen van de parent

Deze tutorial legt uit hoe de Quickshell-config is opgebouwd, wat de basis van QML is,
en hoe je de parent-vector (`components/ParentArt.qml`) tekent en animeert.

---

## 1. Overzicht van de projectstructuur

```
ashell/
├── shell.qml                 # Startpunt: laadt alle widgets en panels
├── config/
│   ├── Theme.qml             # Singleton: kleuren, fonts, maten (leest het actieve thema)
│   └── themes/AzureGlow.qml  # Een thema: alleen kleurwaarden en fonts
├── components/
│   ├── MenuNode.qml          # Een hexagon (parent of child), met slepen en klikken
│   ├── MenuNodeConnection.qml# Een rechte lijn tussen twee punten
│   └── ParentArt.qml         # JOUW tekening voor de parent
├── panels/menu/
│   └── MainMenu.qml          # Het menu zelf: plaatst parent, games en lijnen
└── widgets/                  # Losse widgets (network, system, cooling)
```

Start/herlaad de shell met `quickshell -c ashell`. Na een wijziging in een bestand
laad je de config opnieuw met:

```bash
touch ~/.config/quickshell/ashell/shell.qml
qs log -c ashell | tail -20     # hier zie je fouten en waarschuwingen
```

---

## 2. De basis van QML

QML is een declaratieve taal: je beschrijft **wat** er op het scherm staat en
**hoe het zich gedraagt**, en de engine zorgt voor de rest.

### 2.1 Objecten en eigenschappen

Een QML-bestand beschrijft één object (het type staat bovenaan).
Tussen accolades zet je eigenschappen:

```qml
import QtQuick

Rectangle {
    width: 200
    height: 100
    color: "steelblue"
    radius: 8
}
```

Elk object heeft eigenschappen als `x`, `y`, `width`, `height`, `opacity`,
`visible`, `color` en `rotation`.

### 2.2 Ids

Met `id:` geef je een object een naam die je overal in het bestand kunt gebruiken:

```qml
Rectangle {
    id: doos
    width: 200
    height: 100
}

Text {
    text: "Breedte: " + doos.width
}
```

### 2.3 Bindings

Een eigenschap die je met een expressie zet, wordt **automatisch bijgewerkt**
wanneer de waarden waar hij van afhangt veranderen. Dat heet een binding:

```qml
Item {
    id: ouder
    width: 400

    Rectangle {
        width: ouder.width / 2   // verandert mee als ouder.width verandert
        height: 50
    }
}
```

Let op: als je een eigenschap daarna met `=` in JavaScript overschrijft
(bijvoorbeeld bij slepen), **verbreekt** dat de binding.

### 2.4 Ouders, kinderen en positionering

Elk item zit in een ouder. Positie (`x`, `y`) is altijd relatief aan die ouder.
Je kunt ook met **anchors** positioneren:

```qml
Rectangle {
    anchors.fill: parent          // vult de ouder helemaal
}

Text {
    anchors.centerIn: parent      // midden in de ouder
}
```

`Item` is een onzichtbare container: handig om andere items te groeperen.

### 2.5 Signalen en handlers

Objecten sturen **signalen** uit (zoals een klik). Je reageert daarop met een `on...`-handler:

```qml
MouseArea {
    anchors.fill: parent
    onClicked: console.log("geklikt")
}
```

Elke eigenschap `x` heeft ook een signaal `xChanged`, dus `onXChanged: ...` werkt ook.

### 2.6 Functies en JavaScript

Je kunt functies in een object zetten, met gewone JavaScript-syntaxis:

```qml
Item {
    function verdubbel(getal) {
        return getal * 2
    }
    Component.onCompleted: console.log(verdubbel(21))
}
```

### 2.7 Imports en paden

```qml
import QtQuick               // Basis: Rectangle, Text, Item, MouseArea, animaties
import QtQuick.Shapes        // Vectoren: Shape, ShapePath, PathLine, PathAngleArc
import Quickshell            // Quickshell-specifiek: PanelWindow, ShellRoot
import "../config" as Config // Eigen map, met een naam (Config.Theme)
```

Een eigen bestand gebruik je met zijn bestandsnaam als type, bijvoorbeeld `MenuNode {}`.
Bestanden in dezelfde map zijn direct beschikbaar; andere mappen importeer je met een pad.

### 2.8 Herhalen met Repeater

`Repeater` maakt voor elk item in een lijst een kopie aan. De huidige waarde is
`modelData` (bij een array) of `index` (de volgorde):

```qml
Repeater {
    model: ["Game 1", "Game 2", "Game 3"]

    Text {
        y: index * 30
        text: modelData
    }
}
```

### 2.9 Animaties

Animaties veranderen een eigenschap in de tijd:

```qml
Rectangle {
    id: blokje
    width: 50; height: 50
    color: "red"

    NumberAnimation on x {
        from: 0; to: 300
        duration: 500
        easing.type: Easing.OutCubic
        loops: Animation.Infinite
    }
}
```

- `NumberAnimation`: verandert een getal (`x`, `opacity`, `rotation`, ...).
- `ParallelAnimation`: meerdere animaties tegelijk.
- `SequentialAnimation`: één na de andere.
- `Behavior on x { NumberAnimation {} }`: animeert **elke** wijziging van `x` automatisch.
- `easing.type`: de vorm van de beweging (`Easing.Linear`, `OutCubic`, `InOutQuad`, ...).

---

## 3. Vectoren tekenen met `Shape`

Vectoren tekenen in QML gaat met `Shape`, een container, en `ShapePath`, de lijn of vorm.
Het pad bestaat uit segmenten:

| Segment            | Betekenis                                              |
|--------------------|--------------------------------------------------------|
| `PathLine`         | rechte lijn naar `x, y`                                |
| `PathArc`          | boog naar `x, y` met een straal (`radiusX`, `radiusY`) |
| `PathAngleArc`     | boog rond een middelpunt, met hoeken in graden         |
| `PathCubic`        | Bézier-curve met twee controlepunten                   |
| `PathQuad`         | Bézier-curve met één controlepunt                      |
| `PathSvg`          | een volledig SVG-pad als tekst                         |

Voorbeeld: een cirkel met een gekleurde rand:

```qml
import QtQuick
import QtQuick.Shapes

Shape {
    width: 150
    height: 150

    ShapePath {
        strokeColor: "#00aaff"
        strokeWidth: 2
        fillColor: "transparent"

        PathAngleArc {
            centerX: 75
            centerY: 75
            radiusX: 70
            radiusY: 70
            startAngle: 0
            sweepAngle: 360
        }
    }
}
```

Belangrijke eigenschappen van `ShapePath`:
- `strokeColor`, `strokeWidth`: de lijn.
- `fillColor`: de vulling (`"transparent"` voor geen vulling).
- `capStyle`: `ShapePath.RoundCap`, `ShapePath.FlatCap` of `ShapePath.SquareCap`.
- `joinStyle`: `ShapePath.RoundJoin`, `ShapePath.MiterJoin` of `ShapePath.BevelJoin`.
- `startX`, `startY`: waar het pad begint.

Hoeken bij `PathAngleArc` zijn in **graden**. 0° is rechts (3 uur), en het gaat met de klok mee.

### 3.1 SVG importeren

Teken je iets in Inkscape of Figma? Exporteer het als SVG, open het in een teksteditor,
en kopieer het `d="..."`-attribuut van het pad:

```qml
ShapePath {
    strokeColor: "#00aaff"
    fillColor: "transparent"
    PathSvg {
        path: "M 75 5 A 70 70 0 1 1 74.9 5 Z"   // plak hier jouw pad
    }
}
```

Let op: SVG-coördinaten moeten passen bij de grootte van je `Shape`. Schaal ze
eventueel met `scale:` op de `Shape`.

### 3.2 Transformaties en de hele vorm draaien

Elk item heeft `rotation`, `scale`, `opacity` en `transformOrigin`:

```qml
Shape {
    width: 150; height: 150
    rotation: 45
    transformOrigin: Item.Center   // draaipunt: het midden
}
```

---

## 4. De parent tekenen: `components/ParentArt.qml`

`ParentArt.qml` is een gewoon QML-bestand. `MenuNode` laadt het in via de eigenschap `art` (in `MainMenu.qml`: `art: Component { ParentArt {} }`)
en vult het hele hexagon-vlak. Het bestand heeft nu:

- een `accent`-kleur uit het thema (`Config.Theme.primary`),
- `cx`, `cy` (het midden) en `radius` (de straal),
- een `Rectangle` als zachte gloed,
- een vaste buitenring (`PathAngleArc` met 360°),
- een `Item` `spinner` dat met `NumberAnimation on rotation` continu draait en
  een boog van 70° bevat.

### 4.1 Werkwijze

1. Open `components/ParentArt.qml`.
2. Pas een waarde aan (bijvoorbeeld `sweepAngle: 70` naar `110`) en sla op.
3. Laad de config opnieuw en kijk naar het resultaat.
4. Herhaal.

### 4.2 Ideeën om mee te experimenteren

- **Meerdere ringen:** kopieer de `Shape` met een andere `radiusX` en andere `strokeWidth`.
- **Tegengesteld draaiende ring:** zet `to: -360` in de animatie van een tweede `spinner`.
- **Segmenten:** maak meerdere `PathAngleArc`-segmenten met gaten ertussen.
- **Pulseren:** voeg een `SequentialAnimation` toe die `opacity` heen en weer laat gaan.
- **Verschijnen:** animeer `scale` van 0 naar 1 met `Easing.OutBack`.
- **Gloed:** gebruik `MultiEffect` uit `QtQuick.Effects` met `layer.enabled: true`.

---

## 5. Veelgemaakte fouten

- **Het scherm blijft leeg na een wijziging.** Kijk in `qs log -c ashell`. Vaak is het een
  typfout of een verkeerde property-naam.
- **`Cannot assign to non-existent property`.** Een property bestaat niet op dat type.
  Controleer de naam in de documentatie of in een ander bestand.
- **`Type X unavailable`.** Het bestand is niet gevonden of heeft een fout. Let op
  hoofdletters in bestandsnamen.
- **Een binding werkt ineens niet meer.** Je hebt die eigenschap met `=` overschreven
  (bijvoorbeeld bij slepen).
- **Oude versie blijft draaien.** `touch shell.qml` herlaadt de config. Een half opgeslagen
  wijziging kan een fout geven: sla alle bestanden op voordat je herlaadt.

---

## 6. Let op: de verbindingslijnen en de parent-vorm

De verbindingslijnen komen van de zes **hoekpunten** (`cornerPoints`) van `MenuNode`,
niet van de getekende vorm. Met een ronde parent raken de lijnen dus niet de cirkel zelf.

Om dat op te lossen moeten de hoekpunten op de rand van je cirkel liggen. Let daarbij op:
de plaatsing van de games (`computeChildTargets()` in `MainMenu.qml`) gaat er nu van uit
dat de parent en de games **dezelfde vorm** hebben. Pas je de parent-vorm aan, dan moet die
plaatsing mee.

Vraag het gerust aan Claude zodra je de vorm hebt, dan passen we dat samen aan.

---

## 7. Handige documentatie

- Qt QML-basis: https://doc.qt.io/qt-6/qmlapplications.html
- QtQuick Shapes: https://doc.qt.io/qt-6/qtquick-shapes-qmlmodule.html
- Quickshell: https://quickshell.org/docs/
- Animaties: https://doc.qt.io/qt-6/qtquick-statesanimations-animations.html
