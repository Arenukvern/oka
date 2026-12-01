/// Core contracts for oka: the typed build context, the composable pipeline
/// (`BuildStep`, `Artifact`, `Pipeline`), and the declarative `Oka`
/// composition root (ADR-0006).
///
/// This barrel is the public API of oka_core and is semver-covered. Platform
/// packages (such as `oka_android`) build on these contracts; projects compose
/// them without touching tool invocations.
///
/// ## The pipeline model
///
/// A build is an ordered list of [BuildStep]s. Each step declares what it
/// **provides** and what it **requires** as typed [Artifact]s. The runner
/// validates the whole chain *before any tool runs*, so a mis-wired pipeline
/// fails immediately with an actionable message:
///
/// ```dart
/// final pipeline = Pipeline([
///   AssembleFlutterStep(),   // provides Artifact<Directory>('flutter-assets')
///   StageLayoutStep(),       // requires 'flutter-assets', provides 'apk-path'
/// ]);
/// ```
///
/// ## Custom steps
///
/// Extend [BuildStep] to add project-specific behavior (post-processing the
/// APK, injecting assets, uploading artifacts):
///
/// ```dart
/// class CopyApkStep extends BuildStep {
///   static const apk = Artifact<String>('apk-path');
///
///   @override
///   String get name => 'copy-apk';
///
///   @override
///   Set<Artifact<Object>> get requires => {apk};
///
///   @override
///   Future<StepResult> run(BuildContext ctx, PipelineState state) async {
///     final apkPath = state[apk.id] as String;
///     await File(apkPath).copy('${ctx.projectPath}/app.apk');
///     return StepResult.success();
///   }
/// }
/// ```
///
/// ## Declarative composition
///
/// The entrypoint composes [Oka] with platform pipelines; [okaRun] performs
/// the boilerplate (arg parsing, config merging, directory layout, execution):
///
/// ```dart
/// Future<void> main(List<String> args) => okaRun(
///       args,
///       oka: const Oka(
///         pipelines: [
///           AndroidPipeline(
///             config: AndroidBuild(packageName: 'dev.example.app'),
///           ),
///         ],
///       ),
///     );
/// ```
///
/// See also:
///
/// * [BuildContext], the immutable configuration every step receives.
/// * [Oka] and [PlatformPipeline], the composition root contract.
/// * [okaRun], the runtime entrypoint for project hooks.
library;

export 'src/build_lease.dart';
export 'src/composition.dart';
export 'src/config/android_build.dart';
export 'src/config/android_config.dart';
export 'src/config/build_context.dart';
export 'src/config/dependency.dart';
export 'src/config/flutter_config.dart';
export 'src/config/maven_coordinate.dart';
export 'src/config/oka_config.dart';
export 'src/config/plugin_metadata.dart';
export 'src/config/release_verification_options.dart';
export 'src/credentials/credential_policy.dart';
export 'src/credentials/credential_ref.dart';
export 'src/credentials/repo_hygiene.dart';
export 'src/credentials/secret_audit.dart';
export 'src/delivery_verification.dart';
export 'src/directory_process_lock.dart';
export 'src/foreign_orphan_reap.dart';
export 'src/inode_lock.dart';
export 'src/leased_process_provider.dart';
export 'src/oka_run.dart';
export 'src/pipeline/pipeline.dart';
export 'src/pipeline_events.dart';
export 'src/process_bounded_run.dart';
export 'src/process_lease.dart';
export 'src/process_lease_registry.dart';
export 'src/process_liveness.dart';
export 'src/process_runner.dart';
export 'src/process_stop_policy.dart';
export 'src/process_surface.dart';
export 'src/process_teardown.dart';
export 'src/process_tree.dart';
export 'src/publish/conformance.dart';
export 'src/publish/publish_target.dart';
export 'src/publish/stage_aab_step.dart';
export 'src/session_state.dart';
export 'src/session_state_manager.dart';
export 'src/session_state_reconciler.dart';
export 'src/session_state_registry.dart';
export 'src/store/artifact_store.dart';
export 'src/store/cache_diagnostics.dart';
export 'src/store/cache_projects.dart';
export 'src/store/core_cache_diagnostics.dart';
export 'src/store/materialization.dart'
    if (dart.library.js_interop) 'src/store/materialization_stub.dart';
// The open store identity (ADR-0055/0056): the TYPE lives in oka_core;
// per-store key constants live in their store packages.
export 'src/store/storage_inventory.dart';
export 'src/store/store_binding.dart';
export 'src/store/store_key.dart';
export 'src/target_execution_scope.dart';
export 'src/targets/delivery_target.dart';
export 'src/targets/describe.dart';
export 'src/targets/target.dart';
export 'src/toolchain/toolchain.dart';
export 'src/variants/overlay.dart';
export 'src/variants/variant.dart';
