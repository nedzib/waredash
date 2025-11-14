class HomeController < ApplicationController
  layout "application"

  def index
    # Apartment::Tenant.current returns the current schema name. If using subdomain elevator,
    # the public schema will be represented differently (usually 'public').
    @current_tenant = Apartment::Tenant.current
  end
end
