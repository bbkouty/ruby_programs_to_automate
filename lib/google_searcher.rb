# google_searcher.rb
require 'launchy'
require 'colorize'

def command_installed?(cmd)
  system("which #{cmd} > /dev/null 2>&1")
end

if ARGV.empty?
  puts "Usage: ruby google_searcher.rb your search terms".colorize(:red)
  exit
end

query = ARGV.join("+")
url = "https://www.google.com/search?q=#{query}"

if command_installed?("xdg-open")
  begin
    Launchy.open(url)
  rescue Launchy::CommandNotFoundError
    puts "⚠️ Launchy n'a pas trouvé de navigateur, on essaie xdg-open...".colorize(:yellow)
    system("xdg-open", url)
  end
else
  puts "❌ Erreur : 'xdg-utils' (xdg-open) n'est pas installé.".colorize(:red)
  puts "👉 Installe-le avec : sudo apt install xdg-utils".colorize(:light_blue)
end
