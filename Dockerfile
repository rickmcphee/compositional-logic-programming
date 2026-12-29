# Stage 1: compile lgrind, the program formatter used by chapter 2 and the appendices.
FROM debian:bookworm-slim AS lgrind
RUN apt-get update && apt-get install -y --no-install-recommends \
      gcc libc6-dev make curl unzip ca-certificates
WORKDIR /tmp
RUN curl -sSfL -o lgrind.zip https://mirrors.ctan.org/support/lgrind.zip \
 && echo "f946615b77f790e8f43b857d268fa705b2f76a8d986e3f10025a5c2f67b11074  lgrind.zip" | sha256sum -c \
 && unzip -q lgrind.zip \
 && make -C lgrind/source CFLAGS="-O2 -std=gnu89" VERSION=3.67 \
      DEFSFILE=lgrindef lgrind \
 && install -D lgrind/source/lgrind /out/bin/lgrind

# Stage 2: typeset the thesis with a frozen TeX Live release.
FROM texlive/texlive:TL2025-historic AS typeset
COPY --from=lgrind /out/ /usr/local/
# lgrind.sty is not bundled: generate it from the CTAN download.  harvard.sty
# comes with TeX Live.
COPY --from=lgrind /tmp/lgrind/lgrind.dtx /tmp/lgrind/lgrind.ins /tmp/sty/
RUN cd /tmp/sty && latex -interaction=nonstopmode lgrind.ins \
 && dir="$(kpsewhich -var-value TEXMFLOCAL)/tex/latex/lgrind" \
 && install -D -m 644 lgrind.sty "$dir/lgrind.sty" && mktexlsr
WORKDIR /thesis
COPY . .
RUN make typeset

# Stage 3: the only files copied back to the host.
FROM scratch
COPY --from=typeset /thesis/build/thesis.pdf /thesis/build/thesis.log /
