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
            phase: phase
        )
    }

    // MARK: - Archetype Dispatch

    private static func drawArchetype(
        _ archetype: CreatureArchetype,
        species: CreatureSpecies,
        in ctx: inout GraphicsContext,
        u: CGFloat,
        phase: Double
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
        // 2. CORAL REEF (+ FLIPPY)
        // =====================================================================
        case .clownfish, .blueTang, .butterflyfish, .pufferfish, .lionfish, .whaleShark, .flippy:
            if archetype == .flippy {
                // Glowing psychokinetic rings around bionic Flippy
                let ring = Path(ellipseIn: CGRect(x: -0.56*u, y: -0.34*u, width: 1.12*u, height: 0.68*u))
                ctx.stroke(ring, with: .color(a.opacity(0.65)), style: StrokeStyle(lineWidth: 0.04*u))
            }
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
            } else if archetype == .flippy {
                // Bionic metal half-visor
                fillOval(&ctx, x: 0.02*u, y: -0.18*u, w: 0.34*u, h: 0.22*u, color: s)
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
        // 3. WOODLAND, AUTUMN FOXES, SQUIRRELS, EEVEE, ZUZU & CATS
        // =====================================================================
        case .redFox, .autumnFox, .raccoon, .chipmunk, .kitsune, .acornSquirrel, .eevee, .zuzu:
            if archetype == .kitsune {
                for angleOff in [-0.18, -0.05, 0.09] {
                    fillOval(&ctx, x: -0.60*u, y: CGFloat(angleOff)*u - 0.10*u, w: 0.34*u, h: 0.14*u, color: p)
                    fillOval(&ctx, x: -0.64*u, y: CGFloat(angleOff)*u - 0.08*u, w: 0.10*u, h: 0.10*u, color: a)
                }
            } else if archetype == .zuzu {
                fillOval(&ctx, x: -0.46*u, y: -0.16*u, w: 0.18*u, h: 0.18*u, color: p)
            } else {
                fillOval(&ctx, x: -0.56*u, y: -0.20*u, w: 0.34*u, h: 0.24*u, color: p)
                fillOval(&ctx, x: -0.60*u, y: -0.16*u, w: 0.13*u, h: 0.15*u, color: s)
            }
            drawLegPair(&ctx, x1: -0.22*u, x2: 0.10*u, y: 0.10*u, w: 0.08*u, h: 0.24*u, color: (archetype == .eevee || archetype == .zuzu) ? p : a)
            fillOval(&ctx, x: -0.30*u, y: -0.14*u, w: 0.56*u, h: 0.32*u, color: p)
            if archetype == .eevee {
                // Fluffy cream neck collar
                fillOval(&ctx, x: 0.04*u, y: -0.18*u, w: 0.28*u, h: 0.24*u, color: s)
            }
            fillOval(&ctx, x: 0.14*u, y: -0.28*u, w: 0.28*u, h: 0.24*u, color: p)
            if archetype == .zuzu {
                // Fluffy poodle pom-pom ears & pink bow
                fillOval(&ctx, x: 0.12*u, y: -0.24*u, w: 0.14*u, h: 0.20*u, color: s)
                fillOval(&ctx, x: 0.22*u, y: -0.34*u, w: 0.10*u, h: 0.08*u, color: a)
            } else {
                fillTriangle(&ctx, p1: CGPoint(x: 0.16*u, y: -0.25*u), p2: CGPoint(x: 0.22*u, y: archetype == .eevee ? -0.50*u : -0.42*u), p3: CGPoint(x: 0.30*u, y: -0.25*u), color: p)
            }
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

        case .holidayElf, .nutcracker, .scarecrow, .friendlySkeleton, .chief, .reporter:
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
                case .holidayElf, .reporter: return s
                case .nutcracker: return Color(hex: 0xF5D5B8)
                case .scarecrow, .friendlySkeleton: return p
                case .chief: return s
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
            } else if archetype == .chief {
                // Police cap + mustache + red tie
                fillRect(&ctx, x: -0.17*u, y: -0.54*u, w: 0.36*u, h: 0.12*u, color: p)
                fillRect(&ctx, x: 0.0*u, y: -0.29*u, w: 0.14*u, h: 0.05*u, color: Color(hex: 0x241C18))
                fillRect(&ctx, x: -0.03*u, y: -0.18*u, w: 0.06*u, h: 0.20*u, color: a)
            } else if archetype == .reporter {
                // Hair & news microphone
                fillOval(&ctx, x: -0.18*u, y: -0.50*u, w: 0.26*u, h: 0.20*u, color: a)
                fillRect(&ctx, x: 0.22*u, y: -0.16*u, w: 0.06*u, h: 0.16*u, color: Color(hex: 0x333640))
                fillOval(&ctx, x: 0.20*u, y: -0.24*u, w: 0.10*u, h: 0.10*u, color: Color(hex: 0x57A8F2))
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

        // =====================================================================
        // 11. DOG MAN PATROL (+ BLACK CAT)
        // =====================================================================
        case .dogManHero, .barkKnight:
            if archetype == .barkKnight {
                // Heroic fluttering dark cape
                fillTriangle(&ctx, p1: CGPoint(x: -0.06*u, y: -0.22*u), p2: CGPoint(x: -0.56*u, y: 0.18*u), p3: CGPoint(x: -0.04*u, y: 0.16*u), color: s)
            }
            drawLegPair(&ctx, x1: -0.14*u, x2: 0.04*u, y: 0.12*u, w: 0.10*u, h: 0.24*u, color: s)
            fillRect(&ctx, x: -0.18*u, y: -0.22*u, w: 0.36*u, h: 0.36*u, color: s)
            // Shiny gold police badge
            fillOval(&ctx, x: 0.02*u, y: -0.14*u, w: 0.09*u, h: 0.10*u, color: a)
            // Golden hound head + snout + floppy ear
            fillOval(&ctx, x: -0.16*u, y: -0.48*u, w: 0.32*u, h: 0.28*u, color: p)
            fillOval(&ctx, x: 0.06*u, y: -0.38*u, w: 0.22*u, h: 0.16*u, color: p)
            fillOval(&ctx, x: 0.23*u, y: -0.36*u, w: 0.07*u, h: 0.06*u, color: Color(hex: 0x1E1A18))
            fillOval(&ctx, x: -0.18*u, y: -0.40*u, w: 0.11*u, h: 0.22*u, color: Color(hex: 0x8F5B28))
            // Police cap or Bark Knight cowl
            fillRect(&ctx, x: -0.16*u, y: -0.56*u, w: 0.34*u, h: 0.10*u, color: s)
            fillOval(&ctx, x: -0.02*u, y: -0.55*u, w: 0.06*u, h: 0.06*u, color: a)
            drawEye(&ctx, x: 0.06*u, y: -0.39*u, r: 0.024*u)

        case .lilPetey, .petey, .catKid, .blackCat:
            if archetype == .catKid {
                fillTriangle(&ctx, p1: CGPoint(x: -0.06*u, y: -0.18*u), p2: CGPoint(x: -0.48*u, y: 0.16*u), p3: CGPoint(x: -0.04*u, y: 0.14*u), color: s)
            }
            // Tail
            var cTail = Path()
            cTail.move(to: CGPoint(x: -0.18*u, y: 0.08*u))
            cTail.addQuadCurve(to: CGPoint(x: -0.42*u, y: -0.16*u), control: CGPoint(x: -0.38*u, y: 0.12*u))
            ctx.stroke(cTail, with: .color(p), style: StrokeStyle(lineWidth: 0.07*u, lineCap: .round))

            drawLegPair(&ctx, x1: -0.14*u, x2: 0.04*u, y: 0.12*u, w: 0.09*u, h: 0.22*u, color: p)
            fillOval(&ctx, x: -0.18*u, y: -0.20*u, w: 0.36*u, h: 0.36*u, color: p)
            fillOval(&ctx, x: -0.18*u, y: -0.46*u, w: 0.36*u, h: 0.30*u, color: p)
            // Pointy cat ears
            fillTriangle(&ctx, p1: CGPoint(x: -0.16*u, y: -0.40*u), p2: CGPoint(x: -0.18*u, y: -0.62*u), p3: CGPoint(x: -0.02*u, y: -0.44*u), color: p)
            fillTriangle(&ctx, p1: CGPoint(x: 0.02*u, y: -0.44*u), p2: CGPoint(x: 0.18*u, y: -0.62*u), p3: CGPoint(x: 0.16*u, y: -0.40*u), color: p)

            if archetype == .blackCat {
                // Mini purple witch hat
                fillRect(&ctx, x: -0.18*u, y: -0.49*u, w: 0.36*u, h: 0.05*u, color: s)
                fillTriangle(&ctx, p1: CGPoint(x: -0.11*u, y: -0.48*u), p2: CGPoint(x: 0.0*u, y: -0.74*u), p3: CGPoint(x: 0.11*u, y: -0.48*u), color: s)
                drawEye(&ctx, x: 0.08*u, y: -0.32*u, r: 0.028*u, color: a)
            } else {
                // Iconic tabby stripes
                let stripeCol = (archetype == .catKid) ? a : s
                for sy in [-0.10, 0.0] {
                    fillRect(&ctx, x: -0.14*u, y: CGFloat(sy)*u, w: 0.26*u, h: 0.04*u, color: stripeCol)
                }
                if archetype == .catKid {
                    fillRect(&ctx, x: -0.10*u, y: -0.37*u, w: 0.26*u, h: 0.08*u, color: a)
                }
                drawEye(&ctx, x: 0.08*u, y: -0.33*u, r: 0.024*u, color: archetype == .catKid ? .white : Color(hex: 0x1A181C))
            }

        case .eightyHD, .lightningDude:
            if archetype == .lightningDude {
                fillTriangle(&ctx, p1: CGPoint(x: -0.10*u, y: -0.22*u), p2: CGPoint(x: -0.54*u, y: 0.18*u), p3: CGPoint(x: -0.06*u, y: 0.14*u), color: s)
            }
            drawLegPair(&ctx, x1: -0.14*u, x2: 0.04*u, y: 0.14*u, w: 0.10*u, h: 0.22*u, color: s)
            fillRect(&ctx, x: -0.22*u, y: -0.24*u, w: 0.44*u, h: 0.40*u, color: p)
            fillOval(&ctx, x: -0.18*u, y: -0.48*u, w: 0.36*u, h: 0.28*u, color: p)
            // Robot antenna + glowing visor
            fillRect(&ctx, x: -0.02*u, y: -0.60*u, w: 0.04*u, h: 0.14*u, color: s)
            fillOval(&ctx, x: -0.05*u, y: -0.64*u, w: 0.10*u, h: 0.10*u, color: a)
            fillRect(&ctx, x: -0.08*u, y: -0.38*u, w: 0.22*u, h: 0.08*u, color: Color(hex: 0x1D2733))
            fillOval(&ctx, x: 0.04*u, y: -0.365*u, w: 0.05*u, h: 0.05*u, color: a)
            if archetype == .lightningDude {
                fillTriangle(&ctx, p1: CGPoint(x: -0.04*u, y: -0.14*u), p2: CGPoint(x: 0.08*u, y: -0.04*u), p3: CGPoint(x: -0.02*u, y: 0.08*u), color: a)
            }

        case .supaCopter:
            // Flying Doghouse Police Helicopter!
            fillRect(&ctx, x: -0.48*u, y: -0.42*u, w: 0.96*u, h: 0.045*u, color: s)
            fillRect(&ctx, x: -0.03*u, y: -0.38*u, w: 0.06*u, h: 0.12*u, color: s)
            fillTriangle(&ctx, p1: CGPoint(x: -0.34*u, y: -0.14*u), p2: CGPoint(x: 0.0*u, y: -0.32*u), p3: CGPoint(x: 0.34*u, y: -0.14*u), color: s)
            fillRect(&ctx, x: -0.28*u, y: -0.14*u, w: 0.56*u, h: 0.34*u, color: p)
            fillOval(&ctx, x: 0.04*u, y: -0.06*u, w: 0.18*u, h: 0.24*u, color: Color(hex: 0x261C14))
            fillOval(&ctx, x: -0.16*u, y: -0.06*u, w: 0.11*u, h: 0.12*u, color: a)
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
}
