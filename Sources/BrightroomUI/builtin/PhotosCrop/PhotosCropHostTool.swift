import SwiftUI

/// A host-defined tool shown in the `SwiftUIPhotosCropView` mode toolbar,
/// ahead of the built-in Crop, Blur, Filters and Adjust modes.
///
/// While a host tool is selected its canvas covers the crop canvas, which
/// stays mounted underneath so its state and reloads carry on, and its
/// controls replace the built-in ones below the canvas. Selecting a tool
/// applies pending crop work and records an undo checkpoint first, as
/// switching between the built-in modes does.
@MainActor
public struct PhotosCropHostTool: Identifiable {

  public let id: String
  public let title: String
  public let systemImageName: String

  let canvas: @MainActor (PhotosCropEditorActions) -> AnyView
  let controls: @MainActor (PhotosCropEditorActions) -> AnyView

  public init<Canvas: View, Controls: View>(
    id: String,
    title: String,
    systemImageName: String,
    @ViewBuilder canvas: @escaping @MainActor (PhotosCropEditorActions) -> Canvas,
    @ViewBuilder controls: @escaping @MainActor (PhotosCropEditorActions) -> Controls
  ) {
    self.id = id
    self.title = title
    self.systemImageName = systemImageName
    self.canvas = { AnyView(canvas($0)) }
    self.controls = { AnyView(controls($0)) }
  }
}
