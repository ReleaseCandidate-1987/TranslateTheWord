// Copyright (C) 2017 The Qt Company Ltd.
// SPDX-License-Identifier: LicenseRef-Qt-Commercial OR LGPL-3.0-only OR GPL-2.0-only OR GPL-3.0-only
// Qt-Security score:significant reason:default

import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Controls.impl
import QtQuick.Templates as T
import QtQuick.Layouts
T.Page {
    id: control
    width: Theme.width
    height: Theme.height
    title: "Page"
    background: null
    padding: ControlStyle.spacing.none
    clip: true

    default property alias contentItems: clayout.children

    header: COutlineLabel {
        id: titleLabel
        minimumPointSize: 24
        fontSizeMode: Text.Fit
        text: control.title
        horizontalAlignment: Text.AlignLeft
        verticalAlignment: Text.AlignTop
        font: Fonts.title.bold
        color: Theme.background.primary
        bottomPadding: ControlStyle.spacing.small
    }

    contentItem: ScrollView {
        id: scrollView

        contentHeight: clayout.implicitHeight
        ColumnLayout {
            id: clayout
            spacing: 4
            width: scrollView.availableWidth

            Component.onCompleted: {
                for ( const child of children ) {
                    child.Layout.fillWidth = true
                }
            }
        }
    }
}
