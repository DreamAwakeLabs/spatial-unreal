// Copyright Dream Awake Labs. Licensed under Apache-2.0.

#if WITH_DEV_AUTOMATION_TESTS

#include "Misc/AutomationTest.h"
#include "Modules/ModuleManager.h"

IMPLEMENT_SIMPLE_AUTOMATION_TEST(
    FDreamAwakeRuntimeModuleLoadsTest,
    "DreamAwake.Modules.RuntimeLoads",
    EAutomationTestFlags::EditorContext | EAutomationTestFlags::EngineFilter)

bool FDreamAwakeRuntimeModuleLoadsTest::RunTest(const FString& Parameters)
{
    (void)Parameters;
    TestTrue(
        TEXT("DreamAwakeRuntime is loaded"),
        FModuleManager::Get().IsModuleLoaded(TEXT("DreamAwakeRuntime")));
    return true;
}

#endif
