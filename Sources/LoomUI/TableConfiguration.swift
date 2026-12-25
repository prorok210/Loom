import Foundation
import LoomCore

extension LoomView {
    func adoptHostOptions(_ meta: LoomRecord) {
        if let delay = meta["imageReleaseDelay"]?.asFiniteDouble { imageReleaseDelay = delay }
        if let value = meta["nativesFollowAncestorScale"] { nativesFollowAncestorScale = value.isTruthy }
        if let value = meta["updateNativesOnScroll"] { updatesNativeContentOnScroll = value.isTruthy }
    }
    func configurePlatformTableOptions(_ options: LoomRecord) {
        if let value = options["followScroll"] { hostedViewsFollowScroll = value.isTruthy }
        if let value = options["aboveNatives"] { aboveNativesInScrolls = value.isTruthy }
        if let value = options["updateOnScroll"] { updatesNativeContentOnScroll = value.isTruthy }
        if let value = options["prewarmText"] { prewarmsListText = value.isTruthy }
        if let value = options["liftContent"] { liftsContentOverMedia = value.isTruthy }
    }
}
