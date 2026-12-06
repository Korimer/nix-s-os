{
  environment.etc."kanshi/config".text = ''
    profile desk {
      output "LG Electronics LG ULTRAGEAR 209MXUNBQ390" {
        mode 2560x1440@119.998Hz
        position 1080,355
        transform normal
        scale 1.0
        adaptive_sync off
      }
      output "ViewSonic Corporation VA2459 Series UWZ190700593" {
        mode 1920x1080@60Hz
        position 0,0
        transform 90
        scale 1.0
        adaptive_sync off
      }
    }
  '';
}
