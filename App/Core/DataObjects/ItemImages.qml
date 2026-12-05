pragma Singleton
import QtQuick
    
QtObject {

	readonly property var droppables: [
		Qt.resolvedUrl("../../../assets/images/items/droppable_ammo.png"),
		Qt.resolvedUrl("../../../assets/images/items/droppable_bomb.png"),
		Qt.resolvedUrl("../../../assets/images/items/droppable_clee.png"),
		Qt.resolvedUrl("../../../assets/images/items/droppable_exp.png"),
	]
	readonly property var clouds: [
		Qt.resolvedUrl("../../../assets/images/items/cloud_01.png"),
		Qt.resolvedUrl("../../../assets/images/items/cloud_02.png"),
		Qt.resolvedUrl("../../../assets/images/items/cloud_03.png"),
		Qt.resolvedUrl("../../../assets/images/items/cloud_04.png"),
		Qt.resolvedUrl("../../../assets/images/items/cloud_05.png"),
		Qt.resolvedUrl("../../../assets/images/items/cloud_06.png"),
	]
}