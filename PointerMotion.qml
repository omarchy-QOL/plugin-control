import QtQuick

// Reports only real pointer motion over its parent. Rows that slide under a
// resting pointer after a rebuild, a scroll or a reopen must not take the
// selection, or Enter acts on a row the user never pointed at.
HoverHandler {
  id: root

  property point lastPosition: Qt.point(NaN, NaN)

  signal moved(point position)

  // A pointer that rests over a freshly opened surface has not moved yet.
  function reset() {
    lastPosition = Qt.point(NaN, NaN)
  }

  onPointChanged: {
    if (!hovered) return
    var position = point.position
    var known = !isNaN(lastPosition.x)
    var changed = position.x !== lastPosition.x
      || position.y !== lastPosition.y
    lastPosition = position
    if (known && changed) moved(position)
  }
}
