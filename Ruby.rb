ans = rand(101)
count = 1
loop do
    print "Guess the number from 0 to 100: "
    guess = gets.chomp.to_i
    if guess < ans
        puts "Too low!"
    elsif guess > ans   
        puts "Too high!"
    else
        puts "Correct! Guesses taken: #{count}"
        break
    end
    count += 1
end
