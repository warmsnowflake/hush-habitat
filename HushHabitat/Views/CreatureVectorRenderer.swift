import SwiftUI

// MARK: - Procedural Vector Creature Renderer for SwiftUI Canvas (All 132 Species across 11 Biomes)

enum CreatureVectorRenderer {

    static func draw(
        creature: ActiveCreature,
        in context: inout GraphicsContext,
        canvasSize: CGSize,
        time: Double,
        isFrozenByPause: Bool,
        biome: BiomeType
    ) {
        let species = creature.species
        let entrance = creature.entranceProgress(at: time)
        let flee = creature.fleeProgress(at: time)

        let easedEntrance = 1.0 - pow(1.0 - entrance, 3.0)

        let baseUnit = min(canvasSize.width, canvasSize.height) * 0.095 * species.scale
        var posX = creature.xNormalized * canvasSize.width
        var posY = creature.yNormalized * canvasSize.height

        let animTime = isFrozenByPause ? creature.spawnedAt : time
        let phase = animTime * 2.1 + creature.animationSeed

        if !isFrozenByPause && !creature.isFleeing {
            switch biome {
            case .coralReef, .deepSpace:
                posY += sin(phase * 0.85) * (baseUnit * 0.14)
                posX += cos(phase * 0.55) * (baseUnit * 0.10)
            default:
                if species.zone == .skyOrCanopy {
                    posY += sin(phase * 1.1) * (baseUnit * 0.13)
                    posX += cos(phase * 0.6) * (baseUnit * 0.08)
                } else {
                    posY += abs(sin(phase * 0.7)) * (baseUnit * 0.04)
                }
            }
        }

        var opacity = easedEntrance
        if creature.isFleeing {
            if biome == .deepSpace {
                opacity *= max(0.0, 1.0 - flee)
                posX += sin(time * 42.0 + creature.animationSeed) * (flee * 8.0)
            } else {
                let dir: CGFloat = creature.facingRight ? 1.0 : -1.0
                let runDistance = canvasSize.width * 0.62 * pow(flee, 1.45)
                posX += dir * runDistance
                posY -= abs(sin(flee * .pi * 6.0)) * (baseUnit * 0.18)
                opacity *= max(0.0, 1.0 - pow(flee, 2.2))
            }
        }

        guard opacity > 0.01 else { return }

        var layer = context
        layer.opacity = opacity
        layer.translateBy(x: posX, y: posY)

        let scalePop = 0.72 + 0.28 * easedEntrance
        let flipX: CGFloat = creature.facingRight ? 1.0 : -1.0
        layer.scaleBy(x: flipX * scalePop, y: scalePop)

        // Soft ground shadow for grounded terrestrial creatures
        if biome != .coralReef && biome != .deepSpace && species.zone != .skyOrCanopy {
            let shadowColor: Color = (biome == .christmasTheme)
                ? Color(hex: 0x6F8FAF, opacity: 0.28)
                : .black.opacity(0.18)
            let shadowRect = CGRect(x: -baseUnit * 0.48, y: baseUnit * 0.36, width: baseUnit * 0.96, height: baseUnit * 0.18)
            layer.fill(Path(ellipseIn: shadowRect), with: .color(shadowColor))
        }

        drawArchetype(
            species.archetype,
            species: species,
            in: &layer,
            u: baseUnit,
            phase: phase,
            facingRight: creature.facingRight
        )
    }

    // MARK: - Archetype Dispatch

    private static func drawArchetype(
        _ archetype: CreatureArchetype,
        species: CreatureSpecies,
        in ctx: inout GraphicsContext,
        u: CGFloat,
        phase: Double,
        facingRight: Bool
    ) {
        let p = species.primaryColor
        let s = species.secondaryColor
        let a = species.accentColor

        switch archetype {
        // =====================================================================
        // 1. SAVANNA
        // =====================================================================
        case .giraffe:
            drawLegPair(&ctx, x1: -0.22*u, x2: 0.16*u, y: 0.08*u, w: 0.09*u, h: 0.34*u, color: p)
            fillOval(&ctx, x: -0.32*u, y: -0.10*u, w: 0.62*u, h: 0.34*u, color: p)
            var neck = Path()
            neck.move(to: CGPoint(x: 0.12*u, y: -0.04*u))
            neck.addLine(to: CGPoint(x: 0.32*u, y: -0.68*u))
            neck.addLine(to: CGPoint(x: 0.44*u, y: -0.64*u))
            neck.addLine(to: CGPoint(x: 0.28*u, y: 0.04*u))
            neck.closeSubpath()
            ctx.fill(neck, with: .color(p))
            fillOval(&ctx, x: -0.16*u, y: -0.03*u, w: 0.12*u, h: 0.10*u, color: s)
            fillOval(&ctx, x: 0.04*u, y: -0.05*u, w: 0.11*u, h: 0.11*u, color: s)
            fillOval(&ctx, x: 0.22*u, y: -0.36*u, w: 0.09*u, h: 0.10*u, color: s)
            fillOval(&ctx, x: 0.28*u, y: -0.76*u, w: 0.26*u, h: 0.16*u, color: p)
            fillRect(&ctx, x: 0.34*u, y: -0.86*u, w: 0.03*u, h: 0.11*u, color: s)
            fillOval(&ctx, x: 0.325*u, y: -0.89*u, w: 0.06*u, h: 0.06*u, color: s)
            drawEye(&ctx, x: 0.44*u, y: -0.70*u, r: 0.026*u)

        case .elephant:
            drawLegPair(&ctx, x1: -0.30*u, x2: 0.14*u, y: 0.08*u, w: 0.15*u, h: 0.32*u, color: p)
            fillOval(&ctx, x: -0.44*u, y: -0.26*u, w: 0.80*u, h: 0.54*u, color: p)
            fillOval(&ctx, x: 0.16*u, y: -0.32*u, w: 0.38*u, h: 0.38*u, color: p)
            var trunk = Path()
            trunk.move(to: CGPoint(x: 0.46*u, y: -0.12*u))
            trunk.addQuadCurve(to: CGPoint(x: 0.58*u, y: 0.22*u), control: CGPoint(x: 0.62*u, y: 0.04*u))
            ctx.stroke(trunk, with: .color(p), style: StrokeStyle(lineWidth: 0.11*u, lineCap: .round))
            fillOval(&ctx, x: 0.08*u, y: -0.30*u, w: 0.24*u, h: 0.32*u, color: s)
            var tusk = Path()
            tusk.move(to: CGPoint(x: 0.42*u, y: -0.02*u))
            tusk.addQuadCurve(to: CGPoint(x: 0.57*u, y: -0.05*u), control: CGPoint(x: 0.50*u, y: 0.06*u))
            ctx.stroke(tusk, with: .color(a), style: StrokeStyle(lineWidth: 0.045*u, lineCap: .round))
            drawEye(&ctx, x: 0.41*u, y: -0.18*u, r: 0.028*u)

        case .lion:
            drawLegPair(&ctx, x1: -0.28*u, x2: 0.14*u, y: 0.10*u, w: 0.11*u, h: 0.28*u, color: p)
            fillOval(&ctx, x: -0.40*u, y: -0.16*u, w: 0.70*u, h: 0.38*u, color: p)
            fillOval(&ctx, x: 0.08*u, y: -0.36*u, w: 0.46*u, h: 0.46*u, color: s)
            fillOval(&ctx, x: 0.18*u, y: -0.28*u, w: 0.32*u, h: 0.30*u, color: p)
            fillOval(&ctx, x: 0.28*u, y: -0.16*u, w: 0.18*u, h: 0.13*u, color: a)
            drawEye(&ctx, x: 0.38*u, y: -0.18*u, r: 0.026*u)

        case .zebra:
            drawLegPair(&ctx, x1: -0.25*u, x2: 0.15*u, y: 0.10*u, w: 0.09*u, h: 0.30*u, color: p)
            fillOval(&ctx, x: -0.36*u, y: -0.16*u, w: 0.68*u, h: 0.36*u, color: p)
            fillOval(&ctx, x: 0.16*u, y: -0.38*u, w: 0.22*u, h: 0.34*u, color: p)
            fillOval(&ctx, x: 0.24*u, y: -0.44*u, w: 0.26*u, h: 0.18*u, color: p)
            for offset in [-0.20, -0.08, 0.04, 0.16] {
                fillRect(&ctx, x: CGFloat(offset)*u, y: -0.14*u, w: 0.045*u, h: 0.28*u, color: s)
            }
            drawEye(&ctx, x: 0.40*u, y: -0.37*u, r: 0.026*u)

        case .meerkat:
            fillOval(&ctx, x: -0.14*u, y: -0.26*u, w: 0.28*u, h: 0.62*u, color: p)
            fillOval(&ctx, x: -0.09*u, y: -0.18*u, w: 0.18*u, h: 0.42*u, color: s)
            fillOval(&ctx, x: -0.13*u, y: -0.44*u, w: 0.28*u, h: 0.23*u, color: p)
            fillOval(&ctx, x: 0.02*u, y: -0.37*u, w: 0.08*u, h: 0.07*u, color: a)
            drawEye(&ctx, x: 0.06*u, y: -0.34*u, r: 0.024*u, color: .white)

        case .flamingo, .ostrich, .guineaFowl, .pheasant:
            let legH: CGFloat = (archetype == .guineaFowl || archetype == .pheasant) ? 0.20*u : 0.38*u
            drawLegPair(&ctx, x1: -0.06*u, x2: 0.05*u, y: 0.08*u, w: 0.035*u, h: legH, color: s)
            if archetype == .pheasant {
                fillTriangle(&ctx, p1: CGPoint(x: -0.22*u, y: -0.04*u), p2: CGPoint(x: -0.68*u, y: -0.16*u), p3: CGPoint(x: -0.20*u, y: 0.08*u), color: a)
            }
            fillOval(&ctx, x: -0.26*u, y: -0.16*u, w: 0.50*u, h: 0.32*u, color: p)
            if archetype == .guineaFowl || archetype == .pheasant {
                if archetype == .guineaFowl {
                    for dx in [-0.12, 0.0, 0.10] {
                        fillOval(&ctx, x: CGFloat(dx)*u, y: -0.04*u, w: 0.04*u, h: 0.04*u, color: s)
                    }
                }
                fillOval(&ctx, x: 0.16*u, y: -0.26*u, w: 0.18*u, h: 0.18*u, color: archetype == .pheasant ? s : a)
                drawEye(&ctx, x: 0.27*u, y: -0.19*u, r: 0.022*u)
            } else {
                var neck = Path()
                neck.move(to: CGPoint(x: 0.16*u, y: -0.06*u))
                neck.addQuadCurve(to: CGPoint(x: 0.26*u, y: -0.48*u), control: CGPoint(x: 0.32*u, y: -0.24*u))
                ctx.stroke(neck, with: .color(archetype == .ostrich ? s : p), style: StrokeStyle(lineWidth: 0.07*u, lineCap: .round))
                fillOval(&ctx, x: 0.18*u, y: -0.56*u, w: 0.18*u, h: 0.15*u, color: archetype == .ostrich ? s : p)
                fillOval(&ctx, x: 0.32*u, y: -0.51*u, w: 0.11*u, h: 0.07*u, color: a)
                drawEye(&ctx, x: 0.29*u, y: -0.50*u, r: 0.022*u)
            }

        case .gazelle, .hippo, .warthog, .pangolin, .dawnMammal, .woodchuck, .barnMouse, .mummyPup:
            drawLegPair(&ctx, x1: -0.26*u, x2: 0.14*u, y: 0.10*u, w: 0.10*u, h: 0.26*u, color: p)
            fillOval(&ctx, x: -0.38*u, y: -0.18*u, w: 0.72*u, h: 0.38*u, color: p)
            fillOval(&ctx, x: -0.26*u, y: -0.03*u, w: 0.46*u, h: 0.18*u, color: s)
            fillOval(&ctx, x: 0.20*u, y: -0.28*u, w: 0.28*u, h: 0.24*u, color: p)
            if archetype == .gazelle {
                var horn = Path()
                horn.move(to: CGPoint(x: 0.28*u, y: -0.26*u))
                horn.addLine(to: CGPoint(x: 0.18*u, y: -0.48*u))
                ctx.stroke(horn, with: .color(a), style: StrokeStyle(lineWidth: 0.035*u, lineCap: .round))
            } else if archetype == .barnMouse {
                fillOval(&ctx, x: 0.18*u, y: -0.38*u, w: 0.14*u, h: 0.14*u, color: a)
                fillOval(&ctx, x: 0.46*u, y: -0.14*u, w: 0.14*u, h: 0.07*u, color: s)
            } else if archetype == .mummyPup {
                for sx in [-0.22, -0.06, 0.10] {
                    fillRect(&ctx, x: CGFloat(sx)*u, y: -0.16*u, w: 0.05*u, h: 0.34*u, color: s)
                }
                fillRect(&ctx, x: 0.16*u, y: -0.12*u, w: 0.12*u, h: 0.06*u, color: a)
            }
            drawEye(&ctx, x: 0.38*u, y: -0.19*u, r: 0.026*u)

        // =====================================================================
        // 2. CORAL REEF
        // =====================================================================
        case .clownfish, .blueTang, .butterflyfish, .pufferfish, .lionfish, .whaleShark:
            let tailSwing = CGFloat(sin(phase * 2.2)) * 0.05 * u
            var tail = Path()
            tail.move(to: CGPoint(x: -0.30*u, y: 0))
            tail.addLine(to: CGPoint(x: -0.54*u, y: -0.20*u + tailSwing))
            tail.addLine(to: CGPoint(x: -0.54*u, y: 0.20*u + tailSwing))
            tail.closeSubpath()
            ctx.fill(tail, with: .color(archetype == .blueTang ? a : p))

            let bodyH: CGFloat = (archetype == .pufferfish || archetype == .butterflyfish) ? 0.50*u : 0.38*u
            fillOval(&ctx, x: -0.36*u, y: -bodyH * 0.5, w: 0.76*u, h: bodyH, color: p)

            if archetype == .clownfish || archetype == .lionfish {
                fillRect(&ctx, x: -0.08*u, y: -bodyH * 0.46, w: 0.10*u, h: bodyH * 0.92, color: s)
                fillRect(&ctx, x: 0.12*u, y: -bodyH * 0.40, w: 0.08*u, h: bodyH * 0.80, color: s)
            } else if archetype == .whaleShark {
                fillOval(&ctx, x: -0.30*u, y: 0.02*u, w: 0.62*u, h: 0.14*u, color: s)
                for dx in [-0.18, -0.04, 0.10] {
                    fillOval(&ctx, x: CGFloat(dx)*u, y: -0.08*u, w: 0.045*u, h: 0.045*u, color: s)
                }
            }
            drawEye(&ctx, x: 0.24*u, y: -0.05*u, r: 0.032*u)

        case .seaTurtle:
            fillOval(&ctx, x: 0.04*u, y: 0.06*u, w: 0.22*u, h: 0.28*u, color: a)
            fillOval(&ctx, x: -0.32*u, y: 0.06*u, w: 0.18*u, h: 0.20*u, color: a)
            fillOval(&ctx, x: 0.28*u, y: -0.10*u, w: 0.24*u, h: 0.18*u, color: a)
            fillOval(&ctx, x: -0.36*u, y: -0.24*u, w: 0.70*u, h: 0.42*u, color: p)
            fillOval(&ctx, x: -0.24*u, y: -0.16*u, w: 0.46*u, h: 0.24*u, color: s)
            drawEye(&ctx, x: 0.43*u, y: -0.03*u, r: 0.025*u)

        case .mantaRay:
            let flap = CGFloat(sin(phase * 1.6)) * 0.08 * u
            var wings = Path()
            wings.move(to: CGPoint(x: 0.42*u, y: 0))
            wings.addQuadCurve(to: CGPoint(x: -0.05*u, y: -0.42*u + flap), control: CGPoint(x: 0.20*u, y: -0.28*u))
            wings.addQuadCurve(to: CGPoint(x: -0.36*u, y: 0), control: CGPoint(x: -0.22*u, y: -0.12*u))
            wings.addQuadCurve(to: CGPoint(x: -0.05*u, y: 0.42*u - flap), control: CGPoint(x: -0.22*u, y: 0.12*u))
            wings.closeSubpath()
            ctx.fill(wings, with: .color(p))
            fillOval(&ctx, x: -0.14*u, y: -0.10*u, w: 0.36*u, h: 0.20*u, color: s.opacity(0.45))
            var tail = Path()
            tail.move(to: CGPoint(x: -0.34*u, y: 0))
            tail.addLine(to: CGPoint(x: -0.66*u, y: 0.04*u))
            ctx.stroke(tail, with: .color(p), style: StrokeStyle(lineWidth: 0.035*u, lineCap: .round))
            drawEye(&ctx, x: 0.26*u, y: -0.06*u, r: 0.024*u, color: .white)

        case .seahorse:
            fillOval(&ctx, x: -0.12*u, y: -0.20*u, w: 0.24*u, h: 0.38*u, color: p)
            fillOval(&ctx, x: -0.08*u, y: -0.40*u, w: 0.24*u, h: 0.22*u, color: p)
            fillRect(&ctx, x: 0.10*u, y: -0.33*u, w: 0.14*u, h: 0.07*u, color: p)
            var curl = Path()
            curl.move(to: CGPoint(x: 0, y: 0.16*u))
            curl.addQuadCurve(to: CGPoint(x: 0.12*u, y: 0.34*u), control: CGPoint(x: -0.10*u, y: 0.36*u))
            ctx.stroke(curl, with: .color(p), style: StrokeStyle(lineWidth: 0.07*u, lineCap: .round))
            drawEye(&ctx, x: 0.06*u, y: -0.31*u, r: 0.024*u)

        case .octopus:
            fillOval(&ctx, x: -0.22*u, y: -0.34*u, w: 0.44*u, h: 0.40*u, color: p)
            for i in -2...2 {
                let xOff = CGFloat(i) * 0.11 * u
                var arm = Path()
                arm.move(to: CGPoint(x: xOff, y: 0.0))
                arm.addQuadCurve(
                    to: CGPoint(x: xOff * 1.45, y: 0.28*u),
                    control: CGPoint(x: xOff + CGFloat(sin(phase + Double(i))) * 0.06*u, y: 0.18*u)
                )
                ctx.stroke(arm, with: .color(s), style: StrokeStyle(lineWidth: 0.07*u, lineCap: .round))
            }
            drawEye(&ctx, x: 0.09*u, y: -0.14*u, r: 0.028*u)

        case .starfish, .reefCrab:
            if archetype == .starfish {
                var star = Path()
                let pts = 5
                for i in 0..<(pts * 2) {
                    let angle = (Double(i) * .pi / Double(pts)) - (.pi / 2.0)
                    let rad = (i % 2 == 0) ? 0.34*u : 0.15*u
                    let pt = CGPoint(x: CGFloat(cos(angle)) * rad, y: CGFloat(sin(angle)) * rad)
                    if i == 0 { star.move(to: pt) } else { star.addLine(to: pt) }
                }
                star.closeSubpath()
                ctx.fill(star, with: .color(p))
                fillOval(&ctx, x: -0.06*u, y: -0.06*u, w: 0.12*u, h: 0.12*u, color: s)
            } else {
                fillOval(&ctx, x: -0.26*u, y: -0.14*u, w: 0.52*u, h: 0.32*u, color: p)
                fillOval(&ctx, x: 0.20*u, y: -0.28*u, w: 0.16*u, h: 0.16*u, color: s)
                fillOval(&ctx, x: -0.36*u, y: -0.28*u, w: 0.16*u, h: 0.16*u, color: s)
                drawEye(&ctx, x: 0.10*u, y: -0.16*u, r: 0.025*u)
                drawEye(&ctx, x: -0.10*u, y: -0.16*u, r: 0.025*u)
            }

        // =====================================================================
        // 3. WOODLAND, AUTUMN FOXES, SQUIRRELS & EEVEE
        // =====================================================================
        case .redFox, .autumnFox, .raccoon, .chipmunk, .kitsune, .acornSquirrel, .eevee:
            if archetype == .kitsune {
                for angleOff in [-0.18, -0.05, 0.09] {
                    fillOval(&ctx, x: -0.60*u, y: CGFloat(angleOff)*u - 0.10*u, w: 0.34*u, h: 0.14*u, color: p)
                    fillOval(&ctx, x: -0.64*u, y: CGFloat(angleOff)*u - 0.08*u, w: 0.10*u, h: 0.10*u, color: a)
                }
            } else {
                fillOval(&ctx, x: -0.56*u, y: -0.20*u, w: 0.34*u, h: 0.24*u, color: p)
                fillOval(&ctx, x: -0.60*u, y: -0.16*u, w: 0.13*u, h: 0.15*u, color: s)
            }
            drawLegPair(&ctx, x1: -0.22*u, x2: 0.10*u, y: 0.10*u, w: 0.08*u, h: 0.24*u, color: (archetype == .eevee) ? p : a)
            fillOval(&ctx, x: -0.30*u, y: -0.14*u, w: 0.56*u, h: 0.32*u, color: p)
            if archetype == .eevee {
                // Fluffy cream neck collar
                fillOval(&ctx, x: 0.04*u, y: -0.18*u, w: 0.28*u, h: 0.24*u, color: s)
            }
            fillOval(&ctx, x: 0.14*u, y: -0.28*u, w: 0.28*u, h: 0.24*u, color: p)
            fillTriangle(&ctx, p1: CGPoint(x: 0.16*u, y: -0.25*u), p2: CGPoint(x: 0.22*u, y: archetype == .eevee ? -0.50*u : -0.42*u), p3: CGPoint(x: 0.30*u, y: -0.25*u), color: p)
            if archetype == .acornSquirrel {
                // Holding a big oak acorn
                fillOval(&ctx, x: 0.34*u, y: -0.06*u, w: 0.18*u, h: 0.20*u, color: s)
                fillRect(&ctx, x: 0.33*u, y: -0.10*u, w: 0.20*u, h: 0.07*u, color: Color(hex: 0x4A2E16))
            }
            drawEye(&ctx, x: 0.32*u, y: -0.20*u, r: 0.026*u)

        case .fawn, .moose, .reindeer, .redNoseReindeer, .kirin, .harvestStag:
            drawLegPair(&ctx, x1: -0.25*u, x2: 0.14*u, y: 0.08*u, w: 0.08*u, h: 0.32*u, color: p)
            fillOval(&ctx, x: -0.36*u, y: -0.16*u, w: 0.68*u, h: 0.34*u, color: p)
            fillOval(&ctx, x: 0.16*u, y: -0.36*u, w: 0.28*u, h: 0.24*u, color: p)
            if archetype == .fawn {
                for dx in [-0.18, -0.04, 0.08] {
                    fillOval(&ctx, x: CGFloat(dx)*u, y: -0.05*u, w: 0.05*u, h: 0.05*u, color: s)
                }
            } else if archetype == .moose {
                fillOval(&ctx, x: 0.10*u, y: -0.56*u, w: 0.26*u, h: 0.20*u, color: s)
            } else {
                var antler = Path()
                antler.move(to: CGPoint(x: 0.24*u, y: -0.34*u))
                antler.addLine(to: CGPoint(x: 0.16*u, y: -0.58*u))
                antler.move(to: CGPoint(x: 0.20*u, y: -0.46*u))
                antler.addLine(to: CGPoint(x: 0.29*u, y: -0.53*u))
                ctx.stroke(antler, with: .color(s), style: StrokeStyle(lineWidth: 0.04*u, lineCap: .round))
                if archetype == .reindeer || archetype == .redNoseReindeer {
                    fillRect(&ctx, x: 0.14*u, y: -0.16*u, w: 0.12*u, h: 0.06*u, color: a)
                }
                if archetype == .redNoseReindeer {
                    fillOval(&ctx, x: 0.38*u, y: -0.31*u, w: 0.15*u, h: 0.15*u, color: a.opacity(0.35))
                    fillOval(&ctx, x: 0.41*u, y: -0.28*u, w: 0.09*u, h: 0.09*u, color: a)
                }
            }
            drawEye(&ctx, x: 0.34*u, y: -0.27*u, r: 0.026*u)

        case .blackBear, .hedgehog, .orchardHedgehog, .rabbit, .forestFrog, .wizardToad, .arcticBunny, .jackalope, .polarBear, .yetiCub:
            if archetype == .rabbit || archetype == .arcticBunny || archetype == .jackalope {
                fillOval(&ctx, x: 0.16*u, y: -0.52*u, w: 0.08*u, h: 0.28*u, color: p)
                fillOval(&ctx, x: 0.24*u, y: -0.50*u, w: 0.08*u, h: 0.26*u, color: archetype == .arcticBunny ? s : a)
                fillOval(&ctx, x: -0.40*u, y: -0.06*u, w: 0.14*u, h: 0.14*u, color: s)
                if archetype == .jackalope {
                    var ant = Path()
                    ant.move(to: CGPoint(x: 0.26*u, y: -0.32*u))
                    ant.addLine(to: CGPoint(x: 0.34*u, y: -0.56*u))
                    ctx.stroke(ant, with: .color(a), style: StrokeStyle(lineWidth: 0.035*u, lineCap: .round))
                }
            }
            fillOval(&ctx, x: -0.34*u, y: -0.18*u, w: 0.64*u, h: 0.42*u, color: p)
            if archetype == .orchardHedgehog {
                // Shiny red apple carried on back
                fillOval(&ctx, x: -0.16*u, y: -0.34*u, w: 0.22*u, h: 0.20*u, color: a)
            }
            let faceColor = (archetype == .hedgehog || archetype == .orchardHedgehog || archetype == .yetiCub) ? s : p
            fillOval(&ctx, x: 0.12*u, y: -0.26*u, w: 0.28*u, h: 0.26*u, color: faceColor)
            if archetype == .wizardToad {
                fillTriangle(&ctx, p1: CGPoint(x: 0.10*u, y: -0.24*u), p2: CGPoint(x: 0.25*u, y: -0.56*u), p3: CGPoint(x: 0.40*u, y: -0.24*u), color: s)
            } else if archetype == .blackBear || archetype == .polarBear {
                drawLegPair(&ctx, x1: -0.24*u, x2: 0.10*u, y: 0.14*u, w: 0.12*u, h: 0.22*u, color: p)
                fillOval(&ctx, x: 0.18*u, y: -0.33*u, w: 0.10*u, h: 0.10*u, color: p)
                if archetype == .polarBear {
                    fillRect(&ctx, x: 0.08*u, y: -0.12*u, w: 0.16*u, h: 0.10*u, color: s)
                    fillRect(&ctx, x: 0.10*u, y: -0.04*u, w: 0.08*u, h: 0.18*u, color: a)
                } else {
                    fillOval(&ctx, x: 0.30*u, y: -0.18*u, w: 0.14*u, h: 0.12*u, color: s)
                }
            }
            drawEye(&ctx, x: 0.30*u, y: -0.17*u, r: 0.026*u)

        case .barnOwl, .robin, .lunaMoth, .snowyOwl, .winterCardinal, .moonSprite, .witchOwl, .fruitBat:
            if archetype == .lunaMoth || archetype == .moonSprite || archetype == .fruitBat {
                let flutter = CGFloat(sin(phase * 3.0)) * 0.06 * u
                if archetype == .moonSprite {
                    fillOval(&ctx, x: -0.34*u, y: -0.34*u, w: 0.68*u, h: 0.68*u, color: p.opacity(0.26))
                }
                fillOval(&ctx, x: -0.32*u, y: -0.24*u + flutter, w: 0.36*u, h: 0.36*u, color: archetype == .moonSprite ? s.opacity(0.8) : p)
                fillOval(&ctx, x: -0.02*u, y: -0.24*u - flutter, w: 0.36*u, h: 0.36*u, color: s)
                fillOval(&ctx, x: -0.08*u, y: -0.16*u, w: 0.18*u, h: 0.32*u, color: archetype == .moonSprite ? p : p)
                if archetype == .fruitBat {
                    drawEye(&ctx, x: -0.03*u, y: -0.06*u, r: 0.022*u, color: a)
                    drawEye(&ctx, x: 0.05*u, y: -0.06*u, r: 0.022*u, color: a)
                }
            } else {
                fillOval(&ctx, x: -0.20*u, y: -0.22*u, w: 0.40*u, h: 0.48*u, color: p)
                fillOval(&ctx, x: -0.10*u, y: -0.12*u, w: 0.26*u, h: 0.32*u, color: s)
                fillOval(&ctx, x: -0.14*u, y: -0.36*u, w: 0.30*u, h: 0.26*u, color: (archetype == .barnOwl) ? s : p)
                if archetype == .winterCardinal {
                    fillTriangle(&ctx, p1: CGPoint(x: -0.10*u, y: -0.34*u), p2: CGPoint(x: 0.0*u, y: -0.50*u), p3: CGPoint(x: 0.10*u, y: -0.34*u), color: p)
                    fillTriangle(&ctx, p1: CGPoint(x: 0.13*u, y: -0.27*u), p2: CGPoint(x: 0.25*u, y: -0.23*u), p3: CGPoint(x: 0.13*u, y: -0.19*u), color: a)
                } else if archetype == .witchOwl {
                    fillRect(&ctx, x: -0.20*u, y: -0.38*u, w: 0.42*u, h: 0.05*u, color: s)
                    fillTriangle(&ctx, p1: CGPoint(x: -0.13*u, y: -0.36*u), p2: CGPoint(x: 0.0*u, y: -0.66*u), p3: CGPoint(x: 0.14*u, y: -0.36*u), color: s)
                }
                drawEye(&ctx, x: 0.06*u, y: -0.24*u, r: 0.026*u)
            }

        // =====================================================================
        // 4. DEEP SPACE
        // =====================================================================
        case .ringedPlanet:
            fillOval(&ctx, x: -0.26*u, y: -0.26*u, w: 0.52*u, h: 0.52*u, color: p)
            var ring = Path(ellipseIn: CGRect(x: -0.52*u, y: -0.10*u, width: 1.04*u, height: 0.20*u))
            ctx.stroke(ring, with: .color(a.opacity(0.88)), style: StrokeStyle(lineWidth: 0.06*u))
            ring = Path(ellipseIn: CGRect(x: -0.44*u, y: -0.07*u, width: 0.88*u, height: 0.14*u))
            ctx.stroke(ring, with: .color(s.opacity(0.65)), style: StrokeStyle(lineWidth: 0.03*u))

        case .spiralGalaxy, .ringNebula:
            fillOval(&ctx, x: -0.44*u, y: -0.28*u, w: 0.88*u, h: 0.56*u, color: p.opacity(0.32))
            fillOval(&ctx, x: -0.30*u, y: -0.18*u, w: 0.60*u, h: 0.36*u, color: s.opacity(0.55))
            fillOval(&ctx, x: -0.13*u, y: -0.10*u, w: 0.26*u, h: 0.20*u, color: a)

        case .iceComet, .shootingStar:
            var tail = Path()
            tail.move(to: CGPoint(x: 0.18*u, y: -0.06*u))
            tail.addLine(to: CGPoint(x: -0.58*u, y: 0.16*u))
            tail.addLine(to: CGPoint(x: 0.18*u, y: 0.08*u))
            tail.closeSubpath()
            ctx.fill(tail, with: .color(s.opacity(0.55)))
            fillOval(&ctx, x: 0.06*u, y: -0.14*u, w: 0.28*u, h: 0.28*u, color: p)
            fillOval(&ctx, x: 0.12*u, y: -0.08*u, w: 0.16*u, h: 0.16*u, color: a)

        case .astronaut:
            fillRect(&ctx, x: -0.22*u, y: -0.14*u, w: 0.14*u, h: 0.30*u, color: a)
            fillOval(&ctx, x: -0.16*u, y: -0.16*u, w: 0.34*u, h: 0.42*u, color: p)
            fillOval(&ctx, x: -0.15*u, y: -0.40*u, w: 0.32*u, h: 0.30*u, color: p)
            fillOval(&ctx, x: -0.05*u, y: -0.34*u, w: 0.20*u, h: 0.18*u, color: s)

        case .spaceStation, .spaceProbe, .spaceCapsule:
            fillRect(&ctx, x: -0.48*u, y: -0.12*u, w: 0.28*u, h: 0.24*u, color: s)
            fillRect(&ctx, x: 0.20*u, y: -0.12*u, w: 0.28*u, h: 0.24*u, color: s)
            fillOval(&ctx, x: -0.18*u, y: -0.18*u, w: 0.36*u, h: 0.36*u, color: p)
            fillOval(&ctx, x: -0.07*u, y: -0.07*u, w: 0.14*u, h: 0.14*u, color: a)

        case .asteroid, .crescentMoonlet, .starCluster:
            if archetype == .starCluster {
                for (dx, dy, r) in [(-0.20, -0.10, 0.10), (0.12, -0.16, 0.13), (0.04, 0.12, 0.11), (-0.10, 0.14, 0.08)] {
                    fillOval(&ctx, x: CGFloat(dx)*u, y: CGFloat(dy)*u, w: CGFloat(r)*u, h: CGFloat(r)*u, color: p)
                }
            } else {
                fillOval(&ctx, x: -0.24*u, y: -0.24*u, w: 0.48*u, h: 0.48*u, color: p)
                fillOval(&ctx, x: -0.08*u, y: -0.12*u, w: 0.12*u, h: 0.12*u, color: s)
                fillOval(&ctx, x: 0.06*u, y: 0.04*u, w: 0.09*u, h: 0.09*u, color: s)
            }

        // =====================================================================
        // 5. PREHISTORIC VALLEY (+ LAPRAS)
        // =====================================================================
        case .brachiosaurus:
            drawLegPair(&ctx, x1: -0.26*u, x2: 0.12*u, y: 0.08*u, w: 0.13*u, h: 0.32*u, color: p)
            fillTriangle(&ctx, p1: CGPoint(x: -0.32*u, y: -0.04*u), p2: CGPoint(x: -0.66*u, y: 0.16*u), p3: CGPoint(x: -0.28*u, y: 0.14*u), color: p)
            fillOval(&ctx, x: -0.36*u, y: -0.18*u, w: 0.66*u, h: 0.40*u, color: p)
            var neck = Path()
            neck.move(to: CGPoint(x: 0.16*u, y: -0.04*u))
            neck.addQuadCurve(to: CGPoint(x: 0.34*u, y: -0.70*u), control: CGPoint(x: 0.28*u, y: -0.38*u))
            ctx.stroke(neck, with: .color(p), style: StrokeStyle(lineWidth: 0.13*u, lineCap: .round))
            fillOval(&ctx, x: 0.28*u, y: -0.78*u, w: 0.24*u, h: 0.16*u, color: p)
            fillOval(&ctx, x: 0.33*u, y: -0.83*u, w: 0.11*u, h: 0.09*u, color: s)
            drawEye(&ctx, x: 0.44*u, y: -0.71*u, r: 0.025*u)

        case .triceratops:
            drawLegPair(&ctx, x1: -0.28*u, x2: 0.10*u, y: 0.10*u, w: 0.12*u, h: 0.28*u, color: p)
            fillTriangle(&ctx, p1: CGPoint(x: -0.34*u, y: -0.04*u), p2: CGPoint(x: -0.58*u, y: 0.12*u), p3: CGPoint(x: -0.30*u, y: 0.14*u), color: p)
            fillOval(&ctx, x: -0.38*u, y: -0.20*u, w: 0.70*u, h: 0.42*u, color: p)
            fillOval(&ctx, x: 0.08*u, y: -0.36*u, w: 0.26*u, h: 0.38*u, color: s)
            fillOval(&ctx, x: 0.18*u, y: -0.24*u, w: 0.32*u, h: 0.26*u, color: p)
            fillTriangle(&ctx, p1: CGPoint(x: 0.34*u, y: -0.22*u), p2: CGPoint(x: 0.56*u, y: -0.34*u), p3: CGPoint(x: 0.38*u, y: -0.14*u), color: a)
            fillTriangle(&ctx, p1: CGPoint(x: 0.44*u, y: -0.14*u), p2: CGPoint(x: 0.55*u, y: -0.20*u), p3: CGPoint(x: 0.47*u, y: -0.07*u), color: a)
            drawEye(&ctx, x: 0.36*u, y: -0.13*u, r: 0.025*u)

        case .stegosaurus, .ankylosaurus, .spinosaurus, .crystalSalamander:
            drawLegPair(&ctx, x1: -0.26*u, x2: 0.10*u, y: 0.10*u, w: 0.11*u, h: 0.26*u, color: p)
            if archetype == .spinosaurus {
                fillOval(&ctx, x: -0.28*u, y: -0.42*u, w: 0.50*u, h: 0.38*u, color: s)
            } else {
                for dx in [-0.24, -0.10, 0.04, 0.16] {
                    fillTriangle(
                        &ctx,
                        p1: CGPoint(x: CGFloat(dx - 0.06)*u, y: -0.16*u),
                        p2: CGPoint(x: CGFloat(dx)*u, y: -0.36*u),
                        p3: CGPoint(x: CGFloat(dx + 0.06)*u, y: -0.16*u),
                        color: s
                    )
                }
            }
            fillOval(&ctx, x: -0.38*u, y: -0.20*u, w: 0.70*u, h: 0.38*u, color: p)
            fillTriangle(&ctx, p1: CGPoint(x: -0.34*u, y: -0.06*u), p2: CGPoint(x: -0.64*u, y: 0.04*u), p3: CGPoint(x: -0.32*u, y: 0.10*u), color: p)
            if archetype == .ankylosaurus {
                fillOval(&ctx, x: -0.70*u, y: -0.02*u, w: 0.14*u, h: 0.12*u, color: s)
            }
            fillOval(&ctx, x: 0.24*u, y: -0.18*u, w: 0.26*u, h: 0.20*u, color: p)
            drawEye(&ctx, x: 0.40*u, y: -0.10*u, r: 0.025*u)

        case .tyrannosaurus, .velociraptor, .parasaurolophus, .charmander:
            drawLegPair(&ctx, x1: -0.10*u, x2: 0.06*u, y: 0.10*u, w: 0.10*u, h: 0.30*u, color: p)
            fillTriangle(&ctx, p1: CGPoint(x: -0.22*u, y: -0.10*u), p2: CGPoint(x: -0.62*u, y: 0.04*u), p3: CGPoint(x: -0.18*u, y: 0.12*u), color: p)
            if archetype == .charmander {
                // Flickering golden tail flame
                fillOval(&ctx, x: -0.70*u, y: -0.12*u, w: 0.16*u, h: 0.22*u, color: a)
            }
            fillOval(&ctx, x: -0.26*u, y: -0.22*u, w: 0.52*u, h: 0.38*u, color: p)
            fillOval(&ctx, x: -0.12*u, y: -0.08*u, w: 0.32*u, h: 0.22*u, color: s)
            let headW: CGFloat = (archetype == .tyrannosaurus) ? 0.36*u : 0.28*u
            let headH: CGFloat = (archetype == .tyrannosaurus) ? 0.26*u : 0.22*u
            fillOval(&ctx, x: 0.10*u, y: -0.40*u, w: headW, h: headH, color: p)
            if archetype == .parasaurolophus {
                var crest = Path()
                crest.move(to: CGPoint(x: 0.20*u, y: -0.36*u))
                crest.addLine(to: CGPoint(x: -0.04*u, y: -0.52*u))
                ctx.stroke(crest, with: .color(s), style: StrokeStyle(lineWidth: 0.065*u, lineCap: .round))
            }
            fillRect(&ctx, x: 0.18*u, y: -0.10*u, w: 0.11*u, h: 0.05*u, color: p)
            drawEye(&ctx, x: 0.30*u, y: -0.31*u, r: 0.026*u)

        case .pterosaur, .quetzalcoatlus:
            let flap = CGFloat(sin(phase * 1.8)) * 0.10 * u
            fillTriangle(&ctx, p1: CGPoint(x: 0.05*u, y: 0), p2: CGPoint(x: -0.36*u, y: -0.44*u + flap), p3: CGPoint(x: -0.24*u, y: 0.08*u), color: p)
            fillTriangle(&ctx, p1: CGPoint(x: 0.05*u, y: 0), p2: CGPoint(x: -0.22*u, y: 0.38*u - flap), p3: CGPoint(x: 0.22*u, y: 0.06*u), color: s)
            fillOval(&ctx, x: -0.18*u, y: -0.10*u, w: 0.38*u, h: 0.20*u, color: p)
            fillTriangle(&ctx, p1: CGPoint(x: 0.16*u, y: -0.14*u), p2: CGPoint(x: -0.04*u, y: -0.26*u), p3: CGPoint(x: 0.24*u, y: -0.04*u), color: s)
            fillTriangle(&ctx, p1: CGPoint(x: 0.18*u, y: -0.14*u), p2: CGPoint(x: 0.56*u, y: -0.06*u), p3: CGPoint(x: 0.18*u, y: 0.0*u), color: a)
            drawEye(&ctx, x: 0.24*u, y: -0.08*u, r: 0.024*u)

        case .plesiosaur, .hippocamp, .lapras:
            fillOval(&ctx, x: -0.34*u, y: -0.10*u, w: 0.58*u, h: 0.30*u, color: p)
            if archetype == .lapras {
                fillOval(&ctx, x: -0.30*u, y: -0.24*u, w: 0.44*u, h: 0.26*u, color: s)
            }
            fillOval(&ctx, x: -0.22*u, y: 0.10*u, w: 0.20*u, h: 0.12*u, color: archetype == .lapras ? p : s)
            fillOval(&ctx, x: 0.02*u, y: 0.10*u, w: 0.22*u, h: 0.12*u, color: archetype == .lapras ? p : s)
            var neck = Path()
            neck.move(to: CGPoint(x: 0.16*u, y: -0.02*u))
            neck.addQuadCurve(to: CGPoint(x: 0.32*u, y: -0.44*u), control: CGPoint(x: 0.30*u, y: -0.20*u))
            ctx.stroke(neck, with: .color(p), style: StrokeStyle(lineWidth: 0.10*u, lineCap: .round))
            fillOval(&ctx, x: 0.24*u, y: -0.52*u, w: 0.24*u, h: 0.16*u, color: p)
            if archetype == .hippocamp {
                var curlTail = Path()
                curlTail.move(to: CGPoint(x: -0.32*u, y: 0.02*u))
                curlTail.addQuadCurve(to: CGPoint(x: -0.54*u, y: -0.16*u), control: CGPoint(x: -0.56*u, y: 0.14*u))
                ctx.stroke(curlTail, with: .color(a), style: StrokeStyle(lineWidth: 0.08*u, lineCap: .round))
            }
            drawEye(&ctx, x: 0.39*u, y: -0.45*u, r: 0.024*u)

        // =====================================================================
        // 6. MYTHICAL REALM (+ CHARIZARD & PUMPKIN STEED)
        // =====================================================================
        case .unicorn, .pegasus, .pumpkinSteed:
            fillOval(&ctx, x: -0.54*u, y: -0.14*u, w: 0.26*u, h: 0.18*u, color: archetype == .pumpkinSteed ? p : s)
            drawLegPair(&ctx, x1: -0.25*u, x2: 0.14*u, y: 0.10*u, w: 0.085*u, h: 0.30*u, color: p)
            if archetype == .pegasus {
                let flap = CGFloat(sin(phase * 1.9)) * 0.08 * u
                fillOval(&ctx, x: -0.22*u, y: -0.48*u + flap, w: 0.38*u, h: 0.36*u, color: s)
            }
            fillOval(&ctx, x: -0.36*u, y: -0.16*u, w: 0.66*u, h: 0.34*u, color: p)
            fillOval(&ctx, x: 0.14*u, y: -0.38*u, w: 0.20*u, h: 0.32*u, color: p)
            fillOval(&ctx, x: 0.22*u, y: -0.44*u, w: 0.26*u, h: 0.18*u, color: p)
            if archetype == .unicorn {
                fillOval(&ctx, x: 0.10*u, y: -0.38*u, w: 0.10*u, h: 0.26*u, color: s)
                fillTriangle(&ctx, p1: CGPoint(x: 0.34*u, y: -0.42*u), p2: CGPoint(x: 0.52*u, y: -0.64*u), p3: CGPoint(x: 0.42*u, y: -0.38*u), color: a)
            } else if archetype == .pumpkinSteed {
                // Cloaked rider holding glowing pumpkin head
                fillTriangle(&ctx, p1: CGPoint(x: -0.18*u, y: -0.14*u), p2: CGPoint(x: -0.02*u, y: -0.54*u), p3: CGPoint(x: 0.12*u, y: -0.14*u), color: p)
                fillOval(&ctx, x: 0.06*u, y: -0.62*u, w: 0.22*u, h: 0.20*u, color: s)
                fillOval(&ctx, x: 0.13*u, y: -0.56*u, w: 0.06*u, h: 0.06*u, color: a)
            }
            drawEye(&ctx, x: 0.38*u, y: -0.37*u, r: 0.026*u, color: archetype == .pumpkinSteed ? a : Color(hex: 0x1A181C))

        case .starDragon, .griffin, .charizard:
            let flap = CGFloat(sin(phase * 1.7)) * 0.08 * u
            fillTriangle(&ctx, p1: CGPoint(x: -0.06*u, y: -0.10*u), p2: CGPoint(x: -0.32*u, y: -0.56*u + flap), p3: CGPoint(x: 0.18*u, y: -0.24*u), color: s)
            drawLegPair(&ctx, x1: -0.26*u, x2: 0.12*u, y: 0.10*u, w: 0.11*u, h: 0.28*u, color: p)
            fillTriangle(&ctx, p1: CGPoint(x: -0.32*u, y: -0.04*u), p2: CGPoint(x: -0.64*u, y: 0.08*u), p3: CGPoint(x: -0.28*u, y: 0.12*u), color: p)
            if archetype == .charizard {
                fillOval(&ctx, x: -0.72*u, y: -0.06*u, w: 0.16*u, h: 0.22*u, color: a)
            }
            fillOval(&ctx, x: -0.36*u, y: -0.18*u, w: 0.68*u, h: 0.38*u, color: p)
            let headColor = (archetype == .griffin) ? s : p
            fillOval(&ctx, x: 0.18*u, y: -0.36*u, w: 0.28*u, h: 0.24*u, color: headColor)
            if archetype == .starDragon {
                fillTriangle(&ctx, p1: CGPoint(x: 0.22*u, y: -0.34*u), p2: CGPoint(x: 0.12*u, y: -0.52*u), p3: CGPoint(x: 0.30*u, y: -0.34*u), color: a)
                fillOval(&ctx, x: 0.50*u, y: -0.24*u, w: 0.07*u, h: 0.07*u, color: a)
            } else if archetype == .griffin {
                fillTriangle(&ctx, p1: CGPoint(x: 0.42*u, y: -0.28*u), p2: CGPoint(x: 0.54*u, y: -0.21*u), p3: CGPoint(x: 0.42*u, y: -0.17*u), color: a)
            }
            drawEye(&ctx, x: 0.36*u, y: -0.26*u, r: 0.026*u)

        case .phoenix:
            let flap = CGFloat(sin(phase * 2.1)) * 0.09 * u
            for dy in [-0.08, 0.02, 0.12] {
                fillOval(&ctx, x: -0.60*u, y: CGFloat(dy)*u, w: 0.38*u, h: 0.09*u, color: s)
            }
            fillOval(&ctx, x: -0.22*u, y: -0.44*u + flap, w: 0.42*u, h: 0.36*u, color: p)
            fillOval(&ctx, x: -0.24*u, y: -0.16*u, w: 0.50*u, h: 0.32*u, color: p)
            fillOval(&ctx, x: 0.14*u, y: -0.28*u, w: 0.24*u, h: 0.22*u, color: s)
            fillTriangle(&ctx, p1: CGPoint(x: 0.34*u, y: -0.22*u), p2: CGPoint(x: 0.46*u, y: -0.17*u), p3: CGPoint(x: 0.34*u, y: -0.13*u), color: a)
            drawEye(&ctx, x: 0.29*u, y: -0.20*u, r: 0.024*u)

        // =====================================================================
        // 7. CHRISTMAS VILLAGE
        // =====================================================================
        case .snowman:
            fillOval(&ctx, x: -0.26*u, y: 0.0*u, w: 0.52*u, h: 0.40*u, color: p)
            fillOval(&ctx, x: -0.20*u, y: -0.28*u, w: 0.40*u, h: 0.34*u, color: p)
            fillOval(&ctx, x: -0.15*u, y: -0.52*u, w: 0.30*u, h: 0.28*u, color: p)
            fillRect(&ctx, x: -0.18*u, y: -0.55*u, w: 0.36*u, h: 0.05*u, color: Color(hex: 0x22262E))
            fillRect(&ctx, x: -0.12*u, y: -0.73*u, w: 0.24*u, h: 0.19*u, color: Color(hex: 0x22262E))
            fillRect(&ctx, x: -0.16*u, y: -0.29*u, w: 0.32*u, h: 0.08*u, color: s)
            fillRect(&ctx, x: 0.04*u, y: -0.24*u, w: 0.08*u, h: 0.18*u, color: s)
            fillTriangle(&ctx, p1: CGPoint(x: 0.08*u, y: -0.41*u), p2: CGPoint(x: 0.26*u, y: -0.37*u), p3: CGPoint(x: 0.08*u, y: -0.34*u), color: a)
            drawEye(&ctx, x: 0.05*u, y: -0.43*u, r: 0.024*u)

        case .gingerbread:
            drawLegPair(&ctx, x1: -0.16*u, x2: 0.04*u, y: 0.10*u, w: 0.12*u, h: 0.26*u, color: p)
            fillRect(&ctx, x: -0.34*u, y: -0.16*u, w: 0.68*u, h: 0.12*u, color: p)
            fillOval(&ctx, x: -0.18*u, y: -0.22*u, w: 0.36*u, h: 0.38*u, color: p)
            fillOval(&ctx, x: -0.17*u, y: -0.50*u, w: 0.34*u, h: 0.30*u, color: p)
            fillOval(&ctx, x: -0.04*u, y: -0.12*u, w: 0.08*u, h: 0.08*u, color: a)
            fillOval(&ctx, x: -0.04*u, y: 0.0*u, w: 0.08*u, h: 0.08*u, color: s)
            drawEye(&ctx, x: -0.05*u, y: -0.37*u, r: 0.024*u, color: s)
            drawEye(&ctx, x: 0.07*u, y: -0.37*u, r: 0.024*u, color: s)

        case .scarfPenguin:
            fillOval(&ctx, x: -0.22*u, y: -0.26*u, w: 0.44*u, h: 0.60*u, color: p)
            fillOval(&ctx, x: -0.13*u, y: -0.16*u, w: 0.30*u, h: 0.44*u, color: s)
            fillRect(&ctx, x: -0.18*u, y: -0.22*u, w: 0.36*u, h: 0.08*u, color: a)
            fillTriangle(&ctx, p1: CGPoint(x: 0.14*u, y: -0.32*u), p2: CGPoint(x: 0.27*u, y: -0.28*u), p3: CGPoint(x: 0.14*u, y: -0.24*u), color: Color(hex: 0xF59E28))
            drawEye(&ctx, x: 0.08*u, y: -0.33*u, r: 0.024*u, color: .white)

        case .holidayElf, .nutcracker, .scarecrow, .friendlySkeleton:
            drawLegPair(&ctx, x1: -0.14*u, x2: 0.04*u, y: 0.12*u, w: 0.10*u, h: 0.26*u, color: (archetype == .friendlySkeleton) ? p : s)
            if archetype == .scarecrow {
                fillRect(&ctx, x: -0.38*u, y: -0.18*u, w: 0.76*u, h: 0.10*u, color: p)
            }
            fillRect(&ctx, x: -0.18*u, y: -0.22*u, w: 0.36*u, h: 0.38*u, color: (archetype == .scarecrow) ? s : p)
            if archetype == .friendlySkeleton {
                for ry in [-0.14, -0.04, 0.06] {
                    fillRect(&ctx, x: -0.14*u, y: CGFloat(ry)*u, w: 0.28*u, h: 0.04*u, color: Color(hex: 0x262235))
                }
                fillOval(&ctx, x: -0.07*u, y: -0.23*u, w: 0.14*u, h: 0.08*u, color: a)
            }
            let headTone: Color = {
                switch archetype {
                case .holidayElf: return s
                case .nutcracker: return Color(hex: 0xF5D5B8)
                case .scarecrow, .friendlySkeleton: return p
                default: return s
                }
            }()
            fillOval(&ctx, x: -0.15*u, y: -0.46*u, w: 0.30*u, h: 0.26*u, color: headTone)

            if archetype == .holidayElf {
                fillTriangle(&ctx, p1: CGPoint(x: -0.17*u, y: -0.43*u), p2: CGPoint(x: -0.04*u, y: -0.74*u), p3: CGPoint(x: 0.16*u, y: -0.43*u), color: p)
                fillOval(&ctx, x: -0.08*u, y: -0.79*u, w: 0.09*u, h: 0.09*u, color: Color(hex: 0xF5C842))
            } else if archetype == .nutcracker {
                fillRect(&ctx, x: -0.16*u, y: -0.74*u, w: 0.32*u, h: 0.30*u, color: s)
                fillOval(&ctx, x: -0.04*u, y: -0.12*u, w: 0.07*u, h: 0.07*u, color: a)
            } else if archetype == .scarecrow {
                fillRect(&ctx, x: -0.24*u, y: -0.47*u, w: 0.48*u, h: 0.06*u, color: a)
                fillTriangle(&ctx, p1: CGPoint(x: -0.16*u, y: -0.45*u), p2: CGPoint(x: 0.0*u, y: -0.72*u), p3: CGPoint(x: 0.16*u, y: -0.45*u), color: a)
            }
            drawEye(&ctx, x: 0.06*u, y: -0.34*u, r: 0.023*u)

        case .santaSleigh:
            var runner = Path()
            runner.move(to: CGPoint(x: -0.46*u, y: 0.18*u))
            runner.addLine(to: CGPoint(x: 0.34*u, y: 0.18*u))
            runner.addQuadCurve(to: CGPoint(x: 0.50*u, y: -0.04*u), control: CGPoint(x: 0.48*u, y: 0.18*u))
            ctx.stroke(runner, with: .color(s), style: StrokeStyle(lineWidth: 0.05*u, lineCap: .round))
            fillOval(&ctx, x: -0.38*u, y: -0.28*u, w: 0.34*u, h: 0.32*u, color: a)
            fillRect(&ctx, x: -0.42*u, y: -0.12*u, w: 0.76*u, h: 0.24*u, color: p)
            fillOval(&ctx, x: 0.16*u, y: -0.22*u, w: 0.24*u, h: 0.26*u, color: p)
            fillRect(&ctx, x: -0.38*u, y: -0.04*u, w: 0.66*u, h: 0.045*u, color: s)

        // =====================================================================
        // 8. HALLOWEEN HOLLOW
        // =====================================================================
        case .jackOLantern, .harvestGourd:
            fillRect(&ctx, x: -0.05*u, y: -0.34*u, w: 0.10*u, h: 0.14*u, color: a)
            fillOval(&ctx, x: -0.32*u, y: -0.22*u, w: 0.64*u, h: 0.48*u, color: p)
            if archetype == .jackOLantern {
                fillTriangle(&ctx, p1: CGPoint(x: -0.16*u, y: -0.04*u), p2: CGPoint(x: -0.09*u, y: -0.14*u), p3: CGPoint(x: -0.02*u, y: -0.04*u), color: s)
                fillTriangle(&ctx, p1: CGPoint(x: 0.04*u, y: -0.04*u), p2: CGPoint(x: 0.11*u, y: -0.14*u), p3: CGPoint(x: 0.18*u, y: -0.04*u), color: s)
                fillOval(&ctx, x: -0.14*u, y: 0.04*u, w: 0.30*u, h: 0.11*u, color: s)
            } else {
                fillOval(&ctx, x: 0.10*u, y: -0.08*u, w: 0.30*u, h: 0.34*u, color: s)
            }

        case .friendlyGhost:
            fillOval(&ctx, x: -0.24*u, y: -0.34*u, w: 0.48*u, h: 0.56*u, color: p)
            for wx in [-0.18, -0.04, 0.10] {
                fillOval(&ctx, x: CGFloat(wx)*u, y: 0.12*u, w: 0.14*u, h: 0.16*u, color: p)
            }
            drawEye(&ctx, x: -0.02*u, y: -0.12*u, r: 0.03*u, color: a)
            drawEye(&ctx, x: 0.11*u, y: -0.12*u, r: 0.03*u, color: a)

        case .candyCorn, .pumpkinPie:
            if archetype == .candyCorn {
                fillTriangle(&ctx, p1: CGPoint(x: -0.26*u, y: 0.24*u), p2: CGPoint(x: 0, y: -0.36*u), p3: CGPoint(x: 0.26*u, y: 0.24*u), color: s)
                fillTriangle(&ctx, p1: CGPoint(x: -0.18*u, y: 0.06*u), p2: CGPoint(x: 0, y: -0.36*u), p3: CGPoint(x: 0.18*u, y: 0.06*u), color: p)
                fillTriangle(&ctx, p1: CGPoint(x: -0.09*u, y: -0.15*u), p2: CGPoint(x: 0, y: -0.36*u), p3: CGPoint(x: 0.09*u, y: -0.15*u), color: a)
                drawEye(&ctx, x: -0.05*u, y: 0.02*u, r: 0.022*u)
                drawEye(&ctx, x: 0.06*u, y: 0.02*u, r: 0.022*u)
            } else {
                // Warm Pumpkin Pie slice + whipped cream puff
                fillRect(&ctx, x: -0.32*u, y: -0.16*u, w: 0.10*u, h: 0.36*u, color: s)
                fillTriangle(&ctx, p1: CGPoint(x: -0.24*u, y: -0.14*u), p2: CGPoint(x: 0.34*u, y: 0.06*u), p3: CGPoint(x: -0.24*u, y: 0.20*u), color: p)
                fillOval(&ctx, x: -0.08*u, y: -0.14*u, w: 0.18*u, h: 0.16*u, color: a)
                drawEye(&ctx, x: 0.08*u, y: 0.04*u, r: 0.022*u)
            }

        case .moonWitch:
            // Flying broomstick + witch hat silhouette
            var broom = Path()
            broom.move(to: CGPoint(x: -0.52*u, y: 0.12*u))
            broom.addLine(to: CGPoint(x: 0.44*u, y: -0.04*u))
            ctx.stroke(broom, with: .color(s), style: StrokeStyle(lineWidth: 0.05*u, lineCap: .round))
            fillTriangle(&ctx, p1: CGPoint(x: -0.46*u, y: 0.10*u), p2: CGPoint(x: -0.70*u, y: 0.0*u), p3: CGPoint(x: -0.66*u, y: 0.24*u), color: a)
            fillTriangle(&ctx, p1: CGPoint(x: -0.14*u, y: 0.08*u), p2: CGPoint(x: 0.02*u, y: -0.32*u), p3: CGPoint(x: 0.18*u, y: 0.04*u), color: p)
            fillOval(&ctx, x: -0.05*u, y: -0.44*u, w: 0.18*u, h: 0.18*u, color: a)
            fillTriangle(&ctx, p1: CGPoint(x: -0.14*u, y: -0.42*u), p2: CGPoint(x: 0.02*u, y: -0.70*u), p3: CGPoint(x: 0.18*u, y: -0.42*u), color: p)

        // =====================================================================
        // 9. THANKSGIVING HARVEST
        // =====================================================================
        case .turkey, .paradeTurkey:
            // Magnificent fanned tail wheel behind turkey body
            fillOval(&ctx, x: -0.44*u, y: -0.42*u, w: 0.68*u, h: 0.62*u, color: s)
            fillOval(&ctx, x: -0.34*u, y: -0.32*u, w: 0.48*u, h: 0.44*u, color: p)
            drawLegPair(&ctx, x1: -0.08*u, x2: 0.06*u, y: 0.14*u, w: 0.04*u, h: 0.20*u, color: Color(hex: 0xE69D35))
            fillOval(&ctx, x: -0.22*u, y: -0.14*u, w: 0.46*u, h: 0.36*u, color: p)
            fillOval(&ctx, x: 0.12*u, y: -0.32*u, w: 0.22*u, h: 0.22*u, color: p)
            // Red wattle
            fillOval(&ctx, x: 0.26*u, y: -0.22*u, w: 0.08*u, h: 0.13*u, color: Color(hex: 0xE03E3E))
            if archetype == .paradeTurkey {
                fillRect(&ctx, x: 0.08*u, y: -0.34*u, w: 0.30*u, h: 0.05*u, color: a)
                fillRect(&ctx, x: 0.13*u, y: -0.52*u, w: 0.20*u, h: 0.19*u, color: a)
            }
            drawEye(&ctx, x: 0.26*u, y: -0.25*u, r: 0.024*u)

        case .cornucopia:
            fillTriangle(&ctx, p1: CGPoint(x: 0.18*u, y: -0.24*u), p2: CGPoint(x: -0.52*u, y: -0.04*u), p3: CGPoint(x: 0.18*u, y: 0.22*u), color: p)
            fillOval(&ctx, x: 0.06*u, y: -0.24*u, w: 0.26*u, h: 0.46*u, color: p)
            fillOval(&ctx, x: 0.16*u, y: -0.10*u, w: 0.24*u, h: 0.24*u, color: s)
            fillOval(&ctx, x: 0.28*u, y: 0.02*u, w: 0.16*u, h: 0.16*u, color: a)

        // =====================================================================
        // 10. POKÉMON MEADOW
        // =====================================================================
        case .pikachu:
            // Zigzag lightning tail
            fillTriangle(&ctx, p1: CGPoint(x: -0.22*u, y: 0.04*u), p2: CGPoint(x: -0.56*u, y: -0.30*u), p3: CGPoint(x: -0.34*u, y: -0.06*u), color: p)
            drawLegPair(&ctx, x1: -0.18*u, x2: 0.06*u, y: 0.14*u, w: 0.10*u, h: 0.18*u, color: p)
            fillOval(&ctx, x: -0.24*u, y: -0.16*u, w: 0.48*u, h: 0.38*u, color: p)
            fillOval(&ctx, x: -0.18*u, y: -0.42*u, w: 0.38*u, h: 0.32*u, color: p)
            // Long ears with black tips
            fillTriangle(&ctx, p1: CGPoint(x: -0.14*u, y: -0.38*u), p2: CGPoint(x: -0.26*u, y: -0.72*u), p3: CGPoint(x: -0.02*u, y: -0.40*u), color: p)
            fillTriangle(&ctx, p1: CGPoint(x: 0.04*u, y: -0.40*u), p2: CGPoint(x: 0.20*u, y: -0.72*u), p3: CGPoint(x: 0.16*u, y: -0.38*u), color: p)
            fillOval(&ctx, x: -0.27*u, y: -0.73*u, w: 0.08*u, h: 0.08*u, color: s)
            fillOval(&ctx, x: 0.16*u, y: -0.73*u, w: 0.08*u, h: 0.08*u, color: s)
            // Rosy electric cheeks
            fillOval(&ctx, x: 0.06*u, y: -0.26*u, w: 0.09*u, h: 0.09*u, color: a)
            drawEye(&ctx, x: 0.08*u, y: -0.31*u, r: 0.026*u)

        case .bulbasaur, .squirtle:
            if archetype == .bulbasaur {
                drawLegPair(&ctx, x1: -0.24*u, x2: 0.10*u, y: 0.10*u, w: 0.12*u, h: 0.22*u, color: p)
                // Green plant bulb on back
                fillOval(&ctx, x: -0.30*u, y: -0.38*u, w: 0.44*u, h: 0.34*u, color: s)
                fillOval(&ctx, x: -0.28*u, y: -0.16*u, w: 0.56*u, h: 0.34*u, color: p)
                fillOval(&ctx, x: 0.08*u, y: -0.24*u, w: 0.28*u, h: 0.24*u, color: p)
                drawEye(&ctx, x: 0.28*u, y: -0.14*u, r: 0.028*u, color: a)
            } else {
                // Curly blue wave tail + brown shell
                fillOval(&ctx, x: -0.46*u, y: -0.06*u, w: 0.22*u, h: 0.22*u, color: p)
                drawLegPair(&ctx, x1: -0.16*u, x2: 0.04*u, y: 0.12*u, w: 0.10*u, h: 0.22*u, color: p)
                fillOval(&ctx, x: -0.28*u, y: -0.22*u, w: 0.40*u, h: 0.42*u, color: s)
                fillOval(&ctx, x: -0.16*u, y: -0.18*u, w: 0.32*u, h: 0.36*u, color: a)
                fillOval(&ctx, x: -0.04*u, y: -0.42*u, w: 0.28*u, h: 0.26*u, color: p)
                drawEye(&ctx, x: 0.14*u, y: -0.31*u, r: 0.026*u)
            }

        case .jigglypuff, .togepi, .snorlax, .gengar:
            if archetype == .snorlax {
                fillOval(&ctx, x: -0.40*u, y: -0.26*u, w: 0.80*u, h: 0.60*u, color: p)
                fillOval(&ctx, x: -0.28*u, y: -0.16*u, w: 0.56*u, h: 0.44*u, color: s)
                fillOval(&ctx, x: -0.22*u, y: -0.48*u, w: 0.44*u, h: 0.32*u, color: p)
                fillOval(&ctx, x: -0.14*u, y: -0.42*u, w: 0.28*u, h: 0.22*u, color: s)
                fillTriangle(&ctx, p1: CGPoint(x: -0.20*u, y: -0.44*u), p2: CGPoint(x: -0.14*u, y: -0.58*u), p3: CGPoint(x: -0.06*u, y: -0.44*u), color: p)
                fillTriangle(&ctx, p1: CGPoint(x: 0.06*u, y: -0.44*u), p2: CGPoint(x: 0.14*u, y: -0.58*u), p3: CGPoint(x: 0.20*u, y: -0.44*u), color: p)
                // Sleepy closed eyes
                fillRect(&ctx, x: -0.08*u, y: -0.33*u, w: 0.07*u, h: 0.025*u, color: a)
                fillRect(&ctx, x: 0.03*u, y: -0.33*u, w: 0.07*u, h: 0.025*u, color: a)
            } else if archetype == .gengar {
                fillTriangle(&ctx, p1: CGPoint(x: -0.26*u, y: -0.20*u), p2: CGPoint(x: -0.34*u, y: -0.48*u), p3: CGPoint(x: -0.08*u, y: -0.30*u), color: p)
                fillTriangle(&ctx, p1: CGPoint(x: 0.08*u, y: -0.30*u), p2: CGPoint(x: 0.32*u, y: -0.48*u), p3: CGPoint(x: 0.26*u, y: -0.20*u), color: p)
                fillOval(&ctx, x: -0.32*u, y: -0.32*u, w: 0.64*u, h: 0.60*u, color: p)
                // Wide grin & red eyes
                fillOval(&ctx, x: -0.14*u, y: -0.02*u, w: 0.32*u, h: 0.12*u, color: s)
                drawEye(&ctx, x: -0.06*u, y: -0.14*u, r: 0.03*u, color: a)
                drawEye(&ctx, x: 0.12*u, y: -0.14*u, r: 0.03*u, color: a)
            } else if archetype == .togepi {
                // Spiked crown + patterned eggshell
                for sx in [-0.14, 0.0, 0.14] {
                    fillTriangle(&ctx, p1: CGPoint(x: CGFloat(sx - 0.07)*u, y: -0.24*u), p2: CGPoint(x: CGFloat(sx)*u, y: -0.44*u), p3: CGPoint(x: CGFloat(sx + 0.07)*u, y: -0.24*u), color: s)
                }
                fillOval(&ctx, x: -0.22*u, y: -0.30*u, w: 0.44*u, h: 0.34*u, color: s)
                fillOval(&ctx, x: -0.26*u, y: -0.12*u, w: 0.52*u, h: 0.42*u, color: p)
                fillTriangle(&ctx, p1: CGPoint(x: -0.10*u, y: 0.08*u), p2: CGPoint(x: -0.04*u, y: -0.02*u), p3: CGPoint(x: 0.02*u, y: 0.08*u), color: a)
                drawEye(&ctx, x: -0.05*u, y: -0.19*u, r: 0.022*u)
                drawEye(&ctx, x: 0.07*u, y: -0.19*u, r: 0.022*u)
            } else {
                // Jigglypuff
                fillTriangle(&ctx, p1: CGPoint(x: -0.22*u, y: -0.18*u), p2: CGPoint(x: -0.28*u, y: -0.42*u), p3: CGPoint(x: -0.06*u, y: -0.28*u), color: p)
                fillTriangle(&ctx, p1: CGPoint(x: 0.06*u, y: -0.28*u), p2: CGPoint(x: 0.28*u, y: -0.42*u), p3: CGPoint(x: 0.22*u, y: -0.18*u), color: p)
                fillOval(&ctx, x: -0.28*u, y: -0.28*u, w: 0.56*u, h: 0.54*u, color: p)
                drawEye(&ctx, x: -0.06*u, y: -0.06*u, r: 0.045*u, color: s)
                drawEye(&ctx, x: 0.12*u, y: -0.06*u, r: 0.045*u, color: s)
            }

        case .mew:
            var tail = Path()
            tail.move(to: CGPoint(x: -0.14*u, y: 0.06*u))
            tail.addQuadCurve(to: CGPoint(x: -0.46*u, y: -0.34*u), control: CGPoint(x: -0.52*u, y: 0.10*u))
            ctx.stroke(tail, with: .color(p), style: StrokeStyle(lineWidth: 0.045*u, lineCap: .round))
            fillOval(&ctx, x: -0.50*u, y: -0.40*u, w: 0.11*u, h: 0.09*u, color: p)
            fillOval(&ctx, x: -0.18*u, y: -0.12*u, w: 0.34*u, h: 0.36*u, color: p)
            fillOval(&ctx, x: -0.12*u, y: -0.36*u, w: 0.30*u, h: 0.26*u, color: p)
            drawEye(&ctx, x: 0.08*u, y: -0.24*u, r: 0.032*u, color: s)

        case .blackCat:
            var witchCatTail = Path()
            witchCatTail.move(to: CGPoint(x: -0.18*u, y: 0.08*u))
            witchCatTail.addQuadCurve(to: CGPoint(x: -0.42*u, y: -0.16*u), control: CGPoint(x: -0.38*u, y: 0.12*u))
            ctx.stroke(witchCatTail, with: .color(p), style: StrokeStyle(lineWidth: 0.07*u, lineCap: .round))
            drawLegPair(&ctx, x1: -0.14*u, x2: 0.04*u, y: 0.12*u, w: 0.09*u, h: 0.22*u, color: p)
            fillOval(&ctx, x: -0.18*u, y: -0.20*u, w: 0.36*u, h: 0.36*u, color: p)
            fillOval(&ctx, x: -0.18*u, y: -0.46*u, w: 0.36*u, h: 0.30*u, color: p)
            fillTriangle(&ctx, p1: CGPoint(x: -0.16*u, y: -0.40*u), p2: CGPoint(x: -0.18*u, y: -0.62*u), p3: CGPoint(x: -0.02*u, y: -0.44*u), color: p)
            fillTriangle(&ctx, p1: CGPoint(x: 0.02*u, y: -0.44*u), p2: CGPoint(x: 0.18*u, y: -0.62*u), p3: CGPoint(x: 0.16*u, y: -0.40*u), color: p)
            fillRect(&ctx, x: -0.18*u, y: -0.49*u, w: 0.36*u, h: 0.05*u, color: s)
            fillTriangle(&ctx, p1: CGPoint(x: -0.11*u, y: -0.48*u), p2: CGPoint(x: 0.0*u, y: -0.74*u), p3: CGPoint(x: 0.11*u, y: -0.48*u), color: s)
            drawEye(&ctx, x: 0.08*u, y: -0.32*u, r: 0.028*u, color: a)

        // =====================================================================
        // 11. DOG MAN PATROL (Book-Accurate Dav Pilkey Graphic Novel Renderers)
        // =====================================================================
        case .dogManHero, .barkKnight:
            let ink = Color(hex: 0x181414)
            let lw = max(1.4, 0.028 * u)
            let isKnight = (archetype == .barkKnight)

            if isKnight {
                var cape = Path()
                cape.move(to: CGPoint(x: -0.06*u, y: -0.18*u))
                cape.addQuadCurve(to: CGPoint(x: -0.56*u, y: 0.24*u), control: CGPoint(x: -0.46*u, y: -0.06*u))
                cape.addQuadCurve(to: CGPoint(x: -0.36*u, y: 0.27*u), control: CGPoint(x: -0.43*u, y: 0.17*u))
                cape.addQuadCurve(to: CGPoint(x: -0.16*u, y: 0.28*u), control: CGPoint(x: -0.25*u, y: 0.19*u))
                cape.addLine(to: CGPoint(x: -0.04*u, y: 0.14*u))
                cape.closeSubpath()
                ctx.fill(cape, with: .color(s))
                ctx.stroke(cape, with: .color(ink), style: StrokeStyle(lineWidth: lw, lineCap: .round, lineJoin: .round))
            }

            let legCol = isKnight ? a : Color(hex: 0x1C4580)
            let bootCol = isKnight ? s : Color(hex: 0x5C3A24)
            let suitCol = isKnight ? a : s
            let handCol = isKnight ? s : Color(hex: 0xF5CCA8)

            inkedRoundRect(&ctx, x: -0.15*u, y: 0.12*u, w: 0.11*u, h: 0.22*u, r: 0.04*u, fill: legCol, stroke: ink, lw: lw)
            inkedRoundRect(&ctx, x: 0.03*u, y: 0.12*u, w: 0.11*u, h: 0.22*u, r: 0.04*u, fill: legCol, stroke: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: -0.08*u, cy: 0.36*u, rx: 0.08*u, ry: 0.045*u, fill: bootCol, stroke: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: 0.10*u, cy: 0.36*u, rx: 0.08*u, ry: 0.045*u, fill: bootCol, stroke: ink, lw: lw)

            inkedRoundRect(&ctx, x: -0.25*u, y: -0.15*u, w: 0.10*u, h: 0.23*u, r: 0.05*u, fill: suitCol, stroke: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: -0.20*u, cy: 0.10*u, rx: 0.048*u, ry: 0.048*u, fill: handCol, stroke: ink, lw: lw)
            inkedRoundRect(&ctx, x: -0.18*u, y: -0.18*u, w: 0.36*u, h: 0.33*u, r: 0.07*u, fill: suitCol, stroke: ink, lw: lw)

            if isKnight {
                for (bx, by) in [(-0.055, -0.055), (-0.055, -0.022), (0.065, -0.055), (0.065, -0.022)] {
                    inkedOvalCenter(&ctx, cx: CGFloat(bx)*u, cy: CGFloat(by)*u, rx: 0.024*u, ry: 0.021*u, fill: .white, stroke: ink, lw: lw * 0.75)
                }
                inkedRoundRect(&ctx, x: -0.058*u, y: -0.054*u, w: 0.126*u, h: 0.031*u, r: 0.01*u, fill: .white, stroke: nil, lw: 0)
                var boneEdge = Path()
                boneEdge.move(to: CGPoint(x: -0.038*u, y: -0.055*u))
                boneEdge.addLine(to: CGPoint(x: 0.048*u, y: -0.055*u))
                boneEdge.move(to: CGPoint(x: -0.038*u, y: -0.022*u))
                boneEdge.addLine(to: CGPoint(x: 0.048*u, y: -0.022*u))
                ctx.stroke(boneEdge, with: .color(ink), style: StrokeStyle(lineWidth: lw * 0.7, lineCap: .round))

                inkedRoundRect(&ctx, x: -0.185*u, y: 0.07*u, w: 0.37*u, h: 0.065*u, r: 0.02*u, fill: Color(hex: 0xFFD43B), stroke: ink, lw: lw)
                inkedOvalCenter(&ctx, cx: 0.01*u, cy: 0.102*u, rx: 0.045*u, ry: 0.038*u, fill: Color(hex: 0xFFF3B0), stroke: ink, lw: lw)
                drawUprightLabel(&ctx, text: "D", x: 0.01*u, y: 0.102*u, fontSize: 0.052*u, color: ink, facingRight: facingRight)
            } else {
                inkedPolygon(&ctx, pts: [(-0.11*u, -0.18*u), (-0.02*u, -0.10*u), (0, -0.18*u)], fill: Color(hex: 0x1E56A0), stroke: ink, lw: lw)
                inkedPolygon(&ctx, pts: [(0.11*u, -0.18*u), (0.02*u, -0.10*u), (0, -0.18*u)], fill: Color(hex: 0x1E56A0), stroke: ink, lw: lw)
                inkedRoundRect(&ctx, x: -0.185*u, y: 0.08*u, w: 0.37*u, h: 0.058*u, r: 0.02*u, fill: Color(hex: 0x222024), stroke: ink, lw: lw)
                inkedRoundRect(&ctx, x: -0.02*u, y: 0.075*u, w: 0.07*u, h: 0.068*u, r: 0.015*u, fill: a, stroke: ink, lw: lw)
                inkedPolygon(&ctx, pts: [(0.04*u, -0.12*u), (0.12*u, -0.12*u), (0.13*u, -0.05*u), (0.08*u, -0.01*u), (0.03*u, -0.05*u)], fill: a, stroke: ink, lw: lw)
            }

            inkedRoundRect(&ctx, x: 0.14*u, y: -0.14*u, w: 0.10*u, h: 0.22*u, r: 0.05*u, fill: suitCol, stroke: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: 0.19*u, cy: 0.10*u, rx: 0.048*u, ry: 0.048*u, fill: handCol, stroke: ink, lw: lw)

            // Neck with Dog Man's surgical stitches
            inkedRoundRect(&ctx, x: -0.09*u, y: -0.255*u, w: 0.18*u, h: 0.095*u, r: 0.03*u, fill: p, stroke: ink, lw: lw)
            var stitches = Path()
            stitches.move(to: CGPoint(x: -0.095*u, y: -0.205*u))
            stitches.addLine(to: CGPoint(x: 0.095*u, y: -0.205*u))
            for sx in [-0.06, -0.02, 0.02, 0.06] {
                stitches.move(to: CGPoint(x: CGFloat(sx)*u, y: -0.23*u))
                stitches.addLine(to: CGPoint(x: CGFloat(sx)*u, y: -0.18*u))
            }
            ctx.stroke(stitches, with: .color(ink), style: StrokeStyle(lineWidth: lw * 0.85, lineCap: .round))

            // Seamless single-contour Dog Head + Long Rounded Snout
            var dogHead = Path()
            dogHead.move(to: CGPoint(x: -0.18*u, y: -0.38*u))
            dogHead.addCurve(to: CGPoint(x: 0.11*u, y: -0.45*u), control1: CGPoint(x: -0.19*u, y: -0.55*u), control2: CGPoint(x: 0.07*u, y: -0.56*u))
            dogHead.addQuadCurve(to: CGPoint(x: 0.32*u, y: -0.355*u), control: CGPoint(x: 0.32*u, y: -0.45*u))
            dogHead.addQuadCurve(to: CGPoint(x: 0.11*u, y: -0.265*u), control: CGPoint(x: 0.32*u, y: -0.265*u))
            dogHead.addQuadCurve(to: CGPoint(x: -0.18*u, y: -0.38*u), control: CGPoint(x: -0.17*u, y: -0.25*u))
            dogHead.closeSubpath()
            ctx.fill(dogHead, with: .color(p))
            ctx.stroke(dogHead, with: .color(ink), style: StrokeStyle(lineWidth: lw, lineCap: .round, lineJoin: .round))

            if isKnight {
                inkedPolygon(&ctx, pts: [(-0.15*u, -0.49*u), (-0.17*u, -0.66*u), (-0.05*u, -0.53*u)], fill: s, stroke: ink, lw: lw)
                inkedPolygon(&ctx, pts: [(-0.03*u, -0.54*u), (0.02*u, -0.68*u), (0.07*u, -0.52*u)], fill: s, stroke: ink, lw: lw)
                var cowl = Path()
                cowl.move(to: CGPoint(x: -0.18*u, y: -0.38*u))
                cowl.addCurve(to: CGPoint(x: 0.12*u, y: -0.44*u), control1: CGPoint(x: -0.19*u, y: -0.55*u), control2: CGPoint(x: 0.07*u, y: -0.56*u))
                cowl.addLine(to: CGPoint(x: 0.13*u, y: -0.36*u))
                cowl.addQuadCurve(to: CGPoint(x: -0.18*u, y: -0.38*u), control: CGPoint(x: 0.02*u, y: -0.34*u))
                cowl.closeSubpath()
                ctx.fill(cowl, with: .color(s))
                ctx.stroke(cowl, with: .color(ink), style: StrokeStyle(lineWidth: lw, lineCap: .round, lineJoin: .round))
                inkedOvalCenter(&ctx, cx: 0.02*u, cy: -0.415*u, rx: 0.028*u, ry: 0.038*u, fill: .white, stroke: ink, lw: lw)
                inkedOvalCenter(&ctx, cx: 0.085*u, cy: -0.415*u, rx: 0.026*u, ry: 0.036*u, fill: .white, stroke: ink, lw: lw)
            } else {
                drawPilkeyEye(&ctx, x: 0.03*u, y: -0.425*u, h: 0.055*u, lw: lw)
                drawPilkeyEye(&ctx, x: 0.085*u, y: -0.425*u, h: 0.055*u, lw: lw)
            }

            inkedOvalCenter(&ctx, cx: 0.305*u, cy: -0.385*u, rx: 0.048*u, ry: 0.038*u, fill: ink, stroke: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: 0.292*u, cy: -0.397*u, rx: 0.014*u, ry: 0.009*u, fill: .white, stroke: nil, lw: 0)
            var grin = Path()
            grin.move(to: CGPoint(x: 0.07*u, y: -0.315*u))
            grin.addQuadCurve(to: CGPoint(x: 0.26*u, y: -0.32*u), control: CGPoint(x: 0.18*u, y: -0.28*u))
            ctx.stroke(grin, with: .color(ink), style: StrokeStyle(lineWidth: lw * 0.9, lineCap: .round))
            inkedOvalCenter(&ctx, cx: 0.165*u, cy: -0.29*u, rx: 0.030*u, ry: 0.022*u, fill: Color(hex: 0xF2798F), stroke: ink, lw: lw * 0.75)
            for (dx, dy) in [(0.19, -0.355), (0.225, -0.345), (0.208, -0.375)] {
                inkedOvalCenter(&ctx, cx: CGFloat(dx)*u, cy: CGFloat(dy)*u, rx: 0.011*u, ry: 0.011*u, fill: ink, stroke: nil, lw: 0)
            }

            ctx.drawLayer { earCtx in
                earCtx.translateBy(x: -0.11*u, y: -0.38*u)
                earCtx.rotate(by: .radians(0.10))
                var earVar = earCtx
                inkedOvalCenter(&earVar, cx: 0, cy: 0.095*u, rx: 0.062*u, ry: 0.145*u, fill: Color(hex: 0x9A5B25), stroke: ink, lw: lw)
            }

            if !isKnight {
                inkedPolygon(&ctx, pts: [(-0.18*u, -0.505*u), (-0.14*u, -0.64*u), (0.11*u, -0.63*u), (0.13*u, -0.50*u)], fill: s, stroke: ink, lw: lw)
                inkedPolygon(&ctx, pts: [(0.02*u, -0.505*u), (0.23*u, -0.485*u), (0.20*u, -0.45*u), (-0.04*u, -0.485*u)], fill: Color(hex: 0x182A4A), stroke: ink, lw: lw)
                inkedRoundRect(&ctx, x: -0.17*u, y: -0.528*u, w: 0.29*u, h: 0.038*u, r: 0.01*u, fill: Color(hex: 0x182A4A), stroke: ink, lw: lw)
                inkedPolygon(&ctx, pts: [(0.01*u, -0.61*u), (0.075*u, -0.61*u), (0.08*u, -0.555*u), (0.042*u, -0.53*u), (0.005*u, -0.555*u)], fill: a, stroke: ink, lw: lw)
            }

        case .petey:
            let ink = Color(hex: 0x181414)
            let lw = max(1.4, 0.028 * u)

            // Long straight flat-tipped striped tail
            let tailPts: [(CGFloat, CGFloat)] = [(-0.15*u, 0.08*u), (-0.48*u, -0.10*u), (-0.45*u, -0.17*u), (-0.13*u, 0.01*u)]
            inkedPolygon(&ctx, pts: tailPts, fill: p, stroke: nil, lw: 0)
            for t in [0.32, 0.58, 0.82] {
                let tx = (-0.14 - 0.32 * t) * u
                let ty = (0.045 - 0.18 * t) * u
                inkedRoundRect(&ctx, x: tx - 0.016*u, y: ty - 0.035*u, w: 0.032*u, h: 0.07*u, r: 0.01*u, fill: s, stroke: nil, lw: 0)
            }
            inkedPolygon(&ctx, pts: tailPts, fill: nil, stroke: ink, lw: lw)

            inkedRoundRect(&ctx, x: -0.13*u, y: 0.12*u, w: 0.095*u, h: 0.25*u, r: 0.045*u, fill: p, stroke: ink, lw: lw)
            inkedRoundRect(&ctx, x: 0.035*u, y: 0.12*u, w: 0.095*u, h: 0.25*u, r: 0.045*u, fill: p, stroke: ink, lw: lw)
            inkedRoundRect(&ctx, x: -0.125*u, y: 0.22*u, w: 0.085*u, h: 0.032*u, r: 0.008*u, fill: s, stroke: nil, lw: 0)
            inkedRoundRect(&ctx, x: 0.04*u, y: 0.22*u, w: 0.085*u, h: 0.032*u, r: 0.008*u, fill: s, stroke: nil, lw: 0)
            inkedOvalCenter(&ctx, cx: -0.075*u, cy: 0.37*u, rx: 0.07*u, ry: 0.038*u, fill: p, stroke: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: 0.09*u, cy: 0.37*u, rx: 0.07*u, ry: 0.038*u, fill: p, stroke: ink, lw: lw)

            inkedRoundRect(&ctx, x: -0.23*u, y: -0.15*u, w: 0.085*u, h: 0.24*u, r: 0.04*u, fill: p, stroke: ink, lw: lw)
            inkedRoundRect(&ctx, x: 0.145*u, y: -0.15*u, w: 0.085*u, h: 0.24*u, r: 0.04*u, fill: p, stroke: ink, lw: lw)

            inkedRoundRect(&ctx, x: -0.155*u, y: -0.20*u, w: 0.31*u, h: 0.35*u, r: 0.09*u, fill: p, stroke: nil, lw: 0)
            for sy in [-0.12, -0.03, 0.06] {
                inkedRoundRect(&ctx, x: -0.14*u, y: CGFloat(sy)*u, w: 0.28*u, h: 0.038*u, r: 0.018*u, fill: s, stroke: nil, lw: 0)
            }
            inkedRoundRect(&ctx, x: -0.155*u, y: -0.20*u, w: 0.31*u, h: 0.35*u, r: 0.09*u, fill: nil, stroke: ink, lw: lw)

            inkedPolygon(&ctx, pts: [(-0.19*u, -0.45*u), (-0.23*u, -0.68*u), (-0.05*u, -0.51*u)], fill: p, stroke: ink, lw: lw)
            inkedPolygon(&ctx, pts: [(0.05*u, -0.51*u), (0.22*u, -0.68*u), (0.19*u, -0.45*u)], fill: p, stroke: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: 0, cy: -0.37*u, rx: 0.215*u, ry: 0.175*u, fill: p, stroke: ink, lw: lw)
            inkedRoundRect(&ctx, x: -0.045*u, y: -0.53*u, w: 0.025*u, h: 0.055*u, r: 0.01*u, fill: s, stroke: nil, lw: 0)
            inkedRoundRect(&ctx, x: 0.015*u, y: -0.53*u, w: 0.025*u, h: 0.055*u, r: 0.01*u, fill: s, stroke: nil, lw: 0)

            drawPilkeyEye(&ctx, x: -0.04*u, y: -0.39*u, h: 0.06*u, lw: lw)
            drawPilkeyEye(&ctx, x: 0.07*u, y: -0.39*u, h: 0.06*u, lw: lw)
            var brows = Path()
            brows.move(to: CGPoint(x: -0.09*u, y: -0.44*u))
            brows.addLine(to: CGPoint(x: -0.01*u, y: -0.42*u))
            brows.move(to: CGPoint(x: 0.12*u, y: -0.44*u))
            brows.addLine(to: CGPoint(x: 0.04*u, y: -0.42*u))
            ctx.stroke(brows, with: .color(ink), style: StrokeStyle(lineWidth: lw, lineCap: .round))

            inkedOvalCenter(&ctx, cx: 0.02*u, cy: -0.335*u, rx: 0.034*u, ry: 0.026*u, fill: s, stroke: ink, lw: lw)
            var smirk = Path()
            smirk.move(to: CGPoint(x: -0.06*u, y: -0.275*u))
            smirk.addQuadCurve(to: CGPoint(x: 0.11*u, y: -0.285*u), control: CGPoint(x: 0.03*u, y: -0.245*u))
            ctx.stroke(smirk, with: .color(ink), style: StrokeStyle(lineWidth: lw, lineCap: .round))

            // Famous asymmetric whiskers: 3 on left cheek, 2 on right cheek!
            var whiskers = Path()
            for wy in [-0.39, -0.35, -0.31] {
                whiskers.move(to: CGPoint(x: -0.18*u, y: CGFloat(wy)*u))
                whiskers.addLine(to: CGPoint(x: -0.33*u, y: CGFloat(wy - 0.015)*u))
            }
            for wy in [-0.36, -0.31] {
                whiskers.move(to: CGPoint(x: 0.18*u, y: CGFloat(wy)*u))
                whiskers.addLine(to: CGPoint(x: 0.33*u, y: CGFloat(wy - 0.01)*u))
            }
            ctx.stroke(whiskers, with: .color(ink), style: StrokeStyle(lineWidth: lw * 0.85, lineCap: .round))

        case .lilPetey, .catKid:
            let ink = Color(hex: 0x181414)
            let lw = max(1.4, 0.028 * u)
            let isCatKid = (archetype == .catKid)

            if isCatKid {
                inkedPolygon(&ctx, pts: [(-0.05*u, -0.14*u), (-0.48*u, 0.10*u), (-0.36*u, 0.27*u), (-0.04*u, 0.15*u)], fill: s, stroke: ink, lw: lw)
            }

            // Short round-tipped kitten tail with tabby bands
            var kTail = Path()
            kTail.move(to: CGPoint(x: -0.13*u, y: 0.14*u))
            kTail.addQuadCurve(to: CGPoint(x: -0.35*u, y: -0.04*u), control: CGPoint(x: -0.34*u, y: 0.14*u))
            ctx.stroke(kTail, with: .color(ink), style: StrokeStyle(lineWidth: 0.095*u, lineCap: .round))
            ctx.stroke(kTail, with: .color(p), style: StrokeStyle(lineWidth: 0.062*u, lineCap: .round))
            inkedOvalCenter(&ctx, cx: -0.27*u, cy: 0.11*u, rx: 0.022*u, ry: 0.032*u, fill: ink, stroke: nil, lw: 0)
            inkedOvalCenter(&ctx, cx: -0.34*u, cy: 0.03*u, rx: 0.032*u, ry: 0.020*u, fill: ink, stroke: nil, lw: 0)

            inkedRoundRect(&ctx, x: -0.13*u, y: 0.17*u, w: 0.095*u, h: 0.18*u, r: 0.048*u, fill: p, stroke: ink, lw: lw)
            inkedRoundRect(&ctx, x: 0.035*u, y: 0.17*u, w: 0.095*u, h: 0.18*u, r: 0.048*u, fill: p, stroke: ink, lw: lw)

            inkedOvalCenter(&ctx, cx: 0, cy: 0.04*u, rx: 0.165*u, ry: 0.175*u, fill: p, stroke: nil, lw: 0)
            inkedRoundRect(&ctx, x: -0.13*u, y: -0.02*u, w: 0.26*u, h: 0.036*u, r: 0.018*u, fill: ink, stroke: nil, lw: 0)
            inkedRoundRect(&ctx, x: -0.135*u, y: 0.055*u, w: 0.27*u, h: 0.036*u, r: 0.018*u, fill: ink, stroke: nil, lw: 0)
            inkedOvalCenter(&ctx, cx: 0, cy: 0.04*u, rx: 0.165*u, ry: 0.175*u, fill: nil, stroke: ink, lw: lw)

            inkedOvalCenter(&ctx, cx: -0.18*u, cy: 0.02*u, rx: 0.055*u, ry: 0.042*u, fill: p, stroke: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: 0.18*u, cy: 0.02*u, rx: 0.055*u, ry: 0.042*u, fill: p, stroke: ink, lw: lw)
            if isCatKid {
                for dy in [-0.022, 0.0, 0.022] {
                    inkedPolygon(&ctx, pts: [(0.22*u, CGFloat(0.02 + dy - 0.008)*u), (0.33*u, CGFloat(0.02 + dy * 1.3)*u), (0.22*u, CGFloat(0.02 + dy + 0.008)*u)], fill: Color(hex: 0xDCE6F0), stroke: ink, lw: lw * 0.65)
                    inkedPolygon(&ctx, pts: [(-0.22*u, CGFloat(0.02 + dy - 0.008)*u), (-0.32*u, CGFloat(0.02 + dy * 1.3)*u), (-0.22*u, CGFloat(0.02 + dy + 0.008)*u)], fill: Color(hex: 0xDCE6F0), stroke: ink, lw: lw * 0.65)
                }
                inkedRoundRect(&ctx, x: -0.13*u, y: -0.14*u, w: 0.26*u, h: 0.045*u, r: 0.02*u, fill: s, stroke: ink, lw: lw)
            }

            inkedPolygon(&ctx, pts: [(-0.20*u, -0.43*u), (-0.24*u, -0.66*u), (-0.05*u, -0.50*u)], fill: p, stroke: ink, lw: lw)
            inkedPolygon(&ctx, pts: [(0.05*u, -0.50*u), (0.24*u, -0.66*u), (0.20*u, -0.43*u)], fill: p, stroke: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: 0, cy: -0.33*u, rx: 0.235*u, ry: 0.205*u, fill: p, stroke: ink, lw: lw)
            inkedRoundRect(&ctx, x: -0.035*u, y: -0.52*u, w: 0.022*u, h: 0.05*u, r: 0.01*u, fill: ink, stroke: nil, lw: 0)
            inkedRoundRect(&ctx, x: 0.015*u, y: -0.52*u, w: 0.022*u, h: 0.05*u, r: 0.01*u, fill: ink, stroke: nil, lw: 0)

            if isCatKid {
                inkedRoundRect(&ctx, x: -0.21*u, y: -0.42*u, w: 0.42*u, h: 0.115*u, r: 0.05*u, fill: ink, stroke: ink, lw: lw)
                inkedOvalCenter(&ctx, cx: -0.065*u, cy: -0.362*u, rx: 0.036*u, ry: 0.028*u, fill: .white, stroke: ink, lw: lw * 0.6)
                inkedOvalCenter(&ctx, cx: 0.085*u, cy: -0.362*u, rx: 0.036*u, ry: 0.028*u, fill: .white, stroke: ink, lw: lw * 0.6)
            } else {
                drawPilkeyEye(&ctx, x: -0.065*u, y: -0.36*u, h: 0.056*u, lw: lw)
                drawPilkeyEye(&ctx, x: 0.085*u, y: -0.36*u, h: 0.056*u, lw: lw)
            }

            inkedOvalCenter(&ctx, cx: 0.015*u, cy: -0.30*u, rx: 0.028*u, ry: 0.022*u, fill: ink, stroke: ink, lw: lw)
            var kSmile = Path()
            kSmile.addArc(center: CGPoint(x: 0.015*u, y: -0.275*u), radius: 0.075*u, startAngle: .degrees(27), endAngle: .degrees(153), clockwise: false)
            ctx.stroke(kSmile, with: .color(ink), style: StrokeStyle(lineWidth: lw * 0.9, lineCap: .round))
            for fx in [-0.11, -0.085, 0.115] {
                inkedOvalCenter(&ctx, cx: CGFloat(fx)*u, cy: -0.285*u, rx: 0.009*u, ry: 0.009*u, fill: ink, stroke: nil, lw: 0)
            }
            var kWhiskers = Path()
            for wy in [-0.35, -0.31, -0.27] {
                kWhiskers.move(to: CGPoint(x: -0.21*u, y: CGFloat(wy)*u))
                kWhiskers.addLine(to: CGPoint(x: -0.35*u, y: CGFloat(wy - 0.01)*u))
                kWhiskers.move(to: CGPoint(x: 0.21*u, y: CGFloat(wy)*u))
                kWhiskers.addLine(to: CGPoint(x: 0.35*u, y: CGFloat(wy - 0.01)*u))
            }
            ctx.stroke(kWhiskers, with: .color(ink), style: StrokeStyle(lineWidth: lw * 0.8, lineCap: .round))

        case .eightyHD, .lightningDude:
            let ink = Color(hex: 0x181414)
            let lw = max(1.4, 0.028 * u)
            let isHero = (archetype == .lightningDude)

            if isHero {
                inkedPolygon(&ctx, pts: [(-0.08*u, -0.24*u), (-0.56*u, 0.10*u), (-0.40*u, 0.28*u), (-0.06*u, 0.14*u)], fill: a, stroke: ink, lw: lw)
            }

            // Segmented robot legs + black Y-strap flip-flops
            for lx in [-0.11, 0.08] {
                let bx = CGFloat(lx)
                inkedRoundRect(&ctx, x: (bx - 0.035)*u, y: 0.15*u, w: 0.07*u, h: 0.19*u, r: 0.03*u, fill: Color(hex: 0xE3E9F0), stroke: ink, lw: lw)
                var joint = Path()
                joint.move(to: CGPoint(x: (bx - 0.035)*u, y: 0.24*u))
                joint.addLine(to: CGPoint(x: (bx + 0.035)*u, y: 0.24*u))
                ctx.stroke(joint, with: .color(ink), style: StrokeStyle(lineWidth: lw * 0.7))
                inkedOvalCenter(&ctx, cx: (bx + 0.01)*u, cy: 0.35*u, rx: 0.075*u, ry: 0.032*u, fill: Color(hex: 0xE3E9F0), stroke: ink, lw: lw)
                inkedRoundRect(&ctx, x: (bx - 0.065)*u, y: 0.365*u, w: 0.155*u, h: 0.026*u, r: 0.012*u, fill: ink, stroke: ink, lw: lw)
                var yStrap = Path()
                yStrap.move(to: CGPoint(x: (bx - 0.02)*u, y: 0.368*u))
                yStrap.addLine(to: CGPoint(x: (bx + 0.015)*u, y: 0.328*u))
                yStrap.addLine(to: CGPoint(x: (bx + 0.055)*u, y: 0.368*u))
                ctx.stroke(yStrap, with: .color(ink), style: StrokeStyle(lineWidth: lw * 0.9, lineCap: .round, lineJoin: .round))
            }

            // Segmented arms + C-pincer hands
            for dir in [-1.0, 1.0] {
                let ax = CGFloat(dir) * 0.26 * u
                inkedRoundRect(&ctx, x: ax - 0.04*u, y: -0.14*u, w: 0.08*u, h: 0.21*u, r: 0.035*u, fill: Color(hex: 0xE3E9F0), stroke: ink, lw: lw)
                var pincer = Path()
                pincer.addArc(center: CGPoint(x: ax, y: 0.11*u), radius: 0.044*u, startAngle: .degrees(27), endAngle: .degrees(153), clockwise: true)
                ctx.stroke(pincer, with: .color(ink), style: StrokeStyle(lineWidth: lw * 1.1, lineCap: .round))
            }

            // Two-tone Sphere Body: White top half + Bright Orange bottom half!
            let sr = 0.235 * u
            let sy = -0.05 * u
            var topHemi = Path()
            topHemi.addArc(center: CGPoint(x: 0, y: sy), radius: sr, startAngle: .degrees(180), endAngle: .degrees(360), clockwise: false)
            topHemi.closeSubpath()
            ctx.fill(topHemi, with: .color(p))

            var botHemi = Path()
            botHemi.addArc(center: CGPoint(x: 0, y: sy), radius: sr, startAngle: .degrees(0), endAngle: .degrees(180), clockwise: false)
            botHemi.closeSubpath()
            ctx.fill(botHemi, with: .color(s))

            let sphereOutline = Path(ellipseIn: CGRect(x: -sr, y: sy - sr, width: sr * 2, height: sr * 2))
            ctx.stroke(sphereOutline, with: .color(ink), style: StrokeStyle(lineWidth: lw))
            var seam = Path()
            seam.move(to: CGPoint(x: -sr, y: sy))
            seam.addLine(to: CGPoint(x: sr, y: sy))
            ctx.stroke(seam, with: .color(ink), style: StrokeStyle(lineWidth: lw))

            if isHero {
                inkedPolygon(&ctx, pts: [(0.03*u, sy - 0.16*u), (-0.06*u, sy - 0.02*u), (0.00*u, sy - 0.02*u), (-0.04*u, sy + 0.11*u), (0.07*u, sy - 0.04*u), (0.01*u, sy - 0.04*u)], fill: Color(hex: 0xFFD43B), stroke: ink, lw: lw * 0.75)
            } else {
                inkedRoundRect(&ctx, x: -0.085*u, y: sy - 0.135*u, w: 0.17*u, h: 0.085*u, r: 0.02*u, fill: Color(hex: 0xE8EEF5), stroke: ink, lw: lw * 0.7)
            }

            // Collar ring + Clear Glass Dome Helmet!
            inkedRoundRect(&ctx, x: -0.15*u, y: -0.305*u, w: 0.30*u, h: 0.045*u, r: 0.02*u, fill: Color(hex: 0xBCC8D6), stroke: ink, lw: lw)
            var dome = Path()
            dome.addArc(center: CGPoint(x: 0, y: -0.305*u), radius: 0.145*u, startAngle: .degrees(180), endAngle: .degrees(360), clockwise: false)
            dome.closeSubpath()
            ctx.fill(dome, with: .color(Color(hex: 0xB6ECFF, opacity: 0.65)))
            ctx.stroke(dome, with: .color(ink), style: StrokeStyle(lineWidth: lw, lineJoin: .round))
            var shine = Path()
            shine.addArc(center: CGPoint(x: 0, y: -0.305*u), radius: 0.11*u, startAngle: .degrees(212), endAngle: .degrees(279), clockwise: false)
            ctx.stroke(shine, with: .color(.white.opacity(0.9)), style: StrokeStyle(lineWidth: lw * 0.9, lineCap: .round))

            if isHero {
                // Li'l Petey's handmade paper "Flip-O-Rama" mask taped onto the glass dome
                inkedRoundRect(&ctx, x: -0.115*u, y: -0.43*u, w: 0.23*u, h: 0.115*u, r: 0.018*u, fill: Color(hex: 0xFFFDF2), stroke: ink, lw: lw * 0.8)
                inkedRoundRect(&ctx, x: -0.13*u, y: -0.44*u, w: 0.04*u, h: 0.022*u, r: 0.004*u, fill: Color(hex: 0xFFE066), stroke: nil, lw: 0)
                inkedRoundRect(&ctx, x: 0.09*u, y: -0.44*u, w: 0.04*u, h: 0.022*u, r: 0.004*u, fill: Color(hex: 0xFFE066), stroke: nil, lw: 0)
                drawPilkeyEye(&ctx, x: -0.04*u, y: -0.382*u, h: 0.036*u, lw: lw * 0.8)
                drawPilkeyEye(&ctx, x: 0.045*u, y: -0.382*u, h: 0.036*u, lw: lw * 0.8)
                var mSmile = Path()
                mSmile.move(to: CGPoint(x: -0.045*u, y: -0.342*u))
                mSmile.addQuadCurve(to: CGPoint(x: 0.055*u, y: -0.342*u), control: CGPoint(x: 0.005*u, y: -0.32*u))
                ctx.stroke(mSmile, with: .color(ink), style: StrokeStyle(lineWidth: lw * 0.75, lineCap: .round))
            }

        case .chief:
            let ink = Color(hex: 0x181414)
            let lw = max(1.4, 0.028 * u)

            inkedRoundRect(&ctx, x: -0.14*u, y: 0.12*u, w: 0.11*u, h: 0.22*u, r: 0.04*u, fill: Color(hex: 0x1C4580), stroke: ink, lw: lw)
            inkedRoundRect(&ctx, x: 0.03*u, y: 0.12*u, w: 0.11*u, h: 0.22*u, r: 0.04*u, fill: Color(hex: 0x1C4580), stroke: ink, lw: lw)
            inkedRoundRect(&ctx, x: 0.105*u, y: 0.13*u, w: 0.022*u, h: 0.19*u, r: 0.005*u, fill: a, stroke: nil, lw: 0)
            inkedOvalCenter(&ctx, cx: -0.08*u, cy: 0.36*u, rx: 0.075*u, ry: 0.042*u, fill: Color(hex: 0x5C3A24), stroke: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: 0.09*u, cy: 0.36*u, rx: 0.075*u, ry: 0.042*u, fill: Color(hex: 0x5C3A24), stroke: ink, lw: lw)

            inkedRoundRect(&ctx, x: -0.25*u, y: -0.15*u, w: 0.095*u, h: 0.22*u, r: 0.045*u, fill: p, stroke: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: -0.20*u, cy: 0.09*u, rx: 0.045*u, ry: 0.045*u, fill: s, stroke: ink, lw: lw)
            inkedRoundRect(&ctx, x: -0.175*u, y: -0.18*u, w: 0.35*u, h: 0.32*u, r: 0.065*u, fill: p, stroke: ink, lw: lw)
            inkedPolygon(&ctx, pts: [(-0.10*u, -0.18*u), (-0.02*u, -0.10*u), (0, -0.18*u)], fill: Color(hex: 0x1D5299), stroke: ink, lw: lw)
            inkedPolygon(&ctx, pts: [(0.10*u, -0.18*u), (0.02*u, -0.10*u), (0, -0.18*u)], fill: Color(hex: 0x1D5299), stroke: ink, lw: lw)
            inkedRoundRect(&ctx, x: -0.18*u, y: 0.08*u, w: 0.36*u, h: 0.055*u, r: 0.02*u, fill: Color(hex: 0x222024), stroke: ink, lw: lw)
            inkedRoundRect(&ctx, x: -0.02*u, y: 0.075*u, w: 0.065*u, h: 0.065*u, r: 0.015*u, fill: a, stroke: ink, lw: lw)
            inkedPolygon(&ctx, pts: [(0.045*u, -0.12*u), (0.12*u, -0.12*u), (0.128*u, -0.055*u), (0.082*u, -0.015*u), (0.036*u, -0.055*u)], fill: a, stroke: ink, lw: lw)
            inkedRoundRect(&ctx, x: 0.155*u, y: -0.15*u, w: 0.095*u, h: 0.22*u, r: 0.045*u, fill: p, stroke: ink, lw: lw)
            inkedRoundRect(&ctx, x: 0.165*u, y: -0.08*u, w: 0.075*u, h: 0.024*u, r: 0.005*u, fill: a, stroke: nil, lw: 0)
            inkedOvalCenter(&ctx, cx: 0.20*u, cy: 0.09*u, rx: 0.045*u, ry: 0.045*u, fill: s, stroke: ink, lw: lw)

            inkedOvalCenter(&ctx, cx: 0, cy: -0.35*u, rx: 0.175*u, ry: 0.165*u, fill: s, stroke: ink, lw: lw)
            drawPilkeyEye(&ctx, x: -0.025*u, y: -0.39*u, h: 0.052*u, lw: lw)
            drawPilkeyEye(&ctx, x: 0.065*u, y: -0.39*u, h: 0.052*u, lw: lw)
            inkedOvalCenter(&ctx, cx: 0.045*u, cy: -0.33*u, rx: 0.038*u, ry: 0.032*u, fill: Color(hex: 0xC97B6B), stroke: ink, lw: lw * 0.85)
            var mustache = Path()
            mustache.move(to: CGPoint(x: -0.085*u, y: -0.27*u))
            mustache.addLine(to: CGPoint(x: -0.04*u, y: -0.295*u))
            mustache.addLine(to: CGPoint(x: 0.005*u, y: -0.268*u))
            mustache.addLine(to: CGPoint(x: 0.05*u, y: -0.295*u))
            mustache.addLine(to: CGPoint(x: 0.095*u, y: -0.268*u))
            mustache.addLine(to: CGPoint(x: 0.13*u, y: -0.288*u))
            ctx.stroke(mustache, with: .color(Color(hex: 0x141212)), style: StrokeStyle(lineWidth: max(2.2, 0.042 * u), lineCap: .round, lineJoin: .round))

            inkedPolygon(&ctx, pts: [(-0.19*u, -0.47*u), (-0.16*u, -0.64*u), (0.14*u, -0.63*u), (0.16*u, -0.47*u)], fill: p, stroke: ink, lw: lw)
            inkedPolygon(&ctx, pts: [(0.01*u, -0.475*u), (0.24*u, -0.455*u), (0.21*u, -0.42*u), (-0.05*u, -0.46*u)], fill: Color(hex: 0x182A4A), stroke: ink, lw: lw)
            inkedRoundRect(&ctx, x: -0.18*u, y: -0.495*u, w: 0.34*u, h: 0.036*u, r: 0.01*u, fill: Color(hex: 0x182A4A), stroke: ink, lw: lw)
            drawUprightLabel(&ctx, text: "CHIEF", x: -0.01*u, y: -0.56*u, fontSize: 0.072*u, color: Color(hex: 0x111111), facingRight: facingRight)

        case .reporter:
            let ink = Color(hex: 0x181414)
            let lw = max(1.4, 0.028 * u)

            // Sarah Hatoff: wavy auburn hair + red-orange buttoned dress + lavender purse + purple shoes + mic
            inkedOvalCenter(&ctx, cx: -0.06*u, cy: -0.34*u, rx: 0.20*u, ry: 0.19*u, fill: a, stroke: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: -0.17*u, cy: -0.24*u, rx: 0.09*u, ry: 0.11*u, fill: a, stroke: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: 0.11*u, cy: -0.25*u, rx: 0.08*u, ry: 0.10*u, fill: a, stroke: ink, lw: lw)

            inkedRoundRect(&ctx, x: -0.11*u, y: 0.15*u, w: 0.075*u, h: 0.19*u, r: 0.035*u, fill: s, stroke: ink, lw: lw)
            inkedRoundRect(&ctx, x: 0.025*u, y: 0.15*u, w: 0.075*u, h: 0.19*u, r: 0.035*u, fill: s, stroke: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: -0.065*u, cy: 0.36*u, rx: 0.068*u, ry: 0.038*u, fill: Color(hex: 0x7D3C98), stroke: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: 0.07*u, cy: 0.36*u, rx: 0.068*u, ry: 0.038*u, fill: Color(hex: 0x7D3C98), stroke: ink, lw: lw)

            inkedPolygon(&ctx, pts: [(-0.16*u, -0.18*u), (0.15*u, -0.18*u), (0.20*u, 0.17*u), (-0.21*u, 0.17*u)], fill: p, stroke: ink, lw: lw)
            var dressSeam = Path()
            dressSeam.move(to: CGPoint(x: 0.01*u, y: -0.14*u))
            dressSeam.addLine(to: CGPoint(x: 0.01*u, y: 0.16*u))
            ctx.stroke(dressSeam, with: .color(ink), style: StrokeStyle(lineWidth: lw * 0.75))
            for by in [-0.08, -0.01, 0.06] {
                inkedOvalCenter(&ctx, cx: 0.01*u, cy: CGFloat(by)*u, rx: 0.016*u, ry: 0.016*u, fill: ink, stroke: nil, lw: 0)
            }

            var strap = Path()
            strap.move(to: CGPoint(x: 0.11*u, y: -0.17*u))
            strap.addLine(to: CGPoint(x: -0.15*u, y: 0.06*u))
            ctx.stroke(strap, with: .color(Color(hex: 0x8E5EA2)), style: StrokeStyle(lineWidth: lw * 0.9, lineCap: .round))
            inkedRoundRect(&ctx, x: -0.26*u, y: 0.03*u, w: 0.15*u, h: 0.12*u, r: 0.03*u, fill: Color(hex: 0xC39BD3), stroke: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: -0.185*u, cy: 0.06*u, rx: 0.015*u, ry: 0.015*u, fill: Color(hex: 0xFFD43B), stroke: nil, lw: 0)

            inkedOvalCenter(&ctx, cx: 0, cy: -0.35*u, rx: 0.16*u, ry: 0.155*u, fill: s, stroke: ink, lw: lw)
            var bangs = Path()
            bangs.move(to: CGPoint(x: -0.16*u, y: -0.38*u))
            bangs.addQuadCurve(to: CGPoint(x: 0.0*u, y: -0.53*u), control: CGPoint(x: -0.16*u, y: -0.54*u))
            bangs.addQuadCurve(to: CGPoint(x: 0.16*u, y: -0.39*u), control: CGPoint(x: 0.17*u, y: -0.53*u))
            bangs.addQuadCurve(to: CGPoint(x: -0.02*u, y: -0.43*u), control: CGPoint(x: 0.07*u, y: -0.46*u))
            bangs.addQuadCurve(to: CGPoint(x: -0.16*u, y: -0.38*u), control: CGPoint(x: -0.09*u, y: -0.47*u))
            bangs.closeSubpath()
            ctx.fill(bangs, with: .color(a))
            ctx.stroke(bangs, with: .color(ink), style: StrokeStyle(lineWidth: lw, lineCap: .round, lineJoin: .round))

            drawPilkeyEye(&ctx, x: -0.02*u, y: -0.37*u, h: 0.05*u, lw: lw)
            drawPilkeyEye(&ctx, x: 0.065*u, y: -0.37*u, h: 0.05*u, lw: lw)
            inkedOvalCenter(&ctx, cx: 0.04*u, cy: -0.32*u, rx: 0.024*u, ry: 0.02*u, fill: Color(hex: 0xF2B89B), stroke: ink, lw: lw * 0.7)
            var sSmile = Path()
            sSmile.addArc(center: CGPoint(x: 0.03*u, y: -0.295*u), radius: 0.05*u, startAngle: .degrees(27), endAngle: .degrees(153), clockwise: false)
            ctx.stroke(sSmile, with: .color(ink), style: StrokeStyle(lineWidth: lw * 0.85, lineCap: .round))

            inkedRoundRect(&ctx, x: 0.12*u, y: -0.13*u, w: 0.16*u, h: 0.08*u, r: 0.035*u, fill: p, stroke: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: 0.29*u, cy: -0.09*u, rx: 0.04*u, ry: 0.04*u, fill: s, stroke: ink, lw: lw)
            inkedRoundRect(&ctx, x: 0.28*u, y: -0.22*u, w: 0.045*u, h: 0.16*u, r: 0.015*u, fill: Color(hex: 0x2C3038), stroke: ink, lw: lw)
            inkedRoundRect(&ctx, x: 0.255*u, y: -0.23*u, w: 0.095*u, h: 0.065*u, r: 0.012*u, fill: Color(hex: 0x3B82F6), stroke: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: 0.302*u, cy: -0.285*u, rx: 0.052*u, ry: 0.058*u, fill: Color(hex: 0x525866), stroke: ink, lw: lw)

        case .zuzu:
            let ink = Color(hex: 0x181414)
            let lw = max(1.4, 0.028 * u)

            var zTail = Path()
            zTail.move(to: CGPoint(x: -0.18*u, y: 0.06*u))
            zTail.addLine(to: CGPoint(x: -0.32*u, y: -0.08*u))
            ctx.stroke(zTail, with: .color(ink), style: StrokeStyle(lineWidth: lw * 1.1, lineCap: .round))
            inkedOvalCenter(&ctx, cx: -0.34*u, cy: -0.11*u, rx: 0.075*u, ry: 0.072*u, fill: s, stroke: ink, lw: lw)

            for lx in [-0.17, -0.08, 0.05, 0.13] {
                let bx = CGFloat(lx)
                inkedRoundRect(&ctx, x: bx*u, y: 0.14*u, w: 0.058*u, h: 0.21*u, r: 0.025*u, fill: p, stroke: ink, lw: lw)
                inkedOvalCenter(&ctx, cx: (bx + 0.029)*u, cy: 0.33*u, rx: 0.042*u, ry: 0.026*u, fill: s, stroke: ink, lw: lw * 0.75)
            }

            inkedOvalCenter(&ctx, cx: -0.02*u, cy: 0.09*u, rx: 0.20*u, ry: 0.125*u, fill: p, stroke: ink, lw: lw)

            var ruff = Path()
            ruff.move(to: CGPoint(x: -0.06*u, y: -0.03*u))
            ruff.addCurve(to: CGPoint(x: 0.11*u, y: -0.08*u), control1: CGPoint(x: -0.07*u, y: -0.13*u), control2: CGPoint(x: 0.08*u, y: -0.14*u))
            ruff.addCurve(to: CGPoint(x: 0.15*u, y: 0.06*u), control1: CGPoint(x: 0.21*u, y: -0.10*u), control2: CGPoint(x: 0.24*u, y: 0.03*u))
            ruff.addCurve(to: CGPoint(x: -0.01*u, y: 0.09*u), control1: CGPoint(x: 0.16*u, y: 0.15*u), control2: CGPoint(x: 0.02*u, y: 0.16*u))
            ruff.addCurve(to: CGPoint(x: -0.06*u, y: -0.03*u), control1: CGPoint(x: -0.11*u, y: 0.10*u), control2: CGPoint(x: -0.13*u, y: -0.01*u))
            ruff.closeSubpath()
            ctx.fill(ruff, with: .color(s))
            ctx.stroke(ruff, with: .color(ink), style: StrokeStyle(lineWidth: lw, lineCap: .round, lineJoin: .round))

            var zHead = Path()
            zHead.move(to: CGPoint(x: -0.03*u, y: -0.19*u))
            zHead.addCurve(to: CGPoint(x: 0.20*u, y: -0.23*u), control1: CGPoint(x: -0.03*u, y: -0.33*u), control2: CGPoint(x: 0.17*u, y: -0.33*u))
            zHead.addQuadCurve(to: CGPoint(x: 0.32*u, y: -0.17*u), control: CGPoint(x: 0.32*u, y: -0.23*u))
            zHead.addQuadCurve(to: CGPoint(x: 0.17*u, y: -0.11*u), control: CGPoint(x: 0.32*u, y: -0.11*u))
            zHead.addQuadCurve(to: CGPoint(x: -0.03*u, y: -0.19*u), control: CGPoint(x: -0.03*u, y: -0.09*u))
            zHead.closeSubpath()
            ctx.fill(zHead, with: .color(p))
            ctx.stroke(zHead, with: .color(ink), style: StrokeStyle(lineWidth: lw, lineCap: .round, lineJoin: .round))

            inkedOvalCenter(&ctx, cx: 0.07*u, cy: -0.31*u, rx: 0.085*u, ry: 0.062*u, fill: s, stroke: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: 0.01*u, cy: -0.15*u, rx: 0.055*u, ry: 0.115*u, fill: Color(hex: 0xB4BCC8), stroke: ink, lw: lw)
            drawPilkeyEye(&ctx, x: 0.12*u, y: -0.215*u, h: 0.045*u, lw: lw)
            drawPilkeyEye(&ctx, x: 0.17*u, y: -0.215*u, h: 0.045*u, lw: lw)
            inkedOvalCenter(&ctx, cx: 0.31*u, cy: -0.185*u, rx: 0.028*u, ry: 0.022*u, fill: ink, stroke: ink, lw: lw)
            for (fx, fy) in [(0.22, -0.165), (0.25, -0.155), (0.235, -0.182)] {
                inkedOvalCenter(&ctx, cx: CGFloat(fx)*u, cy: CGFloat(fy)*u, rx: 0.009*u, ry: 0.009*u, fill: ink, stroke: nil, lw: 0)
            }

        case .flippy:
            let ink = Color(hex: 0x181414)
            let lw = max(1.4, 0.028 * u)

            for r in 0..<3 {
                let pulse = ((phase * 0.7 + Double(r) * 0.6).truncatingRemainder(dividingBy: 1.8)) / 1.8
                var wave = Path()
                wave.addArc(center: CGPoint(x: 0.05*u, y: -0.26*u), radius: CGFloat(0.14 + pulse * 0.22) * u, startAngle: .degrees(207), endAngle: .degrees(333), clockwise: false)
                ctx.stroke(wave, with: .color(Color(hex: 0xBA68FF, opacity: (1.0 - pulse) * 0.75)), style: StrokeStyle(lineWidth: lw * 0.85, lineCap: .round))
            }

            inkedPolygon(&ctx, pts: [(-0.23*u, -0.01*u), (-0.46*u, -0.18*u), (-0.40*u, -0.01*u), (-0.46*u, 0.16*u)], fill: Color(hex: 0x8E9EAD), stroke: ink, lw: lw)
            inkedPolygon(&ctx, pts: [(-0.08*u, -0.20*u), (0.02*u, -0.35*u), (0.12*u, -0.19*u)], fill: Color(hex: 0x7E4BA8), stroke: ink, lw: lw)

            // Back half metallic cyborg + front half purple butterflyfish
            let bodyTransform = CGAffineTransform(translationX: -0.01*u, y: -0.01*u).scaledBy(x: 0.25*u, y: 0.22*u)
            var backUnit = Path()
            backUnit.addArc(center: .zero, radius: 1.0, startAngle: .degrees(90), endAngle: .degrees(270), clockwise: false)
            backUnit.closeSubpath()
            let backHalf = backUnit.applying(bodyTransform)
            ctx.fill(backHalf, with: .color(s))
            ctx.stroke(backHalf, with: .color(ink), style: StrokeStyle(lineWidth: lw, lineJoin: .round))

            var frontUnit = Path()
            frontUnit.addArc(center: .zero, radius: 1.0, startAngle: .degrees(-90), endAngle: .degrees(90), clockwise: false)
            frontUnit.closeSubpath()
            let frontHalf = frontUnit.applying(bodyTransform)
            ctx.fill(frontHalf, with: .color(p))
            ctx.stroke(frontHalf, with: .color(ink), style: StrokeStyle(lineWidth: lw, lineJoin: .round))

            inkedRoundRect(&ctx, x: -0.20*u, y: -0.09*u, w: 0.13*u, h: 0.032*u, r: 0.008*u, fill: a, stroke: nil, lw: 0)
            inkedRoundRect(&ctx, x: -0.21*u, y: 0.04*u, w: 0.14*u, h: 0.032*u, r: 0.008*u, fill: a, stroke: nil, lw: 0)
            for ry in [-0.14, 0.0, 0.13] {
                inkedOvalCenter(&ctx, cx: -0.045*u, cy: CGFloat(ry)*u, rx: 0.015*u, ry: 0.015*u, fill: Color(hex: 0x495462), stroke: nil, lw: 0)
            }

            inkedOvalCenter(&ctx, cx: 0.11*u, cy: -0.08*u, rx: 0.055*u, ry: 0.062*u, fill: .white, stroke: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: 0.125*u, cy: -0.08*u, rx: 0.024*u, ry: 0.028*u, fill: Color(hex: 0xB82E4B), stroke: nil, lw: 0)
            inkedOvalCenter(&ctx, cx: 0.128*u, cy: -0.08*u, rx: 0.013*u, ry: 0.015*u, fill: ink, stroke: nil, lw: 0)

            inkedOvalCenter(&ctx, cx: 0.24*u, cy: 0.005*u, rx: 0.055*u, ry: 0.035*u, fill: Color(hex: 0xE58BB8), stroke: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: 0.235*u, cy: 0.05*u, rx: 0.052*u, ry: 0.033*u, fill: Color(hex: 0xD974A8), stroke: ink, lw: lw)

            inkedRoundRect(&ctx, x: -0.06*u, y: 0.13*u, w: 0.19*u, h: 0.065*u, r: 0.03*u, fill: Color(hex: 0x9AA8B8), stroke: ink, lw: lw)
            var claw = Path()
            claw.addArc(center: CGPoint(x: 0.165*u, y: 0.162*u), radius: 0.044*u, startAngle: .degrees(63), endAngle: .degrees(297), clockwise: false)
            ctx.stroke(claw, with: .color(ink), style: StrokeStyle(lineWidth: lw * 1.1, lineCap: .round))

        case .supaCopter:
            let ink = Color(hex: 0x181414)
            let lw = max(1.4, 0.028 * u)

            var skids = Path()
            skids.move(to: CGPoint(x: -0.22*u, y: 0.24*u))
            skids.addLine(to: CGPoint(x: -0.18*u, y: 0.32*u))
            skids.move(to: CGPoint(x: 0.16*u, y: 0.24*u))
            skids.addLine(to: CGPoint(x: 0.20*u, y: 0.32*u))
            skids.move(to: CGPoint(x: -0.30*u, y: 0.32*u))
            skids.addLine(to: CGPoint(x: 0.28*u, y: 0.32*u))
            skids.addQuadCurve(to: CGPoint(x: 0.35*u, y: 0.27*u), control: CGPoint(x: 0.34*u, y: 0.32*u))
            ctx.stroke(skids, with: .color(Color(hex: 0x333842)), style: StrokeStyle(lineWidth: lw * 1.1, lineCap: .round, lineJoin: .round))

            inkedPolygon(&ctx, pts: [(-0.25*u, 0.02*u), (-0.52*u, -0.05*u), (-0.52*u, 0.03*u), (-0.25*u, 0.13*u)], fill: p, stroke: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: -0.53*u, cy: -0.01*u, rx: 0.065*u, ry: 0.065*u, fill: Color(hex: 0xC8DCF0, opacity: 0.55), stroke: ink, lw: lw * 0.75)

            inkedRoundRect(&ctx, x: -0.035*u, y: -0.37*u, w: 0.07*u, h: 0.13*u, r: 0.02*u, fill: Color(hex: 0x495260), stroke: ink, lw: lw)
            let bladeSpan = CGFloat(0.42 + 0.10 * abs(cos(phase * 3.0))) * u
            inkedRoundRect(&ctx, x: -bladeSpan, y: -0.40*u, w: bladeSpan * 2, h: 0.042*u, r: 0.02*u, fill: Color(hex: 0xDCE4EE), stroke: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: 0, cy: -0.38*u, rx: 0.048*u, ry: 0.032*u, fill: a, stroke: ink, lw: lw)

            inkedRoundRect(&ctx, x: -0.28*u, y: -0.10*u, w: 0.56*u, h: 0.34*u, r: 0.06*u, fill: p, stroke: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: 0.29*u, cy: 0.09*u, rx: 0.11*u, ry: 0.095*u, fill: Color(hex: 0xDFA45A), stroke: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: 0.39*u, cy: 0.07*u, rx: 0.042*u, ry: 0.034*u, fill: ink, stroke: ink, lw: lw)
            inkedPolygon(&ctx, pts: [(-0.34*u, -0.08*u), (0.0*u, -0.28*u), (0.34*u, -0.08*u)], fill: s, stroke: ink, lw: lw)

            inkedRoundRect(&ctx, x: 0.02*u, y: -0.05*u, w: 0.21*u, h: 0.16*u, r: 0.05*u, fill: Color(hex: 0xAEE6FF), stroke: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: 0.11*u, cy: 0.04*u, rx: 0.048*u, ry: 0.045*u, fill: Color(hex: 0xD99B52), stroke: nil, lw: 0)
            inkedRoundRect(&ctx, x: 0.07*u, y: -0.02*u, w: 0.08*u, h: 0.032*u, r: 0.008*u, fill: Color(hex: 0x2B72C7), stroke: nil, lw: 0)

            ctx.drawLayer { earCtx in
                earCtx.translateBy(x: -0.18*u, y: -0.02*u)
                earCtx.rotate(by: .radians(0.32))
                var earVar = earCtx
                inkedOvalCenter(&earVar, cx: 0, cy: 0.08*u, rx: 0.055*u, ry: 0.125*u, fill: Color(hex: 0x8C5222), stroke: ink, lw: lw)
            }
            inkedPolygon(&ctx, pts: [(-0.10*u, 0.03*u), (-0.03*u, 0.03*u), (-0.02*u, 0.09*u), (-0.065*u, 0.13*u), (-0.11*u, 0.09*u)], fill: a, stroke: ink, lw: lw)

        // =====================================================================
        // 12. MOANA LAGOON — Film-Accurate Polynesian Vector Illustrations
        // =====================================================================
        case .moanaHero:
            let outline = Color(hex: 0x2A1D17)
            let lw = max(1.2, 0.022 * u)
            let step = CGFloat(sin(phase)) * 0.03 * u
            var backHair = Path()
            backHair.move(to: CGPoint(x: -0.10*u, y: -0.44*u))
            backHair.addCurve(to: CGPoint(x: -0.30*u, y: 0.08*u), control1: CGPoint(x: -0.32*u, y: -0.40*u), control2: CGPoint(x: -0.36*u, y: -0.10*u))
            backHair.addCurve(to: CGPoint(x: -0.02*u, y: 0.02*u), control1: CGPoint(x: -0.24*u, y: 0.16*u), control2: CGPoint(x: -0.06*u, y: 0.14*u))
            backHair.closeSubpath()
            ctx.fill(backHair, with: .color(Color(hex: 0x1E1512)))
            ctx.stroke(backHair, with: .color(outline), style: StrokeStyle(lineWidth: lw, lineCap: .round, lineJoin: .round))

            inkedRoundRect(&ctx, x: -0.10*u, y: 0.18*u, w: 0.075*u, h: 0.20*u + step, r: 0.035*u, fill: s, stroke: outline, lw: lw)
            inkedRoundRect(&ctx, x: 0.03*u, y: 0.18*u, w: 0.075*u, h: 0.20*u - step, r: 0.035*u, fill: s, stroke: outline, lw: lw)
            inkedOvalCenter(&ctx, cx: -0.05*u, cy: 0.38*u + step, rx: 0.055*u, ry: 0.026*u, fill: s, stroke: outline, lw: lw)
            inkedOvalCenter(&ctx, cx: 0.08*u, cy: 0.38*u - step, rx: 0.055*u, ry: 0.026*u, fill: s, stroke: outline, lw: lw)

            strokeSegment(&ctx, x1: -0.11*u, y1: -0.10*u, x2: -0.20*u, y2: 0.06*u, color: s, lw: 0.065*u)
            inkedOvalCenter(&ctx, cx: -0.20*u, cy: 0.07*u, rx: 0.035*u, ry: 0.032*u, fill: s, stroke: outline, lw: lw * 0.8)

            inkedRoundRect(&ctx, x: -0.11*u, y: -0.14*u, w: 0.22*u, h: 0.18*u, r: 0.06*u, fill: s, stroke: outline, lw: lw)
            inkedPolygon(&ctx, pts: [(-0.13*u, 0.02*u), (0.13*u, 0.02*u), (0.17*u, 0.23*u), (-0.17*u, 0.23*u)], fill: a, stroke: outline, lw: lw)
            for k in -2...2 {
                let tx = CGFloat(k) * 0.055 * u
                inkedPolygon(&ctx, pts: [(tx - 0.022*u, 0.21*u), (tx, 0.165*u), (tx + 0.022*u, 0.21*u)], fill: Color(hex: 0x8C462B), stroke: nil, lw: 0)
            }
            inkedRoundRect(&ctx, x: -0.135*u, y: 0.0, w: 0.27*u, h: 0.048*u, r: 0.02*u, fill: p, stroke: outline, lw: lw)
            inkedRoundRect(&ctx, x: -0.115*u, y: -0.13*u, w: 0.23*u, h: 0.105*u, r: 0.03*u, fill: p, stroke: outline, lw: lw)
            strokeSegment(&ctx, x1: -0.10*u, y1: -0.075*u, x2: 0.10*u, y2: -0.075*u, color: a, lw: lw * 1.1)

            var cord = Path()
            cord.move(to: CGPoint(x: -0.06*u, y: -0.16*u))
            cord.addQuadCurve(to: CGPoint(x: 0.06*u, y: -0.16*u), control: CGPoint(x: 0, y: -0.07*u))
            ctx.stroke(cord, with: .color(Color(hex: 0x1E4E78)), style: StrokeStyle(lineWidth: lw * 0.85, lineCap: .round))
            inkedOvalCenter(&ctx, cx: 0.01*u, cy: -0.11*u, rx: 0.028*u, ry: 0.032*u, fill: Color(hex: 0x3DF2B0), stroke: Color(hex: 0x136F63), lw: lw * 0.8)

            inkedRoundRect(&ctx, x: -0.035*u, y: -0.21*u, w: 0.07*u, h: 0.07*u, r: 0.02*u, fill: s, stroke: nil, lw: 0)
            inkedOvalCenter(&ctx, cx: 0.01*u, cy: -0.31*u, rx: 0.145*u, ry: 0.14*u, fill: s, stroke: outline, lw: lw)
            inkedOvalCenter(&ctx, cx: -0.02*u, cy: -0.315*u, rx: 0.028*u, ry: 0.032*u, fill: .white, stroke: outline, lw: lw * 0.65)
            inkedOvalCenter(&ctx, cx: 0.065*u, cy: -0.315*u, rx: 0.028*u, ry: 0.032*u, fill: .white, stroke: outline, lw: lw * 0.65)
            inkedOvalCenter(&ctx, cx: -0.014*u, cy: -0.315*u, rx: 0.017*u, ry: 0.021*u, fill: Color(hex: 0x3B2014), stroke: nil, lw: 0)
            inkedOvalCenter(&ctx, cx: 0.071*u, cy: -0.315*u, rx: 0.017*u, ry: 0.021*u, fill: Color(hex: 0x3B2014), stroke: nil, lw: 0)
            strokeSegment(&ctx, x1: -0.045*u, y1: -0.358*u, x2: 0.0*u, y2: -0.364*u, color: Color(hex: 0x1E1512), lw: lw * 0.9)
            strokeSegment(&ctx, x1: 0.045*u, y1: -0.364*u, x2: 0.09*u, y2: -0.356*u, color: Color(hex: 0x1E1512), lw: lw * 0.9)
            strokeArc(&ctx, cx: 0.028*u, cy: -0.258*u, r: 0.038*u, startRad: 0.15, endRad: .pi - 0.15, color: Color(hex: 0x7A281E), lw: lw * 0.9)

            var crownHair = Path()
            crownHair.move(to: CGPoint(x: -0.13*u, y: -0.28*u))
            crownHair.addCurve(to: CGPoint(x: 0.14*u, y: -0.38*u), control1: CGPoint(x: -0.17*u, y: -0.44*u), control2: CGPoint(x: 0.06*u, y: -0.50*u))
            crownHair.addCurve(to: CGPoint(x: -0.10*u, y: -0.26*u), control1: CGPoint(x: 0.08*u, y: -0.41*u), control2: CGPoint(x: -0.04*u, y: -0.41*u))
            crownHair.closeSubpath()
            ctx.fill(crownHair, with: .color(Color(hex: 0x1E1512)))
            inkedOvalCenter(&ctx, cx: -0.10*u, cy: -0.35*u, rx: 0.042*u, ry: 0.040*u, fill: Color(hex: 0xFF7AA2), stroke: outline, lw: lw * 0.7)
            inkedOvalCenter(&ctx, cx: -0.10*u, cy: -0.35*u, rx: 0.015*u, ry: 0.015*u, fill: Color(hex: 0xFFE066), stroke: nil, lw: 0)

            strokeSegment(&ctx, x1: 0.21*u, y1: -0.34*u, x2: 0.17*u, y2: 0.38*u, color: Color(hex: 0xA46A38), lw: lw * 1.9)
            inkedPolygon(&ctx, pts: [(0.215*u, -0.28*u), (0.16*u, -0.40*u), (0.215*u, -0.53*u), (0.27*u, -0.40*u)], fill: Color(hex: 0xB97A42), stroke: outline, lw: lw)
            strokeSegment(&ctx, x1: 0.10*u, y1: -0.10*u, x2: 0.19*u, y2: 0.0, color: s, lw: 0.062*u)
            inkedOvalCenter(&ctx, cx: 0.19*u, cy: 0.0, rx: 0.034*u, ry: 0.030*u, fill: s, stroke: outline, lw: lw * 0.8)

        case .puaPig:
            let outline = Color(hex: 0x2A1D17)
            let lw = max(1.2, 0.022 * u)
            strokeArc(&ctx, cx: -0.27*u, cy: 0.02*u, r: 0.035*u, startRad: 0.3, endRad: .pi * 1.8, color: a, lw: lw * 1.2)
            for lx: CGFloat in [-0.16, -0.08, 0.08, 0.16] {
                inkedRoundRect(&ctx, x: lx*u - 0.028*u, y: 0.14*u, w: 0.056*u, h: 0.13*u, r: 0.024*u, fill: p, stroke: outline, lw: lw)
                inkedRoundRect(&ctx, x: lx*u - 0.028*u, y: 0.23*u, w: 0.056*u, h: 0.04*u, r: 0.012*u, fill: Color(hex: 0x2B2628), stroke: outline, lw: lw * 0.8)
            }
            inkedOvalCenter(&ctx, cx: -0.03*u, cy: 0.06*u, rx: 0.23*u, ry: 0.16*u, fill: p, stroke: outline, lw: lw)
            inkedOvalCenter(&ctx, cx: -0.02*u, cy: 0.13*u, rx: 0.15*u, ry: 0.065*u, fill: a, stroke: nil, lw: 0)
            inkedOvalCenter(&ctx, cx: -0.13*u, cy: -0.01*u, rx: 0.085*u, ry: 0.055*u, fill: s, stroke: nil, lw: 0)
            inkedOvalCenter(&ctx, cx: 0.02*u, cy: 0.03*u, rx: 0.048*u, ry: 0.038*u, fill: s, stroke: nil, lw: 0)

            inkedPolygon(&ctx, pts: [(0.04*u, -0.17*u), (-0.07*u, -0.30*u), (-0.12*u, -0.16*u)], fill: s, stroke: outline, lw: lw)
            inkedPolygon(&ctx, pts: [(0.02*u, -0.18*u), (-0.06*u, -0.26*u), (-0.09*u, -0.17*u)], fill: a, stroke: nil, lw: 0)
            inkedOvalCenter(&ctx, cx: 0.13*u, cy: -0.06*u, rx: 0.165*u, ry: 0.155*u, fill: p, stroke: outline, lw: lw)
            inkedOvalCenter(&ctx, cx: 0.06*u, cy: -0.14*u, rx: 0.065*u, ry: 0.05*u, fill: s, stroke: nil, lw: 0)
            inkedPolygon(&ctx, pts: [(0.08*u, -0.17*u), (-0.02*u, -0.31*u), (0.16*u, -0.23*u)], fill: p, stroke: outline, lw: lw)
            inkedPolygon(&ctx, pts: [(0.08*u, -0.19*u), (0.01*u, -0.28*u), (0.13*u, -0.22*u)], fill: a, stroke: nil, lw: 0)

            inkedOvalCenter(&ctx, cx: 0.11*u, cy: -0.09*u, rx: 0.032*u, ry: 0.036*u, fill: Color(hex: 0x2B1B14), stroke: nil, lw: 0)
            inkedOvalCenter(&ctx, cx: 0.22*u, cy: -0.09*u, rx: 0.028*u, ry: 0.032*u, fill: Color(hex: 0x2B1B14), stroke: nil, lw: 0)
            inkedOvalCenter(&ctx, cx: 0.118*u, cy: -0.10*u, rx: 0.010*u, ry: 0.010*u, fill: .white, stroke: nil, lw: 0)
            inkedOvalCenter(&ctx, cx: 0.226*u, cy: -0.10*u, rx: 0.009*u, ry: 0.009*u, fill: .white, stroke: nil, lw: 0)
            inkedOvalCenter(&ctx, cx: 0.22*u, cy: -0.02*u, rx: 0.072*u, ry: 0.052*u, fill: a, stroke: outline, lw: lw)
            inkedOvalCenter(&ctx, cx: 0.20*u, cy: -0.02*u, rx: 0.013*u, ry: 0.020*u, fill: Color(hex: 0x9E4B5A), stroke: nil, lw: 0)
            inkedOvalCenter(&ctx, cx: 0.242*u, cy: -0.02*u, rx: 0.013*u, ry: 0.020*u, fill: Color(hex: 0x9E4B5A), stroke: nil, lw: 0)
            strokeArc(&ctx, cx: 0.18*u, cy: 0.03*u, r: 0.035*u, startRad: 0.2, endRad: .pi - 0.3, color: Color(hex: 0x7A2E3A), lw: lw * 0.85)

        case .heiheiRooster:
            let outline = Color(hex: 0x2A1D17)
            let lw = max(1.2, 0.022 * u)
            let step = CGFloat(sin(phase)) * 0.03 * u
            strokeSegment(&ctx, x1: -0.03*u, y1: 0.12*u, x2: -0.05*u, y2: 0.34*u + step, color: Color(hex: 0xC8A24B), lw: lw * 1.3)
            strokeSegment(&ctx, x1: 0.05*u, y1: 0.12*u, x2: 0.07*u, y2: 0.34*u - step, color: Color(hex: 0xC8A24B), lw: lw * 1.3)
            strokeSegment(&ctx, x1: -0.10*u, y1: 0.34*u + step, x2: 0.01*u, y2: 0.34*u + step, color: Color(hex: 0xC8A24B), lw: lw * 1.1)
            strokeSegment(&ctx, x1: 0.02*u, y1: 0.34*u - step, x2: 0.13*u, y2: 0.34*u - step, color: Color(hex: 0xC8A24B), lw: lw * 1.1)

            for (ang, col) in [(CGFloat(0.55), Color(hex: 0x0D5C54)), (CGFloat(0.25), p), (CGFloat(-0.05), Color(hex: 0x22B094))] {
                var plume = Path()
                plume.move(to: CGPoint(x: -0.08*u, y: 0.02*u))
                plume.addQuadCurve(to: CGPoint(x: -0.34*u, y: (-0.05 + ang * 0.26)*u), control: CGPoint(x: (-0.24 - ang * 0.18)*u, y: (-0.22 - ang * 0.15)*u))
                plume.addQuadCurve(to: CGPoint(x: -0.08*u, y: 0.08*u), control: CGPoint(x: -0.22*u, y: 0.04*u))
                plume.closeSubpath()
                ctx.fill(plume, with: .color(col))
                ctx.stroke(plume, with: .color(outline), style: StrokeStyle(lineWidth: lw * 0.9, lineCap: .round, lineJoin: .round))
            }
            inkedOvalCenter(&ctx, cx: 0.01*u, cy: 0.06*u, rx: 0.15*u, ry: 0.12*u, fill: p, stroke: outline, lw: lw)
            inkedOvalCenter(&ctx, cx: -0.01*u, cy: 0.06*u, rx: 0.10*u, ry: 0.07*u, fill: Color(hex: 0x24A68E), stroke: outline, lw: lw * 0.85)
            inkedPolygon(&ctx, pts: [(0.04*u, -0.20*u), (0.15*u, -0.20*u), (0.19*u, 0.01*u), (0.10*u, -0.03*u), (0.02*u, 0.02*u)], fill: a, stroke: outline, lw: lw)
            inkedRoundRect(&ctx, x: 0.065*u, y: -0.32*u, w: 0.065*u, h: 0.15*u, r: 0.03*u, fill: s, stroke: outline, lw: lw)
            inkedPolygon(&ctx, pts: [(0.06*u, -0.35*u), (0.03*u, -0.47*u), (0.09*u, -0.42*u), (0.12*u, -0.49*u), (0.15*u, -0.40*u), (0.19*u, -0.45*u), (0.15*u, -0.33*u)], fill: s, stroke: outline, lw: lw)
            inkedOvalCenter(&ctx, cx: 0.105*u, cy: -0.32*u, rx: 0.068*u, ry: 0.062*u, fill: s, stroke: outline, lw: lw)
            inkedPolygon(&ctx, pts: [(0.16*u, -0.33*u), (0.27*u, -0.30*u), (0.16*u, -0.27*u)], fill: Color(hex: 0xF5C332), stroke: outline, lw: lw)
            inkedOvalCenter(&ctx, cx: 0.145*u, cy: -0.24*u, rx: 0.024*u, ry: 0.040*u, fill: Color(hex: 0xD62828), stroke: outline, lw: lw * 0.8)
            inkedOvalCenter(&ctx, cx: 0.075*u, cy: -0.33*u, rx: 0.044*u, ry: 0.046*u, fill: Color(hex: 0xFFF6CC), stroke: outline, lw: lw)
            inkedOvalCenter(&ctx, cx: 0.155*u, cy: -0.33*u, rx: 0.044*u, ry: 0.046*u, fill: Color(hex: 0xFFF6CC), stroke: outline, lw: lw)
            inkedOvalCenter(&ctx, cx: 0.058*u, cy: -0.342*u, rx: 0.014*u, ry: 0.014*u, fill: Color(hex: 0x181414), stroke: nil, lw: 0)
            inkedOvalCenter(&ctx, cx: 0.172*u, cy: -0.315*u, rx: 0.014*u, ry: 0.014*u, fill: Color(hex: 0x181414), stroke: nil, lw: 0)

        case .simeaSister:
            let outline = Color(hex: 0x2A1D17)
            let lw = max(1.2, 0.022 * u)
            let step = CGFloat(sin(phase)) * 0.03 * u
            inkedOvalCenter(&ctx, cx: -0.04*u, cy: -0.44*u, rx: 0.095*u, ry: 0.085*u, fill: Color(hex: 0x1E1512), stroke: outline, lw: lw)
            inkedOvalCenter(&ctx, cx: -0.11*u, cy: -0.42*u, rx: 0.065*u, ry: 0.060*u, fill: Color(hex: 0x1E1512), stroke: outline, lw: lw)
            inkedOvalCenter(&ctx, cx: -0.02*u, cy: -0.38*u, rx: 0.032*u, ry: 0.018*u, fill: p, stroke: outline, lw: lw * 0.7)

            inkedRoundRect(&ctx, x: -0.09*u, y: 0.16*u, w: 0.07*u, h: 0.16*u + step, r: 0.03*u, fill: s, stroke: outline, lw: lw)
            inkedRoundRect(&ctx, x: 0.025*u, y: 0.16*u, w: 0.07*u, h: 0.16*u - step, r: 0.03*u, fill: s, stroke: outline, lw: lw)
            inkedOvalCenter(&ctx, cx: -0.045*u, cy: 0.32*u + step, rx: 0.048*u, ry: 0.024*u, fill: s, stroke: outline, lw: lw)
            inkedOvalCenter(&ctx, cx: 0.07*u, cy: 0.32*u - step, rx: 0.048*u, ry: 0.024*u, fill: s, stroke: outline, lw: lw)
            for dx: CGFloat in [0.035, 0.06, 0.085] {
                inkedOvalCenter(&ctx, cx: dx*u, cy: 0.28*u - step, rx: 0.010*u, ry: 0.010*u, fill: Color(hex: 0xFFF8EE), stroke: outline, lw: lw * 0.5)
            }
            strokeSegment(&ctx, x1: -0.10*u, y1: -0.06*u, x2: -0.19*u, y2: -0.15*u, color: s, lw: 0.058*u)
            strokeSegment(&ctx, x1: 0.10*u, y1: -0.06*u, x2: 0.19*u, y2: 0.03*u, color: s, lw: 0.058*u)
            inkedRoundRect(&ctx, x: -0.105*u, y: -0.11*u, w: 0.21*u, h: 0.16*u, r: 0.05*u, fill: s, stroke: outline, lw: lw)
            inkedPolygon(&ctx, pts: [(-0.115*u, 0.03*u), (0.115*u, 0.03*u), (0.15*u, 0.20*u), (-0.15*u, 0.20*u)], fill: a, stroke: outline, lw: lw)
            inkedRoundRect(&ctx, x: -0.12*u, y: 0.015*u, w: 0.24*u, h: 0.042*u, r: 0.02*u, fill: p, stroke: outline, lw: lw)
            inkedRoundRect(&ctx, x: -0.108*u, y: -0.10*u, w: 0.216*u, h: 0.09*u, r: 0.028*u, fill: p, stroke: outline, lw: lw)
            inkedOvalCenter(&ctx, cx: 0.01*u, cy: -0.25*u, rx: 0.15*u, ry: 0.14*u, fill: s, stroke: outline, lw: lw)
            inkedOvalCenter(&ctx, cx: -0.025*u, cy: -0.25*u, rx: 0.030*u, ry: 0.034*u, fill: .white, stroke: outline, lw: lw * 0.65)
            inkedOvalCenter(&ctx, cx: 0.065*u, cy: -0.25*u, rx: 0.030*u, ry: 0.034*u, fill: .white, stroke: outline, lw: lw * 0.65)
            inkedOvalCenter(&ctx, cx: -0.018*u, cy: -0.25*u, rx: 0.018*u, ry: 0.022*u, fill: Color(hex: 0x3B2014), stroke: nil, lw: 0)
            inkedOvalCenter(&ctx, cx: 0.072*u, cy: -0.25*u, rx: 0.018*u, ry: 0.022*u, fill: Color(hex: 0x3B2014), stroke: nil, lw: 0)
            strokeArc(&ctx, cx: 0.025*u, cy: -0.195*u, r: 0.042*u, startRad: 0.1, endRad: .pi - 0.1, color: Color(hex: 0x7A281E), lw: lw * 0.9)

        case .kakamora:
            let outline = Color(hex: 0x2A1D17)
            let lw = max(1.2, 0.022 * u)
            let step = CGFloat(sin(phase)) * 0.03 * u
            inkedRoundRect(&ctx, x: -0.09*u, y: 0.15*u, w: 0.055*u, h: 0.12*u + step, r: 0.02*u, fill: Color(hex: 0x5E381E), stroke: outline, lw: lw)
            inkedRoundRect(&ctx, x: 0.035*u, y: 0.15*u, w: 0.055*u, h: 0.12*u - step, r: 0.02*u, fill: Color(hex: 0x5E381E), stroke: outline, lw: lw)
            inkedRoundRect(&ctx, x: -0.095*u, y: 0.20*u, w: 0.065*u, h: 0.025*u, r: 0.01*u, fill: Color(hex: 0x4E9A44), stroke: nil, lw: 0)
            inkedRoundRect(&ctx, x: 0.03*u, y: 0.20*u, w: 0.065*u, h: 0.025*u, r: 0.01*u, fill: Color(hex: 0x4E9A44), stroke: nil, lw: 0)
            strokeSegment(&ctx, x1: -0.18*u, y1: 0.01*u, x2: -0.25*u, y2: -0.06*u, color: Color(hex: 0x5E381E), lw: 0.05*u)
            strokeSegment(&ctx, x1: 0.18*u, y1: 0.01*u, x2: 0.25*u, y2: -0.05*u, color: Color(hex: 0x5E381E), lw: 0.05*u)
            strokeSegment(&ctx, x1: 0.25*u, y1: -0.26*u, x2: 0.25*u, y2: 0.25*u, color: Color(hex: 0x8C5A2B), lw: lw * 1.4)
            inkedPolygon(&ctx, pts: [(0.25*u, -0.34*u), (0.22*u, -0.24*u), (0.28*u, -0.24*u)], fill: Color(hex: 0xD8D2C5), stroke: outline, lw: lw * 0.8)
            inkedPolygon(&ctx, pts: [(-0.03*u, -0.31*u), (0, -0.39*u), (0.03*u, -0.31*u)], fill: Color(hex: 0xE8E0CE), stroke: outline, lw: lw * 0.8)
            inkedPolygon(&ctx, pts: [(-0.08*u, -0.26*u), (-0.04*u, -0.19*u), (0.04*u, -0.19*u), (0.08*u, -0.26*u)], fill: Color(hex: 0x4E9A44), stroke: outline, lw: lw * 0.8)
            inkedOvalCenter(&ctx, cx: 0, cy: -0.02*u, rx: 0.20*u, ry: 0.21*u, fill: p, stroke: outline, lw: lw)
            inkedOvalCenter(&ctx, cx: 0.02*u, cy: -0.03*u, rx: 0.155*u, ry: 0.135*u, fill: s, stroke: outline, lw: lw * 0.85)
            strokeSegment(&ctx, x1: -0.08*u, y1: -0.11*u, x2: -0.01*u, y2: -0.07*u, color: a, lw: lw * 1.7)
            strokeSegment(&ctx, x1: 0.12*u, y1: -0.11*u, x2: 0.05*u, y2: -0.07*u, color: a, lw: lw * 1.7)
            inkedOvalCenter(&ctx, cx: -0.035*u, cy: -0.04*u, rx: 0.026*u, ry: 0.028*u, fill: Color(hex: 0x1A120E), stroke: nil, lw: 0)
            inkedOvalCenter(&ctx, cx: 0.075*u, cy: -0.04*u, rx: 0.026*u, ry: 0.028*u, fill: Color(hex: 0x1A120E), stroke: nil, lw: 0)
            strokePolyline(&ctx, pts: [(-0.06*u, 0.04*u), (-0.02*u, 0.02*u), (0.02*u, 0.05*u), (0.06*u, 0.02*u), (0.10*u, 0.04*u)], color: a, lw: lw * 1.4)

        case .motunuiTurtle:
            let outline = Color(hex: 0x2A1D17)
            let lw = max(1.2, 0.022 * u)
            strokeSegment(&ctx, x1: -0.22*u, y1: 0.20*u, x2: -0.14*u, y2: -0.22*u, color: Color(hex: 0x5A7D36), lw: lw * 1.5)
            var frond = Path()
            frond.move(to: CGPoint(x: -0.14*u, y: -0.22*u))
            frond.addQuadCurve(to: CGPoint(x: 0.28*u, y: -0.20*u), control: CGPoint(x: 0.06*u, y: -0.36*u))
            frond.addQuadCurve(to: CGPoint(x: -0.14*u, y: -0.22*u), control: CGPoint(x: 0.06*u, y: -0.18*u))
            frond.closeSubpath()
            ctx.fill(frond, with: .color(Color(hex: 0x4B9E48)))
            ctx.stroke(frond, with: .color(outline), style: StrokeStyle(lineWidth: lw * 0.85, lineCap: .round, lineJoin: .round))

            inkedOvalCenter(&ctx, cx: -0.15*u, cy: 0.17*u, rx: 0.08*u, ry: 0.035*u, fill: p, stroke: outline, lw: lw)
            inkedOvalCenter(&ctx, cx: 0.08*u, cy: 0.18*u, rx: 0.095*u, ry: 0.042*u, fill: p, stroke: outline, lw: lw)
            var dome = Path()
            dome.addArc(center: CGPoint(x: -0.04*u, y: 0.13*u), radius: 0.18*u, startAngle: .degrees(180), endAngle: .degrees(360), clockwise: false)
            dome.closeSubpath()
            ctx.fill(dome, with: .color(s))
            ctx.stroke(dome, with: .color(outline), style: StrokeStyle(lineWidth: lw, lineCap: .round, lineJoin: .round))
            inkedOvalCenter(&ctx, cx: -0.04*u, cy: 0.04*u, rx: 0.07*u, ry: 0.04*u, fill: Color(hex: 0x9C734B), stroke: outline, lw: lw * 0.7)
            inkedOvalCenter(&ctx, cx: 0.19*u, cy: 0.08*u, rx: 0.085*u, ry: 0.072*u, fill: p, stroke: outline, lw: lw)
            inkedOvalCenter(&ctx, cx: 0.215*u, cy: 0.065*u, rx: 0.024*u, ry: 0.026*u, fill: Color(hex: 0x1E1512), stroke: nil, lw: 0)
            inkedOvalCenter(&ctx, cx: 0.222*u, cy: 0.057*u, rx: 0.008*u, ry: 0.008*u, fill: .white, stroke: nil, lw: 0)

        case .mauiDemigod:
            let outline = Color(hex: 0x2A1D17)
            let lw = max(1.2, 0.022 * u)
            let step = CGFloat(sin(phase)) * 0.03 * u
            inkedOvalCenter(&ctx, cx: -0.04*u, cy: -0.24*u, rx: 0.22*u, ry: 0.19*u, fill: Color(hex: 0x1A1412), stroke: outline, lw: lw)
            inkedOvalCenter(&ctx, cx: -0.18*u, cy: -0.17*u, rx: 0.11*u, ry: 0.13*u, fill: Color(hex: 0x1A1412), stroke: outline, lw: lw)
            inkedRoundRect(&ctx, x: -0.15*u, y: 0.18*u, w: 0.11*u, h: 0.19*u + step, r: 0.045*u, fill: p, stroke: outline, lw: lw)
            inkedRoundRect(&ctx, x: 0.04*u, y: 0.18*u, w: 0.11*u, h: 0.19*u - step, r: 0.045*u, fill: p, stroke: outline, lw: lw)
            inkedOvalCenter(&ctx, cx: -0.09*u, cy: 0.37*u + step, rx: 0.07*u, ry: 0.03*u, fill: p, stroke: outline, lw: lw)
            inkedOvalCenter(&ctx, cx: 0.10*u, cy: 0.37*u - step, rx: 0.07*u, ry: 0.03*u, fill: p, stroke: outline, lw: lw)

            inkedPolygon(&ctx, pts: [(-0.24*u, -0.16*u), (0.24*u, -0.16*u), (0.18*u, 0.09*u), (-0.18*u, 0.09*u)], fill: p, stroke: outline, lw: lw)
            for ty: CGFloat in [-0.12, -0.08, -0.04] {
                strokeSegment(&ctx, x1: -0.21*u, y1: ty*u, x2: -0.06*u, y2: (ty + 0.02)*u, color: Color(hex: 0x2A333B), lw: lw * 0.9)
            }
            inkedOvalCenter(&ctx, cx: -0.10*u, cy: -0.09*u, rx: 0.016*u, ry: 0.016*u, fill: Color(hex: 0x2A333B), stroke: nil, lw: 0)
            strokeSegment(&ctx, x1: -0.10*u, y1: -0.07*u, x2: -0.10*u, y2: -0.02*u, color: Color(hex: 0x2A333B), lw: lw * 0.8)

            for lf in -3...3 {
                let lx = CGFloat(lf) * 0.052 * u
                let leafCol = (lf % 2 == 0) ? s : Color(hex: 0x2C6030)
                inkedPolygon(&ctx, pts: [(lx - 0.038*u, 0.06*u), (lx + 0.038*u, 0.06*u), (lx + 0.022*u, 0.24*u), (lx - 0.022*u, 0.24*u)], fill: leafCol, stroke: outline, lw: lw * 0.8)
            }
            inkedRoundRect(&ctx, x: -0.19*u, y: 0.045*u, w: 0.38*u, h: 0.042*u, r: 0.018*u, fill: Color(hex: 0xC9A76A), stroke: outline, lw: lw)
            for tx: CGFloat in [-0.08, -0.04, 0, 0.04, 0.08] {
                inkedPolygon(&ctx, pts: [(tx*u - 0.012*u, -0.06*u), (tx*u + 0.012*u, -0.06*u), (tx*u, -0.025*u)], fill: Color(hex: 0xFFF9EB), stroke: outline, lw: lw * 0.55)
            }

            inkedRoundRect(&ctx, x: -0.11*u, y: -0.37*u, w: 0.23*u, h: 0.21*u, r: 0.08*u, fill: p, stroke: outline, lw: lw)
            inkedOvalCenter(&ctx, cx: -0.10*u, cy: -0.36*u, rx: 0.06*u, ry: 0.05*u, fill: Color(hex: 0x1A1412), stroke: nil, lw: 0)
            inkedOvalCenter(&ctx, cx: 0.01*u, cy: -0.38*u, rx: 0.08*u, ry: 0.045*u, fill: Color(hex: 0x1A1412), stroke: nil, lw: 0)
            inkedOvalCenter(&ctx, cx: 0.11*u, cy: -0.35*u, rx: 0.055*u, ry: 0.05*u, fill: Color(hex: 0x1A1412), stroke: nil, lw: 0)
            inkedOvalCenter(&ctx, cx: -0.025*u, cy: -0.285*u, rx: 0.018*u, ry: 0.020*u, fill: Color(hex: 0x24140E), stroke: nil, lw: 0)
            inkedOvalCenter(&ctx, cx: 0.065*u, cy: -0.285*u, rx: 0.018*u, ry: 0.020*u, fill: Color(hex: 0x24140E), stroke: nil, lw: 0)
            strokeArc(&ctx, cx: 0.02*u, cy: -0.22*u, r: 0.050*u, startRad: 0.1, endRad: .pi - 0.1, color: .white, lw: lw * 2.2)
            strokeArc(&ctx, cx: 0.02*u, cy: -0.22*u, r: 0.052*u, startRad: 0.1, endRad: .pi - 0.1, color: outline, lw: lw * 0.8)

            inkedOvalCenter(&ctx, cx: -0.26*u, cy: -0.05*u, rx: 0.07*u, ry: 0.11*u, fill: p, stroke: outline, lw: lw)
            var hook = Path()
            hook.move(to: CGPoint(x: 0.22*u, y: 0.16*u))
            hook.addLine(to: CGPoint(x: 0.22*u, y: -0.18*u))
            hook.addCurve(to: CGPoint(x: 0.40*u, y: -0.18*u), control1: CGPoint(x: 0.22*u, y: -0.44*u), control2: CGPoint(x: 0.46*u, y: -0.42*u))
            hook.addCurve(to: CGPoint(x: 0.32*u, y: -0.22*u), control1: CGPoint(x: 0.37*u, y: -0.08*u), control2: CGPoint(x: 0.29*u, y: -0.12*u))
            hook.addLine(to: CGPoint(x: 0.35*u, y: -0.20*u))
            hook.addCurve(to: CGPoint(x: 0.28*u, y: -0.18*u), control1: CGPoint(x: 0.35*u, y: -0.32*u), control2: CGPoint(x: 0.28*u, y: -0.32*u))
            hook.addLine(to: CGPoint(x: 0.28*u, y: 0.16*u))
            hook.closeSubpath()
            ctx.fill(hook, with: .color(a))
            ctx.stroke(hook, with: .color(outline), style: StrokeStyle(lineWidth: lw, lineCap: .round, lineJoin: .round))
            inkedRoundRect(&ctx, x: 0.205*u, y: 0.02*u, w: 0.09*u, h: 0.06*u, r: 0.015*u, fill: Color(hex: 0x8C5830), stroke: outline, lw: lw * 0.8)
            inkedOvalCenter(&ctx, cx: 0.24*u, cy: -0.03*u, rx: 0.07*u, ry: 0.095*u, fill: p, stroke: outline, lw: lw)

        case .oceanWave:
            let lw = max(1.2, 0.022 * u)
            inkedOvalCenter(&ctx, cx: 0, cy: 0.32*u, rx: 0.28*u, ry: 0.065*u, fill: Color(hex: 0x78E8FF), stroke: Color(hex: 0x1888A8), lw: lw * 0.9)
            var wave = Path()
            wave.move(to: CGPoint(x: -0.20*u, y: 0.32*u))
            wave.addCurve(to: CGPoint(x: 0.04*u, y: -0.36*u), control1: CGPoint(x: -0.22*u, y: 0.05*u), control2: CGPoint(x: -0.18*u, y: -0.32*u))
            wave.addCurve(to: CGPoint(x: 0.14*u, y: -0.15*u), control1: CGPoint(x: 0.20*u, y: -0.38*u), control2: CGPoint(x: 0.25*u, y: -0.22*u))
            wave.addCurve(to: CGPoint(x: 0.16*u, y: 0.32*u), control1: CGPoint(x: 0.05*u, y: -0.11*u), control2: CGPoint(x: 0.02*u, y: 0.08*u))
            wave.closeSubpath()
            ctx.fill(wave, with: .color(p))
            ctx.stroke(wave, with: .color(Color(hex: 0x107896)), style: StrokeStyle(lineWidth: lw, lineCap: .round, lineJoin: .round))
            for (fx, fy, fr): (CGFloat, CGFloat, CGFloat) in [(0.14, -0.33, 0.038), (0.20, -0.27, 0.030), (0.07, -0.37, 0.032), (-0.18, 0.30, 0.035), (0.14, 0.30, 0.035)] {
                inkedOvalCenter(&ctx, cx: fx*u, cy: fy*u, rx: fr*u, ry: fr*u, fill: .white, stroke: nil, lw: 0)
            }
            inkedOvalCenter(&ctx, cx: 0.22*u, cy: -0.16*u, rx: 0.065*u, ry: 0.065*u, fill: Color(hex: 0x4CF59B, opacity: 0.35), stroke: nil, lw: 0)
            inkedOvalCenter(&ctx, cx: 0.22*u, cy: -0.16*u, rx: 0.038*u, ry: 0.044*u, fill: a, stroke: Color(hex: 0x0F6E48), lw: lw * 0.9)
            strokeArc(&ctx, cx: 0.22*u, cy: -0.16*u, r: 0.018*u, startRad: 0, endRad: .pi * 1.6, color: Color(hex: 0x0B4F33), lw: lw * 0.7)

        case .voyagerCanoe:
            let outline = Color(hex: 0x2A1D17)
            let lw = max(1.2, 0.022 * u)
            strokeSegment(&ctx, x1: -0.02*u, y1: 0.14*u, x2: -0.02*u, y2: -0.40*u, color: Color(hex: 0x6E3F1D), lw: lw * 1.6)
            var sail = Path()
            sail.move(to: CGPoint(x: -0.02*u, y: -0.38*u))
            sail.addQuadCurve(to: CGPoint(x: 0.28*u, y: -0.02*u), control: CGPoint(x: 0.24*u, y: -0.24*u))
            sail.addQuadCurve(to: CGPoint(x: -0.02*u, y: 0.08*u), control: CGPoint(x: 0.10*u, y: 0.04*u))
            sail.closeSubpath()
            ctx.fill(sail, with: .color(s))
            ctx.stroke(sail, with: .color(outline), style: StrokeStyle(lineWidth: lw, lineCap: .round, lineJoin: .round))
            strokeArc(&ctx, cx: 0.11*u, cy: -0.13*u, r: 0.055*u, startRad: 0, endRad: .pi * 1.75, color: a, lw: lw * 1.4)
            strokeArc(&ctx, cx: 0.11*u, cy: -0.13*u, r: 0.026*u, startRad: .pi * 0.2, endRad: .pi * 1.9, color: a, lw: lw * 1.4)

            var hull = Path()
            hull.move(to: CGPoint(x: -0.36*u, y: 0.08*u))
            hull.addQuadCurve(to: CGPoint(x: 0, y: 0.24*u), control: CGPoint(x: -0.30*u, y: 0.24*u))
            hull.addQuadCurve(to: CGPoint(x: 0.38*u, y: 0.05*u), control: CGPoint(x: 0.30*u, y: 0.24*u))
            hull.addLine(to: CGPoint(x: 0.32*u, y: 0.14*u))
            hull.addLine(to: CGPoint(x: -0.28*u, y: 0.14*u))
            hull.closeSubpath()
            ctx.fill(hull, with: .color(p))
            ctx.stroke(hull, with: .color(outline), style: StrokeStyle(lineWidth: lw, lineCap: .round, lineJoin: .round))
            inkedRoundRect(&ctx, x: -0.18*u, y: 0.11*u, w: 0.36*u, h: 0.045*u, r: 0.015*u, fill: Color(hex: 0xB9824C), stroke: outline, lw: lw * 0.85)
            inkedOvalCenter(&ctx, cx: -0.04*u, cy: 0.28*u, rx: 0.22*u, ry: 0.032*u, fill: Color(hex: 0xA46838), stroke: outline, lw: lw * 0.85)

        case .tamatoaCrab:
            let outline = Color(hex: 0x2A1D17)
            let lw = max(1.2, 0.022 * u)
            for sgn: CGFloat in [-1, 1] {
                for ly: CGFloat in [0.06, 0.14, 0.22] {
                    strokePolyline(&ctx, pts: [(sgn * 0.16*u, ly*u), (sgn * 0.32*u, (ly + 0.02)*u), (sgn * 0.38*u, (ly + 0.11)*u)], color: p, lw: lw * 2.0)
                }
            }
            inkedPolygon(&ctx, pts: [(-0.24*u, -0.02*u), (-0.18*u, -0.26*u), (-0.04*u, -0.34*u), (0.10*u, -0.30*u), (0.22*u, -0.18*u), (0.24*u, -0.02*u)], fill: s, stroke: outline, lw: lw)
            inkedOvalCenter(&ctx, cx: -0.08*u, cy: -0.22*u, rx: 0.045*u, ry: 0.045*u, fill: Color(hex: 0xFFF066), stroke: Color(hex: 0xB8860B), lw: lw * 0.7)
            inkedOvalCenter(&ctx, cx: 0.06*u, cy: -0.20*u, rx: 0.040*u, ry: 0.040*u, fill: Color(hex: 0xFF4D6D), stroke: outline, lw: lw * 0.7)
            inkedOvalCenter(&ctx, cx: 0.14*u, cy: -0.12*u, rx: 0.035*u, ry: 0.035*u, fill: Color(hex: 0x4DF0FF), stroke: outline, lw: lw * 0.7)

            inkedOvalCenter(&ctx, cx: 0, cy: 0.05*u, rx: 0.25*u, ry: 0.15*u, fill: p, stroke: outline, lw: lw)
            strokeSegment(&ctx, x1: -0.08*u, y1: -0.08*u, x2: -0.10*u, y2: -0.20*u, color: p, lw: lw * 2.2)
            strokeSegment(&ctx, x1: 0.08*u, y1: -0.08*u, x2: 0.10*u, y2: -0.20*u, color: p, lw: lw * 2.2)
            inkedOvalCenter(&ctx, cx: -0.10*u, cy: -0.22*u, rx: 0.042*u, ry: 0.045*u, fill: Color(hex: 0xFFEE55), stroke: outline, lw: lw)
            inkedOvalCenter(&ctx, cx: 0.10*u, cy: -0.22*u, rx: 0.042*u, ry: 0.045*u, fill: Color(hex: 0xFFEE55), stroke: outline, lw: lw)
            inkedOvalCenter(&ctx, cx: -0.095*u, cy: -0.22*u, rx: 0.020*u, ry: 0.022*u, fill: Color(hex: 0x1D70B8), stroke: nil, lw: 0)
            inkedOvalCenter(&ctx, cx: 0.105*u, cy: -0.22*u, rx: 0.015*u, ry: 0.017*u, fill: Color(hex: 0x1D70B8), stroke: nil, lw: 0)
            strokeArc(&ctx, cx: 0, cy: 0.05*u, r: 0.11*u, startRad: 0.15, endRad: .pi - 0.15, color: Color(hex: 0xFFFDF5), lw: lw * 2.2)

            // True V-notched giant coconut crab pincers
            for sgn: CGFloat in [-1, 1] {
                inkedPolygon(&ctx, pts: [
                    (sgn * 0.20*u, -0.05*u), (sgn * 0.34*u, -0.08*u), (sgn * 0.38*u, -0.04*u),
                    (sgn * 0.27*u, -0.01*u), (sgn * 0.37*u, 0.03*u), (sgn * 0.32*u, 0.07*u),
                    (sgn * 0.19*u, 0.04*u)
                ], fill: a, stroke: outline, lw: lw)
            }

        case .spiritManta:
            let lw = max(1.2, 0.022 * u)
            var tail = Path()
            tail.move(to: CGPoint(x: -0.18*u, y: 0.04*u))
            tail.addQuadCurve(to: CGPoint(x: -0.44*u, y: 0.06*u), control: CGPoint(x: -0.34*u, y: 0.14*u))
            ctx.stroke(tail, with: .color(p), style: StrokeStyle(lineWidth: lw * 1.6, lineCap: .round))
            inkedPolygon(&ctx, pts: [(-0.22*u, 0.02*u), (0.02*u, -0.32*u), (0.32*u, -0.03*u), (0.38*u, -0.07*u), (0.34*u, 0.01*u), (0.38*u, 0.08*u), (0.30*u, 0.05*u), (0.02*u, 0.30*u)], fill: p, stroke: Color(hex: 0x0A6E8A), lw: lw)
            inkedPolygon(&ctx, pts: [(-0.14*u, 0.02*u), (0.02*u, -0.22*u), (0.24*u, 0.01*u), (0.02*u, 0.21*u)], fill: a, stroke: nil, lw: 0)
            strokeArc(&ctx, cx: 0.03*u, cy: -0.08*u, r: 0.055*u, startRad: 0, endRad: .pi * 1.65, color: s, lw: lw * 1.1)
            strokeArc(&ctx, cx: 0.03*u, cy: 0.09*u, r: 0.055*u, startRad: .pi * 0.35, endRad: .pi * 2.0, color: s, lw: lw * 1.1)
            strokeSegment(&ctx, x1: -0.08*u, y1: 0.01*u, x2: 0.22*u, y2: 0.01*u, color: s, lw: lw * 1.1)

        case .teFiti:
            let lw = max(1.2, 0.022 * u)
            let darkGreen = Color(hex: 0x104A23)
            var canopy = Path()
            canopy.move(to: CGPoint(x: -0.34*u, y: 0.32*u))
            canopy.addCurve(to: CGPoint(x: 0, y: -0.44*u), control1: CGPoint(x: -0.38*u, y: -0.10*u), control2: CGPoint(x: -0.22*u, y: -0.44*u))
            canopy.addCurve(to: CGPoint(x: 0.34*u, y: 0.32*u), control1: CGPoint(x: 0.22*u, y: -0.44*u), control2: CGPoint(x: 0.36*u, y: -0.10*u))
            canopy.closeSubpath()
            ctx.fill(canopy, with: .color(Color(hex: 0x1E7D3E)))
            ctx.stroke(canopy, with: .color(darkGreen), style: StrokeStyle(lineWidth: lw, lineCap: .round, lineJoin: .round))

            inkedPolygon(&ctx, pts: [(-0.24*u, 0.32*u), (-0.18*u, 0.0), (0.18*u, 0.0), (0.24*u, 0.32*u)], fill: p, stroke: darkGreen, lw: lw)
            inkedOvalCenter(&ctx, cx: 0, cy: 0.14*u, rx: 0.075*u, ry: 0.075*u, fill: Color(hex: 0x72ED88, opacity: 0.40), stroke: nil, lw: 0)
            strokeArc(&ctx, cx: 0, cy: 0.14*u, r: 0.038*u, startRad: 0, endRad: .pi * 1.75, color: Color(hex: 0xB8FFD0), lw: lw * 1.3)
            inkedOvalCenter(&ctx, cx: 0, cy: -0.16*u, rx: 0.15*u, ry: 0.16*u, fill: p, stroke: darkGreen, lw: lw)
            strokeArc(&ctx, cx: -0.055*u, cy: -0.17*u, r: 0.032*u, startRad: 0.2, endRad: .pi - 0.2, color: darkGreen, lw: lw)
            strokeArc(&ctx, cx: 0.055*u, cy: -0.17*u, r: 0.032*u, startRad: 0.2, endRad: .pi - 0.2, color: darkGreen, lw: lw)
            strokeArc(&ctx, cx: 0, cy: -0.10*u, r: 0.040*u, startRad: 0.2, endRad: .pi - 0.2, color: darkGreen, lw: lw)
            for (fx, fy, col) in [(CGFloat(-0.12), CGFloat(-0.28), a), (CGFloat(-0.04), CGFloat(-0.32), Color(hex: 0xFFB3C6)), (CGFloat(0.04), CGFloat(-0.32), a), (CGFloat(0.12), CGFloat(-0.28), Color(hex: 0xFFB3C6))] {
                inkedOvalCenter(&ctx, cx: fx*u, cy: fy*u, rx: 0.040*u, ry: 0.038*u, fill: col, stroke: darkGreen, lw: lw * 0.7)
                inkedOvalCenter(&ctx, cx: fx*u, cy: fy*u, rx: 0.013*u, ry: 0.013*u, fill: Color(hex: 0xFFE066), stroke: nil, lw: 0)
            }

        // =====================================================================
        // 13. CAT KID COMIC CLUB — Dav Pilkey Hand-Inked Book Illustrations
        // =====================================================================
        case .mollyTadpole:
            let ink = Color(hex: 0x181414)
            let lw = max(1.4, 0.028 * u)
            let pulse = 0.55 + 0.35 * sin(phase * 2.2)
            strokeArc(&ctx, cx: 0.02*u, cy: -0.05*u, r: 0.30*u, startRad: -0.8, endRad: 0.8, color: Color(hex: 0xA86EE8, opacity: pulse), lw: lw * 0.95)
            strokeArc(&ctx, cx: 0.02*u, cy: -0.05*u, r: 0.36*u, startRad: 2.4, endRad: 3.9, color: Color(hex: 0xA86EE8, opacity: pulse), lw: lw * 0.95)

            let wag = CGFloat(sin(phase * 2.0)) * 0.04 * u
            var ttail = Path()
            ttail.move(to: CGPoint(x: -0.12*u, y: -0.04*u))
            ttail.addQuadCurve(to: CGPoint(x: -0.40*u, y: wag), control: CGPoint(x: -0.30*u, y: -0.13*u + wag))
            ttail.addQuadCurve(to: CGPoint(x: -0.12*u, y: 0.06*u), control: CGPoint(x: -0.28*u, y: 0.12*u + wag))
            ttail.closeSubpath()
            ctx.fill(ttail, with: .color(s))
            ctx.stroke(ttail, with: .color(ink), style: StrokeStyle(lineWidth: lw, lineCap: .round, lineJoin: .round))

            inkedOvalCenter(&ctx, cx: 0.04*u, cy: -0.02*u, rx: 0.19*u, ry: 0.18*u, fill: p, stroke: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: -0.02*u, cy: -0.09*u, rx: 0.058*u, ry: 0.064*u, fill: .white, stroke: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: 0.11*u, cy: -0.09*u, rx: 0.058*u, ry: 0.064*u, fill: .white, stroke: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: -0.008*u, cy: -0.088*u, rx: 0.021*u, ry: 0.025*u, fill: ink, stroke: nil, lw: 0)
            inkedOvalCenter(&ctx, cx: 0.122*u, cy: -0.088*u, rx: 0.021*u, ry: 0.025*u, fill: ink, stroke: nil, lw: 0)
            strokeSegment(&ctx, x1: -0.07*u, y1: -0.13*u, x2: -0.105*u, y2: -0.155*u, color: ink, lw: lw * 0.9)
            strokeSegment(&ctx, x1: 0.16*u, y1: -0.13*u, x2: 0.195*u, y2: -0.155*u, color: ink, lw: lw * 0.9)
            strokeArc(&ctx, cx: 0.05*u, cy: 0.01*u, r: 0.085*u, startRad: 0.15, endRad: .pi - 0.15, color: ink, lw: lw)
            inkedRoundRect(&ctx, x: 0.24*u, y: 0.06*u, w: 0.14*u, h: 0.036*u, r: 0.01*u, fill: Color(hex: 0xFFD43B), stroke: ink, lw: lw)
            inkedPolygon(&ctx, pts: [(0.38*u, 0.06*u), (0.43*u, 0.078*u), (0.38*u, 0.096*u)], fill: Color(hex: 0xF5CBA7), stroke: ink, lw: lw)
            inkedRoundRect(&ctx, x: 0.21*u, y: 0.06*u, w: 0.032*u, h: 0.036*u, r: 0.008*u, fill: Color(hex: 0xF78FB3), stroke: ink, lw: lw)

        case .naomiFrog:
            let ink = Color(hex: 0x181414)
            let lw = max(1.4, 0.028 * u)
            drawPilkeyBabyFrog(&ctx, u: u, phase: phase, bodyCol: p, eyelashes: true, freckleCol: nil, raiseHand: false)
            inkedRoundRect(&ctx, x: 0.20*u, y: -0.04*u, w: 0.14*u, h: 0.17*u, r: 0.018*u, fill: .white, stroke: ink, lw: lw)
            strokeSegment(&ctx, x1: 0.23*u, y1: 0.01*u, x2: 0.31*u, y2: 0.01*u, color: ink, lw: lw * 0.7)
            strokeSegment(&ctx, x1: 0.23*u, y1: 0.05*u, x2: 0.31*u, y2: 0.05*u, color: ink, lw: lw * 0.7)
            strokeSegment(&ctx, x1: 0.23*u, y1: 0.09*u, x2: 0.29*u, y2: 0.09*u, color: s, lw: lw * 0.8)

        case .melvinFrog:
            let ink = Color(hex: 0x181414)
            let lw = max(1.4, 0.028 * u)
            drawPilkeyBabyFrog(&ctx, u: u, phase: phase, bodyCol: p, eyelashes: false, freckleCol: a, raiseHand: true)
            inkedPolygon(&ctx, pts: [(-0.10*u, 0.11*u), (0, 0.16*u), (-0.10*u, 0.21*u)], fill: s, stroke: ink, lw: lw)
            inkedPolygon(&ctx, pts: [(0.10*u, 0.11*u), (0, 0.16*u), (0.10*u, 0.21*u)], fill: s, stroke: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: 0, cy: 0.16*u, rx: 0.026*u, ry: 0.026*u, fill: s, stroke: ink, lw: lw)

        case .poppyFrog:
            let ink = Color(hex: 0x181414)
            let lw = max(1.4, 0.028 * u)
            drawPilkeyBabyFrog(&ctx, u: u, phase: phase, bodyCol: p, eyelashes: true, freckleCol: s, raiseHand: false)
            inkedRoundRect(&ctx, x: 0.20*u, y: -0.03*u, w: 0.14*u, h: 0.16*u, r: 0.018*u, fill: .white, stroke: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: 0.27*u, cy: 0.04*u, rx: 0.034*u, ry: 0.030*u, fill: Color(hex: 0xF2F4F8), stroke: ink, lw: lw * 0.65)
            inkedOvalCenter(&ctx, cx: 0.26*u, cy: 0.038*u, rx: 0.008*u, ry: 0.008*u, fill: ink, stroke: nil, lw: 0)
            inkedOvalCenter(&ctx, cx: 0.282*u, cy: 0.038*u, rx: 0.008*u, ry: 0.008*u, fill: ink, stroke: nil, lw: 0)

        case .starlaFrog:
            let ink = Color(hex: 0x181414)
            let lw = max(1.4, 0.028 * u)
            drawPilkeyBabyFrog(&ctx, u: u, phase: phase, bodyCol: p, eyelashes: true, freckleCol: s, raiseHand: false)
            strokeSegment(&ctx, x1: 0.24*u, y1: 0.08*u, x2: 0.30*u, y2: -0.04*u, color: Color(hex: 0x7A3E18), lw: lw * 0.9)
            inkedPolygon(&ctx, pts: [(0.30*u, -0.13*u), (0.36*u, -0.07*u), (0.33*u, 0.0), (0.26*u, -0.01*u), (0.24*u, -0.08*u)], fill: a, stroke: ink, lw: lw)

        case .kipFrog:
            let ink = Color(hex: 0x181414)
            let lw = max(1.4, 0.028 * u)
            drawPilkeyBabyFrog(&ctx, u: u, phase: phase, bodyCol: p, eyelashes: false, freckleCol: s, raiseHand: false)
            inkedPolygon(&ctx, pts: [(0.15*u, 0.12*u), (0.32*u, 0.12*u), (0.36*u, 0.0), (0.21*u, 0.0)], fill: a, stroke: ink, lw: lw)
            strokeSegment(&ctx, x1: 0.13*u, y1: 0.12*u, x2: 0.33*u, y2: 0.12*u, color: ink, lw: lw * 1.2)

        case .catKidPresident:
            let ink = Color(hex: 0x181414)
            let lw = max(1.4, 0.028 * u)
            let step = CGFloat(sin(phase)) * 0.03 * u
            inkedPolygon(&ctx, pts: [(-0.08*u, -0.06*u), (-0.30*u, 0.10*u), (-0.26*u, 0.25*u), (-0.02*u, 0.18*u)], fill: s, stroke: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: -0.06*u, cy: 0.28*u + step, rx: 0.05*u, ry: 0.03*u, fill: p, stroke: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: 0.06*u, cy: 0.28*u - step, rx: 0.05*u, ry: 0.03*u, fill: p, stroke: ink, lw: lw)
            inkedRoundRect(&ctx, x: -0.10*u, y: 0.04*u, w: 0.20*u, h: 0.22*u, r: 0.07*u, fill: p, stroke: ink, lw: lw)
            strokeSegment(&ctx, x1: -0.07*u, y1: 0.12*u, x2: 0.07*u, y2: 0.12*u, color: ink, lw: lw * 1.15)
            strokeSegment(&ctx, x1: -0.075*u, y1: 0.18*u, x2: 0.075*u, y2: 0.18*u, color: ink, lw: lw * 1.15)

            inkedPolygon(&ctx, pts: [(-0.15*u, -0.22*u), (-0.18*u, -0.42*u), (-0.03*u, -0.30*u)], fill: p, stroke: ink, lw: lw)
            inkedPolygon(&ctx, pts: [(0.03*u, -0.30*u), (0.18*u, -0.42*u), (0.15*u, -0.22*u)], fill: p, stroke: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: 0, cy: -0.14*u, rx: 0.19*u, ry: 0.175*u, fill: p, stroke: ink, lw: lw)
            inkedRoundRect(&ctx, x: -0.15*u, y: -0.22*u, w: 0.30*u, h: 0.11*u, r: 0.05*u, fill: ink, stroke: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: -0.06*u, cy: -0.165*u, rx: 0.042*u, ry: 0.036*u, fill: .white, stroke: nil, lw: 0)
            inkedOvalCenter(&ctx, cx: 0.065*u, cy: -0.165*u, rx: 0.042*u, ry: 0.036*u, fill: .white, stroke: nil, lw: 0)
            drawPilkeyEye(&ctx, x: -0.058*u, y: -0.165*u, h: 0.042*u, lw: lw)
            drawPilkeyEye(&ctx, x: 0.067*u, y: -0.165*u, h: 0.042*u, lw: lw)
            inkedOvalCenter(&ctx, cx: 0.01*u, cy: -0.095*u, rx: 0.022*u, ry: 0.016*u, fill: ink, stroke: nil, lw: 0)
            strokeArc(&ctx, cx: 0.01*u, cy: -0.065*u, r: 0.06*u, startRad: 0.15, endRad: .pi - 0.15, color: ink, lw: lw * 0.9)

            inkedRoundRect(&ctx, x: 0.12*u, y: -0.02*u, w: 0.22*u, h: 0.052*u, r: 0.012*u, fill: a, stroke: ink, lw: lw)
            inkedPolygon(&ctx, pts: [(0.34*u, -0.02*u), (0.41*u, 0.006*u), (0.34*u, 0.032*u)], fill: Color(hex: 0xF5CBA7), stroke: ink, lw: lw)
            inkedRoundRect(&ctx, x: 0.08*u, y: -0.02*u, w: 0.042*u, h: 0.052*u, r: 0.01*u, fill: Color(hex: 0xF78FB3), stroke: ink, lw: lw)

        case .flippyDad:
            let ink = Color(hex: 0x181414)
            let lw = max(1.4, 0.028 * u)
            inkedPolygon(&ctx, pts: [(-0.22*u, 0), (-0.36*u, -0.13*u), (-0.32*u, 0), (-0.36*u, 0.13*u)], fill: s, stroke: ink, lw: lw)
            inkedPolygon(&ctx, pts: [(-0.08*u, -0.16*u), (-0.02*u, -0.28*u), (0.06*u, -0.17*u)], fill: p, stroke: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: 0, cy: 0, rx: 0.23*u, ry: 0.18*u, fill: s, stroke: nil, lw: 0)
            ctx.drawLayer { halfCtx in
                halfCtx.clip(to: Path(CGRect(x: 0, y: -0.25*u, width: 0.30*u, height: 0.50*u)))
                halfCtx.fill(Path(ellipseIn: CGRect(x: -0.23*u, y: -0.18*u, width: 0.46*u, height: 0.36*u)), with: .color(p))
            }
            inkedOvalCenter(&ctx, cx: 0, cy: 0, rx: 0.23*u, ry: 0.18*u, fill: nil, stroke: ink, lw: lw)
            strokeSegment(&ctx, x1: 0, y1: -0.18*u, x2: 0, y2: 0.18*u, color: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: -0.10*u, cy: -0.06*u, rx: 0.020*u, ry: 0.020*u, fill: Color(hex: 0x5EC8E8), stroke: ink, lw: lw * 0.7)
            inkedOvalCenter(&ctx, cx: -0.10*u, cy: 0.05*u, rx: 0.020*u, ry: 0.020*u, fill: Color(hex: 0x5EC8E8), stroke: ink, lw: lw * 0.7)
            inkedOvalCenter(&ctx, cx: 0.10*u, cy: -0.05*u, rx: 0.048*u, ry: 0.052*u, fill: .white, stroke: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: 0.115*u, cy: -0.05*u, rx: 0.018*u, ry: 0.022*u, fill: ink, stroke: nil, lw: 0)
            inkedOvalCenter(&ctx, cx: 0.23*u, cy: 0.03*u, rx: 0.036*u, ry: 0.024*u, fill: Color(hex: 0xF78FB3), stroke: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: 0.23*u, cy: 0.065*u, rx: 0.036*u, ry: 0.024*u, fill: Color(hex: 0xF78FB3), stroke: ink, lw: lw)
            strokeSegment(&ctx, x1: -0.04*u, y1: 0.13*u, x2: 0.16*u, y2: 0.22*u, color: Color(hex: 0x8A99AD), lw: lw * 1.8)
            inkedOvalCenter(&ctx, cx: 0.24*u, cy: 0.22*u, rx: 0.13*u, ry: 0.032*u, fill: .white, stroke: ink, lw: lw)
            inkedPolygon(&ctx, pts: [(0.17*u, 0.21*u), (0.31*u, 0.21*u), (0.24*u, 0.12*u)], fill: a, stroke: ink, lw: lw)

        case .monsterCheese:
            let ink = Color(hex: 0x181414)
            let lw = max(1.4, 0.028 * u)
            for side: CGFloat in [-1, 1] {
                for k in 0..<4 {
                    let ly = (-0.06 + CGFloat(k) * 0.065) * u
                    let wag = CGFloat(sin(phase * 1.8 + Double(k))) * 0.02 * u
                    let pts: [(CGFloat, CGFloat)] = [(side * 0.18*u, ly), (side * 0.33*u, ly - 0.04*u + wag), (side * 0.39*u, ly + 0.09*u + wag)]
                    strokePolyline(&ctx, pts: pts, color: s, lw: lw * 2.2)
                    strokePolyline(&ctx, pts: pts, color: ink, lw: lw * 0.75)
                }
            }
            inkedRoundRect(&ctx, x: -0.21*u, y: -0.14*u, w: 0.42*u, h: 0.30*u, r: 0.06*u, fill: Color(hex: 0xB87328), stroke: ink, lw: lw)
            inkedPolygon(&ctx, pts: [(-0.22*u, -0.05*u), (0.22*u, -0.05*u), (0.24*u, 0.08*u), (0.14*u, 0.18*u), (0.04*u, 0.11*u), (-0.06*u, 0.19*u), (-0.18*u, 0.12*u), (-0.24*u, 0.05*u)], fill: s, stroke: ink, lw: lw)
            inkedRoundRect(&ctx, x: -0.20*u, y: -0.18*u, w: 0.40*u, h: 0.27*u, r: 0.065*u, fill: p, stroke: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: -0.08*u, cy: -0.07*u, rx: 0.065*u, ry: 0.068*u, fill: a, stroke: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: 0.08*u, cy: -0.07*u, rx: 0.065*u, ry: 0.068*u, fill: a, stroke: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: -0.07*u, cy: -0.07*u, rx: 0.022*u, ry: 0.025*u, fill: ink, stroke: nil, lw: 0)
            inkedOvalCenter(&ctx, cx: 0.09*u, cy: -0.07*u, rx: 0.022*u, ry: 0.025*u, fill: ink, stroke: nil, lw: 0)
            inkedRoundRect(&ctx, x: -0.14*u, y: 0.01*u, w: 0.28*u, h: 0.10*u, r: 0.03*u, fill: Color(hex: 0x5A1818), stroke: ink, lw: lw)
            for fx: CGFloat in [-0.10, -0.03, 0.04, 0.11] {
                inkedPolygon(&ctx, pts: [(fx*u - 0.02*u, 0.01*u), (fx*u + 0.02*u, 0.01*u), (fx*u, 0.065*u)], fill: .white, stroke: ink, lw: lw * 0.8)
            }

        case .frogzilla:
            let ink = Color(hex: 0x181414)
            let lw = max(1.4, 0.028 * u)
            for (sy, sx): (CGFloat, CGFloat) in [(-0.26, -0.14), (-0.14, -0.21), (-0.01, -0.22), (0.12, -0.19)] {
                inkedPolygon(&ctx, pts: [(sx*u, (sy - 0.05)*u), ((sx - 0.12)*u, sy*u), (sx*u, (sy + 0.05)*u)], fill: s, stroke: ink, lw: lw)
            }
            inkedPolygon(&ctx, pts: [(-0.14*u, 0.18*u), (-0.32*u, 0.26*u), (-0.14*u, 0.27*u)], fill: p, stroke: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: -0.06*u, cy: 0.30*u, rx: 0.09*u, ry: 0.04*u, fill: p, stroke: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: 0.11*u, cy: 0.30*u, rx: 0.09*u, ry: 0.04*u, fill: p, stroke: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: -0.01*u, cy: 0.03*u, rx: 0.21*u, ry: 0.26*u, fill: p, stroke: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: 0.05*u, cy: 0.07*u, rx: 0.12*u, ry: 0.17*u, fill: a, stroke: nil, lw: 0)
            inkedOvalCenter(&ctx, cx: -0.05*u, cy: -0.23*u, rx: 0.062*u, ry: 0.066*u, fill: .white, stroke: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: 0.09*u, cy: -0.23*u, rx: 0.062*u, ry: 0.066*u, fill: .white, stroke: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: -0.035*u, cy: -0.23*u, rx: 0.022*u, ry: 0.026*u, fill: ink, stroke: nil, lw: 0)
            inkedOvalCenter(&ctx, cx: 0.105*u, cy: -0.23*u, rx: 0.022*u, ry: 0.026*u, fill: ink, stroke: nil, lw: 0)
            inkedRoundRect(&ctx, x: 0.01*u, y: -0.13*u, w: 0.19*u, h: 0.09*u, r: 0.025*u, fill: Color(hex: 0x7A1E24), stroke: ink, lw: lw)
            for tx: CGFloat in [0.04, 0.10, 0.16] {
                inkedPolygon(&ctx, pts: [(tx*u - 0.018*u, -0.13*u), (tx*u + 0.018*u, -0.13*u), (tx*u, -0.09*u)], fill: .white, stroke: ink, lw: lw * 0.7)
            }
            strokeSegment(&ctx, x1: 0.14*u, y1: -0.01*u, x2: 0.26*u, y2: -0.06*u, color: ink, lw: lw * 1.6)
            inkedRoundRect(&ctx, x: 0.22*u, y: 0.14*u, w: 0.11*u, h: 0.18*u, r: 0.01*u, fill: s, stroke: ink, lw: lw)
            drawUprightLabel(&ctx, text: "BOX", x: 0.275*u, y: 0.23*u, fontSize: 0.055*u, color: ink, facingRight: facingRight)

        case .fluffyCloud:
            let ink = Color(hex: 0x181414)
            let lw = max(1.4, 0.028 * u)
            for (rx, col) in [(CGFloat(-0.08), Color(hex: 0xFF8FAB)), (CGFloat(0), Color(hex: 0xFFD166)), (CGFloat(0.08), a)] {
                strokeSegment(&ctx, x1: rx*u, y1: 0.14*u, x2: (rx - 0.03)*u, y2: 0.28*u, color: col, lw: lw * 1.8)
            }
            var cld = Path()
            cld.move(to: CGPoint(x: -0.16*u, y: 0.125*u))
            cld.addArc(center: CGPoint(x: -0.16*u, y: 0.02*u), radius: 0.105*u, startAngle: .radians(.pi * 0.5), endAngle: .radians(.pi * 1.45), clockwise: false)
            cld.addArc(center: CGPoint(x: -0.07*u, y: -0.10*u), radius: 0.12*u, startAngle: .radians(.pi * 0.95), endAngle: .radians(.pi * 1.85), clockwise: false)
            cld.addArc(center: CGPoint(x: 0.08*u, y: -0.09*u), radius: 0.125*u, startAngle: .radians(.pi * 1.15), endAngle: .radians(.pi * 1.95), clockwise: false)
            cld.addArc(center: CGPoint(x: 0.18*u, y: 0.02*u), radius: 0.105*u, startAngle: .radians(-.pi * 0.35), endAngle: .radians(.pi * 0.5), clockwise: false)
            cld.closeSubpath()
            ctx.fill(cld, with: .color(p))
            ctx.stroke(cld, with: .color(ink), style: StrokeStyle(lineWidth: lw, lineCap: .round, lineJoin: .round))
            inkedOvalCenter(&ctx, cx: -0.11*u, cy: 0.02*u, rx: 0.036*u, ry: 0.022*u, fill: s, stroke: nil, lw: 0)
            inkedOvalCenter(&ctx, cx: 0.12*u, cy: 0.02*u, rx: 0.036*u, ry: 0.022*u, fill: s, stroke: nil, lw: 0)
            drawPilkeyEye(&ctx, x: -0.055*u, y: -0.03*u, h: 0.055*u, lw: lw)
            drawPilkeyEye(&ctx, x: 0.065*u, y: -0.03*u, h: 0.055*u, lw: lw)
            strokeArc(&ctx, cx: 0.005*u, cy: 0.01*u, r: 0.05*u, startRad: 0.15, endRad: .pi - 0.15, color: ink, lw: lw)

        case .mechaMolly:
            let ink = Color(hex: 0x181414)
            let lw = max(1.4, 0.028 * u)
            inkedOvalCenter(&ctx, cx: -0.10*u, cy: 0.33*u, rx: 0.04*u, ry: 0.055*u, fill: Color(hex: 0x62D4F5), stroke: ink, lw: lw * 0.8)
            inkedOvalCenter(&ctx, cx: 0.10*u, cy: 0.33*u, rx: 0.04*u, ry: 0.055*u, fill: Color(hex: 0x62D4F5), stroke: ink, lw: lw * 0.8)
            inkedRoundRect(&ctx, x: -0.14*u, y: 0.14*u, w: 0.08*u, h: 0.13*u, r: 0.02*u, fill: s, stroke: ink, lw: lw)
            inkedRoundRect(&ctx, x: 0.06*u, y: 0.14*u, w: 0.08*u, h: 0.13*u, r: 0.02*u, fill: s, stroke: ink, lw: lw)
            inkedRoundRect(&ctx, x: -0.16*u, y: 0.24*u, w: 0.12*u, h: 0.06*u, r: 0.02*u, fill: p, stroke: ink, lw: lw)
            inkedRoundRect(&ctx, x: 0.04*u, y: 0.24*u, w: 0.12*u, h: 0.06*u, r: 0.02*u, fill: p, stroke: ink, lw: lw)
            strokeSegment(&ctx, x1: -0.20*u, y1: -0.02*u, x2: -0.31*u, y2: 0.05*u, color: s, lw: lw * 2.4)
            strokeSegment(&ctx, x1: -0.20*u, y1: -0.02*u, x2: -0.31*u, y2: 0.05*u, color: ink, lw: lw * 0.8)
            strokeSegment(&ctx, x1: 0.20*u, y1: -0.02*u, x2: 0.31*u, y2: -0.08*u, color: s, lw: lw * 2.4)
            strokeSegment(&ctx, x1: 0.20*u, y1: -0.02*u, x2: 0.31*u, y2: -0.08*u, color: ink, lw: lw * 0.8)
            strokeArc(&ctx, cx: -0.33*u, cy: 0.07*u, r: 0.036*u, startRad: 0.4, endRad: .pi * 1.6, color: ink, lw: lw * 1.2)
            strokeArc(&ctx, cx: 0.33*u, cy: -0.10*u, r: 0.036*u, startRad: -0.6, endRad: .pi * 0.9, color: ink, lw: lw * 1.2)
            inkedPolygon(&ctx, pts: [(-0.14*u, -0.25*u), (-0.18*u, -0.36*u), (-0.07*u, -0.28*u)], fill: p, stroke: ink, lw: lw)
            inkedPolygon(&ctx, pts: [(0.07*u, -0.28*u), (0.18*u, -0.36*u), (0.14*u, -0.25*u)], fill: p, stroke: ink, lw: lw)
            inkedRoundRect(&ctx, x: -0.20*u, y: -0.10*u, w: 0.40*u, h: 0.26*u, r: 0.07*u, fill: p, stroke: ink, lw: lw)
            inkedRoundRect(&ctx, x: -0.13*u, y: 0.02*u, w: 0.26*u, h: 0.10*u, r: 0.03*u, fill: s, stroke: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: 0, cy: -0.15*u, rx: 0.17*u, ry: 0.15*u, fill: Color(hex: 0xC3F0FF, opacity: 0.78), stroke: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: 0.01*u, cy: -0.14*u, rx: 0.095*u, ry: 0.085*u, fill: a, stroke: ink, lw: lw)
            inkedOvalCenter(&ctx, cx: -0.02*u, cy: -0.17*u, rx: 0.026*u, ry: 0.028*u, fill: .white, stroke: ink, lw: lw * 0.7)
            inkedOvalCenter(&ctx, cx: 0.045*u, cy: -0.17*u, rx: 0.026*u, ry: 0.028*u, fill: .white, stroke: ink, lw: lw * 0.7)
            inkedOvalCenter(&ctx, cx: -0.015*u, cy: -0.17*u, rx: 0.010*u, ry: 0.012*u, fill: ink, stroke: nil, lw: 0)
            inkedOvalCenter(&ctx, cx: 0.05*u, cy: -0.17*u, rx: 0.010*u, ry: 0.012*u, fill: ink, stroke: nil, lw: 0)
            strokeArc(&ctx, cx: 0.015*u, cy: -0.125*u, r: 0.038*u, startRad: 0.15, endRad: .pi - 0.15, color: ink, lw: lw * 0.8)
        }
    }

    // MARK: - Vector Drawing Primitives

    private static func fillOval(_ ctx: inout GraphicsContext, x: CGFloat, y: CGFloat, w: CGFloat, h: CGFloat, color: Color) {
        ctx.fill(Path(ellipseIn: CGRect(x: x, y: y, width: w, height: h)), with: .color(color))
    }

    private static func fillRect(_ ctx: inout GraphicsContext, x: CGFloat, y: CGFloat, w: CGFloat, h: CGFloat, color: Color) {
        ctx.fill(Path(roundedRect: CGRect(x: x, y: y, width: w, height: h), cornerRadius: min(w, h) * 0.35), with: .color(color))
    }

    private static func fillTriangle(_ ctx: inout GraphicsContext, p1: CGPoint, p2: CGPoint, p3: CGPoint, color: Color) {
        var path = Path()
        path.move(to: p1)
        path.addLine(to: p2)
        path.addLine(to: p3)
        path.closeSubpath()
        ctx.fill(path, with: .color(color))
    }

    private static func drawLegPair(_ ctx: inout GraphicsContext, x1: CGFloat, x2: CGFloat, y: CGFloat, w: CGFloat, h: CGFloat, color: Color) {
        fillRect(&ctx, x: x1, y: y, w: w, h: h, color: color)
        fillRect(&ctx, x: x2, y: y, w: w, h: h, color: color)
    }

    private static func drawEye(_ ctx: inout GraphicsContext, x: CGFloat, y: CGFloat, r: CGFloat, color: Color = Color(hex: 0x1A181C)) {
        fillOval(&ctx, x: x - r, y: y - r, w: r * 2.0, h: r * 2.0, color: color)
        fillOval(&ctx, x: x - r * 0.35, y: y - r * 0.55, w: r * 0.7, h: r * 0.7, color: .white.opacity(0.85))
    }

    private static func inkedOvalCenter(_ ctx: inout GraphicsContext, cx: CGFloat, cy: CGFloat, rx: CGFloat, ry: CGFloat, fill: Color?, stroke: Color?, lw: CGFloat) {
        let path = Path(ellipseIn: CGRect(x: cx - rx, y: cy - ry, width: rx * 2, height: ry * 2))
        if let fill { ctx.fill(path, with: .color(fill)) }
        if let stroke { ctx.stroke(path, with: .color(stroke), style: StrokeStyle(lineWidth: lw, lineCap: .round, lineJoin: .round)) }
    }

    private static func inkedRoundRect(_ ctx: inout GraphicsContext, x: CGFloat, y: CGFloat, w: CGFloat, h: CGFloat, r: CGFloat, fill: Color?, stroke: Color?, lw: CGFloat) {
        let path = Path(roundedRect: CGRect(x: x, y: y, width: w, height: h), cornerRadius: r)
        if let fill { ctx.fill(path, with: .color(fill)) }
        if let stroke { ctx.stroke(path, with: .color(stroke), style: StrokeStyle(lineWidth: lw, lineCap: .round, lineJoin: .round)) }
    }

    private static func inkedPolygon(_ ctx: inout GraphicsContext, pts: [(CGFloat, CGFloat)], fill: Color?, stroke: Color?, lw: CGFloat) {
        guard let first = pts.first else { return }
        var path = Path()
        path.move(to: CGPoint(x: first.0, y: first.1))
        for pt in pts.dropFirst() {
            path.addLine(to: CGPoint(x: pt.0, y: pt.1))
        }
        path.closeSubpath()
        if let fill { ctx.fill(path, with: .color(fill)) }
        if let stroke { ctx.stroke(path, with: .color(stroke), style: StrokeStyle(lineWidth: lw, lineCap: .round, lineJoin: .round)) }
    }

    private static func strokeSegment(_ ctx: inout GraphicsContext, x1: CGFloat, y1: CGFloat, x2: CGFloat, y2: CGFloat, color: Color, lw: CGFloat) {
        var p = Path()
        p.move(to: CGPoint(x: x1, y: y1))
        p.addLine(to: CGPoint(x: x2, y: y2))
        ctx.stroke(p, with: .color(color), style: StrokeStyle(lineWidth: lw, lineCap: .round, lineJoin: .round))
    }

    private static func strokePolyline(_ ctx: inout GraphicsContext, pts: [(CGFloat, CGFloat)], color: Color, lw: CGFloat) {
        guard let first = pts.first else { return }
        var p = Path()
        p.move(to: CGPoint(x: first.0, y: first.1))
        for pt in pts.dropFirst() { p.addLine(to: CGPoint(x: pt.0, y: pt.1)) }
        ctx.stroke(p, with: .color(color), style: StrokeStyle(lineWidth: lw, lineCap: .round, lineJoin: .round))
    }

    private static func strokeArc(_ ctx: inout GraphicsContext, cx: CGFloat, cy: CGFloat, r: CGFloat, startRad: Double, endRad: Double, color: Color, lw: CGFloat) {
        var p = Path()
        p.addArc(center: CGPoint(x: cx, y: cy), radius: r, startAngle: .radians(startRad), endAngle: .radians(endRad), clockwise: false)
        ctx.stroke(p, with: .color(color), style: StrokeStyle(lineWidth: lw, lineCap: .round, lineJoin: .round))
    }

    private static func drawPilkeyBabyFrog(_ ctx: inout GraphicsContext, u: CGFloat, phase: Double, bodyCol: Color, eyelashes: Bool, freckleCol: Color?, raiseHand: Bool) {
        let ink = Color(hex: 0x181414)
        let lw = max(1.4, 0.028 * u)
        let step = CGFloat(sin(phase)) * 0.025 * u
        for (fx, st) in [(CGFloat(-0.10), step), (CGFloat(0.10), -step)] {
            inkedPolygon(&ctx, pts: [
                (fx*u - 0.03*u, 0.16*u), (fx*u - 0.08*u, 0.28*u + st),
                (fx*u - 0.04*u, 0.25*u + st), (fx*u, 0.29*u + st),
                (fx*u + 0.04*u, 0.25*u + st), (fx*u + 0.08*u, 0.28*u + st),
                (fx*u + 0.03*u, 0.16*u)
            ], fill: bodyCol, stroke: ink, lw: lw)
        }
        if raiseHand {
            strokeSegment(&ctx, x1: -0.18*u, y1: 0.02*u, x2: -0.26*u, y2: 0.10*u, color: ink, lw: lw * 1.3)
            strokeSegment(&ctx, x1: 0.17*u, y1: -0.04*u, x2: 0.26*u, y2: -0.26*u, color: ink, lw: lw * 1.3)
            for ang: Double in [-0.4, -0.15, 0.1, 0.35] {
                strokeSegment(&ctx, x1: 0.26*u, y1: -0.26*u, x2: (0.26 + CGFloat(sin(ang)) * 0.06)*u, y2: -0.32*u, color: ink, lw: lw * 0.9)
            }
        } else {
            strokeSegment(&ctx, x1: -0.18*u, y1: 0.01*u, x2: -0.27*u, y2: 0.09*u, color: ink, lw: lw * 1.3)
            strokeSegment(&ctx, x1: 0.18*u, y1: 0.01*u, x2: 0.27*u, y2: 0.07*u, color: ink, lw: lw * 1.3)
        }
        inkedOvalCenter(&ctx, cx: 0, cy: 0, rx: 0.21*u, ry: 0.20*u, fill: bodyCol, stroke: ink, lw: lw)
        inkedOvalCenter(&ctx, cx: -0.075*u, cy: -0.13*u, rx: 0.068*u, ry: 0.072*u, fill: .white, stroke: ink, lw: lw)
        inkedOvalCenter(&ctx, cx: 0.075*u, cy: -0.13*u, rx: 0.068*u, ry: 0.072*u, fill: .white, stroke: ink, lw: lw)
        inkedOvalCenter(&ctx, cx: -0.062*u, cy: -0.125*u, rx: 0.024*u, ry: 0.028*u, fill: ink, stroke: nil, lw: 0)
        inkedOvalCenter(&ctx, cx: 0.085*u, cy: -0.125*u, rx: 0.024*u, ry: 0.028*u, fill: ink, stroke: nil, lw: 0)
        if eyelashes {
            for (ex, dir) in [(CGFloat(-0.13), CGFloat(-1)), (CGFloat(0.13), CGFloat(1))] {
                strokeSegment(&ctx, x1: ex*u, y1: -0.17*u, x2: (ex + dir * 0.04)*u, y2: -0.20*u, color: ink, lw: lw * 0.95)
                strokeSegment(&ctx, x1: ex*u, y1: -0.14*u, x2: (ex + dir * 0.045)*u, y2: -0.16*u, color: ink, lw: lw * 0.95)
            }
        }
        if let freckleCol {
            for (fx, fy): (CGFloat, CGFloat) in [(-0.13, -0.02), (-0.10, 0.01), (-0.14, 0.02), (0.13, -0.02), (0.10, 0.01), (0.14, 0.02)] {
                inkedOvalCenter(&ctx, cx: fx*u, cy: fy*u, rx: 0.011*u, ry: 0.011*u, fill: freckleCol, stroke: nil, lw: 0)
            }
        }
        strokeArc(&ctx, cx: 0.01*u, cy: 0, r: 0.11*u, startRad: 0.18, endRad: .pi - 0.18, color: ink, lw: lw)
    }

    private static func drawPilkeyEye(_ ctx: inout GraphicsContext, x: CGFloat, y: CGFloat, h: CGFloat, lw: CGFloat) {
        var eyeLine = Path()
        eyeLine.move(to: CGPoint(x: x, y: y - h * 0.5))
        eyeLine.addLine(to: CGPoint(x: x, y: y + h * 0.5))
        ctx.stroke(eyeLine, with: .color(Color(hex: 0x181414)), style: StrokeStyle(lineWidth: max(1.6, lw), lineCap: .round))
    }

    private static func drawUprightLabel(_ ctx: inout GraphicsContext, text: String, x: CGFloat, y: CGFloat, fontSize: CGFloat, color: Color, facingRight: Bool) {
        ctx.drawLayer { textCtx in
            textCtx.translateBy(x: x, y: y)
            if !facingRight {
                textCtx.scaleBy(x: -1, y: 1)
            }
            let label = Text(text)
                .font(.system(size: max(6, fontSize), weight: .black, design: .rounded))
                .foregroundStyle(color)
            textCtx.draw(label, at: .zero, anchor: .center)
        }
    }
}
