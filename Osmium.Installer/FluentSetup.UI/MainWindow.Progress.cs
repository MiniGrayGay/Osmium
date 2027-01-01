using System.Diagnostics;
using System.Globalization;
using Microsoft.UI.Xaml;
using Microsoft.UI.Xaml.Controls;
using static Osmium.App.Services.LocalizationService;

namespace FluentSetupUI;

public sealed partial class MainWindow
{
    private const int FullProgress = 10000;
    private readonly Stopwatch _copyClock = new();
    private DispatcherTimer? _copyTimer;
    private string _fileName = "";
    private string _displayedName = "";
    private int _filePercent;
    private int _totalProgress;
    private int _samplePosition;
    private double _sampleTime;
    private double _lastAdvance;
    private double _speed;
    private bool _progressChanged;

    private void ReceiveFileProgress(string message)
    {
        var parts = message.Split(':', 4);
        if (parts.Length != 4 || parts[3].Length is 0 or > 255 || parts[3].AsSpan().IndexOfAny('\\', '/', ':') >= 0 ||
            !int.TryParse(parts[1], NumberStyles.None, CultureInfo.InvariantCulture, out int position) ||
            !int.TryParse(parts[2], NumberStyles.None, CultureInfo.InvariantCulture, out int percent) ||
            position is < 0 or > FullProgress || percent is < 0 or > 100) return;

        if (_totalProgress != position) _lastAdvance = _copyClock.Elapsed.TotalSeconds;
        _totalProgress = position;
        _filePercent = percent;
        _fileName = parts[3];
        _progressChanged = true;
        if (_copyTimer != null) return;

        Progress.IsIndeterminate = false;
        FilePercentage.Visibility = RemainingTime.Visibility = Visibility.Visible;
        _samplePosition = position;
        _sampleTime = _speed = _lastAdvance = 0;
        _copyClock.Restart();
        _copyTimer = new DispatcherTimer { Interval = TimeSpan.FromMilliseconds(66) };
        _copyTimer.Tick += RefreshFileProgress;
        _copyTimer.Start();
        RefreshFileProgress(null, null);
    }

    private void RefreshFileProgress(object? sender, object? args)
    {
        if (_copyTimer == null) return;
        if (_progressChanged)
        {
            _progressChanged = false;
            if (_fileName != _displayedName)
            {
                _displayedName = _fileName;
                string extension = Path.GetExtension(_fileName);
                if (extension.Length > 10 || extension.Length == _fileName.Length) extension = "";
                StatusText.Text = Format("InstallingFile", _fileName[..^extension.Length]);
                FileExtension.Text = extension;
                ToolTipService.SetToolTip(FileStatus, _fileName);
            }
            FilePercentage.Text = Format("FilePercent", _filePercent);
            Progress.Value = _totalProgress / 100d;
            Percentage.Text = Format("OverallPercent", _totalProgress / 100);
        }

        double now = _copyClock.Elapsed.TotalSeconds;
        double elapsed = now - _sampleTime;
        if (now - _lastAdvance >= 3 || _totalProgress < _samplePosition)
        {
            _samplePosition = _totalProgress;
            _sampleTime = now;
            _speed = 0;
        }
        else if (elapsed >= 0.5)
        {
            double rate = (_totalProgress - _samplePosition) / elapsed;
            _speed = _speed == 0 ? rate : 0.75 * _speed + 0.25 * rate;
            _sampleTime = now;
            _samplePosition = _totalProgress;
        }
        RemainingTime.Text = _speed < 1
            ? GetString("EstimatingTime")
            : FormatTimeLeft(Math.Max(1, (int)Math.Ceiling((FullProgress - _totalProgress) / _speed)));
    }

    private static string FormatTimeLeft(int seconds) => seconds switch
    {
        < 60 => Format("SecondsLeft", seconds),
        < 3600 => Format("MinutesLeft", seconds / 60, seconds % 60),
        _ => Format("HoursLeft", seconds / 3600, seconds / 60 % 60)
    };

    private void EndFileProgress()
    {
        if (_copyTimer == null) return;
        _copyTimer.Stop();
        _copyTimer.Tick -= RefreshFileProgress;
        _copyTimer = null;
        _copyClock.Reset();
        _displayedName = "";
        FileExtension.Text = "";
        FilePercentage.Visibility = RemainingTime.Visibility = Visibility.Collapsed;
        ToolTipService.SetToolTip(FileStatus, null);
    }
}
