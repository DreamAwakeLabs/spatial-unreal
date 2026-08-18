// Copyright Dream Awake Labs. Licensed under Apache-2.0.

using UnrealBuildTool;

public class DreamAwakeSpatial : ModuleRules
{
    public DreamAwakeSpatial(ReadOnlyTargetRules Target) : base(Target)
    {
        PCHUsage = PCHUsageMode.UseExplicitOrSharedPCHs;

        PublicDependencyModuleNames.AddRange(new[]
        {
            "Core",
            "DreamAwakeRuntime"
        });

        PrivateDependencyModuleNames.AddRange(new[]
        {
            "CoreUObject",
            "Engine"
        });
    }
}
