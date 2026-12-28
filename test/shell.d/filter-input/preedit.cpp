#include <QGuiApplication>
#include <QInputMethodEvent>
#include <QQuickItem>
#include <QQuickView>
#include <QTest>

int main(int argc, char **argv) {
  QGuiApplication app(argc, argv);
  QQuickView view(QUrl::fromLocalFile(argv[1]));
  auto input = view.rootObject();
  if (!input) return 1;
  view.resize(240, 40);
  view.show();
  input->forceActiveFocus();
  if (!QTest::qWaitForWindowActive(&view) || !input->hasActiveFocus()) return 1;

  // Send the same preedit event an input method delivers, then the key the panel forwards.
  auto cancels = [&](Qt::Key key, const QString &prefix) {
    input->setProperty("text", prefix);
    QInputMethodEvent preedit("한", {});
    QCoreApplication::sendEvent(input, &preedit);
    if (input->property("effectiveText").toString() != prefix + "한") return false;

    QVariant event = QVariantMap{{"key", int(key)}, {"modifiers", int(Qt::ControlModifier)}};
    QVariant handled;
    return QMetaObject::invokeMethod(input, "handleEditKey", Q_RETURN_ARG(QVariant, handled), Q_ARG(QVariant, event))
        && handled.toBool() && input->property("preeditText").toString().isEmpty()
        && input->property("effectiveText").toString() == prefix;
  };

  if (!cancels(Qt::Key_U, "")) return 2;
  if (!cancels(Qt::Key_Backspace, "sample ")) return 3;
}
