// Copyright Dream Awake Labs. Licensed under Apache-2.0.

#if WITH_DEV_AUTOMATION_TESTS

#include "Misc/AutomationTest.h"
#include "Modules/ModuleManager.h"

IMPLEMENT_SIMPLE_AUTOMATION_TEST(
    FDreamAwakeSpatialModuleLoadsTest,
    "DreamAwake.Modules.SpatialLoadsAfterRuntime",
    EAutomationTestFlags::EditorContext | EAutomationTestFlags::EngineFilter)

bool FDreamAwakeSpatialModuleLoadsTest::RunTest(const FString& Parameters)
{
    (void)Parameters;
    TestTrue(
        TEXT("DreamAwakeRuntime is loaded"),
        FModuleManager::Get().IsModuleLoaded(TEXT("DreamAwakeRuntime")));
    TestTrue(
        TEXT("DreamAwakeSpatial is loaded"),
        FModuleManager::Get().IsModuleLoaded(TEXT("DreamAwakeSpatial")));
    return true;
}

#endif
