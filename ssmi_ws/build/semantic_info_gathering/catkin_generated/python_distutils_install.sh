#!/bin/sh

if [ -n "$DESTDIR" ] ; then
    case $DESTDIR in
        /*) # ok
            ;;
        *)
            /bin/echo "DESTDIR argument must be absolute... "
            /bin/echo "otherwise python's distutils will bork things."
            exit 1
    esac
fi

echo_and_run() { echo "+ $@" ; "$@" ; }

echo_and_run cd "/home/yy/graduate-thesis/SSMI-example/ssmi_ws/src/SSMI/SSMI-Planning"

# ensure that Python install destination exists
echo_and_run mkdir -p "$DESTDIR/home/yy/graduate-thesis/SSMI-example/ssmi_ws/install/lib/python3/dist-packages"

# Note that PYTHONPATH is pulled from the environment to support installing
# into one location when some dependencies were installed in another
# location, #123.
echo_and_run /usr/bin/env \
    PYTHONPATH="/home/yy/graduate-thesis/SSMI-example/ssmi_ws/install/lib/python3/dist-packages:/home/yy/graduate-thesis/SSMI-example/ssmi_ws/build/semantic_info_gathering/lib/python3/dist-packages:$PYTHONPATH" \
    CATKIN_BINARY_DIR="/home/yy/graduate-thesis/SSMI-example/ssmi_ws/build/semantic_info_gathering" \
    "/usr/bin/python3" \
    "/home/yy/graduate-thesis/SSMI-example/ssmi_ws/src/SSMI/SSMI-Planning/setup.py" \
     \
    build --build-base "/home/yy/graduate-thesis/SSMI-example/ssmi_ws/build/semantic_info_gathering" \
    install \
    --root="${DESTDIR-/}" \
    --install-layout=deb --prefix="/home/yy/graduate-thesis/SSMI-example/ssmi_ws/install" --install-scripts="/home/yy/graduate-thesis/SSMI-example/ssmi_ws/install/bin"
