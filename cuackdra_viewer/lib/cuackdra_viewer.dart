/// Visor 3D compartido por el storefront y el panel de administración de
/// Cuackdra.
///
/// Ver `ARQUITECTURA.md`: el visor 3D es la única pieza de `presentation/` que
/// se extrae a un paquete, porque la consumen dos aplicaciones del workspace en
/// lugar de dos secciones de la misma.
library;

export 'src/framing.dart'
    show cameraFramingBounds, cameraFramingNode, defaultViewDirection;
export 'src/scene_byte_cache.dart' show SceneByteCache, sharedSceneByteCache;
export 'src/scene_loader.dart'
    show
        AssetSceneLoader,
        BytesSceneLoader,
        CachedUrlSceneLoader,
        SceneLoadException,
        SceneLoader,
        UrlSceneLoader;
export 'src/scene_viewer.dart' show SceneViewer;
