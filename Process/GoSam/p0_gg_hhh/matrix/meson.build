p0_gg_hhh_source += files(['matrix.f90', \
    'matrix_dp.f90', \
    'rescue.f90', ])

if get_option('test_executables')
    p0_gg_hhh_test_source = p0_gg_hhh_source + files(['test.f90'])
    
    p0_gg_hhh_test_source += common_source
    
    if not (build_machine.system() == 'darwin')
      largs = '-Wl,--disable-new-dtags'
    else
      largs = ''
    endif
    p0_gg_hhh_test = executable('run_p0_gg_hhh_test',
                                         p0_gg_hhh_test_source,
                                         dependencies: dependencies,
                                         install_rpath: dependencies[0].get_variable('libdir'),
                                         link_args: largs,
                                         build_by_default: false,
                                         install: true,
                                         install_dir: meson.project_source_root() / 'test')
endif
