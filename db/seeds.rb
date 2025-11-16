User.create!(email: 'admin@example.com', password: 'password', role: :admin)
User.create!(email: 'viewer@example.com', password: 'password', role: :viewer)

web = ConfigurationItem.create!(name: 'web-server-1', kind: :server, status: :active, env: :production)
app = ConfigurationItem.create!(name: 'app-server-1', kind: :application, status: :active, env: :production)
db  = ConfigurationItem.create!(name: 'pg-main', kind: :database, status: :active, env: :production)

auth = ConfigurationItem.create!(name: 'auth-service', kind: :application, status: :maintenance, env: :staging)

Relationship.create!(source: web, target: app)
Relationship.create!(source: app, target: db)
