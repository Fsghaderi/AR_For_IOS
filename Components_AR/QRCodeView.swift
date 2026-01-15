//
//  QRCodeView.swift
//  Components_AR
//
//  QR Code generation and display for app distribution
//

import SwiftUI
import CoreImage.CIFilterBuiltins

/// View for displaying and sharing QR codes
struct QRCodeView: View {
    @Environment(\.dismiss) var dismiss
    @State private var selectedQRType: QRCodeType = .github

    enum QRCodeType: String, CaseIterable {
        case github = "GitHub Repository"
        case testFlight = "TestFlight Beta"
        case custom = "Custom URL"

        var url: String {
            switch self {
            case .github:
                return "https://github.com/Fsghaderi/AR_For_IOS"
            case .testFlight:
                return "https://testflight.apple.com/join/YOUR_CODE" // Replace with actual TestFlight link
            case .custom:
                return "https://your-custom-url.com" // Replace with your URL
            }
        }

        var description: String {
            switch self {
            case .github:
                return "Scan to view the source code repository"
            case .testFlight:
                return "Scan to install the beta app via TestFlight"
            case .custom:
                return "Scan for more information"
            }
        }
    }

    var body: some View {
        ZStack {
            Color.black.opacity(0.9)
                .ignoresSafeArea()

            VStack(spacing: 24) {
                // Header
                HStack {
                    Text("Share App")
                        .font(.title2)
                        .bold()
                        .foregroundColor(.white)

                    Spacer()

                    Button(action: { dismiss() }) {
                        Image(systemName: "xmark.circle.fill")
                            .font(.title2)
                            .foregroundColor(.white)
                    }
                }
                .padding(.horizontal, 24)
                .padding(.top, 20)

                // QR Type Selector
                Picker("QR Code Type", selection: $selectedQRType) {
                    ForEach(QRCodeType.allCases, id: \.self) { type in
                        Text(type.rawValue).tag(type)
                    }
                }
                .pickerStyle(.segmented)
                .padding(.horizontal, 24)

                // QR Code Display
                VStack(spacing: 16) {
                    if let qrImage = generateQRCode(from: selectedQRType.url) {
                        Image(uiImage: qrImage)
                            .interpolation(.none)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 250, height: 250)
                            .padding()
                            .background(Color.white)
                            .cornerRadius(20)
                            .shadow(radius: 10)
                    } else {
                        RoundedRectangle(cornerRadius: 20)
                            .fill(Color.white)
                            .frame(width: 250, height: 250)
                            .overlay(
                                Text("QR Code\nGeneration Failed")
                                    .multilineTextAlignment(.center)
                                    .foregroundColor(.gray)
                            )
                    }

                    // Description
                    Text(selectedQRType.description)
                        .font(.subheadline)
                        .foregroundColor(.white.opacity(0.8))
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 32)

                    // URL Display
                    Text(selectedQRType.url)
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.6))
                        .padding(.horizontal, 32)
                        .lineLimit(2)
                        .truncationMode(.middle)
                }

                Spacer()

                // Instructions
                VStack(spacing: 12) {
                    InstructionRow(icon: "camera.fill", text: "Open Camera app on any iOS device")
                    InstructionRow(icon: "qrcode.viewfinder", text: "Point at the QR code to scan")
                    InstructionRow(icon: "arrow.down.circle.fill", text: "Tap the notification to open")
                }
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color.white.opacity(0.1))
                )
                .padding(.horizontal, 24)
                .padding(.bottom, 32)
            }
        }
    }

    /// Generate QR code from string
    private func generateQRCode(from string: String) -> UIImage? {
        let context = CIContext()
        let filter = CIFilter.qrCodeGenerator()

        filter.message = Data(string.utf8)
        filter.correctionLevel = "M"

        if let outputImage = filter.outputImage {
            let transform = CGAffineTransform(scaleX: 10, y: 10)
            let scaledImage = outputImage.transformed(by: transform)

            if let cgImage = context.createCGImage(scaledImage, from: scaledImage.extent) {
                return UIImage(cgImage: cgImage)
            }
        }

        return nil
    }
}

/// Instruction row for QR code scanning
struct InstructionRow: View {
    let icon: String
    let text: String

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 20))
                .foregroundColor(.blue)
                .frame(width: 30)

            Text(text)
                .font(.subheadline)
                .foregroundColor(.white)

            Spacer()
        }
    }
}

#Preview {
    QRCodeView()
}
