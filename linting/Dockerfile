# ubuntu:26.04
FROM ubuntu@sha256:a8417def3fc37c2d8cf513fe69ef871d415a45a27847779fae461c5047710edd

# make dpkg noninteractive
ENV DEBIAN_FRONTEND=noninteractive DEBCONF_NONINTERACTIVE_SEEN=true

RUN apt-get update \
  && apt-get install -y --no-install-recommends \
    software-properties-common \
    git \
    python3-venv \
  && rm -rf /var/lib/apt/lists/*

# create venv and add it to the PATH for "global" execution
RUN python3 -m venv /opt/venv
ENV PATH="/opt/venv/bin:$PATH"

RUN pip install \
  ansible \
  ansible_lint==26.11.1 \
  argon2-cffi \
  passlib \
  yamllint==1.38.0

WORKDIR /ansible
