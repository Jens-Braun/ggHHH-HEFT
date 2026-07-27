project('GoSam_Process_gosam_process',
    'fortran',
    version:'1.0',
    meson_version: '>=0.63.0',
    default_options: [
        'buildtype=release',
        'b_asneeded=false',
        'pkg_config_path=/home/jens/.local/lib/GoSam/pkgconfig'
        ]
    )

pkg_env = ['PKG_CONFIG_PATH=/home/jens/.local/lib/GoSam/pkgconfig']

dependencies = []
dependencies += dependency('avh_olo', allow_fallback: true)

dependencies += dependency('ninja', allow_fallback: true)

dep_ldflags = ''
dep_cflags = ''
pkg_config = find_program('pkg-config')

if not (dependencies[0].type_name() == 'internal') # Only if dependencies are not vendored
  foreach d: dependencies
      dep_ldflags += ' ' + run_command(pkg_config, '--libs', d.name(), capture: true, check: true, env: pkg_env).stdout()
      dep_ldflags += ' -Wl,-rpath,' + d.get_variable('libdir')
      dep_cflags += ' ' + run_command(pkg_config, '--cflags', d.name(), capture: true, check: true, env: pkg_env).stdout()
  endforeach
else
  dep_ldflags += '-L' + get_option('libdir') + ' -lavh_olo' + ' -lninja'
  dep_ldflags += ' ' + '-Wl,-rpath,' + get_option('libdir')
  dep_cflags += '-I' + get_option('includedir') + '/avh_olo' + ' -I' + get_option('includedir') + '/ninja'
endif

add_project_arguments('-w', language: 'fortran')
add_project_arguments('-ffree-line-length-none', language: 'fortran')
add_project_arguments('-march=x86-64', language: 'fortran')
if get_option('code_check')
    add_project_arguments('-fcheck=all', language: 'fortran')
    add_project_arguments('-fbacktrace', language: 'fortran')
endif
add_project_arguments(  language: 'fortran')

add_project_link_arguments('-march=x86-64', language: 'fortran')
add_project_link_arguments( language: 'fortran')

OLP_source = files('olp_module.f90')
common_source = []
codegen_targets = []

subdir('common')

subdir('p0_gg_hhh')

OLP_source += common_source

codegen = alias_target('codegen', codegen_targets)

lib = both_libraries('golem_olp', OLP_source, install: true, dependencies: dependencies)

install_headers('olp.h', subdir: 'GoSam_Process')
meson.add_install_script(
  find_program(files('install_mod_files.py')),
  get_option('includedir') / meson.project_name(),
)

configure_file(input: 'config.sh.in',
  output: 'config.sh',
  configuration: {
    'prefix': get_option('prefix'),
    'libdir': get_option('libdir'),
    'includedir': get_option('includedir') / meson.project_name(),
    'dep_cflags': dep_cflags,
    'dep_ldflags': dep_ldflags
  },
  install: true,
  install_dir: meson.current_source_dir()
  )

gosam_olp_gosam_process_dep = declare_dependency(
  link_with: lib
)
meson.override_dependency('gosam_olp_gosam_process', gosam_olp_gosam_process_dep)
