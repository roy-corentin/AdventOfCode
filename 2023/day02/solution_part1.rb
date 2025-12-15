#!/usr/bin/env ruby

input = File.read('input.txt')

target = { red: 12, green: 13, blue: 14 }

result = 0

input.lines.each do |line|
  id = line.match(/Game (\d+):/).captures&.first || 0

  game_validations = line.split(';').map do |game|
    red = game.match(/(\d+)\sred/)&.captures&.first&.to_i || 0
    green = game.match(/(\d+)\sgreen/)&.captures&.first&.to_i || 0
    blue = game.match(/(\d+)\sblue/)&.captures&.first&.to_i || 0

    red.to_i <= target[:red] && green.to_i <= target[:green] && blue.to_i <= target[:blue]
  end

  result += id.to_i if game_validations.all?
end

puts result
