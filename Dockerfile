FROM fedora:43
RUN dnf install -y pnpm nodejs git
RUN git clone https://github.com/reubenjds/webrcm.git
RUN cd webrcm; pnpm install; pnpm build
