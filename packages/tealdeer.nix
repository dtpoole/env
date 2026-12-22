{
  flake.wrappers.tealdeer = {wlib, ...}: let
    rgb = r: g: b: {rgb = {inherit r g b;};};
  in {
    imports = [wlib.wrapperModules.tealdeer];
    settings = {
      # Nord palette; tealdeer takes no hex, only rgb/ansi/named colors.
      style = {
        description.foreground = rgb 216 222 233; # nord4
        command_name = {
          foreground = rgb 136 192 208; # nord8
          bold = true;
        };
        example_text.foreground = rgb 163 190 140; # nord14
        example_code.foreground = rgb 129 161 193; # nord9
        example_variable = {
          foreground = rgb 235 203 139; # nord13
          italic = true;
        };
      };
    };
  };
}
