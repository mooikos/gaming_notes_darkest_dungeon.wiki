# frozen_string_literal: true

# debugger
require 'pry-byebug'

# drivers downloader + browser driver
require 'webdrivers'
require 'selenium-webdriver'


# initialize the browser
driver = Selenium::WebDriver.for :chrome

# navigate to target website
driver.navigate.to 'https://darkestdungeon.fandom.com/wiki/Party_Combos'

binding.pry

compositions = driver.find_elements(:class, 'wikitable tr')

compositions = compositions[1..].map do |composition|
  components = composition.find_elements(:tag_name, 'td')
  members = composition.find_elements(:tag_name, 'a')

  first = members[3][:title]
  second = members[2][:title]
  third = members[1][:title]
  fourth = members[0][:title]

  next if first == second || first == third || first == fourth || second == third || second == fourth || third == fourth

  name = components[0].text.gsub('"', '\"')
  description = components[5].text.gsub('"', '\"')

  {
    name:, first:, second:, third:, fourth:, description:
  }
end.compact

compositions = compositions.map do |composition|
  "insert into team_compositions(name, description, first, second, third, fourth)" \
  " values(\"#{composition[:name]}\", \"#{composition[:description]}\", \"#{composition[:first]}\", \"#{composition[:second]}\", \"#{composition[:third]}\", \"#{composition[:fourth]}\");"
end

puts 'hello'
