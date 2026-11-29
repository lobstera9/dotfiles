-- startup greeting with a random motivational quote (shown with mini.notify)
local quotes = {
	{ "Simplicity is prerequisite for reliability.", "Edsger W. Dijkstra" },
	{ "Talk is cheap. Show me the code.", "Linus Torvalds" },
	{ "Make it work, make it right, make it fast.", "Kent Beck" },
	{ "Premature optimization is the root of all evil.", "Donald Knuth" },
	{ "The best way to predict the future is to invent it.", "Alan Kay" },
	{ "The only way to go fast is to go well.", "Robert C. Martin" },
	{ "Well done is better than well said.", "Benjamin Franklin" },
	{ "Energy and persistence conquer all things.", "Benjamin Franklin" },
	{ "Quality is not an act, it is a habit.", "Will Durant" },
	{ "Fall seven times, stand up eight.", "Japanese proverb" },
	{ "A journey of a thousand miles begins with a single step.", "Lao Tzu" },
	{ "Perfection is achieved not when there is nothing more to add,\nbut when there is nothing left to take away.", "Antoine de Saint-Exupéry" },
	{ "Any fool can write code that a computer can understand.\nGood programmers write code that humans can understand.", "Martin Fowler" },
	{ "Programs must be written for people to read,\nand only incidentally for machines to execute.", "Abelson & Sussman" },
}

local function message()
	-- pick by clock time so the global math.random seed is left alone
	local q = quotes[(vim.uv.hrtime() % #quotes) + 1]
	return "Welcome to lobsters vim experience\n\n\"" .. q[1] .. "\"\n    - " .. q[2]
end

vim.api.nvim_create_autocmd("VimEnter", {
	group = vim.api.nvim_create_augroup("LobsterGreeting", { clear = true }),
	once = true,
	desc = "Greet on startup",
	callback = function()
		-- no UI (headless runs, scripts): skip the popup
		if #vim.api.nvim_list_uis() == 0 then
			return
		end
		local ok, notify = pcall(require, "mini.notify")
		if not ok then
			vim.notify(message())
			return
		end
		local id = notify.add(message())
		vim.defer_fn(function() notify.remove(id) end, 6000)
	end,
})

return { message = message }
