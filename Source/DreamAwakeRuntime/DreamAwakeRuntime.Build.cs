// Copyright Dream Awake Labs. Licensed under Apache-2.0.

using UnrealBuildTool;

public class DreamAwakeRuntime : ModuleRules
{
    public DreamAwakeRuntime(ReadOnlyTargetRules Target) : base(Target)
    {
        PCHUsage = PCHUsageMode.UseExplicitOrSharedPCHs;

        PublicDependencyModuleNames.AddRange(new[]
        {
            "Core"
        });

        PrivateDependencyModuleNames.AddRange(new[]
        {
            "CoreUObject",
            "Engine",
            "Json",
            "JsonUtilities",
            "WebSockets"
        });
    }
}
