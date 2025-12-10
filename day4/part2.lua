local lines = {}

for line in io.lines("input") do
    lines[#lines + 1] = line
end

check = function(row, column)
    local rows = {}
    local adj = {}

    -- insert each row
    table.insert(rows, lines[row - 1])
    table.insert(rows, lines[row])
    table.insert(rows, lines[row + 1])

    -- insert each column, including itself
    for _, v in pairs(rows) do
        table.insert(adj, v:sub(column - 1, column - 1))
        table.insert(adj, v:sub(column, column))
        table.insert(adj, v:sub(column + 1, column + 1))
    end

    local count_adjacent = 0
    for i = 1, #adj do
        if adj[i] == "@" then
            count_adjacent = count_adjacent + 1
        end
    end

    return count_adjacent
end


local count = 1
local result = 0

while count > 0 do
    r = {}

    count = 0

    for i, line in pairs(lines) do
        for j = 1, #line do
            local roll = line:sub(j, j)
            if roll == "@" then
                -- normally less than 5, but count includes itself
                if check(i, j) < 5 then
                    count = count + 1
                    r[#r + 1] = { i, j }
                end
            end
        end
    end

    for i = 1, #r do
        local curr = r[i]
        local ci = curr[1]
        local cj = curr[2]

        lines[ci] = lines[ci]:sub(1, cj - 1) .. "." .. lines[ci]:sub(cj + 1, #lines[ci])
    end
    result = count + result
end

print(result)
