# README

This README would normally document whatever steps are necessary to get the
# waredash — Multitenant Rails template

This application is intended as a starter template for building multi-tenant
Rails apps using PostgreSQL schemas (Apartment) and Devise for company
authentication. It also includes a simple "platform admin" company which can
manage other tenant companies via a minimal admin UI mounted at /platform_admin.

## Features

* Multi-tenant architecture (Postgres schemas via Apartment)
* Devise-backed `Company` model for tenant owners
* Admin namespace (`/platform_admin`) where a special company with
  `platform_admin: true` can perform CRUD over other companies
* Seeds configured to create a platform admin from environment variables

## Quickstart (development)

1. Install dependencies

```bash
bundle install
```

2. Environment

Copy `.env.example` to `.env` and edit values for the platform admin account.

```bash
cp .env.example .env
# then edit .env to set CORREO_ADMIN, PASSWORD_ADMIN, DOMAIN_ADMIN
```

3. Database

```bash
bin/rails db:create db:migrate
bin/rails db:seed
```

4. Run

```bash
bin/rails server
```

Open `http://localhost:3000/platform_admin` to sign in as the platform admin and
manage tenant companies.

## Notes

* The project uses `dotenv-rails` in development and test to load the `.env`
  file. Do NOT commit your `.env` to source control.
* By default the seed creates a platform admin using the values in `.env`:
  * `CORREO_ADMIN` (email)
  * `PASSWORD_ADMIN` (password)
  * `DOMAIN_ADMIN` (subdomain/schema name)
* The `Company` model will create a new tenant schema after create via
  `Apartment::Tenant.create`. If you want the platform admin to live in the
  public schema (no tenant), adjust `Company#create_tenant_schema` accordingly.

## Contributing

This is a template — feel free to open issues or PRs with improvements.

## License

(Add license here)
