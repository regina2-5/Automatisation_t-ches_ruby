# Ce script ouvre le navigateur par défaut
# et lance une recherche Google avec les mots-clés passés en ARGV.

# Nécessite la gem "launchy" 

require 'launchy'

# Vérifie si l'utilisateur a bien entré une recherche
abort("Usage: ruby google_searcher.rb your search") if ARGV.empty?

# Récupère l'input utilisateur
# ARGV est un tableau → on le transforme en string séparée par des "+"
query = ARGV.join("+")

# Construit l'URL Google
url = "https://www.google.com/search?q=#{query}"

# Ouvre le navigateur avec la recherche
Launchy.open(url)

