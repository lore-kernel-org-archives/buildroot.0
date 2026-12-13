Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32A07606A327
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 22:04:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MxxLEYGf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=VWEoOGBy
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1011F80E9C;
	Sun, 13 Dec 2026 22:04:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wmYIYhKVgpZg; Sun, 13 Dec 2026 22:04:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 85DFC80F52
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797199464;
	b=A877XNvO4+SiLpVloWtEsPB2bOCiQtvS9rQWyANJjxSPsVJ1z0L8kklxTF8sqnmYiGzm
	 jcGjovpNE08Jyl5DKErIWalhHDiuD2aoj2vhOVkg1XuPaJORigncvfVrsUm5pBHHo8Gzx
	 kdnth6iAGdm52/dWVdY1z/op2rc5eAUirqereIsHC8QfohYc6FT69567d6h304yrJ12D0
	 mdZNnv15GmsN8Tfx28l/tmE4z6tR3QTej2RTApoLH0p3ekSgOilWMOqz03o+wlrfnUpiA
	 tuxv5rBSAOBGvxB4GAi6O+ilrikdQTJGUbn7lL/swdzqjSgl8lQ5vTrC32LmbFNAy3g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797199464;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=iRi01gLG+celr6jlbO1Nh2v2gUH7vVU6RUbgUk499A4=;
	b=WPCYydJG09ADqjo1axwVJMtyiABN8dfIHCsM/RDN7/lmCYV1h1fWM2wnFdlyXeanAW07
	 mCP03dvkfma0uqPK3Fzhu03H3bx5SdPddR+4x3uXC0rUlofoKbfGStmCXFoEaEuRIyweN
	 TEO90kkiZlDCTj96Sydxxiom7I+QtmkbnAvKEVoCVdR5Egc4xQFeokp/dljomLGDz4sVY
	 rKJs6uIRnR5i5r8bwRG0WkRD7TmpZJS00SCAgbUrv6z5+VeULp0Gun0OSFU41KCVMMiG9
	 ohuqVc3aHd8wN+gv3pd4JmJwjoh43WdCnAj2hyWmQ8PNn7au70VWR3TDSdZwn3tMyMA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797199464;
	bh=iRi01gLG+celr6jlbO1Nh2v2gUH7vVU6RUbgUk499A4=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MxxLEYGfTsK0BNF5BXqpZ+Z1NQtBnjL/zFXe5GIp1xSqVB/0whZiZ6yjvPRLiujfd
	 TrSict8O6/K2eDNo4i3V88V4Ik3QkuV3L3J6CTISLSSttvxU1noDq6EHnpuFYXAmxe
	 CJLZiEAXuO3LmkxZ7iG676WgKxJ2yrSBs9VpzILubXXB5vEl6V+NfjzDpyCJhxMRYy
	 C/5YjUTA2yWdKFHo8eHLSdQ/SflRhAphz6XaXSNSU+uV3kAi2ZxzdWT8Vu9+scq2ki
	 wNY1c5v8LQHd2xK9t/bpnOsSUKAF45nSSRhYO2kRbgh9cuU70UPR0yOFgRO0tGyzpB
	 BLxBM55bupegg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 85DFC80F52;
	Sun, 13 Dec 2026 22:04:24 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 27F63364
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:04:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1A14D606BB
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:04:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8kzAUc-xjpJu for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 22:04:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AFC5E60693
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.102
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.102;
 helo=smtpcmd10102.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=VWEoOGBy
Received: from smtpcmd10102.aruba.it (smtpcmd10102.aruba.it [62.149.156.102])
 by smtp3.osuosl.org (Postfix) with ESMTPS id AFC5E60693
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:04:20 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id crg3xYDdmW41bcrg4xfQjE; Sun, 13 Dec 2026 23:04:20 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797199460; bh=SNg2eGVBiJPml6QlQ9o26L+uv0mGj2wcLoY6reGE6ug=;
 h=From:To:Subject:Date:MIME-Version;
 b=VWEoOGByHdoYRwx0vnVnKC+Uud/D1nxbhCMgP7IgJUNCaj/LFg8HJbwOCgcZFMt6v
 8KdUoVGBYzDltBRGc9fquiS4qrr7nEveVFK2V438+xi6BoyC5JIb2U04NplO7mTV0z
 wC+mYrnsyZMkkP1zB+MMi9Ucy6blhRjC/CMybcgg0KOchLmsNyNUnEn0JguuACpBOG
 7LMTG2IPWjWwkEbNtRPra9sylTQp3aGsxLj09f09fo2srJbYo48d46wcIdDCnejxFs
 z/j+cF+A5b3gLKs876LQwguolX62485AutWgOhHtgF/5FhR5vquHEMI9PX3dxNG1Q5
 SwE+bpEVTDrow==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Sun, 13 Dec 2026 23:04:19 +0100
Message-ID: <a9fdef01bfbb411315271e88a8a371bcb3f9581a.1797197848.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797197848.git.giulio.benetti@benettiengineering.com>
References: <cover.1797197848.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBjkzEJD1bOWJ3ec22VXY0mwy6LZP3ZtDOqzk5c7wQ3jZbHcF1Lt6TajK99P/1rhWeAFupYOC+v2JpD7krftJDl4GdXtcf/QXGO8/dhEor86peaVr2jU
 /UR8XZ1M10QXyIr9uTNIYkYPHFwKbhjjqWkakNujawH3YBmyhWxuWw5s3UeEDnRs372JMhMdydTggAgbHKwYXHwokbTg0EhXhBfbAoVuSwakpUMu1fA1Ras+
 d+dmjpJczvXOEJhMdcqpdz89hW1bUPxF/qvCgq5M6KedIK18nnmAWuMkqZcCr2EwIk9khNgZqGGmaBBvU9kX9MzGpzHI0C1UtxPdpMAIwnA=
Subject: [Buildroot] [PATCH v7 17/17] support/testing: test_avalonia: add
 KMS/DRM variants
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Avalonia.LinuxFramebuffer has also a KMS/DRM output, that renders with
OpenGL ES on GBM and EGL, instead of software rendering on the
framebuffer. The test application uses it with the --drm option, and
reports the rendering backend and the background color read back from
the GPU.

The rendering path doesn't depend on the architecture, so it is tested
with the software renderer of Mesa3D on 32-bit ARM with musl, with the
pl111 display controller and Avalonia built from source, and on
aarch64 with glibc, with the virtio GPU and the pre-built Avalonia.

The framebuffer tests now check the rendering backend too.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v6 -> v7:
- new patch
---
 .../package/avalonia-hello/Program.cs         | 98 +++++++++++++++++--
 .../testing/tests/package/test_avalonia.py    | 74 ++++++++++++--
 2 files changed, 155 insertions(+), 17 deletions(-)

diff --git a/support/testing/tests/package/br2-external/avalonia/package/avalonia-hello/Program.cs b/support/testing/tests/package/br2-external/avalonia/package/avalonia-hello/Program.cs
index 9f859461e6..4c4e42e336 100644
--- a/support/testing/tests/package/br2-external/avalonia/package/avalonia-hello/Program.cs
+++ b/support/testing/tests/package/br2-external/avalonia/package/avalonia-hello/Program.cs
@@ -1,13 +1,85 @@
 using System;
+using System.Linq;
 using System.Runtime.InteropServices;
+using System.Threading;
+using System.Threading.Tasks;
 using Avalonia;
 using Avalonia.Controls;
 using Avalonia.Controls.ApplicationLifetimes;
 using Avalonia.Layout;
 using Avalonia.Media;
 using Avalonia.Media.Imaging;
+using Avalonia.OpenGL;
+using Avalonia.Rendering.SceneGraph;
+using Avalonia.Skia;
 using Avalonia.Themes.Fluent;
-using Avalonia.Threading;
+using SkiaSharp;
+
+// Reports once how the view is rendered on the screen: with OpenGL ES
+// (DRM output) or in software (framebuffer output). With OpenGL ES, the
+// top right pixel of the screen surface is also read back from the GPU.
+// The first rendering is the one of the screen: the view is rendered
+// off-screen only once it is reported.
+class Probe : Control
+{
+    static int reported;
+    public static readonly TaskCompletionSource Reported =
+        new(TaskCreationOptions.RunContinuationsAsynchronously);
+
+    public override void Render(DrawingContext context) =>
+        context.Custom(new Operation(new Rect(Bounds.Size)));
+
+    class Operation : ICustomDrawOperation
+    {
+        public Operation(Rect bounds) => Bounds = bounds;
+        public Rect Bounds { get; }
+        public void Dispose() { }
+        public bool Equals(ICustomDrawOperation? other) => false;
+        public bool HitTest(Point p) => false;
+
+        public void Render(ImmediateDrawingContext context)
+        {
+            if (context.TryGetFeature(typeof(ISkiaSharpApiLeaseFeature))
+                    is not ISkiaSharpApiLeaseFeature feature ||
+                Interlocked.Exchange(ref reported, 1) == 1)
+                return;
+            try
+            {
+                Report(feature);
+            }
+            finally
+            {
+                Reported.TrySetResult();
+            }
+        }
+
+        static void Report(ISkiaSharpApiLeaseFeature feature)
+        {
+            using var lease = feature.Lease();
+            if (lease.GrContext == null)
+            {
+                Console.WriteLine("Backend: software");
+                return;
+            }
+            using (var api = lease.TryLeasePlatformGraphicsApi())
+            {
+                var backend = api?.Context is IGlContext gl ?
+                    $"{gl.Version.Type} {gl.Version.Major}.{gl.Version.Minor} " +
+                    gl.GlInterface.Renderer :
+                    lease.GrContext.Backend.ToString();
+                Console.WriteLine($"Backend: {backend}");
+            }
+            var x = lease.SkCanvas.DeviceClipBounds.Right - 1;
+            var info = new SKImageInfo(1, 1, SKColorType.Bgra8888,
+                                       SKAlphaType.Unpremul);
+            var buf = Marshal.AllocHGlobal(4);
+            var ok = lease.SkSurface?.ReadPixels(info, buf, 4, x, 0) == true;
+            var px = Marshal.ReadInt32(buf);
+            Marshal.FreeHGlobal(buf);
+            Console.WriteLine(ok ? $"Screen: {px & 0xffffff:x6}" : "Screen: none");
+        }
+    }
+}
 
 class App : Application
 {
@@ -28,15 +100,17 @@ class App : Application
         };
         var view = new Border
         {
-            // Solid background, checked in the framebuffer by the test
+            // Solid background, checked on the screen by the test
             Background = new SolidColorBrush(Color.FromRgb(0x20, 0x50, 0xa0)),
-            Child = text,
+            Child = new Panel { Children = { new Probe(), text } },
         };
         if (ApplicationLifetime is ISingleViewApplicationLifetime lifetime)
             lifetime.MainView = view;
 
-        view.Loaded += (_, _) => DispatcherTimer.RunOnce(() =>
+        view.Loaded += async (_, _) =>
         {
+            await Probe.Reported.Task;
+
             // Text layout and shaping with the embedded Inter font
             Console.WriteLine($"Text: {text.Bounds.Width > 100 && text.Bounds.Height > 20}");
 
@@ -53,19 +127,25 @@ class App : Application
             Console.WriteLine($"Avalonia {typeof(Application).Assembly.GetName().Version} " +
                 $"rendered {size.Width}x{size.Height} on " +
                 RuntimeInformation.RuntimeIdentifier);
-        }, TimeSpan.FromSeconds(1));
+        };
         base.OnFrameworkInitializationCompleted();
     }
 }
 
 static class Program
 {
-    static int Main(string[] args) =>
-        AppBuilder.Configure<App>()
+    // --drm: KMS/DRM output, rendered with OpenGL ES (GBM and EGL),
+    // otherwise framebuffer output, rendered in software
+    static int Main(string[] args)
+    {
+        var builder = AppBuilder.Configure<App>()
             .UseSkia()
             .WithInterFont()
             // There are no system fonts: Inter is the default font
             .With(new FontManagerOptions { DefaultFamilyName = "fonts:Inter#Inter" })
-            .UseHarfBuzz()
-            .StartLinuxFbDev(args, scaling: 1);
+            .UseHarfBuzz();
+        return args.Contains("--drm") ?
+            builder.StartLinuxDrm(args, card: "/dev/dri/card0", scaling: 1) :
+            builder.StartLinuxFbDev(args, scaling: 1);
+    }
 }
diff --git a/support/testing/tests/package/test_avalonia.py b/support/testing/tests/package/test_avalonia.py
index ffedbc69ba..33f2468558 100644
--- a/support/testing/tests/package/test_avalonia.py
+++ b/support/testing/tests/package/test_avalonia.py
@@ -24,8 +24,8 @@ class AvaloniaBase:
         BR2_PACKAGE_AVALONIA=y
         BR2_PACKAGE_AVALONIA_HELLO=y
         """
-    # Framebuffer of the virtio GPU and virtio input devices, for the
-    # kernels built by the tests
+    # DRM driver of the virtio GPU, with its framebuffer emulation, and
+    # virtio input devices, for the kernels built by the tests
     linux_fragment = infra.filepath("tests/package/test_avalonia/linux.fragment")
     kernel_config = \
         f"""
@@ -36,6 +36,18 @@ class AvaloniaBase:
     emulator_options = ["-device", "virtio-gpu-pci",
                         "-device", "virtio-keyboard-pci",
                         "-device", "virtio-tablet-pci"]
+    # The KMS/DRM output of Avalonia.LinuxFramebuffer renders with
+    # OpenGL ES, on GBM and EGL: use the software renderer of Mesa3D,
+    # that works on all the display controllers.
+    drm_config = \
+        """
+        BR2_PACKAGE_MESA3D=y
+        BR2_PACKAGE_MESA3D_GALLIUM_DRIVER_SOFTPIPE=y
+        BR2_PACKAGE_MESA3D_OPENGL_EGL=y
+        BR2_PACKAGE_MESA3D_OPENGL_ES=y
+        """
+    # Use the KMS/DRM output instead of the framebuffer one
+    drm = False
 
     def check_avalonia(self):
         self.login()
@@ -47,16 +59,27 @@ class AvaloniaBase:
         bpp = int(out[0])
         width, height = out[1].split(",")
 
-        # The application draws on the framebuffer until it is killed
-        self.assertRunOk("dotnet /opt/avalonia-hello/avalonia-hello.dll "
-                         "> /tmp/avalonia.log 2>&1 &")
+        # The application draws on the screen until it is killed. Its
+        # error output is apart: Mesa3D reports that it falls back to
+        # its software renderer.
+        drm = " --drm" if self.drm else ""
+        self.assertRunOk(f"dotnet /opt/avalonia-hello/avalonia-hello.dll{drm} "
+                         "> /tmp/avalonia.log 2> /tmp/avalonia.err &")
         for attempt in range(60):
             _, ret = self.emulator.run("grep -q rendered /tmp/avalonia.log")
             if ret == 0:
                 break
             time.sleep(2 * self.timeout_multiplier)
+        self.emulator.run("cat /tmp/avalonia.err")
         out, ret = self.emulator.run("cat /tmp/avalonia.log")
-        self.assertEqual(out, [
+        self.assertEqual(out, ([
+            # Rendered on the screen with OpenGL ES, by Mesa3D
+            "Backend: OpenGLES 3.0 softpipe",
+            # Background color, read back from the GPU
+            "Screen: 2050a0",
+        ] if self.drm else [
+            "Backend: software",
+        ]) + [
             # Text layout and shaping with the Inter font
             "Text: True",
             # Background color, rendered off-screen with Skia
@@ -65,6 +88,12 @@ class AvaloniaBase:
             f"linux-{libc}{self.rid_arch}",
         ])
 
+        if not self.drm:
+            self.check_framebuffer(bpp, width)
+
+        self.assertRunOk("killall dotnet")
+
+    def check_framebuffer(self, bpp, width):
         # The background color must be on the framebuffer: XRGB8888 or
         # RGB565, little endian. The pixel at the top right corner is
         # read, as the mouse pointer is drawn at the top left one.
@@ -80,8 +109,6 @@ class AvaloniaBase:
             self.assertEqual(bpp, 16)
             self.assertEqual(pixel[:2], ["93", "22"])
 
-        self.assertRunOk("killall dotnet")
-
 
 class TestAvaloniaArm(AvaloniaBase, TestDotnetRuntimeArm):
     # The Versatile Express of the builtin kernel has a PL111 display
@@ -410,3 +437,34 @@ class TestAvaloniaFromSrcSrcLoongarch64Musl(TestAvaloniaLoongarch64):
 
     def test_run(self):
         self.check_avalonia()
+
+
+# KMS/DRM output, rendered with OpenGL ES (Mesa3D softpipe): the
+# rendering path doesn't depend on the architecture, so it is tested on
+# 32-bit ARM with musl (pl111 display controller, Avalonia built from
+# source) and on aarch64 with glibc (virtio GPU, pre-built Avalonia).
+class TestAvaloniaDrmArmMusl(TestAvaloniaArm):
+    drm = True
+    config = TestDotnetRuntimeArm.config + \
+        AvaloniaBase.config + \
+        AvaloniaBase.drm_config + \
+        """
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_ARMV7_EABIHF_MUSL_STABLE=y
+        """
+
+    def test_run(self):
+        self.check_avalonia()
+
+
+class TestAvaloniaDrmAarch64Glibc(TestAvaloniaAarch64):
+    drm = True
+    config = TestDotnetRuntimeAarch64.config + \
+        AvaloniaBase.config + \
+        AvaloniaBase.drm_config + \
+        AvaloniaBase.kernel_config + \
+        """
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_AARCH64_GLIBC_STABLE=y
+        """
+
+    def test_run(self):
+        self.check_avalonia()
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
