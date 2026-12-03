server "90.156.225.148", user: "app", roles: %w{web app db}, port: 3980

set :puma_enable_socket_service, true
set :puma_phased_restart, true
set :puma_systemctl_user, :system
set :puma_bind, "unix://#{shared_path}/tmp/sockets/puma.sock"