import QtQuick

// What a plugin that declares "uses": ["notifications"] sees of the
// notification service: copies of the rows it records, reduced as its
// state files are (transient ones included), never the service, a
// sender's Notification object, or an image.
QtObject {
  required property string ownerPluginId

  property var _live: null

  // Admitted or changed; the same key again replaces the earlier row.
  signal posted(var notification)
  signal closed(string key, string reason)

  // The rows posted and not yet closed, oldest first.
  function live() { return _live ? _live() : [] }
}
