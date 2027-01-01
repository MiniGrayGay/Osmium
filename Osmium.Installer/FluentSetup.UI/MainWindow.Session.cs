using Microsoft.UI.Xaml;
using Microsoft.Win32.SafeHandles;
using System.IO.Pipes;
using System.Runtime.InteropServices;
using System.Text;
using static Osmium.App.Services.LocalizationService;

namespace FluentSetupUI;

public sealed partial class MainWindow
{
    private readonly bool _removing;
    private NamedPipeServerStream _pipe = null!;
    private bool _running;
    private bool _finished;
    private bool _closed;

    [DllImport("kernel32.dll")]
    private static extern bool GetNamedPipeClientProcessId(SafePipeHandle pipe, out uint pid);

    private void OnCancel(object sender, RoutedEventArgs args) => Close();

    private void SendSelection(string value)
    {
        try
        {
            if (_pipe.IsConnected) _pipe.Write(Encoding.Unicode.GetBytes(value));
            else if (!_closed) Finish("failed");
        }
        catch (IOException)
        {
            if (!_closed) Finish("failed");
        }
    }

    private async Task ConnectAsync(string name, uint parentPid)
    {
        try
        {
            _pipe = new NamedPipeServerStream(name, PipeDirection.InOut, 1, PipeTransmissionMode.Message,
                PipeOptions.Asynchronous | PipeOptions.CurrentUserOnly, 4096, 4096);
            using var timer = new CancellationTokenSource(TimeSpan.FromSeconds(20));
            await _pipe.WaitForConnectionAsync(timer.Token);
            if (!GetNamedPipeClientProcessId(_pipe.SafePipeHandle, out uint pid) || pid != parentPid)
            {
                _pipe.Dispose();
                Close();
                return;
            }
            PrimaryButton.IsEnabled = true;
            byte[] buffer = new byte[256];
            while (!_closed && !_finished)
            {
                int size = await _pipe.ReadAsync(buffer);
                if (size == 0 || size % 2 != 0 || !_pipe.IsMessageComplete) break;
                ShowStage(Encoding.Unicode.GetString(buffer, 0, size));
            }
        }
        catch (Exception ex) when (ex is IOException or OperationCanceledException or ObjectDisposedException or UnauthorizedAccessException)
        {
        }
        if (_closed || _finished) return;
        if (_running) Finish("failed");
        else Close();
    }

    private void ShowStage(string message)
    {
        if (!_running) return;
        if (message.StartsWith("copy:", StringComparison.Ordinal) && int.TryParse(message.AsSpan(5), out int percent))
        {
            Progress.IsIndeterminate = false;
            Progress.Value = Math.Clamp(percent, 0, 100);
            Percentage.Text = $"{Progress.Value}%";
            StatusText.Text = GetString("Copying");
            return;
        }
        string? key = message switch
        {
            "prepare" => "Preparing",
            "webview" => "WebView",
            "backup" => "Backup",
            "service" => "Service",
            "drivers" => "Drivers",
            "rollback" => "RollingBack",
            "unregister" => "Unregister",
            "remove" => "RemovingFiles",
            _ => null
        };
        if (key == null)
        {
            Finish(message);
            return;
        }
        Progress.IsIndeterminate = true;
        Percentage.Text = "";
        StatusText.Text = GetString(key);
    }

    private void Finish(string result)
    {
        _finished = true;
        _running = false;
        bool success = result is "done" or "restart" or "webviewWarning";
        Question.Text = GetString(success
            ? (_removing ? "Removed" : "Installed")
            : (_removing ? "RemoveFailed" : "InstallFailed"));
        PublisherLine.Text = result switch
        {
            "done" => _removing ? GetString("RemovedDetail") : _directory,
            "restart" => GetString("Restart"),
            "webviewWarning" => GetString("WebViewWarning"),
            "busy" => GetString("Busy"),
            "rollbackFailed" => GetString("RollbackFailed"),
            "recovery" => GetString("Recovery"),
            "driverFailed" => GetString("DriverFailed"),
            "serviceFailed" => GetString("ServiceFailed"),
            "backupFailed" => GetString("BackupFailed"),
            _ => GetString(_removing ? "RemoveRetry" : "InstallRetry")
        };
        Progress.IsIndeterminate = false;
        ProgressPanel.Visibility = Visibility.Collapsed;
        PrimaryButton.Content = GetString("Finish");
        PrimaryButton.Visibility = Visibility.Visible;
        PrimaryButton.IsEnabled = true;
        PrimaryButton.Focus(FocusState.Programmatic);
    }
}
