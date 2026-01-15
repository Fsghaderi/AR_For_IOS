//
//  ARComponent.swift
//  Components_AR
//
//  Created by Main on 2025-12-17.
//

import Foundation
import SwiftUI
import RealityKit
import Combine

/// Represents different types of 3D models that can be placed in AR
enum ARModelType: String, CaseIterable, Identifiable {
    case logFort = "LogFort"
    case logMash = "LogMash"
    case stumpvilleHouse = "StumpvilleHouse"
    case table = "Table"
    case chair = "Chair"
    case bed = "Bed"
    case bookshelf = "Bookshelf"
    case lamp = "Lamp"

    var id: String { rawValue }

    /// Display name for the model
    var displayName: String {
        switch self {
        case .logFort: return "Log Fort"
        case .logMash: return "Log Mash"
        case .stumpvilleHouse: return "Stumpville House"
        case .table: return "Table"
        case .chair: return "Chair"
        case .bed: return "Bed"
        case .bookshelf: return "Bookshelf"
        case .lamp: return "Lamp"
        }
    }

    /// Icon name for the component selector
    var iconName: String {
        switch self {
        case .logFort: return "building.fill"
        case .logMash: return "house.lodge.fill"
        case .stumpvilleHouse: return "house.fill"
        case .table: return "table.furniture.fill"
        case .chair: return "chair.fill"
        case .bed: return "bed.double.fill"
        case .bookshelf: return "books.vertical.fill"
        case .lamp: return "lamp.desk.fill"
        }
    }

    /// File name of the USD model
    var fileName: String {
        return rawValue + ".usdc"
    }

    /// Load the 3D model entity - creates procedural models
    func loadModel() async -> ModelEntity? {
        // Create procedural models instead of loading from files
        return createProceduralModel()
    }

    /// Create a procedural 3D model based on the model type
    private func createProceduralModel() -> ModelEntity {
        let entity = ModelEntity()

        switch self {
        case .logFort:
            // Create a fort-like structure with multiple boxes
            let baseSize: Float = 0.15
            let wallHeight: Float = 0.12
            let wallThickness: Float = 0.02

            let woodMaterial = SimpleMaterial(color: .init(red: 0.6, green: 0.4, blue: 0.2, alpha: 1.0), roughness: 0.8, isMetallic: false)

            // Front wall
            let frontWall = ModelEntity(
                mesh: .generateBox(size: [baseSize, wallHeight, wallThickness]),
                materials: [woodMaterial]
            )
            frontWall.position = [0, wallHeight/2, -baseSize/2]

            // Back wall
            let backWall = ModelEntity(
                mesh: .generateBox(size: [baseSize, wallHeight, wallThickness]),
                materials: [woodMaterial]
            )
            backWall.position = [0, wallHeight/2, baseSize/2]

            // Left wall
            let leftWall = ModelEntity(
                mesh: .generateBox(size: [wallThickness, wallHeight, baseSize]),
                materials: [woodMaterial]
            )
            leftWall.position = [-baseSize/2, wallHeight/2, 0]

            // Right wall
            let rightWall = ModelEntity(
                mesh: .generateBox(size: [wallThickness, wallHeight, baseSize]),
                materials: [woodMaterial]
            )
            rightWall.position = [baseSize/2, wallHeight/2, 0]

            // Add towers at corners
            let towerMaterial = SimpleMaterial(color: .init(red: 0.5, green: 0.3, blue: 0.15, alpha: 1.0), roughness: 0.8, isMetallic: false)
            let towerHeight: Float = 0.18
            let towerSize: Float = 0.03

            let corners: [SIMD3<Float>] = [
                [-baseSize/2, towerHeight/2, -baseSize/2],
                [baseSize/2, towerHeight/2, -baseSize/2],
                [-baseSize/2, towerHeight/2, baseSize/2],
                [baseSize/2, towerHeight/2, baseSize/2]
            ]

            for corner in corners {
                let tower = ModelEntity(
                    mesh: .generateBox(size: [towerSize, towerHeight, towerSize]),
                    materials: [towerMaterial]
                )
                tower.position = corner
                entity.addChild(tower)
            }

            entity.addChild(frontWall)
            entity.addChild(backWall)
            entity.addChild(leftWall)
            entity.addChild(rightWall)

        case .logMash:
            // Create a mash/shelter structure
            let roofMaterial = SimpleMaterial(color: .init(red: 0.7, green: 0.5, blue: 0.3, alpha: 1.0), roughness: 0.7, isMetallic: false)
            let baseMaterial = SimpleMaterial(color: .init(red: 0.55, green: 0.35, blue: 0.2, alpha: 1.0), roughness: 0.8, isMetallic: false)

            // Base platform
            let base = ModelEntity(
                mesh: .generateBox(size: [0.12, 0.02, 0.12]),
                materials: [baseMaterial]
            )
            base.position = [0, 0.01, 0]

            // Support pillars
            let pillarHeight: Float = 0.08
            let pillarPositions: [SIMD3<Float>] = [
                [-0.04, pillarHeight/2 + 0.02, -0.04],
                [0.04, pillarHeight/2 + 0.02, -0.04],
                [-0.04, pillarHeight/2 + 0.02, 0.04],
                [0.04, pillarHeight/2 + 0.02, 0.04]
            ]

            for pos in pillarPositions {
                let pillar = ModelEntity(
                    mesh: .generateBox(size: [0.015, pillarHeight, 0.015]),
                    materials: [baseMaterial]
                )
                pillar.position = pos
                entity.addChild(pillar)
            }

            // Angled roof
            let roof = ModelEntity(
                mesh: .generateBox(size: [0.14, 0.02, 0.14], cornerRadius: 0.005),
                materials: [roofMaterial]
            )
            roof.position = [0, 0.11, 0]
            roof.orientation = simd_quatf(angle: .pi / 12, axis: [1, 0, 0])

            entity.addChild(base)
            entity.addChild(roof)

        case .stumpvilleHouse:
            // Create a house structure
            let wallMaterial = SimpleMaterial(color: .init(red: 0.8, green: 0.7, blue: 0.5, alpha: 1.0), roughness: 0.6, isMetallic: false)
            let roofMaterial = SimpleMaterial(color: .init(red: 0.5, green: 0.2, blue: 0.1, alpha: 1.0), roughness: 0.9, isMetallic: false)

            // Main house body
            let houseBody = ModelEntity(
                mesh: .generateBox(size: [0.12, 0.1, 0.12]),
                materials: [wallMaterial]
            )
            houseBody.position = [0, 0.05, 0]

            // Roof (pyramid)
            let roof = ModelEntity(
                mesh: .generateBox(size: [0.14, 0.06, 0.14]),
                materials: [roofMaterial]
            )
            roof.position = [0, 0.13, 0]
            roof.scale = [1, 0.7, 1]

            // Door
            let doorMaterial = SimpleMaterial(color: .init(red: 0.3, green: 0.2, blue: 0.1, alpha: 1.0), roughness: 0.5, isMetallic: false)
            let door = ModelEntity(
                mesh: .generateBox(size: [0.03, 0.06, 0.01]),
                materials: [doorMaterial]
            )
            door.position = [0, 0.03, -0.061]

            // Window
            let windowMaterial = SimpleMaterial(color: .init(red: 0.6, green: 0.8, blue: 1.0, alpha: 0.8), roughness: 0.1, isMetallic: true)
            let window = ModelEntity(
                mesh: .generateBox(size: [0.025, 0.025, 0.01]),
                materials: [windowMaterial]
            )
            window.position = [0.035, 0.07, -0.061]

            entity.addChild(houseBody)
            entity.addChild(roof)
            entity.addChild(door)
            entity.addChild(window)

        case .table:
            // Create a table with legs and top
            let woodMaterial = SimpleMaterial(color: .init(red: 0.65, green: 0.45, blue: 0.25, alpha: 1.0), roughness: 0.7, isMetallic: false)

            // Table top
            let tableTop = ModelEntity(
                mesh: .generateBox(size: [0.2, 0.02, 0.12]),
                materials: [woodMaterial]
            )
            tableTop.position = [0, 0.08, 0]

            // Table legs (4 corners)
            let legHeight: Float = 0.08
            let legSize: Float = 0.015
            let legPositions: [SIMD3<Float>] = [
                [-0.09, legHeight/2, -0.055],
                [0.09, legHeight/2, -0.055],
                [-0.09, legHeight/2, 0.055],
                [0.09, legHeight/2, 0.055]
            ]

            for pos in legPositions {
                let leg = ModelEntity(
                    mesh: .generateBox(size: [legSize, legHeight, legSize]),
                    materials: [woodMaterial]
                )
                leg.position = pos
                entity.addChild(leg)
            }

            entity.addChild(tableTop)

        case .chair:
            // Create a simple chair
            let woodMaterial = SimpleMaterial(color: .init(red: 0.55, green: 0.35, blue: 0.2, alpha: 1.0), roughness: 0.8, isMetallic: false)

            // Seat
            let seat = ModelEntity(
                mesh: .generateBox(size: [0.08, 0.02, 0.08]),
                materials: [woodMaterial]
            )
            seat.position = [0, 0.05, 0]

            // Backrest
            let backrest = ModelEntity(
                mesh: .generateBox(size: [0.08, 0.08, 0.015]),
                materials: [woodMaterial]
            )
            backrest.position = [0, 0.09, -0.0375]

            // Legs (4 corners)
            let legHeight: Float = 0.05
            let legSize: Float = 0.012
            let legPositions: [SIMD3<Float>] = [
                [-0.035, legHeight/2, -0.035],
                [0.035, legHeight/2, -0.035],
                [-0.035, legHeight/2, 0.035],
                [0.035, legHeight/2, 0.035]
            ]

            for pos in legPositions {
                let leg = ModelEntity(
                    mesh: .generateBox(size: [legSize, legHeight, legSize]),
                    materials: [woodMaterial]
                )
                leg.position = pos
                entity.addChild(leg)
            }

            entity.addChild(seat)
            entity.addChild(backrest)

        case .bed:
            // Create a bed
            let mattressMaterial = SimpleMaterial(color: .init(red: 0.9, green: 0.9, blue: 0.95, alpha: 1.0), roughness: 0.6, isMetallic: false)
            let frameMaterial = SimpleMaterial(color: .init(red: 0.5, green: 0.3, blue: 0.2, alpha: 1.0), roughness: 0.8, isMetallic: false)

            // Mattress
            let mattress = ModelEntity(
                mesh: .generateBox(size: [0.15, 0.03, 0.22]),
                materials: [mattressMaterial]
            )
            mattress.position = [0, 0.055, 0]

            // Bed frame
            let frame = ModelEntity(
                mesh: .generateBox(size: [0.16, 0.025, 0.23]),
                materials: [frameMaterial]
            )
            frame.position = [0, 0.03, 0]

            // Headboard
            let headboard = ModelEntity(
                mesh: .generateBox(size: [0.16, 0.08, 0.02]),
                materials: [frameMaterial]
            )
            headboard.position = [0, 0.08, -0.115]

            // Legs
            let legHeight: Float = 0.04
            let legSize: Float = 0.015
            let legPositions: [SIMD3<Float>] = [
                [-0.07, legHeight/2, -0.105],
                [0.07, legHeight/2, -0.105],
                [-0.07, legHeight/2, 0.105],
                [0.07, legHeight/2, 0.105]
            ]

            for pos in legPositions {
                let leg = ModelEntity(
                    mesh: .generateBox(size: [legSize, legHeight, legSize]),
                    materials: [frameMaterial]
                )
                leg.position = pos
                entity.addChild(leg)
            }

            entity.addChild(frame)
            entity.addChild(mattress)
            entity.addChild(headboard)

        case .bookshelf:
            // Create a bookshelf with shelves
            let shelfMaterial = SimpleMaterial(color: .init(red: 0.6, green: 0.4, blue: 0.25, alpha: 1.0), roughness: 0.7, isMetallic: false)

            // Back panel
            let back = ModelEntity(
                mesh: .generateBox(size: [0.12, 0.15, 0.01]),
                materials: [shelfMaterial]
            )
            back.position = [0, 0.075, 0.025]

            // Sides
            let sideWidth: Float = 0.01
            let leftSide = ModelEntity(
                mesh: .generateBox(size: [sideWidth, 0.15, 0.06]),
                materials: [shelfMaterial]
            )
            leftSide.position = [-0.055, 0.075, 0]

            let rightSide = ModelEntity(
                mesh: .generateBox(size: [sideWidth, 0.15, 0.06]),
                materials: [shelfMaterial]
            )
            rightSide.position = [0.055, 0.075, 0]

            // Shelves (4 shelves)
            let shelfThickness: Float = 0.01
            let shelfHeights: [Float] = [0.0, 0.05, 0.1, 0.15]

            for height in shelfHeights {
                let shelf = ModelEntity(
                    mesh: .generateBox(size: [0.11, shelfThickness, 0.06]),
                    materials: [shelfMaterial]
                )
                shelf.position = [0, height, 0]
                entity.addChild(shelf)
            }

            entity.addChild(back)
            entity.addChild(leftSide)
            entity.addChild(rightSide)

        case .lamp:
            // Create a desk lamp
            let baseMaterial = SimpleMaterial(color: .init(red: 0.3, green: 0.3, blue: 0.3, alpha: 1.0), roughness: 0.3, isMetallic: true)
            let shadeMaterial = SimpleMaterial(color: .init(red: 0.9, green: 0.85, blue: 0.7, alpha: 1.0), roughness: 0.5, isMetallic: false)

            // Base
            let base = ModelEntity(
                mesh: .generateBox(size: [0.04, 0.01, 0.04], cornerRadius: 0.005),
                materials: [baseMaterial]
            )
            base.position = [0, 0.005, 0]

            // Pole
            let pole = ModelEntity(
                mesh: .generateBox(size: [0.008, 0.08, 0.008]),
                materials: [baseMaterial]
            )
            pole.position = [0, 0.05, 0]

            // Lamp shade (cone-like shape using box)
            let shade = ModelEntity(
                mesh: .generateBox(size: [0.04, 0.03, 0.04], cornerRadius: 0.005),
                materials: [shadeMaterial]
            )
            shade.position = [0, 0.095, 0]

            // Light bulb (small glowing sphere)
            var lightMaterial = SimpleMaterial(color: .init(red: 1.0, green: 0.95, blue: 0.8, alpha: 1.0), roughness: 0.1, isMetallic: false)
            lightMaterial.emissiveColor = .init(color: .init(red: 1.0, green: 0.9, blue: 0.6, alpha: 1.0))
            lightMaterial.emissiveIntensity = 0.8

            let bulb = ModelEntity(
                mesh: .generateBox(size: [0.015, 0.015, 0.015], cornerRadius: 0.0075),
                materials: [lightMaterial]
            )
            bulb.position = [0, 0.08, 0]

            entity.addChild(base)
            entity.addChild(pole)
            entity.addChild(shade)
            entity.addChild(bulb)
        }

        entity.generateCollisionShapes(recursive: true)
        return entity
    }
}

/// Available scale options for AR models
enum ARModelScale: String, CaseIterable, Identifiable {
    case small = "Small"
    case medium = "Medium"
    case large = "Large"

    var id: String { rawValue }

    var scaleFactor: Float {
        switch self {
        case .small: return 0.005
        case .medium: return 0.01
        case .large: return 0.02
        }
    }

    var iconName: String {
        switch self {
        case .small: return "s.circle.fill"
        case .medium: return "m.circle.fill"
        case .large: return "l.circle.fill"
        }
    }
}

/// Represents a placed AR model in the scene
class PlacedARModel: Identifiable, ObservableObject {
    let id: UUID
    let modelType: ARModelType
    var entity: ModelEntity?
    var anchorEntity: AnchorEntity?
    var position: SIMD3<Float>
    var scale: ARModelScale
    @Published var isSelected: Bool = false
    @Published var isLoading: Bool = true

    init(modelType: ARModelType, position: SIMD3<Float>, scale: ARModelScale = .medium) {
        self.id = UUID()
        self.modelType = modelType
        self.position = position
        self.scale = scale
    }

    /// Load the model asynchronously
    func loadModel() async {
        guard let loadedEntity = await modelType.loadModel() else {
            await MainActor.run {
                self.isLoading = false
            }
            return
        }

        await MainActor.run {
            self.entity = loadedEntity
            self.entity?.name = id.uuidString
            self.entity?.scale = SIMD3<Float>(repeating: scale.scaleFactor)
            self.entity?.position = position
            self.isLoading = false
        }
    }

    /// Update the entity's position
    func updatePosition(_ newPosition: SIMD3<Float>) {
        self.position = newPosition
        self.entity?.position = newPosition
    }

    /// Update the entity's scale
    func updateScale(_ newScale: ARModelScale) {
        self.scale = newScale
        self.entity?.scale = SIMD3<Float>(repeating: newScale.scaleFactor)
    }

    /// Highlight or unhighlight the entity when selected
    func setHighlighted(_ highlighted: Bool) {
        isSelected = highlighted

        guard let entity = entity else { return }

        // Add visual feedback with emission material
        if highlighted {
            // Add a glowing highlight effect
            addHighlightEffect(to: entity)
        } else {
            // Remove highlight effect
            removeHighlightEffect(from: entity)
        }
    }

    /// Add highlight effect to entity and all children
    private func addHighlightEffect(to entity: Entity) {
        if let modelEntity = entity as? ModelEntity {
            // Store original materials if not already stored
            if modelEntity.model?.materials.isEmpty == false {
                // Add emission to existing materials
                var newMaterials: [Material] = []
                for material in modelEntity.model?.materials ?? [] {
                    if var simple = material as? SimpleMaterial {
                        simple.emissiveColor = .init(color: .init(red: 0.3, green: 0.7, blue: 1.0, alpha: 1.0))
                        simple.emissiveIntensity = 0.5
                        newMaterials.append(simple)
                    } else {
                        newMaterials.append(material)
                    }
                }
                modelEntity.model?.materials = newMaterials
            }
        }

        // Recursively highlight children
        for child in entity.children {
            addHighlightEffect(to: child)
        }
    }

    /// Remove highlight effect from entity and all children
    private func removeHighlightEffect(from entity: Entity) {
        if let modelEntity = entity as? ModelEntity {
            // Remove emission from materials
            var newMaterials: [Material] = []
            for material in modelEntity.model?.materials ?? [] {
                if var simple = material as? SimpleMaterial {
                    simple.emissiveColor = .init(color: .black, alpha: 0.0)
                    simple.emissiveIntensity = 0
                    newMaterials.append(simple)
                } else {
                    newMaterials.append(material)
                }
            }
            modelEntity.model?.materials = newMaterials
        }

        // Recursively remove highlight from children
        for child in entity.children {
            removeHighlightEffect(from: child)
        }
    }
}
