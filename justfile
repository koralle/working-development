default: switch

switch:
  @echo "Running \"home-manager switch\"..."
  @nix run home-manager/master -- switch --flake .#koralle

up:
  # @podman tag docker.io/library/working-development-dev:latest localhost/working-development-dev:latest 2>/dev/null || true
  # @devcontainer up --workspace-folder . \
  #   --docker-path "podman" \
  #   --docker-compose-path "podman compose" \
  #   --log-level trace
  devcontainer up --workspace-folder . \
    --log-level trace

build:
  # @devcontainer build --workspace-folder . \
  #   --docker-path "podman" \
  #   --docker-compose-path "podman-compose"
  # @podman tag docker.io/library/working-development-dev:latest localhost/working-development-dev:latest
  devcontainer build --workspace-folder .

build-no-cache:
  # @devcontainer build --workspace-folder . \
  #   --docker-path "podman" \
  #   --docker-compose-path "podman compose" \
  #   --no-cache
  # @podman tag docker.io/library/working-development-dev:latest localhost/working-development-dev:latest
  devcontainer build --workspace-folder . \
    --no-cache
