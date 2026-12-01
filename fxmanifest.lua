fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'kora_clothing'
author 'Jamie'
version '1.0.0'
description 'Clothing, appearance and outfit wardrobe with a private fitting-room bucket'

-- Speaks the REAL qb-clothing wire protocol directly (net events + callback
-- names, matching github.com/qbcore-framework/qb-clothing) rather than a
-- separate modern pair -- same convention as kora_multichar's own manifest
-- comment: any third-party resource built against real qb-clothing (a tattoo
-- shop, a barber, a job-uniform script) keeps working unmodified.
provide 'qb-clothing'

-- Shops are targeted through kora_target zones; FXServer's `dependency` keyword
-- creates a start-order edge regardless of server.cfg `ensure` position, so
-- this is guaranteed running before client.lua registers zones on resource
-- start.
dependency 'kora_theme'
dependency 'kora_lib'
dependency 'kora_sql'
dependency 'kora_core'
dependency 'kora_target'

shared_script '@kora_lib/init.lua'

shared_scripts {
    'config.lua',
    'shared/components.lua',
}

server_scripts {
    '@kora_sql/init.lua',
    'server/schema.lua',
    'server/persistence.lua',
    'server/server.lua',
    -- Optional FFT hooks: returns immediately unless fft_kora_hooks is true.
    'server/fft_hooks_server.lua'
}

client_scripts {
    '@kora_theme/client/bridge.lua',
    'client/camera.lua',
    'client/rotate.lua',
    'client/quicktoggle.lua',
    'client/client.lua',
    -- Optional FFT hooks: returns immediately unless fft_kora_hooks is true.
    'client/fft_hooks.lua'
}

ui_page 'web/build/index.html'

files {
    'locales/*.json',
    'web/build/index.html',
    'web/build/assets/**/*',
}

-- kora_qa: Gherkin test scenarios (converted legacy tests), see [kora]/kora_qa/README.md
qa_feature '.workspace/qa/*.feature'

server_script 'server/kora_versioncheck.lua'
