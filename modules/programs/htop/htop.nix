{
  flake.modules.homeManager.htop =
    { config, lib, ... }:
    {
      programs.htop =
        let
          formatMeters = index: meters: {
            "column_meters_${toString index}" = lib.concatMap (lib.mapAttrsToList (x: _: x)) meters;
            "column_meter_modes_${toString index}" = lib.concatMap (lib.mapAttrsToList (_: y: y)) meters;
          };
        in
        {
          enable = true;
          # Waiting for https://github.com/nix-community/home-manager/pull/3846
          settings =
            with config.lib.htop;
            {
              config_reader_min_version = 3;
              hide_kernel_threads = 1;
              hide_userland_threads = 1;
              hide_running_in_container = 0;
              shadow_other_users = 0;
              show_thread_names = 0;
              show_program_path = 1;
              highlight_base_name = 0;
              highlight_deleted_exe = 1;
              shadow_distribution_path_prefix = 0;
              highlight_megabytes = 1;
              highlight_threads = 1;
              highlight_changes = 0;
              highlight_changes_delay_secs = 5;
              find_comm_in_cmdline = 1;
              strip_exe_from_cmdline = 1;
              show_merged_command = 0;
              header_margin = 1;
              screen_tabs = 1;
              detailed_cpu_time = 0;
              cpu_count_from_one = 0;
              show_cpu_usage = 1;
              show_cpu_frequency = 1;
              show_cpu_temperature = 0;
              degree_fahrenheit = 0;
              update_process_names = 0;
              account_guest_in_cpu_meter = 1;
              color_scheme = 0;
              enable_mouse = 1;
              delay = 5;
              hide_function_bar = 0;
              header_layout = "two_50_50";
            }
            // (
              with config.lib.htop;
              formatMeters 0 [
                (bar "AllCPUs4")
                (text "Blank")
                (text "Tasks")
                (text "LoadAverage")
                (text "Uptime")
              ]
            )
            // (
              with config.lib.htop;
              formatMeters 1 [
                (graph "Memory")
                (text "Memory")
                (graph "CPU")
                (text "CPU")
              ]
            );
          screens = [
            {
              name = "Main";
              fields = "PID USER PRIORITY NICE M_VIRT M_RESIDENT M_PRIV STATE PERCENT_CPU PERCENT_MEM TIME Command";
              tree_view = true;
              sort_key = "PERCENT_CPU";
              sort_direction = -1;
              tree_sort_key = "PID";
              tree_sort_direction = 1;
              tree_view_always_by_pid = false;
              all_branches_collapsed = false;
            }
            {
              name = "I/O";
              fields = "PID USER IO_PRIORITY IO_RATE IO_READ_RATE IO_WRITE_RATE PERCENT_SWAP_DELAY PERCENT_IO_DELAY Command";
              tree_view = false;
              sort_key = "IO_RATE";
              sort_direction = -1;
              tree_sort_key = "PID";
              tree_sort_direction = 1;
              tree_view_always_by_pid = false;
              all_branches_collapsed = false;
            }
            # Network tab soon™
            # https://github.com/htop-dev/htop/pull/2150
          ];
        };
    };
}
