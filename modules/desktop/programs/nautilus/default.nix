{
  pkgs,
  ...
}:
{
  environment.systemPackages = [
    # pkgs.gsettings-desktop-schemas
    pkgs.nautilus
  ];

  programs.dconf = {
    enable = true;

    profiles.user.databases = [
      {
        # Запретить изменение заданных параметров через GUI
        lockAll = true;

        settings = {
          "org/gtk/Settings/FileChooser" = {
            show-hidden = true;
          };

          "org/gnome/nautilus/preferences" = {
            # Режим отображения
            default-folder-viewer = "list-view";

            # Сортировка
            default-sort-order = "name";
            default-sort-in-reverse-order = false;

            # Поведение
            click-policy = "double";
            confirm-trash = true;
            show-delete-permanently = false;
            show-create-link = true;

            # Производительность
            show-image-thumbnails = "local-only";
            show-directory-item-counts = "never";
            recursive-search = "local-only";
          };

          "org/gnome/nautilus/list-view" = {
            # Компактный список
            default-zoom-level = "medium";

            default-visible-columns = [
              "name"
              "size"
              "type"
              "date_modified"
            ];

            use-tree-view = false;
          };
        };
      }
    ];
  };

  homix = {
    ".config/gtk-3.0/bookmarks".source = ./bookmarks;
  };
}
