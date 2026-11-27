function createLinesFromRadius(midX, midY, radius, lineLength, degrees, strokeWidth)
{
    // De basisformules voor het berekenen van een punt op een cirkel:
    //
    // x = cx + r * cos(θ)
    // y = cy + r * sin(θ)
    //
    // Hierbij:
    // cx = middelpunt X
    // cy = middelpunt Y
    // r  = straal van de cirkel
    // θ  = hoek in radialen

    // STAP 1: Graden omzetten naar radialen.
    //
    // De PathAngleArc in QML werkt met graden.
    // JavaScript Math.cos() en Math.sin() werken met radialen.
    //
    // θrad = θdeg * (π / 180)

    const radian = degrees  * (Math.PI / 180)


    // STAP 2: Correctie berekenen voor de strokeWidth.
    //
    // Een stroke steekt bij het begin- en eindpunt uit.
    // Bij een ronde afsluiting (RoundCap) is deze uitsteking
    // gelijk aan de helft van de strokeWidth.
    //
    // Voorbeeld:
    // strokeWidth = 6
    // uitsteking  = 6 / 2 = 3 pixels
    //
    // Hierdoor ontstaat een rechthoekige driehoek:
    //
    // - Aanliggende zijde: de straal (r)
    // - Overstaande zijde: de uitsteking (strokeWidth / 2)
    // - Schuine zijde: de verbinding tussen het middelpunt
    //                  en het uiteinde van de uitsteking
    //
    // Tangens gebruiken om de hoek te berekenen:
    //
    // tan(θ) = overstaande / aanliggende
    //
    // θ = atan((strokeWidth / 2) / radius)
    //
    // Math.atan() retourneert de hoek in radialen.

    const strokeWidthCorrection = Math.atan((strokeWidth / 2) / radius)


    // STAP 3: De berekende correctie van de oorspronkelijke hoek aftrekken.
    //
    // De correctie wordt afgetrokken omdat we het beginpunt
    // iets terug moeten verschuiven om aan te sluiten op
    // het zichtbare begin van de boog.
    //
    // θcorrected = θrad - θcorrectie

    const correctedRadian = radian - strokeWidthCorrection


    // STAP 4: Het beginpunt van de lijn berekenen.
    //
    // P1 = (
    //          cx + r * cos(θcorrected),
    //          cy + r * sin(θcorrected)
    //      )

    const startX = midX + radius * Math.cos(correctedRadian)
    const startY = midY + radius * Math.sin(correctedRadian)


    // STAP 5: Het eindpunt van de lijn berekenen.
    //
    // De lijn krijgt een extra lengte (L).
    // Hiervoor gebruiken we dezelfde hoek, maar een grotere straal.
    //
    // P2 = (
    //          cx + (r + L) * cos(θcorrected),
    //          cy + (r + L) * sin(θcorrected)
    //      )

    const endX = midX + (radius + lineLength) * Math.cos(correctedRadian)
    const endY = midY + (radius + lineLength) * Math.sin(correctedRadian)


    // STAP 6: Beide punten teruggeven aan QML.
    //
    // startX / startY = beginpunt van de lijn
    // endX   / endY   = eindpunt van de lijn

    return {
        startX: startX,
        startY: startY,
        endX: endX,
        endY: endY
    }
}