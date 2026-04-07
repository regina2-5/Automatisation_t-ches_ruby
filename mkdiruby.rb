# Ce script automatise la création d'un projet Ruby.

# Vérification des arguments
abort("Usage: ruby mkdiruby.rb project_name") if ARGV.empty? || ARGV.length > 1

project_name = ARGV.first

# Vérifie si le dossier existe déjà
if Dir.exist?(project_name)
  abort("Erreur : le dossier '#{project_name}' existe déjà.")
end

# Création du dossier principal et du dossier lib
Dir.mkdir(project_name)
Dir.mkdir("#{project_name}/lib")

# Création du Gemfile
File.open("#{project_name}/Gemfile", "w") do |file|
  file.puts "source 'https://rubygems.org'"
  file.puts "ruby '3.1.2'" # adapte la version selon ton Ruby
  file.puts "gem 'rspec'"
  file.puts "gem 'dotenv'"
  file.puts "gem 'pry'"
end

# Initialisation Git
system("cd #{project_name} && git init")

# Création du fichier .env vide
File.open("#{project_name}/.env", "w") {}

# Création du .gitignore qui exclut .env
File.open("#{project_name}/.gitignore", "w") do |file|
  file.puts ".env"
end

# Initialisation de RSpec
system("cd #{project_name} && rspec --init")

# Création d'un README basique
File.open("#{project_name}/README.md", "w") do |file|
  file.puts "# #{project_name.capitalize}"
  file.puts
  file.puts "Un projet Ruby généré automatiquement 🚀"
end

puts "✅ Projet Ruby '#{project_name}' créé avec succès !"

