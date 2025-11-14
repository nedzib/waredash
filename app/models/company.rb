# == Schema Information
#
# Table name: public.companies
#
#  id                     :bigint           not null, primary key
#  email                  :string           default(""), not null
#  encrypted_password     :string           default(""), not null
#  remember_created_at    :datetime
#  reset_password_sent_at :datetime
#  reset_password_token   :string
#  subdomain              :string           not null
#  created_at             :datetime         not null
#  updated_at             :datetime         not null
#
# Indexes
#
#  index_companies_on_email                 (email) UNIQUE
#  index_companies_on_reset_password_token  (reset_password_token) UNIQUE
#  index_companies_on_subdomain             (subdomain) UNIQUE
#
class Company < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  validates :subdomain,
            presence: true,
            uniqueness: true,
            format: { with: /\A[a-z0-9](?:[a-z0-9-]*[a-z0-9])?\z/, message: "solo minúsculas, números y guiones, sin guión inicial/final" },
            length: { maximum: 63 }

  after_create :create_tenant_schema

  scope :platform_admins, -> { where(platform_admin: true) }

  private

  def create_tenant_schema
    Apartment::Tenant.create(subdomain)
  rescue StandardError => e
    Rails.logger.error("Error creando tenant #{subdomain}: #{e.message}")
    raise
  end
end
