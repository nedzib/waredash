class AddPlatformAdminToCompanies < ActiveRecord::Migration[7.0]
  def change
    add_column :companies, :platform_admin, :boolean, default: false, null: false
  end
end
