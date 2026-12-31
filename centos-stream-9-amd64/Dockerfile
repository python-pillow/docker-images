FROM quay.io/centos/centos:stream9

RUN yum install -y 'dnf-command(config-manager)' \
    && yum clean all

RUN yum config-manager --set-enabled crb

RUN yum install -y \
    cargo \
    cmake \
    freetype-devel \
    gcc-c++ \
    ghostscript \
    git \
    lcms2-devel \
    libjpeg-devel \
    libtiff-devel \
    libwebp-devel \
    make \
    nasm \
    ninja-build \
    openjpeg2-devel \
    openssl-devel \
    patch \
    sqlite-devel \
    sudo \
    tcl-devel \
    tk-devel \
    wget \
    which \
    xorg-x11-server-Xvfb \
    zlib-devel \
    && yum clean all

RUN useradd --uid 1001 pillow

RUN wget --no-verbose https://www.python.org/ftp/python/3.11.15/Python-3.11.15.tgz \
    && tar xzf Python-3.11.15.tgz \
    && cd Python-3.11.15 \
    && ./configure \
    && make altinstall \
    && cd .. \
    && rm -r Python-3.11.15 Python-3.11.15.tgz

ARG PIP_DISABLE_PIP_VERSION_CHECK=1
ARG PIP_NO_CACHE_DIR=1

RUN bash -c "python3.11 -m pip install virtualenv \
    && python3.11 -m virtualenv --system-site-packages /vpy3 \
    && /vpy3/bin/pip install --upgrade pip \
    && /vpy3/bin/pip install olefile pytest pytest-cov pytest-timeout \
    && /vpy3/bin/pip install numpy --only-binary=:all: || true \
    && chown -R pillow:pillow /vpy3"

COPY depends /depends
COPY patches /patches
RUN ln -sf /usr/local/bin/python3.11 /usr/bin/python3
RUN /usr/bin/python3 -m pip install --no-cache-dir meson
RUN cd /depends \
    && ./install_imagequant.sh \
    && ./install_libavif.sh \
    && ./install_raqm.sh \
    && ldconfig

ENV FORCE_COLOR=1

USER 1001
CMD ["depends/test.sh"]

#docker run -v $GITHUB_WORKSPACE:/Pillow pythonpillow/centos-stream-9-amd64
