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
# SIMPLICITY_STUDIO_METADATA=eJy1VW1v2jAQ/itRPk7MDqHt1ohSTUBXtjIQhEpTXUXGMeAtiSPH6YsQ/33nvEG7ruomTULGvjefn3vusrWns8mXYd8PZpOJb3v2ltiz4dUnf3Q9DA5VxPaITeyd3Wo85pPFrD+cg1P3/CGOrDuuMiGTM2K3kUNsiydMhiJZg2DhX7z/SOzzHkm6qZI/ONMW/Kdc6cc5g3+wqeTEBiPL6q5kFHJlJTQ2SpprueZJpTRqEfFauaZaB+ESMbg0VwIkRuvhjYw5pkpLJfIMX0oW+DTFl1/bwTcaH2H/Mvjsj308LS/GfZq7OJEh7wRxmp84xw6ursUHN+DXMtj89ww2dQZdXCJUHphMVmKdK6qhAnVWA76ieQSIWhFd8uiJZCmpCvsyTsFjKSKhH0HNZIwyAcYZKvQokQn3HOQU9UzhIc89YpYjqmLEV6rjonjttsut2VHHdVZtxz0ScccFfy1lxDZUJM+DgC4Lf76SDGhRpimDVcDecx33GJ2gDgpOP5w47eP2qbNnRsgzpkRqgOh18eGphO0JVIaQuGIe7IHd89F4ejXqj/zvwdxfDEaTYDwZLK4Knt9AdyxzEWmRDB9YlENw6Iub2xaxFY/lHQ/huKJRxluN4VzmipV2DY0P+dT6XQo1NiFjGeYRLxqvbhpvPC6EFvRbknmV9IwQYm+0Tj2M7+/va9QAQJxlNbkQZ1JxY2lVmRVuWuWlUITFOWeovBdlXOcpoinAHiyh8AY1hNaMFeZpGD/x75ECXZEALGYKZEAXrbkqb0HvzIqNUQN3/ZZegUGVE7zWRNzdvliJ6WDcjBtCng8ckLw4csh+6IBJ1RtveaeJ+MqUgrhgAL9qVu2DH0yrxqg2hbmwNzzgAQibupSoGhFE4cBUHjZC/NaYm3+LuZ8re1FR1ZBPqd7AsRxwmc5DIb26mrh5cxnsoKvIH/oKviPT4cwfFa21NWMAmL41RMkotNJcS/bzmipBlxH0DzFqWLY7s+4K0jTj7K8czTcMqil4eAHAZaavb+3dL3kSZMA==END_SIMPLICITY_STUDIO_METADATA
# END OF METADATA