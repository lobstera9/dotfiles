-- Non-blocking replacement for diagram.nvim's render loop.
-- diagram.nvim's own autocmds are disabled (events.render_buffer = {}); this module
-- debounces events, renders only diagrams that changed, and yields to the event loop
-- between diagrams so a large mermaid block never freezes nvim or the terminal.
local M = {}

local integration = require("diagram/integrations/markdown")
local image_nvim = require("image")

local DEBOUNCE_MS = 250
local POLL_MS = 100

---@type table<integer, { gen: integer, timer: userdata|nil, images: table<string, any> }>
local states = {}
local renderer_options = {}

local function state_for(buf)
	if not states[buf] then
		states[buf] = { gen = 0, timer = nil, images = {} }
	end
	return states[buf]
end

local function find_renderer(id)
	for _, r in ipairs(integration.renderers) do
		if r.id == id then return r end
	end
end

local function clear_images(st, keep)
	for key, img in pairs(st.images) do
		if not keep or not keep[key] then
			pcall(function() img:clear() end)
			st.images[key] = nil
		end
	end
end

--- Runs `fn` once the background render job finished, without blocking the UI.
local function when_job_done(job_id, fn)
	if not job_id then return fn() end
	local timer = vim.uv.new_timer()
	timer:start(0, POLL_MS, vim.schedule_wrap(function()
		if vim.fn.jobwait({ job_id }, 0)[1] ~= -1 then
			if not timer:is_closing() then
				timer:stop()
				timer:close()
			end
			fn()
		end
	end))
end

local function render_now(buf)
	if not vim.api.nvim_buf_is_valid(buf) or vim.bo[buf].filetype ~= "markdown" then return end
	local win = vim.fn.bufwinid(buf)
	if win == -1 then return end

	local st = state_for(buf)
	st.gen = st.gen + 1
	local gen = st.gen

	local ok, diagrams = pcall(integration.query_buffer_diagrams, buf)
	if not ok then return end

	-- Stable key per diagram: content hash + occurrence index (handles duplicates).
	local seen, keep, queue = {}, {}, {}
	for _, d in ipairs(diagrams) do
		local h = vim.fn.sha256(d.renderer_id .. ":" .. d.source)
		seen[h] = (seen[h] or 0) + 1
		d.key = h .. "#" .. seen[h]
		keep[d.key] = true
		if not st.images[d.key] then table.insert(queue, d) end
	end
	clear_images(st, keep) -- drop images of deleted/edited diagrams

	local i = 0
	local function step()
		if st.gen ~= gen or not vim.api.nvim_buf_is_valid(buf) then return end
		i = i + 1
		local d = queue[i]
		if not d then return end

		local renderer = find_renderer(d.renderer_id)
		local result = renderer and renderer.render(d.source, renderer_options[renderer.id] or {})
		if not result then return vim.schedule(step) end

		when_job_done(result.job_id, function()
			if st.gen ~= gen or not vim.api.nvim_buf_is_valid(buf) then return end
			if vim.fn.filereadable(result.file_path) == 1 then
				local ok_img, img = pcall(image_nvim.from_file, result.file_path, {
					buffer = buf,
					window = win,
					with_virtual_padding = true,
					inline = true,
					x = d.range.start_col,
					y = d.range.start_row,
					render_offset_top = 1,
				})
				if ok_img and img then
					st.images[d.key] = img
					pcall(function() img:render() end)
				end
			end
			vim.schedule(step) -- yield to the event loop between diagrams
		end)
	end
	vim.schedule(step)
end

--- Debounced entry point.
function M.schedule(buf)
	local st = state_for(buf)
	if st.timer then
		st.timer:stop()
		st.timer:close()
	end
	st.timer = vim.uv.new_timer()
	st.timer:start(DEBOUNCE_MS, 0, vim.schedule_wrap(function()
		if st.timer then
			st.timer:close()
			st.timer = nil
		end
		render_now(buf)
	end))
end

function M.clear(buf)
	local st = states[buf]
	if not st then return end
	st.gen = st.gen + 1 -- cancels in-flight work
	if st.timer then
		st.timer:stop()
		st.timer:close()
		st.timer = nil
	end
	clear_images(st)
end

---@param opts table renderer_options from the diagram.nvim spec
function M.setup(opts)
	renderer_options = opts or {}
	local group = vim.api.nvim_create_augroup("DiagramAsync", { clear = true })
	vim.api.nvim_create_autocmd({ "InsertLeave", "BufWinEnter", "BufWritePost" }, {
		group = group,
		pattern = "*.md,*.markdown",
		callback = function(ev) M.schedule(ev.buf) end,
	})
	vim.api.nvim_create_autocmd("BufLeave", {
		group = group,
		pattern = "*.md,*.markdown",
		callback = function(ev) M.clear(ev.buf) end,
	})
	vim.api.nvim_create_autocmd("BufWipeout", {
		group = group,
		callback = function(ev) M.clear(ev.buf); states[ev.buf] = nil end,
	})
	if vim.bo.filetype == "markdown" then M.schedule(vim.api.nvim_get_current_buf()) end
end

return M
