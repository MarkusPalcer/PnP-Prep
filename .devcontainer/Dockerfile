FROM ubuntu:24.04

# devcontainer remoteUser (ubuntu:24.04 ships no texlive user)
RUN groupadd -r texlive \
    && useradd -r -g texlive -m -s /bin/bash texlive \
    && mkdir -p /etc/sudoers.d \
    && echo "texlive ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/texlive \
    && chmod 0440 /etc/sudoers.d/texlive

COPY .devcontainer/apt-install.sh /usr/local/bin/apt-install
RUN chmod +x /usr/local/bin/apt-install

# Add GitHub Client repo
RUN apt-install wget
RUN mkdir -p -m 755 /etc/apt/keyrings \
	&& out=/etc/apt/keyrings/githubcli-archive-keyring.gpg \
    && wget -nv -O$out https://cli.github.com/packages/githubcli-archive-keyring.gpg \
	&& chmod go+r /etc/apt/keyrings/githubcli-archive-keyring.gpg \
	&& mkdir -p -m 755 /etc/apt/sources.list.d \
	&& echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" > /etc/apt/sources.list.d/github-cli.list

# System tooling matching .github/workflows/mr.yml (ubuntu-latest runner)
# plus devcontainer tooling (gh, nodejs, npm)
RUN apt-install \
	git build-essential libssl-dev pkg-config ghostscript \
	libreadline-dev libyaml-dev libffi-dev libgdbm-dev libncurses-dev zlib1g-dev \
	texlive-latex-base texlive-latex-recommended texlive-latex-extra \
	latexmk texlive-fonts-recommended \
	ruby3.3 ruby3.3-dev rake \
	gh nodejs npm

# Bundler 4.x (matching Gemfile.lock BUNDLED WITH 4.0.22; apt bundler is older)
RUN gem install bundler

RUN chown -R texlive:texlive "$(ruby -e 'print Gem.dir')"

# texlab LSP server (not in ubuntu:24.04 apt; install from GitHub release)
RUN texlab_version=5.26.0 \
    && wget -nv -O /tmp/texlab.tar.gz "https://github.com/latex-lsp/texlab/releases/download/v${texlab_version}/texlab-x86_64-linux.tar.gz" \
    && tar -xzf /tmp/texlab.tar.gz -C /tmp \
    && install -m 0755 /tmp/texlab /usr/local/bin/texlab \
    && rm -f /tmp/texlab.tar.gz /tmp/texlab

RUN npm install -g @kilocode/cli

WORKDIR /workspace
COPY Gemfile Gemfile.lock ./

USER texlive

RUN mkdir -p ~/.config
RUN mkdir -p ~/.local/share
