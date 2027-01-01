using System.Runtime.InteropServices.WindowsRuntime;
using Microsoft.UI.Xaml;
using Microsoft.UI.Xaml.Controls;
using Microsoft.UI.Xaml.Media;
using Microsoft.UI.Xaml.Media.Animation;
using Microsoft.UI.Xaml.Media.Imaging;
using Windows.Storage.Streams;

namespace Osmium.App.Controls;

public sealed partial class AvatarControl : UserControl
{
    public static readonly DependencyProperty AvatarDataUriProperty =
        DependencyProperty.Register(nameof(AvatarDataUri), typeof(string), typeof(AvatarControl),
            new PropertyMetadata(null, OnAvatarDataUriChanged));

    public static readonly DependencyProperty GlyphProperty =
        DependencyProperty.Register(nameof(Glyph), typeof(string), typeof(AvatarControl),
            new PropertyMetadata("\uF5BE", OnAppearanceChanged));

    public static readonly DependencyProperty GlyphSizeProperty =
        DependencyProperty.Register(nameof(GlyphSize), typeof(double), typeof(AvatarControl),
            new PropertyMetadata(18.0, OnAppearanceChanged));

    public static readonly DependencyProperty GlyphForegroundProperty =
        DependencyProperty.Register(nameof(GlyphForeground), typeof(Brush), typeof(AvatarControl),
            new PropertyMetadata(null, OnAppearanceChanged));

    private int _loadVersion;
    private string? _appliedDataUri;
    private Storyboard? _fadeStoryboard;

    public AvatarControl()
    {
        InitializeComponent();
        SyncAppearance();
    }

    public string? AvatarDataUri
    {
        get => (string?)GetValue(AvatarDataUriProperty);
        set => SetValue(AvatarDataUriProperty, value);
    }

    public string Glyph
    {
        get => (string)GetValue(GlyphProperty);
        set => SetValue(GlyphProperty, value);
    }

    public double GlyphSize
    {
        get => (double)GetValue(GlyphSizeProperty);
        set => SetValue(GlyphSizeProperty, value);
    }

    public Brush? GlyphForeground
    {
        get => (Brush?)GetValue(GlyphForegroundProperty);
        set => SetValue(GlyphForegroundProperty, value);
    }

    private static void OnAvatarDataUriChanged(DependencyObject d, DependencyPropertyChangedEventArgs e)
    {
        if (d is AvatarControl control)
        {
            _ = control.ApplyDataUriAsync(e.NewValue as string);
        }
    }

    private static void OnAppearanceChanged(DependencyObject d, DependencyPropertyChangedEventArgs e)
    {
        if (d is AvatarControl control)
        {
            control.SyncAppearance();
        }
    }

    private void SyncAppearance()
    {
        if (FallbackIcon == null) return;
        FallbackIcon.Glyph = Glyph ?? string.Empty;
        FallbackIcon.FontSize = GlyphSize;
        if (GlyphForeground != null)
            FallbackIcon.Foreground = GlyphForeground;
        else
            FallbackIcon.ClearValue(IconElement.ForegroundProperty);
    }

    private async Task ApplyDataUriAsync(string? dataUri)
    {
        if (string.IsNullOrWhiteSpace(dataUri) ||
            !dataUri.StartsWith("data:image/", StringComparison.OrdinalIgnoreCase))
        {
            ++_loadVersion;
            ResetToFallback();
            return;
        }

        if (string.Equals(_appliedDataUri, dataUri, StringComparison.Ordinal) &&
            ImageClip.Visibility == Visibility.Visible &&
            ImageClip.Opacity >= 0.99)
        {
            return;
        }

        int version = ++_loadVersion;
        try
        {
            int comma = dataUri.IndexOf(',');
            if (comma < 0)
            {
                ResetToFallback();
                return;
            }

            byte[] bytes = Convert.FromBase64String(dataUri[(comma + 1)..]);
            using var stream = new InMemoryRandomAccessStream();
            await stream.WriteAsync(bytes.AsBuffer());
            stream.Seek(0);

            var bmp = new BitmapImage();
            await bmp.SetSourceAsync(stream);
            if (version != _loadVersion) return;

            _appliedDataUri = dataUri;
            _fadeStoryboard?.Stop();
            _fadeStoryboard = null;

            AvatarImage.Source = bmp;
            ImageClip.Opacity = 0;
            ImageClip.Visibility = Visibility.Visible;
            FallbackIcon.Visibility = Visibility.Collapsed;

            if (!IsLoaded)
            {
                ImageClip.Opacity = 1;
                return;
            }

            var sb = new Storyboard();
            var fadeAnim = new DoubleAnimation
            {
                From = 0,
                To = 1.0,
                Duration = new Duration(TimeSpan.FromMilliseconds(280)),
                EasingFunction = new CubicEase { EasingMode = EasingMode.EaseOut }
            };
            Storyboard.SetTarget(fadeAnim, ImageClip);
            Storyboard.SetTargetProperty(fadeAnim, "Opacity");
            sb.Children.Add(fadeAnim);

            _fadeStoryboard = sb;
            sb.Completed += (_, _) =>
            {
                if (!ReferenceEquals(_fadeStoryboard, sb)) return;
                ImageClip.Opacity = 1.0;
                _fadeStoryboard = null;
            };
            sb.Begin();
        }
        catch
        {
            if (version != _loadVersion) return;
            ResetToFallback();
        }
    }

    private void ResetToFallback()
    {
        _fadeStoryboard?.Stop();
        _fadeStoryboard = null;
        _appliedDataUri = null;
        AvatarImage.Source = null;
        ImageClip.Opacity = 0;
        ImageClip.Visibility = Visibility.Collapsed;
        FallbackIcon.Visibility = Visibility.Visible;
    }

    private void OnSizeChanged(object sender, SizeChangedEventArgs e)
    {
        double radius = Math.Min(e.NewSize.Width, e.NewSize.Height) / 2;
        ImageClip.CornerRadius = new CornerRadius(Math.Max(0, radius));
    }
}
