ARG image=node:22-alpine

FROM $image AS build

COPY index.ts /
COPY package.json /
COPY tsconfig.build.json /
COPY tsconfig.json /

RUN yarn && yarn build

FROM $image

COPY --from=build /index.js /
COPY --from=build /package.json /
COPY --from=build /yarn.lock /

RUN yarn --production

ENV NODE_ENV=production

CMD ["node", "."]
