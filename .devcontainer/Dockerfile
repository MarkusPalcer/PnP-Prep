FROM texlive/texlive:latest

# texlive/texlive:latest is used instead of ubuntu:24.04 because selective
# TeX Live apt packages on ubuntu produced font metric mismatches versus the
# reference container (main branch). Installing texlive-full on ubuntu gave
# the same result at a larger image size, so the pre-built TeX Live image is
# the simpler and smaller choice.

COPY .devcontainer/apt-install.sh /usr/local/bin/apt-install
RUN chmod +x /usr/local/bin/apt-install

# Add GitHub Client repo
RUN apt-install wget ca-certificates
RUN mkdir -p -m 755 /etc/apt/keyrings \
	&& out=/etc/apt/keyrings/githubcli-archive-keyring.gpg \
    && wget -nv -O$out https://cli.github.com/packages/githubcli-archive-keyring.gpg \
	&& chmod go+r /etc/apt/keyrings/githubcli-archive-keyring.gpg \
	&& mkdir -p -m 755 /etc/apt/sources.list.d \
	&& echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" > /etc/apt/sources.list.d/github-cli.list

# System tooling + Ruby dev headers (layer 1: changes rarely)
# texlive/texlive:latest already includes texlive-full and latexmk, so they
# are not installed here.
RUN apt-install \
	git build-essential libssl-dev pkg-config ghostscript \
	libreadline-dev libyaml-dev libffi-dev libgdbm-dev libgmp-dev \
	libncurses-dev zlib1g-dev

# Devcontainer tooling (layer 2: changes rarely)
RUN apt-install \
	gh nodejs npm

# Install ruby-install (v0.10.2) and Ruby 3.3 to match MR pipeline ruby-version: '3.3'
RUN ruby_install_version=0.10.2 \
    && wget -nv -O /tmp/ruby-install.tar.gz "https://github.com/postmodern/ruby-install/releases/download/v${ruby_install_version}/ruby-install-${ruby_install_version}.tar.gz" \
    && tar -xzf /tmp/ruby-install.tar.gz -C /tmp \
    && make -C /tmp/ruby-install-${ruby_install_version} install \
    && rm -rf /tmp/ruby-install-${ruby_install_version} /tmp/ruby-install.tar.gz \
    && ruby-install --no-install-deps --install-dir /opt/rubies/ruby-3.3 ruby 3.3

ENV PATH=/opt/rubies/ruby-3.3/bin:$PATH
ENV GEM_HOME=/usr/local/bundle
ENV PATH=$GEM_HOME/bin:$PATH
ENV TEXMFHOME=/workspace

# Bundler matching Gemfile.lock BUNDLED WITH 4.0.22
RUN gem install bundler -v 4.0.22

# Ruby LSP server - must be explicitly installed so it survives container resets.
# The VS Code extension is configured to use this via rubyLsp.gemPath in .vscode/settings.json.
RUN gem install ruby-lsp -v 0.26.11

COPY .devcontainer/bundle-install.sh /usr/local/bin/bundle-install
RUN chmod +x /usr/local/bin/bundle-install

# Install gems in a separate build directory so /workspace stays clean
# Only copy the minimal latextesting files needed for bundle install
# (the actual latextesting Ruby source comes from the bind-mounted workspace at runtime)
WORKDIR /tmp/gem-install
COPY gems/latextesting/Gemfile gems/latextesting/Gemfile.lock gems/latextesting/latextesting.gemspec gems/latextesting/
COPY gems/latextesting/lib/latextesting/version.rb gems/latextesting/lib/latextesting/
COPY Gemfile Gemfile.lock ./

# Install gems at build time via shell script (frozen: lockfile stays untouched)
RUN bundle-install

# Switch to the actual workspace directory (clean of Gemfile/gemfile.lock).
# Do NOT copy Gemfile/Gemfile.lock here: at runtime the checkout is bind-mounted
# to /workspace by docker-compose/devcontainer. Copying them into the image
# would shadow the bind-mounted files and break the devcontainer workflow.
WORKDIR /workspace
RUN chown -R texlive:texlive /usr/local/bundle

# texlab LSP server (not in ubuntu:24.04 apt; install from GitHub release)
RUN texlab_version=5.26.0 \
    && wget -nv -O /tmp/texlab.tar.gz "https://github.com/latex-lsp/texlab/releases/download/v${texlab_version}/texlab-x86_64-linux.tar.gz" \
    && tar -xzf /tmp/texlab.tar.gz -C /tmp \
    && install -m 0755 /tmp/texlab /usr/local/bin/texlab \
    && rm -f /tmp/texlab.tar.gz /tmp/texlab

RUN npm install -g @kilocode/cli

USER texlive

# Prevent bundler from writing to the bind-mounted Gemfile.lock at runtime.
# Config lives in /home/texlive/.bundle/config (image-owned, not bind-mounted).
RUN bundle config set --global frozen true

RUN mkdir -p ~/.config
RUN mkdir -p ~/.local/share
