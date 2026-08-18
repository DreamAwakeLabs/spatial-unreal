// Copyright Dream Awake Labs. Licensed under Apache-2.0.

#pragma once

#include "Modules/ModuleManager.h"

/** Physical/spatial installation features layered on the generic DreamAwakeRuntime module. */
class FDreamAwakeSpatialModule final : public IModuleInterface
{
public:
    virtual void StartupModule() override;
    virtual void ShutdownModule() override;
};
