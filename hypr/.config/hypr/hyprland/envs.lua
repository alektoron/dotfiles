
local function file_exists(path)
    local f = io.open(path, "r")
    if f then
        f:close()
        return true
    end
    return false
end

local intel_udev = "/etc/udev/rules.d/intel-igpu-dev-path.rules"
local intel_udev_install = "../scripts/intel_udev.sh"
local nvidia_udev = "/etc/udev/rules.d/nvidia-dgpu-dev-path.rules"
local nvidia_udev_install = "../scripts/nvidia_udev.sh"

if not file_exists(intel_udev) then
    os.execute("bash ".. intel_udev_install)
end

if not file_exists(nvidia_udev) then
    os.execute("bash ".. nvidia_udev_install)
end

hl.env("AQ_DRM_DEVICES", "/dev/dri/intel-igpu:/dev/dri/nvidia-dgpu")
hl.env("AQ_FORCE_LINEAR_BLIT", "0")
hl.env("AQ_NO_MODIFIERS", "1")
hl.env("GBM_BACKEND", "nvidia-drm")
hl.env("LIBVA_DRIVER_NAME", "nvidia")
-- hl.env("__GL_SYNC_TO_VBLANK", "1")
hl.env("NVD_BACKEND", "direct")
hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")

