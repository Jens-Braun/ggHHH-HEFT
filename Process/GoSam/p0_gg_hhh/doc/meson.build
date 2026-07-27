if get_option('doc')
    p0_gg_hhh_doc = custom_target('p0_gg_hhh_doc',
                                            output : 'p0_gg_hhh.pdf',
                                            command : ['generate_doc.sh'],
                                            env: {'OUTDIR': meson.current_build_dir(), 'CURRENT_SOURCE_DIR': meson.current_source_dir()},
                                            install: true,
                                            install_dir: meson.project_source_root() / 'doc'
                                            )
endif
