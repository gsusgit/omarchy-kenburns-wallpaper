import QtQuick

// Monitor-move guard with Omarchy's ScreenMoveRemap behind a Loader by URL.
//
// Omarchy 4.5 pulsed a layer surface unmapped when its monitor moved (undock),
// via qs.Ui.ScreenMoveRemap, because Hyprland 0.56 and older could leave a
// mapped layer at its old global origin. Omarchy 4.6 removed that type for
// Hyprland 0.57, which moves layers with their monitor (omacom/omarchy#17229).
// Naming ScreenMoveRemap in Service.qml would refuse to load the whole service
// ("ScreenMoveRemap is not a type"); a file reached through a Loader fails
// alone and remapping stays false. Same contract as the host type: fold into
// the window as `visible: <shown> && !guard.remapping`.
Item {
  id: root

  required property var window
  // False when the Omarchy type is absent: there is nothing to pulse.
  readonly property bool remapping: loader.item ? loader.item.remapping : false

  visible: false

  Loader {
    id: loader
    source: "KenBurnsOmarchyScreenMoveRemap.qml"
    onLoaded: item.window = root.window
    onStatusChanged: {
      if (status === Loader.Error)
        console.warn("[kenburnswallpaper] no ScreenMoveRemap on this Omarchy; skipping monitor-move remap (Hyprland 0.57 moves layers itself)")
    }
  }
}
