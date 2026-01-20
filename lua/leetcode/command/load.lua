---@class lc.cmd.load
local load = {}

---Opens a problem directly by its title slug
---@param _ table<string, string[]> Command options (unused for load command)
---@param positional_args string[] Array of positional arguments where [1] is the problem slug
function load.run(_, positional_args)
    require("leetcode.utils").auth_guard()

    local slug = positional_args and positional_args[1]
    if not slug then
        return log.err("Usage: :Leet load <problem-slug>")
    end

    local problems = require("leetcode.cache.problemlist")
    local Question = require("leetcode-ui.question")

    local item = problems.get_by_title_slug(slug)
    if not item then
        return log.err(("Problem `%s` not found. Try updating cache?"):format(slug))
    end

    Question(item):mount()
end

return load
