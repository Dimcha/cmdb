# CMDB (Luminor Assignment)
## Versions
- Ruby  - 3.3.0
- Rails - 7.2.3

## Run locally
- `bundle install`
- `rails db:create db:migrate db:seed`
- `bin/rails s` → http://localhost:3000
- Login: admin@example.com / password
- Login: viewer@example.com / password

## Run with Docker
- `docker-compose up --build`
- App: http://localhost:3000

## Notes
- Admin can create/update/delete CIs and relationships
- Viewer can only read
- Dashboard: totals + breakdowns
- Simple JSON API: `/api/v1/configuration_items{/id}`

## Tests
`bundle exec rspec` or in docker `docker-compose exec -e RAILS_ENV=test web bundle exec rspec`