#!/bin/sh
# NAC CN Wave 4 - 06 CarPlay Instrument Cluster runner (cpdecoder | display | init-cp)

set -u
ACTION="${1:-}"
BASE_DIR="${2:-/opt/nac-cluster-map}"
CFG="$BASE_DIR/config"

CLUSTER="cirocco"
SRC_FULL="0,62,800,354"
SRC_WINDOW="120,62,560,342"
FULL_HEIGHT="354"
EXTRA="--popup --src-popup 184,62,432,354"
CARPLAY_CLUSTER_FPS="15"
CARPLAY_MAIN_FPS="25"
CARPLAY_PW="310"
CARPLAY_PH="186"
CARPLAY_NOVIEWS="0"
CARPLAY_PICTURE=""
CARPLAY_URL=""
START_PAUSE="10"

[ -r "$CFG" ] && . "$CFG"

# Instrument cluster model preset written by deploy.sh --mode <cirocco|visteon>.
MODE=""
[ -r "$BASE_DIR/mode" ] && MODE=$(head -n 1 "$BASE_DIR/mode" 2>/dev/null)
case "$MODE" in
    visteon|Visteon|VISTEON)
        CLUSTER="visteon"
        SRC_FULL="0,0,800,480"
        FULL_HEIGHT="480"
        ;;
    cirocco|Cirocco|CIROCCO)
        CLUSTER="cirocco"
        ;;
esac

# Optional on-device overrides (not part of the recipe hash list).
[ -r "$BASE_DIR/config.local" ] && . "$BASE_DIR/config.local"

full_height_ok() {
    case "$1" in ''|0*|*[!0-9]*|????*) return 1 ;; esac
    case "$1" in *[02468]) ;; *) return 1 ;; esac
    [ "$1" -ge 16 ] && [ "$1" -le 480 ]
}

valid_cp_words() {
    set -f
    vc_res=0
    for vc_w in $1; do
        case "$vc_w" in
            noviews) continue ;;
            *=*) vc_n=${vc_w%%=*}; vc_v=${vc_w#*=} ;;
            *) vc_res=1; break ;;
        esac
        case "$vc_n" in
            sx|sy|sw|sh|w|h|pw|ph) ;;
            *) vc_res=1; break ;;
        esac
        case "$vc_v" in ''|*[!0-9]*) vc_res=1; break ;; esac
    done
    set +f
    [ "$vc_res" = 0 ]
}

case "$ACTION" in
    init-cp)
        old_ifs=$IFS
        IFS=,
        # shellcheck disable=SC2086
        set -- $SRC_FULL
        IFS=$old_ifs
        sx="${1:-0}"; sy="${2:-80}"; sw="${3:-800}"; sh="${4:-396}"

        cp_cfg="on"
        if [ -n "${CARPLAY_PICTURE:-}" ] && valid_cp_words "$CARPLAY_PICTURE"; then
            cp_cfg="$cp_cfg $CARPLAY_PICTURE"
        else
            cp_cfg="$cp_cfg sx=$sx sy=$sy sw=$sw sh=$sh"
            [ -n "${CARPLAY_PW:-}" ] && cp_cfg="$cp_cfg pw=$CARPLAY_PW"
            [ -n "${CARPLAY_PH:-}" ] && cp_cfg="$cp_cfg ph=$CARPLAY_PH"
            [ "${CARPLAY_NOVIEWS:-0}" = "1" ] && cp_cfg="$cp_cfg noviews"
        fi

        cp_fps="${CARPLAY_CLUSTER_FPS:-15}"
        case "$cp_fps" in ''|0*|*[!0-9]*|???*) cp_fps=15 ;; esac
        [ "$cp_fps" -le 60 ] || cp_fps=60
        [ "$cp_fps" -ge 1 ] || cp_fps=1
        cp_cfg="$cp_cfg fps=$cp_fps"

        case "${CARPLAY_MAIN_FPS:-25}" in
            ''|0|*[!0-9]*) ;;
            *)
                [ "$CARPLAY_MAIN_FPS" -ge 1 ] && [ "$CARPLAY_MAIN_FPS" -le 60 ] &&
                    cp_cfg="$cp_cfg mfps=$CARPLAY_MAIN_FPS"
                ;;
        esac

        # CarPlay cluster initialURL (turn-guidance card / map dragging).
        # Whitelisted: the hook parses "url=<string>" with no quoting, so only
        # known-safe values are accepted to avoid corrupting the switch file.
        case "${CARPLAY_URL:-}" in
            maps:/car/instrumentcluster) cp_cfg="$cp_cfg url=$CARPLAY_URL" ;;
        esac

        umask 022
        printf '%s\n' "$cp_cfg" > /tmp/nacu06-cpalt.new && chmod 644 /tmp/nacu06-cpalt.new && mv -f /tmp/nacu06-cpalt.new /tmp/nacu06-cpalt
        : > /tmp/nacu06-cpalt.log
        chmod 666 /tmp/nacu06-cpalt.log
        ;;
    cpdecoder)
        [ -x "$BASE_DIR/nacu06-cpdec" ] || { echo "cluster-run: missing $BASE_DIR/nacu06-cpdec" >&2; sleep 30; exit 1; }
        [ -f /tmp/nacu06-cpdec.log ] && mv -f /tmp/nacu06-cpdec.log /tmp/nacu06-cpdec.log.1 2>/dev/null || true
        umask 000
        exec "$BASE_DIR/nacu06-cpdec" --listen /tmp/nacu06-cp.sock --frame /tmp/nacu06-cluster-frame > /tmp/nacu06-cpdec.log 2>&1
        ;;
    display)
        [ -x "$BASE_DIR/nacu06-clustermap" ] || { echo "cluster-run: missing $BASE_DIR/nacu06-clustermap" >&2; sleep 30; exit 1; }
        while [ ! -e /tmp/window_manager_started ]; do
            usleep 200000
        done
        case "${START_PAUSE:-10}" in ''|*[!0-9]*) START_PAUSE=10 ;; esac
        sp=0
        while [ "$sp" -lt "$START_PAUSE" ]; do
            sleep 1
            sp=$((sp + 1))
        done
        full_height_ok "${FULL_HEIGHT:-354}" || FULL_HEIGHT=354
        set -- --seconds 0 --frame-file /tmp/nacu06-cluster-frame --log /tmp/nacu06-clustermap.log
        [ -n "$SRC_FULL" ] && set -- "$@" --src "$SRC_FULL"
        [ -n "$SRC_WINDOW" ] && set -- "$@" --src-window "$SRC_WINDOW"
        [ "$FULL_HEIGHT" -eq 354 ] || set -- "$@" --full-height "$FULL_HEIGHT"
        # shellcheck disable=SC2086
        exec "$BASE_DIR/nacu06-clustermap" "$@" $EXTRA
        ;;
    *)
        echo "usage: sh $0 <init-cp|cpdecoder|display> [base_dir]" >&2
        exit 2
        ;;
esac
