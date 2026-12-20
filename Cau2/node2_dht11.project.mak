####################################################################
# Automatically-generated file. Do not edit!                       #
# Makefile Version 16                                              #
####################################################################

BASE_SDK_PATH = /home/artorius/SimplicityStudio/SDKs/simplicity_sdk
BASE_PKG_PATH = /home/artorius/.silabs/slt/installs
UNAME:=$(shell $(POSIX_TOOL_PATH)uname -s | $(POSIX_TOOL_PATH)sed -e 's/^\(CYGWIN\).*/\1/' | $(POSIX_TOOL_PATH)sed -e 's/^\(MINGW\).*/\1/')
ifeq ($(UNAME),MINGW)
# Translate "C:/super" into "/C/super" for MinGW make.
SDK_PATH := /$(shell $(POSIX_TOOL_PATH)echo $(BASE_SDK_PATH) | sed s/://)
PKG_PATH := /$(shell $(POSIX_TOOL_PATH)echo $(BASE_PKG_PATH) | sed s/://)
endif
SDK_PATH ?= $(BASE_SDK_PATH)
PKG_PATH ?= $(BASE_PKG_PATH)
COPIED_SDK_PATH ?= 

# This uses the explicit build rules below
PROJECT_SOURCE_FILES =

C_SOURCE_FILES   += $(filter %.c, $(PROJECT_SOURCE_FILES))
CXX_SOURCE_FILES += $(filter %.cpp, $(PROJECT_SOURCE_FILES))
CXX_SOURCE_FILES += $(filter %.cc, $(PROJECT_SOURCE_FILES))
ASM_SOURCE_FILES += $(filter %.s, $(PROJECT_SOURCE_FILES))
ASM_SOURCE_FILES += $(filter %.S, $(PROJECT_SOURCE_FILES))
LIB_FILES        += $(filter %.a, $(PROJECT_SOURCE_FILES))

C_DEFS += \

ASM_DEFS += \

INCLUDES += \
 -Iautogen

GROUP_START =-Wl,--start-group
GROUP_END =-Wl,--end-group

PROJECT_LIBS = \

LIBS += $(GROUP_START) $(PROJECT_LIBS) $(GROUP_END)

LIB_FILES += $(filter %.a, $(PROJECT_LIBS))

C_FLAGS += \

CXX_FLAGS += \

ASM_FLAGS += \

LD_FLAGS += \


####################################################################
# Pre/Post Build Rules                                             #
####################################################################
pre-build:
	# No pre-build defined

post-build: $(OUTPUT_DIR)/$(PROJECTNAME).out
	# No post-build defined

####################################################################
# SDK Build Rules                                                  #
####################################################################
$(OUTPUT_DIR)/project/autogen/gatt_db.o: autogen/gatt_db.c
	@$(POSIX_TOOL_PATH)echo 'Building autogen/gatt_db.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ autogen/gatt_db.c
CDEPS += $(OUTPUT_DIR)/project/autogen/gatt_db.d
OBJS += $(OUTPUT_DIR)/project/autogen/gatt_db.o

# Automatically-generated Simplicity Studio Metadata
# Please do not edit or delete these lines!
# SIMPLICITY_STUDIO_METADATA=eJy1Vetu2jAUfpUoPydmJ+lla0SpJkpXtjIQhEpTXUXGMeAtiSPH6UWId99xbtCuq7pJk5Cxz9X+zndONvZkOv4y6AfhdDwObN/eEHs6uPoUDK8H4b6K2D6xib21O63HbDyf9gczcOqePSSxdcdVLmR6SmwXOcS2eMpkJNIVCObBxfuPxD7rkbSbKfmDM23Bf8aVfpwx+AebWk5sMLKs7lLGEVdWShOjpIWWK57WSqMWMW+UK6p1GC0Qg6SFEiAxWh+vZcIxVVoqUeT4UrIwoBm+/OqG32hyiIPL8HMwCvCkSoz7tPBwKiPuhdFauy6uk+K9+Pi1/Ov/nH/d5O/iCp3qwGS6FKtCUQ3oN3c650taxICmFdMFj59IFpKqqC+TDDwWIhb6EdRMJigXYJyjUo9SmXLfQU5Zywye8dwjYQWiKkF8qQ48lKw8t9qaHXU8Z+k63qFIDjzw11LGbE1F+jwI6PLo5yuXAS3KNWWwCtj7nuMdoWN0gMKTD8eOe+SeODtWRDxnSmQGiF4X758q2J5AZciIa9bBHpg9G44mV8P+MPgezoL5+XAcjsbn86uS4zfQGYtCxFqkgwcWFxAceuLmtkNsxRN5xyM4Lmmc805rOJOFYpVdS+F9NnV+l0KNTchERkXMy6ZrGsYfjUqhBb2W5n4tPSWE2GutMx/j+/v7BjUAEOd5Qy3EmVTcWFr1zUo3rYpKKKLyXDBU5UU510WGaAawhwsovEENoRVjpXkWJU/8e6REV6QAi5kAOdBFa66qLOidWbExauFu3tIrMajvBK81Ebe3L1Zicj5qRw0hz4cNSF4cN2Q3cMCk7o23vNNEfGVCQVwwgF89p3bB9yZVa9SYwlTYGe7xAIRtXSpUjQiicGAqj1ohfmvM9b/F3M2VnaisasQnVK/hWI23XBeRkH5TTdy+uQq211XkD30F35DJYBoMy9bamDEATN8YouQUWmmmJft5TZWgixj6hxg1LJutWbcladpx9leO5vsF1RQ8ugDgctPXt/b2FzB3Y8g==END_SIMPLICITY_STUDIO_METADATA
# END OF METADATA