# mkdiruby.rb
require 'colorize'

project_name = ARGV.first

if ARGV.size != 1
  puts "Usage: ruby mkdiruby.rb project_name".colorize(:red)
  exit
end

# Création du dossier
Dir.mkdir(project_name)
Dir.chdir(project_name)

# Fichier Gemfile
File.open("Gemfile", "w") do |f|
  f.puts "source 'https://rubygems.org'"
  f.puts "\n"
  f.puts "# gem 'rails'"
  f.puts "gem 'rspec'"
  f.puts "gem 'pry'"
end

# Git init
system("git init")

# Fichier .env + .gitignore
File.write(".env", "# Add your env variables here\n")
File.write(".gitignore", ".env\n.gitignore\n.bundle/\nlog/\ntmp/\n.DS_Store\n")

# Création lib
Dir.mkdir("lib")

# Initialisation rspec
system("bundle exec rspec --init")

# README
File.write("README.md", "# #{project_name}\n\nThis is a Ruby project.")

puts "✅ Projet Ruby '#{project_name}' créé avec succès !".colorize(:green)