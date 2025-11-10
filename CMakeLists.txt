cmake_minimum_required(VERSION 3.21)

project(VideoPlayerQt5
    VERSION 1.0.0
    LANGUAGES CXX
    DESCRIPTION "QML Qt5 Video Player with QAction & Native Menu"
)

# Modern CMake defaults
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTORCC ON)
set(CMAKE_AUTOUIC ON)

# Find Qt5 properly (uses Qt5Config.cmake)
find_package(Qt5 REQUIRED COMPONENTS
    Core
    Gui
    Qml
    Quick
    QuickControls2
    Multimedia
    Widgets
)

# Optional: Native menu bar
find_package(Qt5 QUIET COMPONENTS LabsPlatform)

# === CORRECT WAY: Use add_executable + qt5_wrap_cpp equivalent is AUTOMOC ===
add_executable(${PROJECT_NAME}
    main.cpp
    qml.qrc
)

# Link all required Qt5 modules
target_link_libraries(${PROJECT_NAME} PRIVATE
    Qt5::Core
    Qt5::Gui
    Qt5::Qml
    Qt5::Quick
    Qt5::QuickControls2
    Qt5::Multimedia
    Qt5::Widgets
)

# Link LabsPlatform only if found
if(Qt5LabsPlatform_FOUND)
    target_link_libraries(${PROJECT_NAME} PRIVATE Qt5::LabsPlatform)
    target_compile_definitions(${PROJECT_NAME} PRIVATE HAS_LABS_PLATFORM)
endif()

# macOS Bundle + Windows icon
set_target_properties(${PROJECT_NAME} PROPERTIES
    MACOSX_BUNDLE TRUE
    MACOSX_BUNDLE_GUI_IDENTIFIER "nl.wilight.videoplayerqt5"
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    WIN32_EXECUTABLE TRUE
)

# High DPI + strict mode
target_compile_definitions(${PROJECT_NAME} PRIVATE
    QT_DISABLE_DEPRECATED_BEFORE=0x050F00
    $<$<CONFIG:Debug>:QT_QML_DEBUG>
)

# === Install (optional but nice) ===
install(TARGETS ${PROJECT_NAME}
    BUNDLE DESTINATION .
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)

# === Deploy helper message ===
add_custom_command(TARGET ${PROJECT_NAME} POST_BUILD
    COMMAND ${CMAKE_COMMAND} -E echo ""
    COMMAND ${CMAKE_COMMAND} -E echo "Build complete!"
    COMMAND ${CMAKE_COMMAND} -E echo "Run macdeployqt or windeployqt for deployment:"
    COMMAND ${CMAKE_COMMAND} -E echo "   macdeployqt ${CMAKE_BINARY_DIR}/${PROJECT_NAME}.app"
    COMMAND ${CMAKE_COMMAND} -E echo "   windeployqt ${CMAKE_BINARY_DIR}/${PROJECT_NAME}.exe"
    COMMAND ${CMAKE_COMMAND} -E echo ""
)

