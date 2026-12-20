FROM ubuntu:resolute

RUN apt-get -qq update \
    && DEBIAN_FRONTEND=noninteractive apt-get -y --no-install-recommends install \
    g++ \
    ghostscript \
    git \
    libfribidi-dev \
    libimagequant-dev \
    libssl-dev \
    pkg-config \
    python3.14 \
    python3-dev \
    python3-numpy \
    python3-setuptools \
    python3-tk \
    tcl8.6-dev \
    tk8.6-dev \
    virtualenv \
    xvfb \
    valgrind \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

RUN useradd --uid 1001 pillow \
    && mkdir /home/pillow \
    && chown pillow:pillow /home/pillow

ARG PIP_DISABLE_PIP_VERSION_CHECK=1
ARG PIP_NO_CACHE_DIR=1

RUN virtualenv -p /usr/bin/python3.14 --system-site-packages /vpy3 \
    && /vpy3/bin/pip install --upgrade pip \
    && /vpy3/bin/pip install olefile pytest pytest-cov pytest-split pytest-timeout pytest-valgrind \
    && chown -R pillow:pillow /vpy3

# The Makefile's build target runs Buildx Bake with docker-bake.hcl, which
# exposes the manylinux dependency stage as the "dependencies" build context.
# hadolint ignore=DL3022
COPY --from=dependencies /usr/local/lib /usr/local/lib
# hadolint ignore=DL3022
COPY --from=dependencies /usr/local/include /usr/local/include
RUN ldconfig

COPY test.sh python.supp .test_durations /depends/

# Build Pillow with its bundled Raqm against the wheel's HarfBuzz and FreeType.
ENV PIP_CONFIG_SETTINGS=raqm=vendor
# Avoid exhausting VEX temporary storage when decoding AVIF with dav1d.
ENV VALGRIND_OPTS="--vex-guest-max-insns=40"
ENV FORCE_COLOR=1

USER 1001
CMD ["depends/test.sh"]
