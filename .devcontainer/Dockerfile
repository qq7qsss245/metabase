FROM mcr.microsoft.com/vscode/devcontainers/java:21

# Set up nodesource, install node, fontconfig for static viz, rlwrap for dev ergonomics

RUN ( curl -fsSL https://deb.nodesource.com/setup_22.x | bash ) \
  && export DEBIAN_FRONTEND=noninteractive \
  && apt-get update && apt-get -y install --no-install-recommends nodejs rlwrap fontconfig \
  && corepack enable && corepack prepare yarn@1.22.22 --activate

# install Clojure
RUN curl https://download.clojure.org/install/linux-install-1.12.0.1488.sh | bash
