import SwiftUI

/// Fila reutilizable para mostrar un artículo.
/// Por qué: separa presentación de la lista para reutilizar/estilar.
public struct ArticleRowView: View {
    public let article: Article

    public init(article: Article) {
        self.article = article
    }

    public var body: some View {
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

#Preview("ArticleRowView") {
    // Mock local para vista previa
    let source = Source(id: "the-verge", name: "The Verge")
    let article = Article(
        source: source,
        author: "Jane Doe",
        title: "Apple lanza nuevas MacBook Pro",
        description: "Resumen breve del artículo.",
        url: URL(string: "https://example.com/apple-macbook-pro")!,
        urlToImage: URL(string: "https://example.com/images/mbp.jpg"),
        publishedAt: ISO8601DateFormatter().date(from: "2025-10-21T14:32:00Z"),
        content: "Contenido del artículo con más detalles..."
    )
    return ArticleRowView(article: article)
}