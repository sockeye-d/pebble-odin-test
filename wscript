#
# This file is the default set of rules to compile a Pebble application.
#
# Feel free to customize this to your needs.
#
import os.path

top = "."
out = "build"


def options(ctx):
    ctx.load("pebble_sdk")


def configure(ctx):
    """
    This method is used to configure your build. ctx.load(`pebble_sdk`) automatically configures
    a build for each valid platform in `targetPlatforms`. Platform-specific configuration: add your
    change after calling ctx.load('pebble_sdk') and make sure to set the correct environment first.
    Universal configuration: add your change prior to calling ctx.load('pebble_sdk').
    """
    ctx.load("pebble_sdk")


def build(bld):
    odin_partial_link_node = bld.bldnode.make_node("odin/odin_partial_link.o")

    bld.add_group("odin")

    build_odin(bld, odin_partial_link_node)

    bld.load("pebble_sdk")

    # bld.add_group("c")

    build_worker = os.path.exists("worker_src")
    binaries = []

    cached_env = bld.env
    for platform in bld.env.TARGET_PLATFORMS:
        bld.env = bld.all_envs[platform]
        bld.set_group(bld.env.PLATFORM_NAME)
        app_elf = "{}/pebble-app.elf".format(bld.env.BUILD_DIR)
        bld.pbl_build(
            source=bld.path.ant_glob("src/c/**/*.c") + [odin_partial_link_node],
            target=app_elf,
            bin_type="app",
        )

        if build_worker:
            worker_elf = "{}/pebble-worker.elf".format(bld.env.BUILD_DIR)
            binaries.append(
                {"platform": platform, "app_elf": app_elf, "worker_elf": worker_elf}
            )
            bld.pbl_build(
                source=bld.path.ant_glob("worker_src/c/**/*.c"),
                target=worker_elf,
                bin_type="worker",
            )
        else:
            binaries.append({"platform": platform, "app_elf": app_elf})
    bld.env = cached_env

    bld.set_group("bundle")
    bld.pbl_bundle(
        binaries=binaries,
        js=bld.path.ant_glob(
            ["src/pkjs/**/*.js", "src/pkjs/**/*.json", "src/common/**/*.js"]
        ),
        js_entry_file="src/pkjs/index.js",
    )


def build_odin(bld, target_node):
    mkdr_cmd = "mkdir -p odin/"
    odin_cmd = "odin build ${SRC}/odin -target=freestanding_arm32 -microarch=cortex-m3 -no-entry-point -build-mode:obj -reloc-mode:pic -out:odin/"
    link_cmd = "arm-none-eabi-gcc -r $(find odin/ -name '*.o' -not -name 'odin_partial_link.o') -o ${TGT}"
    # This feels cursed (just don't use floats in odin :>)
    obcp_cmd = "arm-none-eabi-objcopy --remove-section=.ARM.attributes ${TGT}"
    bld(
        rule=f"{mkdr_cmd} && {odin_cmd} && {link_cmd} && {obcp_cmd}",
        source=bld.path,
        target=target_node,
    )
