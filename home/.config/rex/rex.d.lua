---@meta

---@class RexConfig
rex = {}

---Bind a key or key sequence to an action or callback.
---@param key string|string[]
---@param action string|fun(ctx: table, ev: table): boolean?
---@param args? table
function rex.bind(key, action, args) end

---Set a Rex configuration value using a dot-delimited key.
---@param key string
---@param value boolean|number|string|table
function rex.set(key, value) end

---Define a custom action.
---@param spec { name: string, title?: string, run: fun(ctx: table, args?: table) }
function rex.action(spec) end

---Run a Rex action by name.
---@param name string
---@param args? table
---@return table? result, string? err
function rex.call(name, args) end

---Execute a system command (replaces os.execute / io.popen).
rex.exec = {}

---@param cmd string[]
---@param opts? table
---@return table? handle, string? err
function rex.exec.start(cmd, opts) end

---Session and pane management APIs.
rex.session = {}

---@param opts { layout?: table }
---@return table? window, string? err
function rex.session.new_window(opts) end

---@param opts? table
---@return table? split, string? err
function rex.session.new_split(opts) end

---Layout builders.
rex.layout = {}

---@param spec { flavor: string, options?: table }
---@return table
function rex.layout.block(spec) end

---Interactive command-palette UI prompts.
rex.ui = {}

---@param opts { title: string, placeholder?: string, value?: string, confirm?: string, timeout?: number }
---@return string? answer, string? reason, string? detail
function rex.ui.input(opts) end
