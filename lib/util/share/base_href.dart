export 'base_href_stub.dart' if (dart.library.js_interop) 'base_href_web.dart';

/// [base] as the directory it denotes: a base href always names one, so
/// `https://host/ui` and `https://host/ui/` have to resolve alike.
Uri asDirectory(Uri base) =>
    base.path.endsWith('/') ? base : base.replace(path: '${base.path}/');

/// The address of the app route [location], e.g. `/projects/42/items`, for
/// an app served from [baseHref].
///
/// A route is written from the app's root, while the deployment may sit
/// under a prefix (`/ui/`). Stripping the leading slash is what makes the two
/// compose: `/ui/` resolving `items` is `/ui/items`, while resolving `/items`
/// would land on the host root, outside the app.
Uri resolveInApp(Uri baseHref, String location) =>
    asDirectory(baseHref)
        .resolve(location.startsWith('/') ? location.substring(1) : location);
