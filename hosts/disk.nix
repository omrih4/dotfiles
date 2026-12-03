{
  disko.devices.disk.main = {
    # set by --disk in the command
    device = "/dev/disk/by-id/REPLACE-ME";
    type = "disk";
    content = {
      type = "gpt";
      partitions = {
        ESP = {
          type = "EF00";
          size = "1G";
          content = {
            type = "filesystem";
            format = "vfat";
            mountpoint = "/boot";
          };
        };
        root = {
          size = "100%";
          content = {
            type = "btrfs";
            extraArgs = ["-f"]; # Overwrite an existing filesystem
            subvolumes = {
              "@" = {
                mountpoint = "/";
                mountOptions = ["compress=zstd" "noatime"];
              };
              "@home" = {
                mountpoint = "/home";
                mountOptions = ["compress=zstd" "noatime"];
              };
              "@nix" = {
                mountpoint = "/nix";
                mountOptions = ["compress=zstd" "noatime"];
              };
              "@log" = {
                mountpoint = "/var/log";
                mountOptions = ["compress=zstd" "noatime"];
              };
              "@cache" = {
                mountpoint = "/var/cache";
                mountOptions = ["noatime"];
              };
              "@tmp" = {
                mountpoint = "/var/tmp";
                mountOptions = ["noatime"];
              };
              "@swap" = {
                mountpoint = "/swap";
                mountOptions = ["noatime" "nodatacow"];
                swap.swapfile.size = "16G";
              };
            };
          };
        };
      };
    };
  };
}
