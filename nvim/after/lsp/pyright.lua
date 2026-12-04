return {
    on_init = function(client)
        local root_dir = client.config.root_dir

        if not root_dir then
            return
        end

        local python = vim.fs.joinpath(
            root_dir,
            ".venv",
            vim.fn.has("win32") == 1
                and "Scripts/python.exe"
                or "bin/python"
        )

        if vim.fn.executable(python) ~= 1 then
            return
        end

        client.settings = vim.tbl_deep_extend(
            "force",
            client.settings or client.config.settings or {},
            {
                python = {
                    pythonPath = python,
                },
            }
        )

        client:notify(
            "workspace/didChangeConfiguration",
            { settings = client.settings }
        )
    end,
}
