"""Cross-platform checks for the macOS URL, CLI, and package contract.

These checks intentionally inspect source and package metadata, so they run on
the Windows checkout as part of review. The signed-app and URL dispatch checks
still need a macOS runner.
"""

from __future__ import annotations

import plistlib
import re
import unittest
from pathlib import Path


ROOT = Path(__file__).resolve().parents[3]
INFO_PLIST = ROOT / "macos" / "Runner" / "Info.plist"
APP_DELEGATE = ROOT / "macos" / "Runner" / "AppDelegate.swift"
DEEP_LINK_ROUTER = ROOT / "macos" / "Runner" / "OsmiumDeepLinkRouter.swift"
NATIVE_PLUGIN = ROOT / "macos" / "Runner" / "OsmiumNativePlugin.swift"
CLI = ROOT / "macos" / "CLI" / "OsmiumCLI.swift"
PKG = ROOT / "macos" / "packaging" / "build_pkg.sh"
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
        self.assertIn("application(_ application: NSApplication, open urls: [URL])", delegate)
        self.assertIn("OsmiumDeepLinkRouter.shared.receive(url)", delegate)
        self.assertIn("takeInitial()", plugin)
        self.assertIn('com.osmium.mac/deep_links', plugin)
        self.assertIn("pending", router)
        self.assertIn("addSink", router)
        self.assertIn("osmium", router)

    def test_cli_contract_is_redacted_and_uses_flutter_keychain_key(self) -> None:
        cli = CLI.read_text(encoding="utf-8")
        for token in ("account", "login-key", "whoami", "--key-stdin", "--code-stdin", "--json"):
            self.assertIn(token, cli)
        self.assertIn('osmium_account_session_v1', cli)
        self.assertIn('flutter_secure_storage_service', cli)
        self.assertIn('AccountVault', cli)
        self.assertIn("kSecUseDataProtectionKeychain", cli)
        self.assertIn("redactEmail", cli)
        self.assertNotRegex(cli, r'print\([^\n]*(stoken|ltoken)')

    def test_pkg_contains_cli_and_path_launcher(self) -> None:
        pkg = PKG.read_text(encoding="utf-8")
        self.assertIn("OSMIUM_CLI_PATH", pkg)
        self.assertIn("Contents/MacOS/osmium-cli", pkg)
        self.assertIn("usr/local/bin/osmium-cli", pkg)
        self.assertIn("pkgutil --payload-files", pkg)

    def test_workflow_builds_cli_before_signing_dmg_and_pkg(self) -> None:
        workflow = WORKFLOW.read_text(encoding="utf-8")
        self.assertIn("Build and embed macOS CLI", workflow)
        self.assertIn("-target OsmiumCLI", workflow)
        self.assertIn('test -x "$app/Contents/MacOS/osmium-cli"', workflow)
        self.assertIn('lipo "$app/Contents/MacOS/osmium-cli" -verify_arch arm64 x86_64', workflow)
        self.assertIn('codesign --force --options runtime --timestamp --sign "$identity" "$target_app/Contents/MacOS/osmium-cli"', workflow)
        self.assertIn("codesign --verify --deep --strict", workflow)


if __name__ == "__main__":
    unittest.main()
