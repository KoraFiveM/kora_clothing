# kora_clothing agent guide

kora_clothing is the Kora FiveM clothing, appearance, barber, tattoo and outfit wardrobe resource, using a private fitting-room routing bucket and a React NUI. It provides `qb-clothing` for compatibility. Layout: `config.lua` (shared config), `shared/components.lua` (component and prop catalogue, skin sanitising helpers), `server/` (schema, persistence bootstrap, sessions, pricing, compatibility callbacks), `client/` (session and NUI owner, camera, rotation, quick toggles), `web/` (NUI source, built into `web/build/`), `locales/`, `.workspace/test/` (Lua smoke tests) and `.workspace/qa/` (kora_qa features).

## Documentation

User-facing documentation lives in `.workspace/docs/` (Markdown, published via the Kora Docusaurus site, kora_docs_next). Read `.workspace/docs/index.md` first for an overview of features, configuration, commands, exports, events and database usage.

Docs layout: `.workspace/docs/index.md` (overview, requirements and the documentation map, update it when you add a page), `.workspace/docs/installation.md`, `.workspace/docs/how-to-use.md` (flows: shops, tattoo studio, creation, wardrobe, quick toggles), `.workspace/docs/commands.md` (commands, keybinds, menu inputs), `.workspace/docs/api/` (`exports-client.md`, `exports-server.md`, `legacy-protocol.md` for events, callbacks and the qb-clothing protocol, `configuration.md` for every `config.lua` key), plus topic pages `.workspace/docs/features/*`, `.workspace/docs/database.md`, `.workspace/docs/items.md`, `.workspace/docs/compatibility.md` and `.workspace/docs/troubleshooting.md`. Change the page that owns the topic instead of adding a duplicate.

When you add, change, or remove a feature, config option, command, export, event, item, permission, or database table/column, update the matching page in `.workspace/docs/` in the same change. Keep docs accurate to the code; do not document behaviour that does not exist.

Docs rules: plain Markdown with `title`/`sidebar_position` front matter (no `id`/`slug`), relative links only between docs pages, assets inside `.workspace/docs/`, fenced code blocks with a language, and no raw `<`, `>`, `{`, `}` outside code (pages are parsed as MDX). The release version comes from `fxmanifest.lua`'s `version` field.

Docs live in `.workspace/docs/`, kora_qa scenarios in `.workspace/qa/` (`qa_feature '.workspace/qa/*.feature'`), internal notes in `.workspace/notes/`. Release notes live in `.workspace/patchnotes.md` and `.workspace/CHANGELOG.md`; the server version check is `server/kora_versioncheck.lua`, and the optional FFT hooks are `client/fft_hooks.lua` and `server/fft_hooks_server.lua` where present.

## Shared contribution standards

Read [CONTRIBUTING.md](.github/CONTRIBUTING.md) before editing. Humans and agents follow
the same Kora standards and self-contained local Lua checks. Preserve the domain
constraints above and in module guides; record policy conflicts explicitly.

Copyright © 2026 Kora Framework (new contribution guidance).
