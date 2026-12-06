import QtQuick
import QtTest
import ".."

TestCase {
  id: testCase

  name: "PointerMotion"
  width: 400
  height: 400
  visible: true
  when: windowShown

  property int selectedIndex: 0

  ListModel { id: rows }

  Item {
    id: area
    width: 300
    height: 300

    PointerMotion {
      id: pointer
      onMoved: function(position) {
        var index = list.indexAt(position.x + list.contentX,
          position.y + list.contentY)
        if (index >= 0) testCase.selectedIndex = index
      }
    }

    ListView {
      id: list
      anchors.fill: parent
      model: rows
      delegate: Rectangle { width: 300; height: 40 }
    }
  }

  function rebuild(count) {
    rows.clear()
    for (var i = 0; i < count; i++) rows.append({ name: "row " + i })
    selectedIndex = 0
    wait(1)
    waitForRendering(area)
  }

  function init() {
    mouseMove(testCase, width - 1, height - 1)
    rebuild(6)
    pointer.reset()
  }

  function test_restingPointerOverReopenedListDoesNotSelect() {
    mouseMove(area, 10, 130)
    compare(selectedIndex, 0, "first event after reset only arms")
  }

  function test_rowsRebuiltUnderRestingPointerDoNotSelect() {
    mouseMove(area, 10, 130)
    mouseMove(area, 10, 131)
    compare(selectedIndex, 3, "real motion selects")
    rebuild(5)
    mouseMove(area, 10, 131)
    compare(selectedIndex, 0, "same position after a rebuild")
    list.contentY = 40
    mouseMove(area, 10, 131)
    compare(selectedIndex, 0, "same position after a scroll")
  }

  function test_realMotionSelectsTheRowUnderThePointer() {
    mouseMove(area, 10, 130)
    mouseMove(area, 10, 210)
    compare(selectedIndex, 5)
    mouseMove(area, 10, 50)
    compare(selectedIndex, 1)
  }
}
