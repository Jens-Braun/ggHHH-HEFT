generated_source = ['color.f90', 'kinematics.f90' ]


p0_gg_hhh_common_gen = \
      custom_target('p0_gg_hhh_common_gen',
              output : generated_source,
              command : ['generate_source.sh'],
              build_by_default: true,
              env: {'OUTDIR': meson.current_build_dir(), 'CURRENT_SOURCE_DIR': meson.current_source_dir()},
              depends: hel_gen_targets
                )

codegen_targets += p0_gg_hhh_common_gen

p0_gg_hhh_source += files(['rambo.f90', 'globalsl1.f90',
                     'util.f90',
                     'dipoles.f90', 'groups.f90',
                     'counterterms.f90'])




p0_gg_hhh_source += p0_gg_hhh_common_gen
