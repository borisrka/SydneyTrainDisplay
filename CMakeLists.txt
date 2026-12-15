cmake_minimum_required(VERSION 3.16)
project(SydneyTrainDisplay VERSION 0.1 LANGUAGES CXX)
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
find_package(Qt6 6.10 REQUIRED COMPONENTS Quick Svg)
qt_standard_project_setup(REQUIRES 6.10)
include(GNUInstallDirs)

qt_add_executable(appSydneyTrainDisplay main.cpp ScreenshotSaver.h Clock.h DisplayController.h)

# Development paths follow this checkout, not a machine-specific home directory.
set(NEW_FRANK_FONT_FILE "" CACHE FILEPATH "Optional local licensed font; never bundled")
target_compile_definitions(appSydneyTrainDisplay PRIVATE
    SCREENSHOT_DIRECTORY="${CMAKE_CURRENT_SOURCE_DIR}/screenshots"
    REFERENCE_PHOTO="${CMAKE_CURRENT_SOURCE_DIR}/reference/next-stop.jpg"
    NEW_FRANK_FONT_FILE="${NEW_FRANK_FONT_FILE}"
)
qt_add_qml_module(appSydneyTrainDisplay
    URI SydneyTrainDisplay
    QML_FILES Main.qml
    RESOURCES
        fonts/DejaVuSans.ttf
        assets/icons/sydney_trains.png
        assets/icons/sydney_buses.png
        assets/icons/announcement.svg
        assets/icons/information-unavailable.svg
        assets/icons/bus-pictogram.svg
)
set_target_properties(appSydneyTrainDisplay PROPERTIES MACOSX_BUNDLE TRUE WIN32_EXECUTABLE TRUE)
target_link_libraries(appSydneyTrainDisplay PRIVATE Qt6::Quick Qt6::Svg)
install(TARGETS appSydneyTrainDisplay BUNDLE DESTINATION . LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR} RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR})

# BUILD_TESTING=OFF keeps the application independent of Qt Test.
include(CTest)
if(BUILD_TESTING)
    find_package(Qt6 REQUIRED COMPONENTS Test)
    qt_add_executable(display_smoke tests/display_smoke.cpp ScreenshotSaver.h Clock.h DisplayController.h)
    target_include_directories(display_smoke PRIVATE "${CMAKE_CURRENT_SOURCE_DIR}")
    target_link_libraries(display_smoke PRIVATE Qt6::Quick Qt6::Test Qt6::Svg)
    target_compile_definitions(display_smoke PRIVATE
        CHECKPOINT_INDEX=6
        TEST_SOURCE_DIRECTORY="${CMAKE_CURRENT_SOURCE_DIR}"
        SCREENSHOT_DIRECTORY="${CMAKE_CURRENT_SOURCE_DIR}/screenshots"
    )
    add_test(NAME display_smoke COMMAND display_smoke)
    add_test(NAME clock_rollover COMMAND display_smoke --clock-rollover)
    set_tests_properties(clock_rollover PROPERTIES TIMEOUT 75)
endif()
