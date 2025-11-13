//
//  NewsViewModel.swift
//  ProyectoMobile
//
//  Created by Mac on 13/11/25.
//

import Foundation

/// ViewModel para la lista de noticias.
/// @MainActor para garantizar mutaciones de @Published en el hilo principal.
@MainActor
public final class NewsViewModel: ObservableObject {
    // MARK: - Published state
    @Published private(set) var articles: [Article] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?

    // MARK: - Dependencies
    private let service: NewsService

    // MARK: - Init
    /// Inyección de dependencias para testear con facilidad.
    public init(service: NewsService) {
        self.service = service
    }

    // MARK: - Actions
    /// Carga titulares recientes de tecnología.
    /// Por qué: ruta feliz rápida para la pantalla principal.
    @discardableResult
    public func loadLatestTech(
        country: String? = "us",
        pageSize: Int = 10,
        language: String? = nil
    ) async -> Bool {
        errorMessage = nil
        isLoading = true
        defer { isLoading = false }

        do {
            let items = try await service.fetchLatestTech(country: country, pageSize: pageSize, language: language)
            self.articles = items
            return true
        } catch {
            self.errorMessage = error.localizedDescription
            self.articles = []
            return false
        }
    }

    /// Búsqueda genérica por texto (usa el endpoint `everything` del servicio).
    /// Útil para un buscador en UI.
    @discardableResult
    public func search(
        query: String,
        pageSize: Int = 10
    ) async -> Bool {
        errorMessage = nil
        isLoading = true
        defer { isLoading = false }

        do {
            let items = try await service.fetchArticles(query: query, pageSize: pageSize)
            self.articles = items
            return true
        } catch {
            self.errorMessage = error.localizedDescription
            self.articles = []
            return false
        }
    }

    // MARK: - Helpers
    /// Limpia resultados y errores, útil para pull-to-refresh antes de recargar.
    public func reset() {
        // Por qué: evita parpadeo de estados intermedios si la UI los muestra
        self.errorMessage = nil
        self.articles = []
    }
}
