module PlatformAdmin
  class SessionsController < Devise::SessionsController
    layout "application"

    # Override after sign in path
    def after_sign_in_path_for(resource)
      if resource.platform_admin?
        platform_admin_companies_path
      else
        root_path
      end
    end

    # Ensure only platform_admin can sign in via this controller
    def create
      super do |resource|
        unless resource.platform_admin?
          sign_out(resource)
          flash[:alert] = "Credenciales inválidas para administrador de plataforma."
          redirect_to platform_admin_root_path and return
        end
      end
    end
  end
end
