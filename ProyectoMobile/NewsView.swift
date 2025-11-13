import SwiftUI

struct NewsView: View {
    // Inyecta tu API key real. Evita hardcodear en producción (usa Keychain/Config).
    @StateObject private var viewModel = NewsViewModel(
        service: NewsService(apiKey: "<TU_API_KEY>")
    )

    var body: some View {
        NavigationView {
            Group {
                if viewModel.isLoading {
                    ProgressView("Cargando noticias…")
                        // Por qué: anuncia estado a VoiceOver
                        .accessibilityLabel("Cargando noticias")
                } else if let message = viewModel.errorMessage {
                    VStack(spacing: 12) {
                        Text("No se pudieron cargar las noticias.")
                            .font(.headline)
                        Text(message)
                            .font(.footnote)
                            .multilineTextAlignment(.center)
                        Button("Reintentar") {
                            Task { await viewModel.loadLatestTech(country: "mx", pageSize: 10, language: "es") }
                        }
                        .buttonStyle(.borderedProminent)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
                    // Por qué: feedback claro y reintento rápido
                } else {
                    List(viewModel.articles) { article in
                        VStack(alignment: .leading, spacing: 4) {
                            Text(article.title)
                                .font(.headline)
                                .lineLimit(2)
                            Text(article.source.name)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                        .padding(.vertical, 4)
                        .accessibilityElement(children: .combine)
                        .accessibilityLabel("\(article.title), fuente \(article.source.name)")
                    }
                }
            }
            .navigationTitle("Noticias")
        }
        .onAppear {
            // Evita recargas al volver a la vista si ya hay datos.
            guard viewModel.articles.isEmpty else { return }
            Task { await viewModel.loadLatestTech(country: "mx", pageSize: 10, language: "es") }
        }
    }
}

//#Preview {
//    // Preview sin llamada de red; puedes inyectar datos mock aquí si lo prefieres.
//    NewsView()
//}
