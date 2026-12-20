cmake_minimum_required(VERSION 3.21)
project(MJLLauncher VERSION 3.0.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_AUTOMOC ON)

find_package(Qt6 REQUIRED COMPONENTS Widgets Network)

add_executable(MJLLauncher WIN32
    src/main.cpp
    src/MainWindow.h
    src/MainWindow.cpp
)

target_link_libraries(MJLLauncher PRIVATE Qt6::Widgets Qt6::Network)
target_compile_definitions(MJLLauncher PRIVATE MJL_VERSION="${PROJECT_VERSION}")

include(GNUInstallDirs)
install(TARGETS MJLLauncher RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR})
if(UNIX AND NOT APPLE)
    install(FILES packaging/mjl-launcher.desktop DESTINATION ${CMAKE_INSTALL_DATADIR}/applications)
    install(FILES packaging/mjl-launcher.png
            DESTINATION ${CMAKE_INSTALL_DATADIR}/icons/hicolor/256x256/apps)
endif()
