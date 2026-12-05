// Copyright (C) 2017 The Qt Company Ltd.
// SPDX-License-Identifier: LicenseRef-Qt-Commercial
// Qt-Security score:significant reason:default

import QtQuick
import QtQuick.Templates as T
import QtQuick.Controls.impl
import QtQuick.Controls.Basic

T.Dialog {
    id: control
    modal: true
    parent: app
    title: "Dialog"
    closePolicy: Dialog.NoAutoClose
    x: ControlStyle.centeredX(this, ControlStyle.spacing.large * 2)
    y: ControlStyle.centeredY(this)
    padding: ControlStyle.spacing.none
    leftPadding: padding
    rightPadding: padding
    bottomPadding: padding
    topPadding: padding

    // onClosed: destroy()

    width: Math.max(500, Math.min( 1200, parent.width - ControlStyle.spacing.large * 2 ))


    height: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             contentHeight + topPadding + bottomPadding
                             + (implicitHeaderHeight > 0 ? implicitHeaderHeight + spacing : 0)
                             + (implicitFooterHeight > 0 ? implicitFooterHeight + spacing : 0))

    enter: Transition {
        NumberAnimation { property: "scale"; from: 0.9; to: 1.0; easing.type: Easing.OutQuint; duration: 220 }
        NumberAnimation { property: "opacity"; from: 0.0; to: 1.0; easing.type: Easing.OutCubic; duration: 150 }
    }

    exit: Transition {
        NumberAnimation { property: "scale"; from: 1.0; to: 0.9; easing.type: Easing.OutQuint; duration: 220 }
        NumberAnimation { property: "opacity"; from: 1.0; to: 0.0; easing.type: Easing.OutCubic; duration: 150 }
    }

    background: null
    footer: null

    T.Overlay.modal: Rectangle  {
        color: Qt.alpha(Theme.accent, 0.25)
        Behavior on opacity { NumberAnimation { duration: 150 } }
    }

    T.Overlay.modeless: Rectangle {
        Behavior on opacity { NumberAnimation { duration: 150 } }
    }
}
