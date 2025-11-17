FROM python:3.10-alpine
WORKDIR .

COPY build.sh .
COPY get-submodules.sh .

RUN apk add git bash glib gobject-introspection build-base linux-headers libffi-dev gn

# RUN git clone -b v1.4.0.0 --depth 1 --recurse-submodules --shallow-submodules https://github.com/project-chip/connectedhomeip.git
RUN git clone -b v1.4.0.0 --depth 1 https://github.com/project-chip/connectedhomeip.git
RUN bash get-submodules.sh

RUN bash build.sh

CMD ["./chip-cert"]
