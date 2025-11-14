module PlatformAdmin
  class BaseController < ApplicationController
    layout "application"

    before_action :authenticate_platform_admin!

    private

    def authenticate_platform_admin!
      # Devise is set up for Company model. We expect a company record with platform_admin: true
      unless company_signed_in? && current_company.platform_admin?
        redirect_to platform_admin_root_path, alert: "Acceso no autorizado"
      end
    end
  end
end
