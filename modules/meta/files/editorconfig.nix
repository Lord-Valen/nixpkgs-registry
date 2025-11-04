# SPDX-FileCopyrightText: 2025 Lord Valen
#
# SPDX-License-Identifier: MIT

{ config, ... }:
{
  text.editorconfig = # TOML
    ''
      root=true

      [*]
      charset=utf-8
      end_of_line=lf
      indent_size=2
      indent_style=space
      insert_final_newline=true
      trim_trailing_whitespace=true

      [*.rs]
      indent_size=4

      [*.lock]
      charset=unset
      end_of_line=unset
      indent_size=unset
      indent_style=unset
      insert_final_newline=unset
      trim_trailing_whitespace=unset

      [LICENSES/**]
      charset=unset
      end_of_line=unset
      indent_size=unset
      indent_style=unset
      insert_final_newline=unset
      trim_trailing_whitespace=unset
    '';
  perSystem =
    { pkgs, ... }:
    {
      files.files = [
        {
          path_ = ".editorconfig";
          drv = pkgs.writeText ".editorconfig" config.text.editorconfig;
        }
      ];
    };
}
