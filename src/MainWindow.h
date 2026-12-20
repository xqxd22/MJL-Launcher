#pragma once

#include <QMainWindow>

class QComboBox;
class QLineEdit;
class QPushButton;
class QLabel;

class MainWindow : public QMainWindow
{
    Q_OBJECT
public:
    explicit MainWindow(QWidget *parent = nullptr);

private slots:
    void onPlayClicked();

private:
    QLineEdit   *m_username = nullptr;
    QComboBox   *m_version  = nullptr;
    QComboBox   *m_loader   = nullptr;
    QPushButton *m_play     = nullptr;
    QLabel      *m_status   = nullptr;
};
