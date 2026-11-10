# Define minimal required version of CMake.
cmake_minimum_required(VERSION "3.25")

# Project definition
project(
	f2d_segment_lcd
	VERSION 1.0
	LANGUAGES C CXX ASM
)

# Include the definition of the SLC-generated target,
# which contains the content of the SLC project
include(f2d_segment_lcd.cmake)

add_executable(f2d_segment_lcd
    # Add additional sources here
)

target_include_directories(f2d_segment_lcd PUBLIC
    # Add additional include paths here
)

target_compile_definitions(f2d_segment_lcd PUBLIC
    # Add additional macros here
)

target_compile_options(f2d_segment_lcd PUBLIC
    # Set additional compiler flags here
)

target_link_options(f2d_segment_lcd PUBLIC
    # Set additional linker flags here
)

# Link with the content defined in the SLC project
target_link_libraries(f2d_segment_lcd PRIVATE
    slc
)

# Include managed project content if available
include(f2d_segment_lcd_project.cmake OPTIONAL RESULT_VARIABLE managed_project)
if(managed_project)
    message(STATUS "Using managed project content from ${managed_project}")
endif()

# Force the gcc linker command
set_target_properties(f2d_segment_lcd PROPERTIES LINKER_LANGUAGE C)

# Create .bin, .hex and .s37 artifacts after building the project
add_custom_command(TARGET f2d_segment_lcd
    POST_BUILD
    COMMAND ${CMAKE_OBJCOPY} ${OBJCOPY_SREC_CMD} "$<TARGET_FILE:f2d_segment_lcd>" "$<TARGET_FILE_DIR:f2d_segment_lcd>/$<TARGET_FILE_BASE_NAME:f2d_segment_lcd>.s37"
    COMMAND ${CMAKE_OBJCOPY} ${OBJCOPY_IHEX_CMD} "$<TARGET_FILE:f2d_segment_lcd>" "$<TARGET_FILE_DIR:f2d_segment_lcd>/$<TARGET_FILE_BASE_NAME:f2d_segment_lcd>.hex"
    COMMAND ${CMAKE_OBJCOPY} ${OBJCOPY_BIN_CMD}  "$<TARGET_FILE:f2d_segment_lcd>" "$<TARGET_FILE_DIR:f2d_segment_lcd>/$<TARGET_FILE_BASE_NAME:f2d_segment_lcd>.bin" 
)

# Run post-build pipeline to perform additional post-processing
if(post_build_command)
add_custom_command(TARGET f2d_segment_lcd
    POST_BUILD
    WORKING_DIRECTORY ${CMAKE_CURRENT_LIST_DIR}/..
    COMMAND ${post_build_command}
)
endif()
