FROM scratch as ctx

COPY build_files /build
COPY system_files /files

COPY --from=ghcr.io/get-aurora-dev/common:latest /logos /files
COPY --from=ghcr.io/get-aurora-dev/common:latest /system_files/shared /files
COPY --from=ghcr.io/get-aurora-dev/common:latest /wallpapers /files
COPY --from=ghcr.io/ublue-os/brew:latest /system_files /files

FROM ghcr.io/bootcrew/arch-bootc:latest

RUN --mount=type=bind,from=ctx,source=/,target=/ctx \
    --mount=type=tmpfs,dst=/tmp \
    --mount=type=tmpfs,dst=/run \
    --mount=type=tmpfs,dst=/boot \
    --mount=type=cache,dst=/usr/lib/sysimage/cache/pacman/pkg \
    /ctx/build/base.sh

RUN --mount=type=bind,from=ctx,source=/,target=/ctx \
    --mount=type=tmpfs,dst=/tmp \
    --mount=type=tmpfs,dst=/run \
    --mount=type=tmpfs,dst=/boot \
    --mount=type=cache,dst=/usr/lib/sysimage/cache/pacman/pkg \
    /ctx/build/kde.sh

RUN --mount=type=bind,from=ctx,source=/,target=/ctx \
    --mount=type=tmpfs,dst=/tmp \
    --mount=type=tmpfs,dst=/run \
    --mount=type=tmpfs,dst=/boot \
    --network=none \
    /ctx/build/post.sh

RUN --mount=type=bind,from=ctx,source=/,target=/ctx \
    --network=none \
    /ctx/build/clean.sh

# RUN usermod -p "$(echo "changeme" | mkpasswd -s)" root
