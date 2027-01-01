using System.Diagnostics;
using Microsoft.UI.Dispatching;
using Microsoft.UI.Xaml;
using Microsoft.UI.Xaml.Controls;
using Microsoft.UI.Xaml.Media;
using Osmium.App.Services;
using Windows.Foundation;
using Windows.UI;
using Windows.UI.ViewManagement;
using ShapePath = Microsoft.UI.Xaml.Shapes.Path;

namespace Osmium.App.Controls;

public sealed partial class NetworkDiagnosticGauge : Grid
{
    private const double Center = 111;
    private const double Radius = 104;
    private const double Start = Math.PI * .75;
    private const double Sweep = Math.PI * 1.5;
    private readonly DispatcherQueueTimer _timer;
    private readonly Stopwatch _watch = new();
    private readonly SolidColorBrush _rail = new();
    private readonly TextBlock _text = new()
    {
        HorizontalAlignment = HorizontalAlignment.Center,
        VerticalAlignment = VerticalAlignment.Center,
        FontSize = 44,
        FontWeight = Microsoft.UI.Text.FontWeights.SemiBold,
        Margin = new Thickness(0, 22, 0, 0)
    };
    private readonly ShapePath _progress;
    private readonly ArcSegment _segment = new()
    {
        Size = new Size(Radius, Radius),
        SweepDirection = SweepDirection.Clockwise
    };
    private readonly bool _animate = AnimationsEnabled();
    private double _from;
    private double _to;
    private double _current;

    public NetworkDiagnosticGauge()
    {
        Width = Center * 2;
        Height = 200;
        HorizontalAlignment = HorizontalAlignment.Center;
        var yellow = new SolidColorBrush(Color.FromArgb(255, 255, 221, 69));
        var track = new ArcSegment
        {
            Size = new Size(Radius, Radius), SweepDirection = SweepDirection.Clockwise,
            IsLargeArc = true, Point = At(Start + Sweep, Radius)
        };
        Children.Add(Arc(track, _rail));
        _progress = Arc(_segment, yellow);
        Children.Add(_progress);
        var ticks = new PathGeometry();
        for (int i = 0; i < 60; i++)
        {
            var angle = i * Math.PI / 30;
            var tick = new PathFigure { StartPoint = At(angle, Radius * .745), IsClosed = false };
            tick.Segments.Add(new LineSegment { Point = At(angle, Radius * (i % 5 == 0 ? .813 : .795)) });
            ticks.Figures.Add(tick);
        }
        Children.Add(Stroke(ticks, yellow, 1.8));
        Children.Add(_text);
        _timer = DispatcherQueue.CreateTimer();
        _timer.Interval = TimeSpan.FromMilliseconds(16);
        _timer.Tick += (_, _) =>
        {
            double t = Math.Min(1, _watch.Elapsed.TotalMilliseconds / 280);
            Draw(_from + (_to - _from) * (1 - Math.Pow(1 - t, 3)));
            if (t >= 1) _timer.Stop();
        };
        Unloaded += (_, _) => _timer.Stop();
        ActualThemeChanged += (_, _) => UpdateTheme();
        Loaded += (_, _) => { UpdateTheme(); Draw(_to); };
        Draw(0);
    }

    private void UpdateTheme() => _rail.Color = ActualTheme == ElementTheme.Dark
        ? Color.FromArgb(255, 68, 68, 72) : Color.FromArgb(255, 230, 230, 232);

    private static Point At(double angle, double radius) =>
        new(Center + Math.Cos(angle) * radius, Center + Math.Sin(angle) * radius);

    private static ShapePath Arc(ArcSegment segment, Brush brush)
    {
        var geometry = new PathGeometry();
        var figure = new PathFigure { StartPoint = At(Start, Radius), IsClosed = false };
        figure.Segments.Add(segment);
        geometry.Figures.Add(figure);
        return Stroke(geometry, brush, 6.5);
    }

    private static ShapePath Stroke(Geometry geometry, Brush brush, double width) => new()
    {
        Data = geometry, Stroke = brush, StrokeThickness = width,
        StrokeStartLineCap = PenLineCap.Round, StrokeEndLineCap = PenLineCap.Round,
        HorizontalAlignment = HorizontalAlignment.Left, VerticalAlignment = VerticalAlignment.Top,
        IsHitTestVisible = false
    };

    private static bool AnimationsEnabled()
    {
        try { return new UISettings().AnimationsEnabled; }
        catch { return false; }
    }

    public void SetProgress(double value)
    {
        _timer.Stop();
        _from = _current;
        _to = Math.Clamp(value, 0, 1);
        if (_to <= _from || !IsLoaded || !_animate)
        {
            Draw(_to);
            return;
        }
        _watch.Restart();
        _timer.Start();
    }

    private void Draw(double value)
    {
        _current = value;
        _progress.Visibility = value == 0 ? Visibility.Collapsed : Visibility.Visible;
        _segment.IsLargeArc = value * Sweep > Math.PI;
        _segment.Point = At(Start + Sweep * Math.Max(value, .0001), Radius);
        _text.Text = LocalizationService.Format("NetworkTest_Percent", (int)Math.Round(value * 100));
    }
}
