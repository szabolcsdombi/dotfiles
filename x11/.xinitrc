# run every app on the NVIDIA GPU, same as prefixing everything with prime-run
# export __NV_PRIME_RENDER_OFFLOAD=1
# export __GLX_VENDOR_LIBRARY_NAME=nvidia
# export __VK_LAYER_NV_optimus=NVIDIA_only

export GTK_THEME=Adwaita:dark
export XDG_CURRENT_DESKTOP=i3
export XDG_SESSION_TYPE=x11

dbus-update-activation-environment --systemd --all
xrdb -merge ~/.Xresources
exec i3
