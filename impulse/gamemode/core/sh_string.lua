--- Extra string methods.
-- @classmod string

local string = string

--- Returns the string with an _ between each word and all words capitalized.
-- @realm shared
-- @string str The string to convert.
-- @treturn string The converted string.
string.ToUpperSnakeCase = function(str) return str:gsub("(.)([A-Z][a-z]+)", "%1_%2"):gsub("([a-z0-9])([A-Z])", "%1_%2"):upper() end

--- Returns the string with an _ between each word and all words lowercased.
-- @realm shared
-- @string str The string to convert.
-- @treturn string The converted string.
string.ToSnakeCase = function(str) return str:gsub("(.)([A-Z][a-z]+)", "%1_%2"):gsub("([a-z0-9])([A-Z])", "%1_%2"):lower() end

--- Returns the string without any spaces and each words first letter capitalized.
-- @realm shared
-- @string str The string to convert.
-- @treturn string The converted string.
string.ToUpperCamelCase = function(str) return str:gsub("_(.)", string.upper):gsub("^%l", string.upper):gsub("^%u", string.lower) end

--- Returns the string without any spaces and each words first letter capitalized except the first word.
-- @realm shared
-- @string str The string to convert.
-- @treturn string The converted string.
string.ToCamelCase = function(str) return str:gsub("_(.)", string.upper):gsub("^%l", string.upper):gsub("^%u", string.lower) end

--- Returns the string without any spaces and each words first letter capitalized.
-- @realm shared
-- @string str The string to convert.
-- @treturn string The converted string.
string.ToPascalCase = function(str) return str:gsub("_(.)", string.upper):gsub("^%l", string.upper) end

print(string.ToPascalCase("hello_world_har_har"))
print(string.ToUpperCamelCase("WellHelloThere"))