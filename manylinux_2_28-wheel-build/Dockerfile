FROM quay.io/pypa/manylinux_2_28_x86_64:latest AS dependencies

RUN mkdir /src
ENV SRC=/src
ENV PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin

COPY manylinux_2_28-wheel-build/build_depends.sh $SRC
COPY Pillow $SRC
COPY manylinux_2_28-wheel-build/yum_install /usr/local/bin

RUN cd $SRC && bash build_depends.sh

FROM quay.io/pypa/manylinux_2_28_x86_64:latest AS wheel
COPY --from=dependencies /usr/local/lib /usr/local/lib
COPY --from=dependencies /usr/local/include /usr/local/include
RUN yum install -y zlib-devel && yum clean all
COPY manylinux_2_28-wheel-build/build.sh /build.sh
ENV FORCE_COLOR=1

CMD ["/bin/sh /build.sh"]
