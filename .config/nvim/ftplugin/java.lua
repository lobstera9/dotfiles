-- local lombok_path = '~/.local/share/nvim/mason/packages/jdtls/lombok.jar'
-- local config = {
--     cmd = { vim.fn.expand('~/.local/share/nvim/mason/bin/jdtls'),'-javaagent:' .. lombok_path},
--     root_dir = vim.fs.dirname(vim.fs.find({'gradlew', '.git', 'mvnw'}, { upward = true })[1]),
-- }
-- require('jdtls').start_or_attach(config)

local mason_path = vim.fn.expand('~/.local/share/nvim/mason')
local lombok_path = mason_path .. '/packages/jdtls/lombok.jar'

-- Ensure lombok.jar exists; if not, download it
if not vim.loop.fs_stat(lombok_path) then
    vim.notify('Lombok.jar not found at ' .. lombok_path .. '. Please ensure it is installed.', vim.log.levels.WARN)
end

local config = {
    cmd = {
        vim.fn.expand('~/.local/share/nvim/mason/bin/jdtls'),
        '--jvm-arg=-javaagent:' .. lombok_path, -- Correct way to pass javaagent
    },
    -- nvim-jdtls doesn't read vim.lsp.config('*'), so pass the cmp capabilities here
    capabilities = require('cmp_nvim_lsp').default_capabilities(),
    -- search upward from this file (not from the cwd) for the project root
    root_dir = vim.fs.root(0, { 'gradlew', '.git', 'mvnw' }) or vim.fn.getcwd(),
    settings = {
        java = {
            configuration = {
                runtimes = {
                    -- Optional: Configure Java runtimes if needed
                    {
                        name = 'JavaSE-25', -- Adjust to your Java version
                        path = '/usr/lib/jvm/java-25-openjdk', -- stable Fedora path, survives JDK updates
                    },
                },
            },
        },
    },
}

require('jdtls').start_or_attach(config)
