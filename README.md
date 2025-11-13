# ProyectoMobile – SwiftUI News Demo

App SwiftUI mínima para listar noticias con una arquitectura simple y **fallback local**.

- **Vista:** `NewsView` + `ArticleRowView`
- **ViewModel:** `NewsViewModel` (`ObservableObject`, `@MainActor`)
- **Servicios:**
  - `HackerNewsService` (API pública, sin API key)  
  - Fallback automático a `LocalNewsService` (decodifica **JSON de ejemplo**)

> Si el servicio falla (red/HTTP/decodificación), se consumen los artículos del JSON embebido.

---

## Requisitos
- Xcode 15+  
- iOS 16+  
- Swift 5.9+

---

## Estructura

```
ProyectoMobile/
├─ ProyectoMobile.xcodeproj
├─ README.md
└─ Sources/
   ├─ Models/
   │  └─ Article.swift
   ├─ Services/
   │  ├─ NewsService.swift        # Protocolo NewsServiceType + LocalNewsService (JSON embebido)
   │  └─ HackerNewsService.swift  # Público, sin API key; fallback a LocalNewsService
   ├─ ViewModels/
   │  └─ NewsViewModel.swift
   └─ Views/
      ├─ NewsView.swift
      └─ ArticleRowView.swift
```

---

## Uso rápido

1. Abre `ProyectoMobile.xcodeproj`.
2. Ejecuta (⌘R).  
3. `NewsView` carga `HackerNewsService()`. Ante error, verás datos del **JSON de ejemplo**.

```swift
// Inyección por defecto en NewsView
@StateObject private var viewModel = NewsViewModel(
    service: HackerNewsService() // Falla → LocalNewsService (JSON embebido)
)
``

---

## Servicios

### HackerNewsService
- Endpoint: `https://hn.algolia.com/api/v1`
- Métodos:
  - `fetchLatestTech(pageSize:)`
  - `fetchArticles(query:pageSize:)`
- **Sin** API key.

### LocalNewsService (Mock)
- Decodifica JSON embebido (mismo formato que `NewsResponse`).
- Opción alternativa: `LocalNewsService(bundleFileName: "sample_news.json")`.

---

## Troubleshooting

**Error Development Assets**  
`One of the paths in DEVELOPMENT_ASSET_PATHS does not exist: .../Preview Content`  
→ Crea `ProyectoMobile/Preview Content/Preview Assets.xcassets` o limpia el valor en *Build Settings*.

**Sin datos en lista**  
- Revisa que `onAppear` llame `loadLatestTech`.
- En ausencia de red, deben mostrarse los 2 artículos del JSON embebido.

---

## Roadmap
- `AsyncImage` y fecha formateada en `ArticleRowView`.
- Detalle con `SFSafariViewController`.
- Paginación e Infinite Scroll.
- Tests con `URLProtocol` mock.

---

## Licencia
MIT (ajústala a tus necesidades).
