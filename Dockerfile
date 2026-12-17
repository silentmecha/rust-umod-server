FROM silentmecha/rust-umod-server:latest

ARG STEAM_LOGIN=anonymous

ENV AUTO_UPDATE=False

RUN steamcmd \
        +login "${STEAM_LOGIN}" \
        +app_info_update 1 \
        +quit

RUN steamcmd \
        +force_install_dir "${STEAMAPPDIR}" \
        +login "${STEAM_LOGIN}" \
        +app_update "${STEAMAPP_ID}" validate \
        +quit

# Install uMod.
RUN curl -fsSL \
        https://github.com/OxideMod/Oxide.Rust/releases/latest/download/Oxide.Rust-linux.zip \
        -o /tmp/oxide.zip \
    && unzip -o /tmp/oxide.zip -d "${STEAMAPPDIR}" \
    && rm /tmp/oxide.zip

# Install Oxide C# compiler.
RUN curl -fsSL \
        https://downloads.oxidemod.com/artifacts/Oxide.Compiler/master/linux-x64.Compiler \
        -o "${STEAMAPPDIR}/Oxide.Compiler" \
    && chmod +x "${STEAMAPPDIR}/Oxide.Compiler"