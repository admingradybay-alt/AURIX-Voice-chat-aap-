# AURIX Remote UI Customization

## Product requirement
AURIX is a fully custom social and voice-chat application. Every user-facing screen must use centrally managed design tokens and screen configuration wherever practical. The Admin Panel must let authorized administrators customize the app without editing Flutter source code for ordinary visual changes.

## Admin-managed customization
- App branding: logo, app icon asset, splash artwork, loading artwork, brand colors.
- Screen appearance: per-screen background image/color/gradient, surface colors, cards, borders, spacing presets.
- Icons: navigation, tabs, actions, feature icons; support approved uploaded assets and built-in icon identifiers.
- Typography: font family from an approved uploaded font set, weights, sizes, text colors.
- Components: button styles, input styles, chips, badges, banners, empty states, dialogs.
- Home and discovery: section visibility/order, banners, promotional artwork.
- Voice rooms: room backgrounds, room frames, seat/mic visual styles, gift artwork and animation assets.
- Store and wallet: category artwork, item thumbnails, campaign banners.
- Themes: publish named themes and schedule campaign/theme changes.

## Screen coverage
Login and account creation; Home (Popular/Mine); Ranking (Honor/Charm/Room); Recently/Follow; voice room and room details; Messages; Activity/Family/Feedback; Profile; Wallet/Recharge; Store/Gifts; Settings; reports and moderation feedback; loading, empty, and error states.

## Delivery architecture
1. Flutter app ships with a complete, usable default AURIX theme and bundled fallback assets.
2. App fetches a versioned remote theme/config document from a backend or CDN after startup.
3. Config is validated, cached locally, and applied without requiring an app-store release for supported visual changes.
4. Admin Panel provides preview, draft, publish, rollback, role-based permissions, and an audit log.
5. Uploaded assets are stored in object storage/CDN; config references stable asset IDs/URLs.
6. App falls back to its last-known-good config and bundled defaults if the network or config service is unavailable.

## Safety and operational constraints
- Remote configuration controls presentation only. Authentication, authorization, passwords, payments, wallet balances, moderation decisions, and other security-sensitive rules remain enforced by trusted backend services.
- Never put secrets, signing keys, payment credentials, or privileged API keys in remote config or the mobile app.
- Validate file type, size, dimensions, and animation limits for uploaded assets. Sanitize text and restrict font/icon assets to approved formats.
- Require authenticated admin roles; log who changed and published each setting.
- App icon and certain native splash/launcher resources may require an app-store release on some platforms. Admin-managed in-app splash/launch artwork can be remotely updated where technically supported.
- Changes to navigation structure or new functionality may require an app update; visual assets and supported styling should not.

## Acceptance criteria
- Every listed screen has a documented screen key and default theme.
- Each screen background and supported icon can be changed independently from Admin Panel.
- Admin can preview a draft before publishing and roll back to a previous version.
- A published visual config reaches supported app versions and is cached safely.
- Offline startup still renders the last-known-good theme or bundled default.
- Security-sensitive behavior cannot be changed through visual configuration.
