fx_version 'cerulean'
game 'gta5'
lua54 'yes'

author 'No.1 (vezironi)'
description 'No.1 Multicharacter System'

scriptname 'no1-multicharacter'
version '1.0.0'

shared_scripts {
    '@ox_lib/init.lua',
    'config/*.lua',
    'shared/*.lua',
}

client_scripts {
    'modules/**/**/client.lua',
    'client/*.lua',
}

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'modules/**/**/server.lua',
    'server/*.lua',
}

escrow_ignore {
    'config/*.lua',
    'locales/*.lua',
    'shared/*.lua',
    'modules/**/**/*.lua',
}

files {
    'locales/*.json',
}