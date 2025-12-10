# accumulate both and decide later
sum = []
mult = []
results = []

File.readlines('input', chomp: true).each do |line|
    xs = line.split (" ")
    # last line
    if xs.first() == "+" || xs.first() == "*"
        xs.each_with_index do |x,i|
            if x == "*"
                results[i] = mult[i]
            else x == "+"
                results[i] = sum[i]
            end
        end
    elsif sum.size == 0 
        xs.each_with_index do |x, i|
            mult.push(x.to_i)
            sum.push(x.to_i)
        end
    else
        xs.each_with_index do |x, i|
            sum[i] = sum[i] + x.to_i
            mult[i] = mult[i] * x.to_i
        end
    end
end

puts results.reduce(&:+)
