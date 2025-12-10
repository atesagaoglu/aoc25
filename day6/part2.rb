columns = []

lines = File.readlines('input', chomp: true)
org_lines = lines.map(&:clone)
lines.reverse

# reversing puts operators to the top
# making it easier to determine the bounds of columns
lines.reverse.first.each_char.with_index do |c,i|
    if c == "+" || c=="*"
        next
        # i+2 is the start of the next column
    elsif lines.reverse.first[i+2] == "+" || lines.reverse.first[i+2] == "*"
        lines.each do |line|
            # replace column seperators with @ to split easily
            line[i+1] = "@"
        end
    else
        next
    end
end

lines.each do |line|
    xs = line.split ("@")
    # final line
    if xs.first.start_with?("+") || xs.first.start_with?("*")
        next
    elsif columns.size == 0 
        xs.each_with_index do |x, i|
            columns.push([x])
        end
    else
        xs.each_with_index do |x, i|
            columns[i].push(x)
        end
    end
end

# accumulator arrays
# accumulating both and deciding later is bit easier
sum = []
mult = []

columns.each_with_index do |col, i|
    col_len = col.first.length

    # accumulate number
    num = ""
    (col_len-1).downto(0) do |c|
        col.each do |el|
            if el[c] != " " && el[c] != nil
                num << el[c]
            end
        end

        if sum[i] == nil 
            sum[i] = num.to_i
            mult[i] = num.to_i
        else
            sum[i] = sum[i] + num.to_i
            mult[i] = mult[i] * num.to_i
        end
        num = "" # reset
    end
end

result = 0
org_lines.reverse.first.split(" ").each_with_index do |c,i|
    if c == "*"
        # puts mult[i]
        result += mult[i]
    else
        # puts sum[i]
        result += sum[i]
    end
end

puts result
