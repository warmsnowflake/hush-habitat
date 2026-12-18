import SwiftUI

// MARK: - Live 60fps Layered Habitat Scene + Weather Haze Canvas (All 7 Biomes)

struct BiomeCanvasView: View {
    let biome: BiomeType
    let creatures: [ActiveCreature]
    let engineTime: Double
    let hazeIntensity: Double
    let isFrozenByPause: Bool

    var body: some View {
        TimelineView(.animation(minimumInterval: 1.0 / 30.0)) { timeline in
            let ambientClock = isFrozenByPause
                ? engineTime
                : timeline.date.timeIntervalSinceReferenceDate

            Canvas { context, size in
                // 1. Sky / Water / Cosmos / Aurora backdrop
                drawBackdrop(in: &context, size: size, biome: biome, clock: ambientClock)

                // 2. Biome-specific layered scenery (acacias, coral, forest, volcano, crystals, Christmas tree)
                drawScenery(in: &context, size: size, biome: biome, clock: ambientClock)

                // 3. Depth-sorted shy creatures
                let sortedCreatures = creatures.sorted { $0.yNormalized < $1.yNormalized }
                for creature in sortedCreatures {
                    CreatureVectorRenderer.draw(
                        creature: creature,
                        in: &context,
                        canvasSize: size,
                        time: engineTime,
                        isFrozenByPause: isFrozenByPause,
                        biome: biome
                    )
                }

                // 4. Foreground grass / kelp / ferns / snow sparkles
                drawForegroundAccent(in: &context, size: size, biome: biome, clock: ambientClock)

                // 5. Biome-specific "Too Loud" weather haze overlay
                if hazeIntensity > 0.01 {
                    drawWeatherHaze(
                        in: &context,
                        size: size,
                        style: biome.weatherStyle,
                        intensity: hazeIntensity,
                        clock: timeline.date.timeIntervalSinceReferenceDate
                    )
                }
            }
        }
        .ignoresSafeArea()
    }

    // MARK: - Layer 1: Backdrop Gradient & Sky Elements

    private func drawBackdrop(in ctx: inout GraphicsContext, size: CGSize, biome: BiomeType, clock: Double) {
        let rect = CGRect(origin: .zero, size: size)
        let gradient = Gradient(colors: [biome.skyTopColor, biome.skyBottomColor])
        ctx.fill(
            Path(rect),
            with: .linearGradient(
                gradient,
                startPoint: .zero,
                endPoint: CGPoint(x: 0, y: size.height * 0.76)
            )
        )

        switch biome {
        case .savanna:
            let sunRadius = min(size.width, size.height) * 0.13
            let sunCenter = CGPoint(x: size.width * 0.76, y: size.height * 0.28)
            ctx.fill(
                Path(ellipseIn: CGRect(x: sunCenter.x - sunRadius, y: sunCenter.y - sunRadius, width: sunRadius * 2, height: sunRadius * 2)),
                with: .color(Color(hex: 0xFFF2C2, opacity: 0.72))
            )

        case .coralReef:
            for i in 0..<5 {
                let xBase = size.width * (0.14 + Double(i) * 0.19) + CGFloat(sin(clock * 0.4 + Double(i))) * 18.0
                var ray = Path()
                ray.move(to: CGPoint(x: xBase, y: 0))
                ray.addLine(to: CGPoint(x: xBase + 55, y: 0))
                ray.addLine(to: CGPoint(x: xBase + 135, y: size.height * 0.80))
                ray.addLine(to: CGPoint(x: xBase - 25, y: size.height * 0.80))
                ray.closeSubpath()
                ctx.fill(ray, with: .color(.white.opacity(0.07)))
            }

        case .woodlandForest:
            for i in 0..<4 {
                let xBase = size.width * (0.18 + Double(i) * 0.22)
                var beam = Path()
                beam.move(to: CGPoint(x: xBase, y: 0))
                beam.addLine(to: CGPoint(x: xBase + 70, y: 0))
                beam.addLine(to: CGPoint(x: xBase + 160, y: size.height * 0.78))
                beam.addLine(to: CGPoint(x: xBase + 20, y: size.height * 0.78))
                beam.closeSubpath()
                ctx.fill(beam, with: .color(Color(hex: 0xF7E8A4, opacity: 0.08)))
            }

        case .deepSpace:
            drawStarfield(in: &ctx, size: size, count: 58, maxYFactor: 0.86, clock: clock)

        case .prehistoric:
            // Warm hazy Cretaceous sun
            let sunR = min(size.width, size.height) * 0.11
            ctx.fill(
                Path(ellipseIn: CGRect(x: size.width * 0.22 - sunR, y: size.height * 0.24 - sunR, width: sunR * 2, height: sunR * 2)),
                with: .color(Color(hex: 0xFFF3C4, opacity: 0.68))
            )

        case .mythicalRealm:
            // Soft stars + large glowing enchanted moon
            drawStarfield(in: &ctx, size: size, count: 32, maxYFactor: 0.55, clock: clock)
            let moonR = min(size.width, size.height) * 0.12
            let mx = size.width * 0.78
            let my = size.height * 0.24
            ctx.fill(
                Path(ellipseIn: CGRect(x: mx - moonR * 1.3, y: my - moonR * 1.3, width: moonR * 2.6, height: moonR * 2.6)),
                with: .color(Color(hex: 0xFFE6FF, opacity: 0.18))
            )
            ctx.fill(
                Path(ellipseIn: CGRect(x: mx - moonR, y: my - moonR, width: moonR * 2, height: moonR * 2)),
                with: .color(Color(hex: 0xFFF8E8, opacity: 0.85))
            )

        case .christmasTheme:
            // Starry winter night + dancing emerald Aurora Borealis ribbons
            drawStarfield(in: &ctx, size: size, count: 38, maxYFactor: 0.58, clock: clock)
            for band in 0..<3 {
                let yOff = size.height * (0.14 + Double(band) * 0.08)
                let wave = CGFloat(sin(clock * 0.5 + Double(band))) * 22.0
                var aurora = Path()
                aurora.move(to: CGPoint(x: 0, y: yOff))
                aurora.addQuadCurve(
                    to: CGPoint(x: size.width * 0.55, y: yOff + wave),
                    control: CGPoint(x: size.width * 0.28, y: yOff - 28 + wave)
                )
                aurora.addQuadCurve(
                    to: CGPoint(x: size.width, y: yOff - 10),
                    control: CGPoint(x: size.width * 0.80, y: yOff + 32 - wave)
                )
                let auroraColor = (band == 1)
                    ? Color(hex: 0x7CF5C9, opacity: 0.22)
                    : Color(hex: 0x5CE0D8, opacity: 0.16)
                ctx.stroke(aurora, with: .color(auroraColor), style: StrokeStyle(lineWidth: 28, lineCap: .round))
            }
        }
    }

    private func drawStarfield(in ctx: inout GraphicsContext, size: CGSize, count: Int, maxYFactor: CGFloat, clock: Double) {
        for i in 0..<count {
            let seed = Double(i * 97 + 13)
            let sx = CGFloat((sin(seed) * 0.5 + 0.5)) * size.width
            let sy = CGFloat((cos(seed * 1.7) * 0.5 + 0.5)) * size.height * maxYFactor
            let twinkle = 0.35 + 0.65 * (0.5 + 0.5 * sin(clock * (1.2 + Double(i % 5) * 0.35) + seed))
            let r: CGFloat = (i % 7 == 0) ? 2.4 : 1.4
            ctx.fill(
                Path(ellipseIn: CGRect(x: sx - r, y: sy - r, width: r * 2, height: r * 2)),
                with: .color(.white.opacity(twinkle))
            )
        }
    }

    // MARK: - Layer 2: Biome Hills, Volcanoes, Castles, Trees & Holiday Decor

    private func drawScenery(in ctx: inout GraphicsContext, size: CGSize, biome: BiomeType, clock: Double) {
        let w = size.width
        let h = size.height

        // Pre-ground horizon structures (e.g., Prehistoric volcano)
        if biome == .prehistoric {
            var volcano = Path()
            volcano.move(to: CGPoint(x: w * 0.60, y: h * 0.65))
            volcano.addLine(to: CGPoint(x: w * 0.74, y: h * 0.36))
            volcano.addLine(to: CGPoint(x: w * 0.79, y: h * 0.36))
            volcano.addLine(to: CGPoint(x: w * 0.93, y: h * 0.65))
            volcano.closeSubpath()
            ctx.fill(volcano, with: .color(Color(hex: 0x4E545C, opacity: 0.85)))

            // Gentle puffs of volcano steam
            for p in 0..<3 {
                let drift = CGFloat((clock * 0.12 + Double(p) * 0.33).truncatingRemainder(dividingBy: 1.0))
                let puffRect = CGRect(
                    x: w * 0.765 - 24 + drift * 28,
                    y: h * 0.34 - drift * 55,
                    width: 44 + drift * 22,
                    height: 26 + drift * 12
                )
                ctx.fill(Path(ellipseIn: puffRect), with: .color(.white.opacity(Double(1.0 - drift) * 0.38)))
            }
        }

        // Rolling ground / seabed / snowdrift contour
        var hills = Path()
        hills.move(to: CGPoint(x: 0, y: h * 0.64))
        hills.addQuadCurve(to: CGPoint(x: w * 0.52, y: h * 0.62), control: CGPoint(x: w * 0.25, y: h * 0.57))
        hills.addQuadCurve(to: CGPoint(x: w, y: h * 0.65), control: CGPoint(x: w * 0.78, y: h * 0.68))
        hills.addLine(to: CGPoint(x: w, y: h))
        hills.addLine(to: CGPoint(x: 0, y: h))
        hills.closeSubpath()
        ctx.fill(hills, with: .color(biome.groundColor))

        switch biome {
        case .savanna:
            let pond = CGRect(x: w * 0.54, y: h * 0.73, width: w * 0.34, height: h * 0.11)
            ctx.fill(Path(ellipseIn: pond), with: .color(Color(hex: 0x67A8BD, opacity: 0.72)))
            let trunkX = w * 0.18
            let trunkTop = h * 0.44
            var trunk = Path()
            trunk.move(to: CGPoint(x: trunkX, y: h * 0.63))
            trunk.addLine(to: CGPoint(x: trunkX + 8, y: trunkTop))
            ctx.stroke(trunk, with: .color(Color(hex: 0x4A321F)), style: StrokeStyle(lineWidth: 7, lineCap: .round))
            ctx.fill(
                Path(ellipseIn: CGRect(x: trunkX - 68, y: trunkTop - 22, width: 148, height: 34)),
                with: .color(Color(hex: 0x5E4526, opacity: 0.88))
            )

        case .coralReef:
            ctx.fill(
                Path(ellipseIn: CGRect(x: w * 0.06, y: h * 0.56, width: w * 0.22, height: h * 0.18)),
                with: .color(Color(hex: 0xD96B78, opacity: 0.65))
            )
            ctx.fill(
                Path(ellipseIn: CGRect(x: w * 0.74, y: h * 0.58, width: w * 0.20, height: h * 0.16)),
                with: .color(Color(hex: 0x8A5FB8, opacity: 0.60))
            )
            for b in 0..<12 {
                let bx = w * (0.10 + Double(b) * 0.075) + CGFloat(sin(clock + Double(b))) * 6
                let progress = (clock * 0.07 + Double(b) * 0.19).truncatingRemainder(dividingBy: 1.0)
                let by = h * (0.85 - progress * 0.75)
                ctx.stroke(
                    Path(ellipseIn: CGRect(x: bx, y: by, width: 6, height: 6)),
                    with: .color(.white.opacity(0.35)),
                    lineWidth: 1.2
                )
            }

        case .woodlandForest:
            for tx in [0.09, 0.26, 0.78, 0.91] {
                let x = w * tx
                ctx.fill(
                    Path(CGRect(x: x - 12, y: h * 0.18, width: 24, height: h * 0.47)),
                    with: .color(Color(hex: 0x263B2D, opacity: 0.65))
                )
                ctx.fill(
                    Path(ellipseIn: CGRect(x: x - 62, y: h * 0.08, width: 124, height: h * 0.22)),
                    with: .color(Color(hex: 0x1E3829, opacity: 0.78))
                )
            }
            for f in 0..<10 {
                let fx = w * (0.12 + Double(f) * 0.082) + CGFloat(sin(clock * 0.9 + Double(f))) * 12
                let fy = h * (0.42 + Double(f % 3) * 0.11) + CGFloat(cos(clock * 1.1 + Double(f))) * 8
                let glow = 0.35 + 0.65 * (0.5 + 0.5 * sin(clock * 2.4 + Double(f)))
                ctx.fill(
                    Path(ellipseIn: CGRect(x: fx - 3, y: fy - 3, width: 6, height: 6)),
                    with: .color(Color(hex: 0xF5E97E, opacity: glow * 0.8))
                )
            }

        case .deepSpace:
            ctx.fill(
                Path(ellipseIn: CGRect(x: w * 0.14, y: h * 0.12, width: w * 0.36, height: h * 0.24)),
                with: .color(Color(hex: 0x6A3FA0, opacity: 0.20))
            )
            ctx.fill(
                Path(ellipseIn: CGRect(x: w * 0.52, y: h * 0.22, width: w * 0.32, height: h * 0.20)),
                with: .color(Color(hex: 0x2F6FA3, opacity: 0.18))
            )

        case .prehistoric:
            // Ancient lagoon river & palm-like cycad tree
            let lagoon = CGRect(x: w * 0.46, y: h * 0.72, width: w * 0.40, height: h * 0.12)
            ctx.fill(Path(ellipseIn: lagoon), with: .color(Color(hex: 0x5299A3, opacity: 0.74)))
            let cx = w * 0.14
            ctx.fill(Path(CGRect(x: cx - 7, y: h * 0.43, width: 14, height: h * 0.22)), with: .color(Color(hex: 0x5C402B)))
            for angle in [-0.7, -0.35, 0.0, 0.35, 0.7] {
                let dx = CGFloat(cos(angle - .pi / 2)) * 58
                let dy = CGFloat(sin(angle - .pi / 2)) * 28
                ctx.fill(
                    Path(ellipseIn: CGRect(x: cx + dx - 30, y: h * 0.43 + dy - 10, width: 60, height: 20)),
                    with: .color(Color(hex: 0x2E5C36, opacity: 0.88))
                )
            }

        case .mythicalRealm:
            // Glowing amethyst crystal spires & floating fairy sparkles
            for (xf, spireH, hex) in [(0.13, 0.20, UInt32(0xC88CFF)), (0.17, 0.14, UInt32(0x7CE8FF)), (0.85, 0.18, UInt32(0xFFA6E2))] {
                let bx = w * xf
                let by = h * 0.64
                let sh = h * spireH
                var crystal = Path()
                crystal.move(to: CGPoint(x: bx - 16, y: by))
                crystal.addLine(to: CGPoint(x: bx, y: by - sh))
                crystal.addLine(to: CGPoint(x: bx + 16, y: by))
                crystal.closeSubpath()
                ctx.fill(crystal, with: .color(Color(hex: hex, opacity: 0.65)))
            }
            let mirrorPool = CGRect(x: w * 0.34, y: h * 0.74, width: w * 0.34, height: h * 0.10)
            ctx.fill(Path(ellipseIn: mirrorPool), with: .color(Color(hex: 0x9BE8F5, opacity: 0.48)))
            for s in 0..<14 {
                let sx = w * (0.08 + Double(s) * 0.065) + CGFloat(sin(clock * 0.8 + Double(s))) * 10
                let sy = h * (0.34 + Double(s % 4) * 0.11) + CGFloat(cos(clock + Double(s))) * 8
                let pulse = 0.3 + 0.7 * (0.5 + 0.5 * sin(clock * 2.6 + Double(s)))
                ctx.fill(
                    Path(ellipseIn: CGRect(x: sx - 3, y: sy - 3, width: 6, height: 6)),
                    with: .color(Color(hex: 0xFFF2AD, opacity: pulse * 0.85))
                )
            }

        case .christmasTheme:
            // Decorated Evergreen Christmas Tree on left + cozy glowing cottage on right + gentle snow
            let treeX = w * 0.16
            let treeBaseY = h * 0.66
            for tier in 0..<3 {
                let tierW: CGFloat = CGFloat(104 - tier * 24)
                let tierTop = treeBaseY - CGFloat(130 + tier * 38)
                let tierBot = treeBaseY - CGFloat(tier * 42)
                var pine = Path()
                pine.move(to: CGPoint(x: treeX - tierW * 0.5, y: tierBot))
                pine.addLine(to: CGPoint(x: treeX, y: tierTop))
                pine.addLine(to: CGPoint(x: treeX + tierW * 0.5, y: tierBot))
                pine.closeSubpath()
                ctx.fill(pine, with: .color(Color(hex: 0x1E5E3E)))
            }
            // Glowing golden star topper
            ctx.fill(
                Path(ellipseIn: CGRect(x: treeX - 10, y: treeBaseY - 216, width: 20, height: 20)),
                with: .color(Color(hex: 0xFFE066))
            )
            // Twinkling ornaments
            let ornamentOffsets: [(CGFloat, CGFloat, UInt32)] = [
                (-18, -42, 0xFF4D4D), (16, -54, 0xFFD93D), (-10, -96, 0x5CD6FF), (12, -112, 0xFF5E7E), (0, -150, 0xFFE066)
            ]
            for (idx, (ox, oy, oHex)) in ornamentOffsets.enumerated() {
                let twinkle = 0.55 + 0.45 * (0.5 + 0.5 * sin(clock * 3.0 + Double(idx)))
                ctx.fill(
                    Path(ellipseIn: CGRect(x: treeX + ox - 4, y: treeBaseY + oy - 4, width: 8, height: 8)),
                    with: .color(Color(hex: oHex, opacity: twinkle))
                )
            }
            // Distant cozy cottage with warm golden window
            let cabinX = w * 0.80
            let cabinY = h * 0.56
            ctx.fill(Path(CGRect(x: cabinX, y: cabinY, width: 74, height: 48)), with: .color(Color(hex: 0x6E4730)))
            var roof = Path()
            roof.move(to: CGPoint(x: cabinX - 10, y: cabinY))
            roof.addLine(to: CGPoint(x: cabinX + 37, y: cabinY - 30))
            roof.addLine(to: CGPoint(x: cabinX + 84, y: cabinY))
            roof.closeSubpath()
            ctx.fill(roof, with: .color(Color(hex: 0xF2F7FC)))
            ctx.fill(Path(CGRect(x: cabinX + 16, y: cabinY + 14, width: 18, height: 18)), with: .color(Color(hex: 0xFFD97D)))

            // Gently drifting snowflakes
            for fl in 0..<26 {
                let fx = (w * (Double(fl) / 26.0) + CGFloat(sin(clock * 0.7 + Double(fl))) * 18).truncatingRemainder(dividingBy: w)
                let fall = (clock * 0.055 + Double(fl) * 0.13).truncatingRemainder(dividingBy: 1.0)
                let fy = h * CGFloat(fall)
                ctx.fill(
                    Path(ellipseIn: CGRect(x: fx, y: fy, width: 4.5, height: 4.5)),
                    with: .color(.white.opacity(0.75))
                )
            }
        }
    }

    // MARK: - Layer 4: Foreground Grass / Seaweed / Fern / Snow Accents

    private func drawForegroundAccent(in ctx: inout GraphicsContext, size: CGSize, biome: BiomeType, clock: Double) {
        guard biome != .deepSpace else { return }
        let bladeColor: Color
        switch biome {
        case .savanna: bladeColor = Color(hex: 0xA87828, opacity: 0.55)
        case .coralReef: bladeColor = Color(hex: 0x2F8F6D, opacity: 0.55)
        case .woodlandForest: bladeColor = Color(hex: 0x1E3624, opacity: 0.60)
        case .prehistoric: bladeColor = Color(hex: 0x2E5429, opacity: 0.62)
        case .mythicalRealm: bladeColor = Color(hex: 0x7AD9C4, opacity: 0.45)
        case .christmasTheme: bladeColor = Color(hex: 0x2B6B4A, opacity: 0.50)
        case .deepSpace: return
        }

        let count = 16
        for i in 0..<count {
            let x = size.width * (Double(i) / Double(count - 1))
            let sway = CGFloat(sin(clock * 1.3 + Double(i) * 0.7)) * 8.0
            var blade = Path()
            blade.move(to: CGPoint(x: x, y: size.height))
            blade.addQuadCurve(
                to: CGPoint(x: x + sway, y: size.height * 0.90),
                control: CGPoint(x: x + sway * 0.4, y: size.height * 0.95)
            )
            ctx.stroke(blade, with: .color(bladeColor), style: StrokeStyle(lineWidth: 4, lineCap: .round))
        }
    }

    // MARK: - Layer 5: Biome-Specific "Too Loud" Weather Haze

    private func drawWeatherHaze(
        in ctx: inout GraphicsContext,
        size: CGSize,
        style: WeatherHazeStyle,
        intensity: Double,
        clock: Double
    ) {
        let rect = CGRect(origin: .zero, size: size)

        switch style {
        case .dustyHarmattan:
            ctx.fill(Path(rect), with: .color(Color(hex: 0xD49B54, opacity: 0.52 * intensity)))
            drawDriftingClouds(in: &ctx, size: size, color: Color(hex: 0xE8BE82, opacity: 0.42 * intensity), clock: clock, speed: 38)

        case .murkySilt:
            ctx.fill(Path(rect), with: .color(Color(hex: 0x164E54, opacity: 0.58 * intensity)))
            drawDriftingClouds(in: &ctx, size: size, color: Color(hex: 0x4E8C8A, opacity: 0.38 * intensity), clock: clock, speed: 26)

        case .woodlandFog:
            ctx.fill(Path(rect), with: .color(Color(hex: 0xCED9D2, opacity: 0.54 * intensity)))
            drawDriftingClouds(in: &ctx, size: size, color: .white.opacity(0.45 * intensity), clock: clock, speed: 20)

        case .cosmicStatic:
            ctx.fill(Path(rect), with: .color(Color(hex: 0x241B45, opacity: 0.52 * intensity)))
            for b in 0..<14 {
                let y = CGFloat((Double(b) / 14.0 + clock * 0.09).truncatingRemainder(dividingBy: 1.0)) * size.height
                let bandRect = CGRect(x: 0, y: y, width: size.width, height: 4)
                ctx.fill(Path(bandRect), with: .color(Color(hex: 0x8CE0FF, opacity: 0.16 * intensity)))
            }

        case .prehistoricMist:
            ctx.fill(Path(rect), with: .color(Color(hex: 0xB8C4B4, opacity: 0.56 * intensity)))
            drawDriftingClouds(in: &ctx, size: size, color: Color(hex: 0xE6EDE2, opacity: 0.46 * intensity), clock: clock, speed: 24)

        case .enchantedShimmerFog:
            ctx.fill(Path(rect), with: .color(Color(hex: 0x73529E, opacity: 0.54 * intensity)))
            drawDriftingClouds(in: &ctx, size: size, color: Color(hex: 0xE0C2FF, opacity: 0.42 * intensity), clock: clock, speed: 22)

        case .christmasBlizzard:
            ctx.fill(Path(rect), with: .color(Color(hex: 0xDCEAF7, opacity: 0.60 * intensity)))
            drawDriftingClouds(in: &ctx, size: size, color: .white.opacity(0.50 * intensity), clock: clock, speed: 52)
            // Fast blowing blizzard snow streaks
            for s in 0..<24 {
                let sx = CGFloat((clock * 220 + Double(s * 67)).truncatingRemainder(dividingBy: Double(size.width)))
                let sy = size.height * CGFloat(Double(s) / 24.0)
                var streak = Path()
                streak.move(to: CGPoint(x: sx, y: sy))
                streak.addLine(to: CGPoint(x: sx + 26, y: sy + 8))
                ctx.stroke(streak, with: .color(.white.opacity(0.65 * intensity)), style: StrokeStyle(lineWidth: 2.5, lineCap: .round))
            }
        }
    }

    private func drawDriftingClouds(
        in ctx: inout GraphicsContext,
        size: CGSize,
        color: Color,
        clock: Double,
        speed: Double
    ) {
        for i in 0..<6 {
            let span = size.width + 320
            let rawX = (clock * speed + Double(i) * 190).truncatingRemainder(dividingBy: Double(span))
            let x = CGFloat(rawX) - 240
            let y = size.height * (0.14 + Double(i % 4) * 0.20)
            ctx.fill(
                Path(ellipseIn: CGRect(x: x, y: y, width: 320, height: 120)),
                with: .color(color)
            )
        }
    }
}
