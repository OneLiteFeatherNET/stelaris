/// Whether a dragged file of [mimeType] may be a sound; `.ogg` comes as
/// audio, video or application, depending on the system.
bool acceptsSoundType(String mimeType) =>
    mimeType.startsWith('audio/') ||
    mimeType == 'video/ogg' ||
    mimeType == 'application/ogg';

/// Whether a dragged file of [mimeType] may be a texture.
bool acceptsTextureType(String mimeType) => mimeType == 'image/png';
