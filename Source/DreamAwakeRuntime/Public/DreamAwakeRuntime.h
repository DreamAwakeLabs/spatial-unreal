// Copyright Dream Awake Labs. Licensed under Apache-2.0.

#pragma once

#include "Modules/ModuleManager.h"

/** Generic Unreal/DASP runtime module. Must remain independent of installation-specific systems. */
class FDreamAwakeRuntimeModule final : public IModuleInterface
{
public:
    virtual void StartupModule() override;
    virtual void ShutdownModule() override;
};
