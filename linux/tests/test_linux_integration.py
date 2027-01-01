"""Static Linux packaging and routing checks.

The Flutter/GTK runner needs a Linux desktop session and the Flutter SDK for a
full build.  These tests keep the install contract and credential boundary
reviewable on every platform where the repository is checked out.
"""

from pathlib import Path
import unittest


ROOT = Path(__file__).resolve().parents[2]


class LinuxDesktopContractTests(unittest.TestCase):
    def test_desktop_file_routes_uri_to_cli_and_registers_scheme(self) -> None:
        desktop = (ROOT / "linux" / "com.osmium.desktop.desktop").read_text(encoding="utf-8")
        self.assertIn("Exec=osmium-remote %u", desktop)
        self.assertIn("MimeType=x-scheme-handler/osmium;", desktop)

    def test_runner_owns_gapplication_uri_lifecycle(self) -> None:
        runner = (ROOT / "linux" / "runner" / "my_application.cc").read_text(encoding="utf-8")
        self.assertIn("G_APPLICATION_HANDLES_COMMAND_LINE", runner)
        self.assertIn("G_APPLICATION_HANDLES_OPEN", runner)
        self.assertIn("my_application_command_line", runner)
        self.assertIn("my_application_open", runner)
        self.assertIn("QueueOsmiumDeepLink", runner)
        self.assertIn("scheme != nullptr", runner)
        self.assertNotIn('return g_ascii_strcasecmp(scheme, "osmium") == 0;', runner)

    def test_deep_link_channel_has_cold_start_and_stream_paths(self) -> None:
        plugin = (ROOT / "linux" / "runner" / "osmium_plugin.cc").read_text(encoding="utf-8")
        self.assertIn('"com.osmium.mac/deep_links"', plugin)
        self.assertIn("ListenForDeepLinks", plugin)
        self.assertIn('"getInitialDeepLink"', plugin)
        self.assertIn("pending_deep_links", plugin)


class LinuxBrokerContractTests(unittest.TestCase):
    def test_socket_is_per_user_and_cli_does_not_accept_secret_arguments(self) -> None:
        broker = (ROOT / "linux" / "runner" / "osmium_broker.cc").read_text(encoding="utf-8")
        cli = (ROOT / "linux" / "cli" / "osmium_remote.cc").read_text(encoding="utf-8")
        self.assertIn("chmod(socket_path_.c_str(), 0600)", broker)
        self.assertIn("g_credentials_get_unix_user", broker)
        self.assertIn("g_input_stream_read_async", broker)
        self.assertIn("g_socket_set_blocking(socket, FALSE)", broker)
        self.assertIn("kMaximumRequestBytes", broker)
        self.assertNotIn("g_data_input_stream_read_line", broker)
        self.assertIn("g_utf8_validate", broker)
        self.assertIn("ConstantTimeEquals", broker)
        self.assertIn("request_id", broker)
        self.assertIn('".auth"', broker)
        self.assertIn("std::weak_ptr<Lifetime>", broker)
        self.assertIn("ParseStrictEnvelope", broker)
        self.assertIn("ValidatePayloadSchema", broker)
        self.assertIn("StripJsonStringField", broker)
        self.assertIn('"accept_agreements"', broker)
        self.assertIn("agreements_flag", broker)
        self.assertIn("std::fill(client->request.begin()", broker)
        self.assertIn("osmium-remote/osmium-remote.sock", broker)
        self.assertIn("30 * G_TIME_SPAN_SECOND", broker)
        self.assertIn("SecureClearString", broker)
        self.assertIn("g_object_unref(connection)", broker)
        self.assertIn("in_flight_requests_.erase(*request_id)", broker)
        self.assertIn('*command == "account.login-ticket"', broker)
        self.assertIn("if (!flutter_channel_ || !flutter_ready_)", broker)
        self.assertIn("auto flutter_payload = StripJsonStringField", broker)
        self.assertNotIn("const auto flutter_payload", broker)
        self.assertIn("g_autoptr(FlMethodResponse)", broker)
        self.assertIn("fl_method_response_get_result", broker)
        self.assertIn("g_socket_client_set_timeout(client, 1)", broker)
        self.assertIn("~ReadState()", broker)
        self.assertIn('"--key-stdin"', cli)
        self.assertIn('"--code-stdin"', cli)
        self.assertIn('"--email-code-stdin"', cli)
        self.assertIn('"--ticket-stdin"', cli)
        self.assertIn("account.login-ticket", cli)
        self.assertIn('"--accept-agreements"', cli)
        self.assertIn("ReadAuthToken", cli)
        self.assertIn("O_NONBLOCK", cli)
        self.assertIn("RequestId", cli)
        self.assertIn("kMaximumSecretBytes", cli)
        self.assertIn("SecureClear(&key)", cli)
        self.assertIn("SecureClear(&code)", cli)
        self.assertIn("SecureClear(&framed)", cli)
        self.assertIn('readlink("/proc/self/exe"', cli)
        self.assertIn("RemoveStaleSocket", cli)
        self.assertIn("unlink(path.c_str())", cli)
        self.assertNotIn('slash == std::string::npos ? "."', cli)
        self.assertNotIn("std::getline(std::cin", cli)
        self.assertNotIn('execl(executable->c_str(), executable->c_str(), uri', cli)

    def test_uri_whitelist_is_strict_and_duplicate_delivery_is_suppressed(self) -> None:
        plugin = (ROOT / "linux" / "runner" / "osmium_plugin.cc").read_text(encoding="utf-8")
        self.assertIn('"qr-login"', plugin)
        self.assertIn('"login"', plugin)
        self.assertIn('"ticket"', plugin)
        self.assertIn('"state"', plugin)
        self.assertIn("params.size() == 2", plugin)
        self.assertIn("IsApprovedLoginValue", plugin)
        self.assertIn("deep-links.seen", plugin)
        self.assertIn("NormalizeDeepLink", plugin)
        self.assertIn("g_get_real_time()", plugin)
        self.assertNotIn("const auto now = g_get_monotonic_time()", plugin)
        self.assertIn("256 * 1024", plugin)
        self.assertIn("rewrite", plugin)
        self.assertIn('params.size() != 9', plugin)
        self.assertIn("consumed_deep_links", plugin)
        self.assertIn('const auto* path = g_uri_get_path(parsed.get());', plugin)
        self.assertIn("consumed_deep_links.erase(oldest)", plugin)
        self.assertIn("std::strlen(uri) > 2048", plugin)

    def test_package_installs_cli_and_refreshes_desktop_databases(self) -> None:
        script = (ROOT / "linux" / "package-deb.sh").read_text(encoding="utf-8")
        self.assertIn('bundle/osmium-remote', script)
        self.assertIn("update-desktop-database", script)
        self.assertIn("update-mime-database", script)
        self.assertIn("DEBIAN/postinst", script)


if __name__ == "__main__":
    unittest.main()
