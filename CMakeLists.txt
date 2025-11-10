cmake_minimum_required(VERSION 3.12)  # Works everywhere

project(videoplayer-qt5 LANGUAGES CXX VERSION 1.0.0)

# --- Standards ---
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTORCC ON)
set(CMAKE_AUTOUIC ON)

# --- Find Qt5 the old-school way (works 100%) ---
find_package(Qt5 REQUIRED COMPONENTS
    Core
    Gui
    Qml
    Quick
    QuickControls2
    Multimedia
    Widgets
)

# Optional native menu bar
find_package(Qt5 QUIET COMPONENTS LabPlatformPrivate)  # fallback name
if(NOT Qt5LabPlatformPrivate_FOUND)
    find_package(Qt5 QUIET COMPONENTS LabsPlatform)
endif()

# --- Classic add_executable (guaranteed to exist) ---
add_executable(${PROJECT_NAME}
    main.cpp
    qml.qrc
)

# --- Link ---
target_link_libraries(${PROJECT_NAME} PRIVATE
    Qt5::Core
    Qt5::Gui
    Qt5::Qml
    Qt5::Quick
    Qt5::QuickControls2
    Qt5::Multimedia
    Qt5::Widgets
)

if(Qt5LabsPlatform_FOUND OR Qt5LabPlatformPrivate_FOUND)
    target_link_libraries(${PROJECT_NAME} PRIVATE Qt5::LabsPlatform)
    message(STATUS "Native Linux menu bar enabled")
endif()

# --- Output name ---
set_target_properties(${PROJECT_NAME} PROPERTIES
    OUTPUT_NAME "videoplayer-qt5"
)

# --- Install (no warnings, Linux only) ---
install(TARGETS ${PROJECT_NAME}
    RUNTIME DESTINATION bin
)

install(FILES ${CMAKE_SOURCE_DIR}/deploy/linux/videoplayer-qt5.desktop
    DESTINATION share/applications
)

install(FILES ${CMAKE_SOURCE_DIR}/deploy/linux/icon.png
    DESTINATION share/icons/hicolor/256x256/apps
    RENAME videoplayer-qt5.png
)

# --- Done! ---
message(STATUS "Build with: mkdir build && cd build && cmake .. && make")
message(STATUS "Install with: sudo make install")
message(STATUS "Run with: videoplayer-qt5")

