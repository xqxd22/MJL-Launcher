#include "MainWindow.h"

#include <QComboBox>
#include <QFormLayout>
#include <QLabel>
#include <QLineEdit>
#include <QPushButton>
#include <QVBoxLayout>
#include <QWidget>

MainWindow::MainWindow(QWidget *parent)
    : QMainWindow(parent)
{
    setWindowTitle(QStringLiteral("MJL Launcher %1").arg(MJL_VERSION));
    resize(480, 320);

    auto *central = new QWidget(this);
    auto *root = new QVBoxLayout(central);

    auto *title = new QLabel(QStringLiteral("<h1>MJL Launcher</h1>"), central);
    title->setAlignment(Qt::AlignCenter);
    root->addWidget(title);

    auto *form = new QFormLayout;
    m_username = new QLineEdit(central);
    m_username->setPlaceholderText(QStringLiteral("Player"));
    m_version = new QComboBox(central);
    m_version->addItem(QStringLiteral("(versions load here)"));
    m_loader = new QComboBox(central);
    m_loader->addItems({QStringLiteral("Vanilla"), QStringLiteral("Fabric"),
                        QStringLiteral("Forge"), QStringLiteral("NeoForge"),
                        QStringLiteral("Quilt"), QStringLiteral("LiteLoader")});
    form->addRow(QStringLiteral("Username"), m_username);
    form->addRow(QStringLiteral("Version"), m_version);
    form->addRow(QStringLiteral("Mod loader"), m_loader);
    root->addLayout(form);

    m_play = new QPushButton(QStringLiteral("Play"), central);
    m_play->setMinimumHeight(40);
    root->addWidget(m_play);

    m_status = new QLabel(QStringLiteral("Ready"), central);
    root->addWidget(m_status);
    root->addStretch();

    setCentralWidget(central);
    connect(m_play, &QPushButton::clicked, this, &MainWindow::onPlayClicked);
}

void MainWindow::onPlayClicked()
{
    // TODO: download version + libraries, then launch the game.
    m_status->setText(QStringLiteral("Launching %1 with %2 (not implemented yet)")
                          .arg(m_version->currentText(), m_loader->currentText()));
}
