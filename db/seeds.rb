# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# Create a platform admin company if none exists
# Read admin credentials from environment variables (use .env in development)
admin_email = ENV.fetch('CORREO_ADMIN')
admin_password = ENV.fetch('PASSWORD_ADMIN')
admin_domain = ENV.fetch('DOMAIN_ADMIN')

Company.create_with(password: admin_password, password_confirmation: admin_password).find_or_create_by!(email: admin_email, subdomain: admin_domain, platform_admin: true)
