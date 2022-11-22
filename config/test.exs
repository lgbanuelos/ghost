import Config

# We don't run a server during test. If one is required,
# you can enable the server option below.
config :ghost, GhostWeb.Endpoint,
  http: [ip: {127, 0, 0, 1}, port: 4002],
  secret_key_base: "6ej0fp4cANSCe6bBp8ZEf8v99xIEO4BANRFGH3BD/JOpZZz4vLtj5N8uYJ7FNPrW",
  server: false

# In test we don't send emails.
config :ghost, Ghost.Mailer,
  adapter: Swoosh.Adapters.Test

# Print only warnings and errors during test
config :logger, level: :warn

# Initialize plugs at runtime for faster test compilation
config :phoenix, :plug_init_mode, :runtime
