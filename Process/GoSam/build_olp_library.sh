meson setup build -Dbuildtype=release --prefix $1 && cd build && meson compile -j 22 && meson install
