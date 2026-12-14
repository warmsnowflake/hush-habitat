import SwiftUI

// MARK: - Live 60fps Layered Habitat Scene + Weather Haze Canvas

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
                // 1. Sky / Water / Cosmos gradient backdrop
                drawBackdrop(in: &context, size: size, biome: biome, clock: ambientClock)

                // 2. Biome-specific layered scenery (acacias, coral fans, pine glade, nebulae)
                drawScenery(in: &context, size: size, biome: biome, clock: ambientClock)

                // 3. Depth-sorted shy creatures (back-to-front by vertical ground position)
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

                // 4. Foreground grass / coral / fern silhouettes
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

    // MARK: - Layer 1: Backdrop Gradient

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
            // Warm setting sun
            let sunRadius = min(size.width, size.height) * 0.13
            let sunCenter = CGPoint(x: size.width * 0.76, y: size.height * 0.28)
            ctx.fill(
                Path(ellipseIn: CGRect(x: sunCenter.x - sunRadius, y: sunCenter.y - sunRadius, width: sunRadius * 2, height: sunRadius * 2)),
                with: .color(Color(hex: 0xFFF2C2, opacity: 0.72))
            )

        case .coralReef:
            // Underwater sunbeam caustics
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
            // Soft golden twilight sunbeams through canopy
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
            // Twinkling multi-depth starfield
            for i in 0..<58 {
                let seed = Double(i * 97 + 13)
                let sx = CGFloat((sin(seed) * 0.5 + 0.5)) * size.width
                let sy = CGFloat((cos(seed * 1.7) * 0.5 + 0.5)) * size.height * 0.86
                let twinkle = 0.35 + 0.65 * (0.5 + 0.5 * sin(clock * (1.2 + Double(i % 5) * 0.35) + seed))
                let r: CGFloat = (i % 7 == 0) ? 2.4 : 1.4
                ctx.fill(
                    Path(ellipseIn: CGRect(x: sx - r, y: sy - r, width: r * 2, height: r * 2)),
                    with: .color(.white.opacity(twinkle))
                )
            }
        }
    }

    // MARK: - Layer 2: Biome Hills, Trees, Reefs & Horizon

    private func drawScenery(in ctx: inout GraphicsContext, size: CGSize, biome: BiomeType, clock: Double) {
        let w = size.width
        let h = size.height

        // Rolling ground / seabed / horizon contour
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
            // Shimmering watering hole
            let pond = CGRect(x: w * 0.54, y: h * 0.73, width: w * 0.34, height: h * 0.11)
            ctx.fill(Path(ellipseIn: pond), with: .color(Color(hex: 0x67A8BD, opacity: 0.72)))
            // Flat-topped Acacia silhouette on left horizon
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
            // Coral mounds & gently rising micro-bubbles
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
            // Background pine/oak tree trunks & fireflies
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
            // Soft distant pastel nebula cloud
            ctx.fill(
                Path(ellipseIn: CGRect(x: w * 0.14, y: h * 0.12, width: w * 0.36, height: h * 0.24)),
                with: .color(Color(hex: 0x6A3FA0, opacity: 0.20))
            )
            ctx.fill(
                Path(ellipseIn: CGRect(x: w * 0.52, y: h * 0.22, width: w * 0.32, height: h * 0.20)),
                with: .color(Color(hex: 0x2F6FA3, opacity: 0.18))
            )
        }
    }

    // MARK: - Layer 4: Foreground Grass / Seaweed / Fern Blades

    private func drawForegroundAccent(in ctx: inout GraphicsContext, size: CGSize, biome: BiomeType, clock: Double) {
        guard biome != .deepSpace else { return }
        let bladeColor: Color
        switch biome {
        case .savanna: bladeColor = Color(hex: 0xA87828, opacity: 0.55)
        case .coralReef: bladeColor = Color(hex: 0x2F8F6D, opacity: 0.55)
        case .woodlandForest: bladeColor = Color(hex: 0x1E3624, opacity: 0.60)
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
            // Gentle horizontal aurora interference bands
            for b in 0..<14 {
                let y = CGFloat((Double(b) / 14.0 + clock * 0.09).truncatingRemainder(dividingBy: 1.0)) * size.height
                let bandRect = CGRect(x: 0, y: y, width: size.width, height: 4)
                ctx.fill(Path(bandRect), with: .color(Color(hex: 0x8CE0FF, opacity: 0.16 * intensity)))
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
