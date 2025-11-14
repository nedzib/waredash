module PlatformAdmin
  class CompaniesController < BaseController
    before_action :set_company, only: %i[show edit update destroy]

    def index
      @companies = Company.order(:id).all
    end

    def show; end

    def new
      @company = Company.new
    end

    def create
      @company = Company.new(company_params)
      if @company.save
        redirect_to platform_admin_company_path(@company), notice: "Company creada."
      else
        render :new
      end
    end

    def edit; end

    def update
      if @company.update(company_params)
        redirect_to platform_admin_company_path(@company), notice: "Company actualizada."
      else
        render :edit
      end
    end

    def destroy
      @company.destroy
      redirect_to platform_admin_companies_path, notice: "Company eliminada."
    end

    private

    def set_company
      @company = Company.find(params[:id])
    end

    def company_params
      params.require(:company).permit(:email, :password, :password_confirmation, :subdomain, :platform_admin)
    end
  end
end
