# Sourced by build/envsetup.sh: patch the sm8250 display HAL for our kernel.
_timelm_patch_display() {
    local top="$(gettop)"
    local hal="$top/hardware/qcom-caf/sm8250/display"
    local patch="$top/device/lge/timelm/patches/hardware_qcom-caf_sm8250_display.patch"

    # Already applied
    git -C "$hal" apply -R --check "$patch" 2>/dev/null && return 0

    # Committed, so that repo sync can drop it and the next envsetup reapplies it
    local id=(-c user.name=timelm -c user.email=timelm@localhost)
    if ! git -C "$hal" "${id[@]}" am -q --no-gpg-sign "$patch"; then
        git -C "$hal" "${id[@]}" am --abort
        echo "timelm: ERROR: $patch does not apply, the display HAL will not build" >&2
        return 1
    fi
    echo "timelm: patched hardware/qcom-caf/sm8250/display"
}
_timelm_patch_display
unset -f _timelm_patch_display
