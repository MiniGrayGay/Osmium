"""Cross-platform checks for the macOS URL, CLI, and package contract.

These checks intentionally inspect source and package metadata, so they run on
the Windows checkout as part of review. The signed-app and URL dispatch checks
still need a macOS runner.
"""

from __future__ import annotations

import plistlib
import unittest
from pathlib import Path


ROOT = Path(__file__).resolve().parents[3]
INFO_PLIST = ROOT / "macos" / "Runner" / "Info.plist"
APP_DELEGATE = ROOT / "macos" / "Runner" / "AppDelegate.swift"
DEEP_LINK_ROUTER = ROOT / "macos" / "Runner" / "OsmiumDeepLinkRouter.swift"
NATIVE_PLUGIN = ROOT / "macos" / "Runner" / "OsmiumNativePlugin.swift"
MAC_SHELL = ROOT / "lib" / "ui" / "shell" / "mac_shell.dart"
SECURE_STORAGE = ROOT / "lib" / "services" / "storage" / "secure_storage_service.dart"
CLI = ROOT / "macos" / "CLI" / "OsmiumCLI.swift"
CLI_ENTITLEMENTS = ROOT / "macos" / "Runner" / "CLI.entitlements"
PROJECT = ROOT / "macos" / "Runner.xcodeproj" / "project.pbxproj"
PKG = ROOT / "macos" / "packaging" / "build_pkg.sh"
POSTINSTALL = ROOT / "macos" / "packaging" / "scripts" / "postinstall"
PREINSTALL = ROOT / "macos" / "packaging" / "scripts" / "preinstall"
REPAIR_PLIST = ROOT / "macos" / "packaging" / "com.osmium.osmiumMac.snapshot-repair.plist"
REPAIR_SCRIPT = ROOT / "macos" / "packaging" / "scripts" / "repair-unattended-host"
WORKFLOW = ROOT.parent / ".github" / "workflows" / "Build Mac.yml"


class MacOSPackagingContractTests(unittest.TestCase):
    def test_osmium_url_schema_is_registered(self) -> None:
        with INFO_PLIST.open("rb") as stream:
            plist = plistlib.load(stream)
        registrations = plist["CFBundleURLTypes"]
        self.assertTrue(
            any(
                entry.get("CFBundleURLName") == "com.osmium.osmiumMac"
                and "osmium" in entry.get("CFBundleURLSchemes", [])
                for entry in registrations
            )
        )
        self.assertFalse(plist["FlutterDeepLinkingEnabled"])

    def test_cold_and_running_deep_links_share_router(self) -> None:
        delegate = APP_DELEGATE.read_text(encoding="utf-8")
        router = DEEP_LINK_ROUTER.read_text(encoding="utf-8")
        plugin = NATIVE_PLUGIN.read_text(encoding="utf-8")
        self.assertIn("override func application(_ application: NSApplication, open urls: [URL])", delegate)
        self.assertNotIn("open urls: [URL]) -> Bool", delegate)
        self.assertIn("super.application(application, open: urls)", delegate)
        self.assertIn("OsmiumDeepLinkRouter.shared.receive(url)", delegate)
        self.assertIn("takeInitial()", plugin)
        self.assertIn('com.osmium.mac/deep_links', plugin)
        self.assertIn("pending", router)
        self.assertIn("maxPendingLinks = 16", router)
        self.assertIn("pending.removeFirst", router)
        self.assertIn("addSink", router)
        self.assertIn("osmium", router)

    def test_cli_contract_is_redacted_and_uses_flutter_keychain_key(self) -> None:
        cli = CLI.read_text(encoding="utf-8")
        secure_storage = SECURE_STORAGE.read_text(encoding="utf-8")
        for token in (
            "account", "login-key", "whoami", "--key-stdin", "--code-stdin",
            "--code", "--email-code", "--email-code-stdin", "--accept-agreements",
            "--json", "agreements_required", "two_factor_required", "forbidden",
        ):
            self.assertIn(token, cli)
        self.assertIn('osmium_account_session_v1', cli)
        self.assertIn('flutter_secure_storage_service', cli)
        self.assertIn('AccountVault', cli)
        self.assertIn("kSecUseDataProtectionKeychain", cli)
        self.assertNotIn("kSecAttrAccessible", cli)
        self.assertIn("redactEmail", cli)
        self.assertIn("agreementConsent()", cli)
        self.assertIn('X-Osmium-Terms', cli)
        self.assertIn('X-Osmium-Privacy', cli)
        self.assertIn('documents["cross-border"]', cli)
        self.assertIn('factor": "email"', cli)
        self.assertIn('login/2fa/email/send-code', cli)
        self.assertIn('replay_detected', cli)
        self.assertIn('guard arguments.contains("--key-stdin") else', cli)
        self.assertNotIn('requires --key-stdin and --code-stdin', cli)
        self.assertNotIn("optionValue", cli)
        self.assertNotIn("--code TOTP", cli)
        self.assertNotIn("readLine()", cli)
        self.assertIn("willPerformHTTPRedirection", cli)
        self.assertIn("completionHandler(nil)", cli)
        self.assertIn("SecRandomCopyBytes(kSecRandomDefault, bytes.count, &bytes) == errSecSuccess", cli)
        self.assertIn("deviceSecretKey", cli)
        self.assertIn("FlutterKeychain.readString", cli)
        self.assertIn('defaults.removeObject(forKey: "osmium_device_secret")', cli)
        self.assertIn("unsupported argument:", cli)
        self.assertNotRegex(cli, r'print\([^\n]*(stoken|ltoken)')
        self.assertIn("accountName: keychainService", secure_storage)
        self.assertIn("groupId: null", secure_storage)
        self.assertIn("useDataProtectionKeyChain: false", secure_storage)

    def test_dart_consumer_handles_stream_and_cold_start(self) -> None:
        shell = MAC_SHELL.read_text(encoding="utf-8")
        self.assertIn("platform.deepLinks.listen", shell)
        self.assertIn("getInitialDeepLink", shell)
        self.assertIn("QrParsedRequest.tryParseExternalDeepLink", shell)
        self.assertIn("QrLoginConfirmSheet(request: request)", shell)
        self.assertIn("showMacosSheet<bool>", shell)
        self.assertIn("_appInitialization ??= app.initialize()", shell)
        self.assertIn("_ensureAppInitialized(app)", shell)
        self.assertIn("_pendingQrRequest", shell)
        self.assertIn("_presentQrRequest", shell)
        self.assertIn("ShellDestination.account", shell)
        self.assertIn("LoginTicket.tryParse", shell)
        self.assertIn("loadPendingLoginTickets", shell)
        self.assertIn("_pendingDeepLinks", shell)
        self.assertIn("_restorePendingLoginTickets", shell)
        self.assertIn("LoginTicketConfirmSheet(ticket: ticket)", shell)
        self.assertIn("removePendingLoginTicket", shell)
        self.assertNotIn("_retryPendingLoginTicket", shell)

        qr_sheet = (ROOT / "lib" / "ui" / "account" / "auth" / "qr_login_confirm_sheet.dart").read_text(encoding="utf-8")
        self.assertIn("registerMobileQrLogin", qr_sheet)
        self.assertIn("requestQrVerifyChallenge", qr_sheet)
        self.assertIn("confirmMobileQrLogin", qr_sheet)
        self.assertIn("qrConfirmCooldown", qr_sheet)
        self.assertIn("bool _submitting = false;", qr_sheet)
        self.assertIn("!_resolvedOnServer && !_submitting", qr_sheet)

    def test_cli_helper_entitlements_allow_network_and_match_app_keychain_group(self) -> None:
        with CLI_ENTITLEMENTS.open("rb") as stream:
            entitlements = plistlib.load(stream)
        self.assertTrue(entitlements["com.apple.security.app-sandbox"])
        self.assertTrue(entitlements["com.apple.security.network.client"])
        self.assertNotIn("com.apple.security.inherit", entitlements)
        workflow = WORKFLOW.read_text(encoding="utf-8")
        self.assertNotIn("--identifier com.osmium.osmiumMac.cli --entitlements macos/Runner/CLI.entitlements --sign -", workflow)
        self.assertIn('appstore_cli_entitlements="$RUNNER_TEMP/cli-appstore.entitlements"', workflow)
        self.assertIn('cp macos/Runner/CLI.entitlements "$appstore_cli_entitlements"', workflow)
        self.assertIn("com.apple.security.keychain-access-groups:0 string $app_id", workflow)
        self.assertIn('--entitlements "$appstore_cli_entitlements"', workflow)
        self.assertIn("$(basename \"$p\")\" = \"ClipboardFileProvider.appex\"", workflow)
        self.assertNotIn('$p" = "$appstore_app/Contents/PlugIns/ClipboardFileProvider.appex"', workflow)

    def test_cli_target_has_stable_code_sign_identifier(self) -> None:
        project = PROJECT.read_text(encoding="utf-8")
        start = project.index('8A0C1A0A6A4B4D3A9E1A0008 /* Debug */')
        end = project.index('/* End XCBuildConfiguration section */', start)
        cli_configs = project[start:end]
        self.assertEqual(cli_configs.count("MACOSX_DEPLOYMENT_TARGET = 13.0;"), 3)
        self.assertEqual(cli_configs.count("PRODUCT_BUNDLE_IDENTIFIER = com.osmium.osmiumMac.cli;"), 3)
        self.assertEqual(cli_configs.count('OTHER_CODE_SIGN_FLAGS = "-i com.osmium.osmiumMac.cli";'), 3)
        self.assertNotIn("CODE_SIGNING_ALLOWED = NO;", cli_configs)
        self.assertIn("8A0C1A0A6A4B4D3A9E1A000D /* Embed CLI */", project)
        self.assertIn("8A0C1A0A6A4B4D3A9E1A000F /* PBXTargetDependency */", project)
        self.assertIn("remoteInfo = OsmiumCLI;", project)
        self.assertIn("8A0C1A0A6A4B4D3A9E1A000C /* osmium-cli in Embed CLI */", project)
        self.assertIn("CodeSignOnCopy", project)

    def test_pkg_contains_cli_and_path_launcher(self) -> None:
        pkg = PKG.read_text(encoding="utf-8")
        self.assertIn("OSMIUM_CLI_PATH", pkg)
        self.assertIn("Contents/MacOS/osmium-cli", pkg)
        self.assertIn("usr/local/bin/osmium-cli", pkg)
        self.assertIn("Library/LaunchDaemons/com.osmium.osmiumMac.snapshot-repair.plist", pkg)
        self.assertIn("Library/PrivilegedHelperTools/osmium-repair-unattended-host", pkg)
        self.assertNotIn("usr/local/libexec/osmium-repair-unattended-host", pkg)
        self.assertIn("pkgutil --payload-files", pkg)

    def test_first_aqua_login_repairs_snapshot_permissions(self) -> None:
        postinstall = POSTINSTALL.read_text(encoding="utf-8")
        preinstall = PREINSTALL.read_text(encoding="utf-8")
        repair_plist = REPAIR_PLIST.read_text(encoding="utf-8")
        repair_script = REPAIR_SCRIPT.read_text(encoding="utf-8")
        self.assertIn("snapshot-repair", postinstall)
        self.assertIn("launchctl bootstrap system", postinstall)
        self.assertIn("unable to bootstrap", postinstall)
        self.assertIn("launchctl print", postinstall)
        self.assertIn("launchctl bootout \"system/${REPAIR_LABEL}\"", preinstall)
        self.assertIn("StartInterval", repair_plist)
        self.assertIn("Library/PrivilegedHelperTools/osmium-repair-unattended-host", repair_plist)
        self.assertNotIn("/usr/local/libexec", repair_plist)
        self.assertIn("stat -f '%Su' /dev/console", repair_script)
        self.assertIn('chown -h "$CONSOLE_UID:$CONSOLE_GID" "$SUPPORT_DIR"', repair_script)
        self.assertIn("mkdir -m 700", repair_script)
        self.assertIn('[ ! -L "$SNAPSHOT_FILE" ]', repair_script)
        self.assertIn("chown -h", repair_script)
        self.assertIn('/bin/ls -A "$SUPPORT_DIR"', repair_script)
        self.assertIn("stat -f '%u'", repair_script)
        for script in (repair_script, postinstall):
            self.assertNotRegex(script, r'(?:chown|chmod)[^\n]*"\$SNAPSHOT_FILE"')
        self.assertNotIn("chown \"$CONSOLE_UID:$CONSOLE_GID\" \"$SNAPSHOT_FILE\"", repair_script)
        self.assertIn('HELPER_DIR="/Library/PrivilegedHelperTools"', postinstall)
        self.assertIn("osmium-repair-unattended-host", postinstall)
        self.assertIn('rm -f "$LEGACY_REPAIR_SCRIPT"', postinstall)

        native = (ROOT / "macos" / "Runner" / "OsmiumNativePlugin.swift").read_text(encoding="utf-8")
        self.assertIn("systemServiceSnapshotRepairLabel", native)
        self.assertIn("bootout system/\\(systemServiceSnapshotRepairLabel)", native)
        self.assertIn("systemServiceSnapshotRepairScriptPath", native)
        self.assertIn("/Library/PrivilegedHelperTools/osmium-repair-unattended-host", native)

    def test_workflow_builds_cli_before_signing_dmg_and_pkg(self) -> None:
        workflow = WORKFLOW.read_text(encoding="utf-8")
        self.assertIn("Verify embedded macOS CLI", workflow)
        self.assertNotIn("-target OsmiumCLI", workflow)
        self.assertIn('test -x "$app/Contents/MacOS/osmium-cli"', workflow)
        self.assertIn('lipo "$app/Contents/MacOS/osmium-cli" -verify_arch arm64 x86_64', workflow)
        self.assertIn('codesign --force --identifier com.osmium.osmiumMac.cli --options runtime --timestamp --sign "$identity" "$target_app/Contents/MacOS/osmium-cli"', workflow)
        self.assertIn("bash macos/packaging/build_pkg.sh", workflow)
        self.assertIn('packages+=("${package}-Direct.pkg")', workflow)
        self.assertIn("MACOS_DEVELOPER_ID_INSTALLER_CERT_P12", workflow)
        self.assertIn("MACOS_DEVELOPER_ID_INSTALLER_SIGNING_IDENTITY", workflow)
        self.assertIn("Direct PKG notarization failed", workflow)
        self.assertIn('spctl -a -vvv -t install --context context:primary-signature "$direct_pkg"', workflow)
        self.assertIn('xcrun notarytool submit "$dmg_path"', workflow)
        self.assertIn("codesign --verify --deep --strict", workflow)


if __name__ == "__main__":
    unittest.main()
