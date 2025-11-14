# config/initializers/apartment.rb
Apartment.configure do |config|
  # Usar PostgreSQL schemas
  config.use_schemas = true

  # Company debe vivir en 'public' para poder resolver el tenant por subdominio
  config.excluded_models = [ "Company" ]

  # Lista de tenants (tomada del subdomain de Company)
  config.tenant_names = lambda { Company.pluck(:subdomain) }

  # Opcionales:
  # config.tenant_presence_check = true
  # config.persistent_schemas = ['shared_extensions']
  # config.active_record_log = true
end

# Inserta el elevador ANTES de Warden/Devise para que auth/redirects estén en el tenant correcto
Rails.application.config.middleware.insert_before Warden::Manager, Apartment::Elevators::Subdomain
