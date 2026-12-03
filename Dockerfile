FROM node:22-trixie-slim AS build
ARG EXTISM_JS_VERSION=1.7.0
ARG BINARYEN_VERSION=133

RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates curl zip

WORKDIR /tools
RUN curl -fsSLO https://github.com/extism/js-pdk/releases/download/v${EXTISM_JS_VERSION}/extism-js-x86_64-linux-v${EXTISM_JS_VERSION}.gz \
 && curl -fsSLO https://github.com/extism/js-pdk/releases/download/v${EXTISM_JS_VERSION}/extism-js-x86_64-linux-v${EXTISM_JS_VERSION}.gz.sha256 \
 && echo "$(cut -d' ' -f1 extism-js-x86_64-linux-v${EXTISM_JS_VERSION}.gz.sha256)  extism-js-x86_64-linux-v${EXTISM_JS_VERSION}.gz" | sha256sum -c \
 && gunzip -c extism-js-x86_64-linux-v${EXTISM_JS_VERSION}.gz > /usr/local/bin/extism-js \
 && chmod +x /usr/local/bin/extism-js \
 && curl -fsSLO https://github.com/WebAssembly/binaryen/releases/download/version_${BINARYEN_VERSION}/binaryen-version_${BINARYEN_VERSION}-x86_64-linux.tar.gz \
 && tar -xzf binaryen-version_${BINARYEN_VERSION}-x86_64-linux.tar.gz -C /opt \
 && ln -s /opt/binaryen-version_${BINARYEN_VERSION}/bin/* /usr/local/bin/

WORKDIR /plugin
COPY package.json package-lock.json ./
RUN npm ci --no-audit --no-fund
COPY tsconfig.json manifest.json AGENTS.md ./
COPY src ./src
RUN npm run typecheck \
 && npx esbuild src/index.ts --bundle --format=cjs --target=es2020 --outfile=dist/index.js \
 && extism-js dist/index.js -i src/plugin.d.ts -o plugin.wasm \
 && zip -j viacep.oxid manifest.json plugin.wasm AGENTS.md

FROM scratch
COPY --from=build /plugin/viacep.oxid /
