import 'package:web/web.dart' as web;

/// Where the app is served from: the document's base href, e.g.
/// `https://host/ui/` for a deployment below a sub path. Not the page
/// currently open, whose path is a route.
Uri appBaseHref() => Uri.parse(web.document.baseURI);
