Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8210606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 22:04:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=JeTzKKJA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=hM1g8pT3
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C8B5F80E6F;
	Sun, 13 Dec 2026 22:04:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id imNwGbl2m3MF; Sun, 13 Dec 2026 22:04:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7DBD180F72
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797199448;
	b=tAyDL/4XXM8RYQpTSmbxv9X4zfBQ79hfGbjSulkZM1+/apY3C0UyFnrsYNSnNGKcodrY
	 HBHvwNrAhs/DkWk8K8CCY85NN/Tbf1ch4MtxFnL6LaCj4c1YJwck6oYzTDwsfrpOAicA5
	 lM5zR+I4rp/+bGjHXoaD/6tNVcvjrPZWjxcKSWuG5gABLaGjr6fFAu8a+By3ZGgx29lg3
	 CHjhbYbbacyGRJGTnqh0obvD3Zvn4bTPe2AzrDfmVXZfxoiwWquDOCuutojIlS3HsmLCN
	 Lq7Ok/7HtGlrUGScUYvOfrK8Fkf1sg0w9ogjsVh5pVVZF0ursvHZXOCX12oce6JJnYg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797199448;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=ZC/1gFpAolPQ7dx6KeILiwS0hB4GmJUk7D0Pd14xYHQ=;
	b=JYpywcW/qSvijoTGoZEFL0waNvyVqJdOK2qqGgpg6WMwCYmvOs8u0LcN3kzNJGESgIdK
	 4TWReqJUTkqBnDqjNB2I47Xqsc9mUKX5SbxDXYTHHsI2lCSdLZfX/4l0fliUdz3lr9hFo
	 GAWFb6ow0DhP4zEl0kvYoZjKuPrMynK0mILE4cAM8lYkC61DtsO4XpiHCWIR3sjo7xyXs
	 etAllSq73tWgPWspg7me19EsZmCHfdfXstEeRyu/mABung7pvuHOtIWbe9Dm3c95gn4aa
	 V5eUv3HwzQBsUF3xJNL3zXGq2hHTVtUef76kwNecNa1bKv9rZGkEwEPJNuuK5qyxglw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=hM1g8pT3;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797199448;
	bh=ZC/1gFpAolPQ7dx6KeILiwS0hB4GmJUk7D0Pd14xYHQ=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JeTzKKJA84zPgtKldKy/k/z78CJRGpq18K8sXWlx/KD81j/uYMcpSqk6r8eN41tVt
	 p5/xsV9OQN32rJIpbfPv2PBSQtv7f1h9HtxQH4N/LMJwO5zQgm5WOJRdFIvY6oM272
	 9NexHs2KAbi3XdUgIkvS8LCe9nNKM+6yyl/2STJTvtoaJEOnXb/pbiDZpMzmcqo8+m
	 pxAJHiWx+oaqOnVsVv4uu3E6YE9Lto7yehwrLD3Q9PBGSCpFEqfr2e8zUlRBHBDcnh
	 FGu3qPJrfQOmtU6+ePzxBEIH+2qi1RcvC7neQY/PW53tTU+xLyau72T1uZW8I3aOb9
	 1YLN0maGWXwPw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7DBD180F72;
	Sun, 13 Dec 2026 22:04:08 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id CF4A2F3
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:04:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9EFBB80E86
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:04:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id b7sUuG7j2tac for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 22:04:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EE17080F6F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.102
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.102;
 helo=smtpcmd10102.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=hM1g8pT3
Received: from smtpcmd10102.aruba.it (smtpcmd10102.aruba.it [62.149.156.102])
 by smtp1.osuosl.org (Postfix) with ESMTPS id EE17080F6F
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:04:01 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id crfixYDUsW41bcrfjxfQgL; Sun, 13 Dec 2026 23:03:59 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797199439; bh=SDLssfrBqMTFGJT1v/MPtUpbixTdBpCx3pt8cH/rGFU=;
 h=From:To:Subject:Date:MIME-Version;
 b=hM1g8pT3vjgtFVYGqP3oNGvDAILWFxZ9KvFOGGgFvGtVkHZZXBJitFdF5s74w8l+E
 OvJxUpG1fZoYK2uH/4eo4El3XgIIH5RnxgLXPh4GU7Wx45Kay6UJGJKWD39mNtnFKs
 Jjv6DSghhv5LqzsdFlnj89guz9Zu6L16YEFOHIgrvYPfAY+47bedGuGoRzDPpuinCB
 ZVBUNCEyeqqeagvUZqLALYOixsDcOZQBidq58UuTBcibwzoF+iKzP9OKsGMTgg6bj0
 4FiWuZ3I/5wx6yz8PM7s4IYdsyLaaJa/ik9hc6RK821kbbzJk0h7dkZQmw7A7evGFa
 Pw7A7KdS2dlpw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Sun, 13 Dec 2026 23:03:58 +0100
Message-ID: <f63dfd1019734f4260bd3dce873c5a9986552df7.1797197848.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797197848.git.giulio.benetti@benettiengineering.com>
References: <cover.1797197848.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfH/q6bIgJtWtflaS0mNOUg4ZVkchpsaSaS3K+wnR9LZz2vyc59C/fVrMcEYAYtWdthA6nxUeM46O4M/UC9Fzu3ajlzulM+nVljoBeyyhYYo0XQZM1uWs
 bxq/XpjQsQt5fM3jQbkOByR0BxhOhkyF76ecFXDZ7j3K+y8wgf+9aOd8MfMm6X4NXmzBRtXifkZYvTX/EmKvUKwhcfW+WB/hVXZoBaQEv2UuoGHKAjiTztc0
 ByHeRYrEY9/WPs8mucyFHstKbuiFaxzCRHRm37KoVOJ8ZB6DW9MDcip+34/cbbC6f61g0KEBM50rT8aH5DfDV7whLVQ9+uSSVCGSCEXKUFU=
Subject: [Buildroot] [PATCH v7 14/17] support/testing: add avalonia runtime
 test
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Build a small Avalonia application for the framebuffer with the host
.NET SDK, run it on the target with a display (virtio-gpu, or the PL111
of the Versatile Express on ARM), and check that it renders: the
application reports the rendered size, and the background color is
read back from the framebuffer.

Test all the combinations of architecture, C library and .NET runtime
variant (pre-built and built from source), except ARM with musl, on
which Avalonia is not available.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v6 -> v7:
- new patch
---
 DEVELOPERS                                    |   3 +
 .../package/br2-external/avalonia/Config.in   |   1 +
 .../br2-external/avalonia/external.desc       |   1 +
 .../package/br2-external/avalonia/external.mk |   1 +
 .../avalonia/package/avalonia-hello/Config.in |   5 +
 .../package/avalonia-hello/NuGet.config       |   6 +
 .../package/avalonia-hello/Program.cs         |  71 +++++
 .../avalonia-hello/avalonia-hello.csproj      |  16 +
 .../package/avalonia-hello/avalonia-hello.mk  |  28 ++
 .../testing/tests/package/test_avalonia.py    | 296 ++++++++++++++++++
 .../package/test_avalonia/linux.fragment      |   6 +
 11 files changed, 434 insertions(+)
 create mode 100644 support/testing/tests/package/br2-external/avalonia/Config.in
 create mode 100644 support/testing/tests/package/br2-external/avalonia/external.desc
 create mode 100644 support/testing/tests/package/br2-external/avalonia/external.mk
 create mode 100644 support/testing/tests/package/br2-external/avalonia/package/avalonia-hello/Config.in
 create mode 100644 support/testing/tests/package/br2-external/avalonia/package/avalonia-hello/NuGet.config
 create mode 100644 support/testing/tests/package/br2-external/avalonia/package/avalonia-hello/Program.cs
 create mode 100644 support/testing/tests/package/br2-external/avalonia/package/avalonia-hello/avalonia-hello.csproj
 create mode 100644 support/testing/tests/package/br2-external/avalonia/package/avalonia-hello/avalonia-hello.mk
 create mode 100644 support/testing/tests/package/test_avalonia.py
 create mode 100644 support/testing/tests/package/test_avalonia/linux.fragment

diff --git a/DEVELOPERS b/DEVELOPERS
index 335a1edb33..d9af85ac7f 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1392,8 +1392,11 @@ F:	package/wilc-driver/
 F:	package/wireshark/
 F:	package/zlib-ng/
 F:	support/testing/tests/package/br2-external/aspnetcore-runtime/
+F:	support/testing/tests/package/br2-external/avalonia/
 F:	support/testing/tests/package/br2-external/dotnet-runtime/
 F:	support/testing/tests/package/test_aspnetcore_runtime.py
+F:	support/testing/tests/package/test_avalonia.py
+F:	support/testing/tests/package/test_avalonia/
 F:	support/testing/tests/package/test_dotnet_runtime.py
 F:	support/testing/tests/package/test_dotnet_runtime/
 F:	support/testing/tests/package/test_swugenerator.py
diff --git a/support/testing/tests/package/br2-external/avalonia/Config.in b/support/testing/tests/package/br2-external/avalonia/Config.in
new file mode 100644
index 0000000000..724a093d55
--- /dev/null
+++ b/support/testing/tests/package/br2-external/avalonia/Config.in
@@ -0,0 +1 @@
+source "$BR2_EXTERNAL_AVALONIA_PATH/package/avalonia-hello/Config.in"
diff --git a/support/testing/tests/package/br2-external/avalonia/external.desc b/support/testing/tests/package/br2-external/avalonia/external.desc
new file mode 100644
index 0000000000..a627b61ad0
--- /dev/null
+++ b/support/testing/tests/package/br2-external/avalonia/external.desc
@@ -0,0 +1 @@
+name: AVALONIA
diff --git a/support/testing/tests/package/br2-external/avalonia/external.mk b/support/testing/tests/package/br2-external/avalonia/external.mk
new file mode 100644
index 0000000000..915f48639e
--- /dev/null
+++ b/support/testing/tests/package/br2-external/avalonia/external.mk
@@ -0,0 +1 @@
+include $(sort $(wildcard $(BR2_EXTERNAL_AVALONIA_PATH)/package/*/*.mk))
diff --git a/support/testing/tests/package/br2-external/avalonia/package/avalonia-hello/Config.in b/support/testing/tests/package/br2-external/avalonia/package/avalonia-hello/Config.in
new file mode 100644
index 0000000000..2a851dd408
--- /dev/null
+++ b/support/testing/tests/package/br2-external/avalonia/package/avalonia-hello/Config.in
@@ -0,0 +1,5 @@
+config BR2_PACKAGE_AVALONIA_HELLO
+	bool "avalonia hello"
+	depends on BR2_PACKAGE_AVALONIA
+	help
+	  Simple application for testing avalonia
diff --git a/support/testing/tests/package/br2-external/avalonia/package/avalonia-hello/NuGet.config b/support/testing/tests/package/br2-external/avalonia/package/avalonia-hello/NuGet.config
new file mode 100644
index 0000000000..a3f3aea61c
--- /dev/null
+++ b/support/testing/tests/package/br2-external/avalonia/package/avalonia-hello/NuGet.config
@@ -0,0 +1,6 @@
+<?xml version="1.0" encoding="utf-8"?>
+<configuration>
+  <packageSources>
+    <clear />
+  </packageSources>
+</configuration>
diff --git a/support/testing/tests/package/br2-external/avalonia/package/avalonia-hello/Program.cs b/support/testing/tests/package/br2-external/avalonia/package/avalonia-hello/Program.cs
new file mode 100644
index 0000000000..9f859461e6
--- /dev/null
+++ b/support/testing/tests/package/br2-external/avalonia/package/avalonia-hello/Program.cs
@@ -0,0 +1,71 @@
+using System;
+using System.Runtime.InteropServices;
+using Avalonia;
+using Avalonia.Controls;
+using Avalonia.Controls.ApplicationLifetimes;
+using Avalonia.Layout;
+using Avalonia.Media;
+using Avalonia.Media.Imaging;
+using Avalonia.Themes.Fluent;
+using Avalonia.Threading;
+
+class App : Application
+{
+    public override void Initialize()
+    {
+        Styles.Add(new FluentTheme());
+    }
+
+    public override void OnFrameworkInitializationCompleted()
+    {
+        var text = new TextBlock
+        {
+            Text = "Hello from Avalonia",
+            FontSize = 32,
+            Foreground = Brushes.White,
+            HorizontalAlignment = HorizontalAlignment.Center,
+            VerticalAlignment = VerticalAlignment.Center,
+        };
+        var view = new Border
+        {
+            // Solid background, checked in the framebuffer by the test
+            Background = new SolidColorBrush(Color.FromRgb(0x20, 0x50, 0xa0)),
+            Child = text,
+        };
+        if (ApplicationLifetime is ISingleViewApplicationLifetime lifetime)
+            lifetime.MainView = view;
+
+        view.Loaded += (_, _) => DispatcherTimer.RunOnce(() =>
+        {
+            // Text layout and shaping with the embedded Inter font
+            Console.WriteLine($"Text: {text.Bounds.Width > 100 && text.Bounds.Height > 20}");
+
+            // Render the view off-screen with Skia, and read a pixel
+            var size = new PixelSize((int)view.Bounds.Width, (int)view.Bounds.Height);
+            using var bmp = new RenderTargetBitmap(size);
+            bmp.Render(view);
+            var buf = Marshal.AllocHGlobal(4);
+            bmp.CopyPixels(new PixelRect(0, 0, 1, 1), buf, 4, 4);
+            var px = Marshal.ReadInt32(buf);
+            Marshal.FreeHGlobal(buf);
+            Console.WriteLine($"Pixel: {px & 0xffffff:x6} {bmp.Format}");
+
+            Console.WriteLine($"Avalonia {typeof(Application).Assembly.GetName().Version} " +
+                $"rendered {size.Width}x{size.Height} on " +
+                RuntimeInformation.RuntimeIdentifier);
+        }, TimeSpan.FromSeconds(1));
+        base.OnFrameworkInitializationCompleted();
+    }
+}
+
+static class Program
+{
+    static int Main(string[] args) =>
+        AppBuilder.Configure<App>()
+            .UseSkia()
+            .WithInterFont()
+            // There are no system fonts: Inter is the default font
+            .With(new FontManagerOptions { DefaultFamilyName = "fonts:Inter#Inter" })
+            .UseHarfBuzz()
+            .StartLinuxFbDev(args, scaling: 1);
+}
diff --git a/support/testing/tests/package/br2-external/avalonia/package/avalonia-hello/avalonia-hello.csproj b/support/testing/tests/package/br2-external/avalonia/package/avalonia-hello/avalonia-hello.csproj
new file mode 100644
index 0000000000..0de4972aac
--- /dev/null
+++ b/support/testing/tests/package/br2-external/avalonia/package/avalonia-hello/avalonia-hello.csproj
@@ -0,0 +1,16 @@
+<Project Sdk="Microsoft.NET.Sdk">
+  <PropertyGroup>
+    <OutputType>Exe</OutputType>
+    <TargetFramework>net11.0</TargetFramework>
+    <Nullable>enable</Nullable>
+    <UseAppHost>false</UseAppHost>
+    <NuGetAudit>false</NuGetAudit>
+  </PropertyGroup>
+  <ItemGroup>
+    <PackageReference Include="Avalonia" Version="12.2.1" />
+    <PackageReference Include="Avalonia.LinuxFramebuffer" Version="12.2.1" />
+    <PackageReference Include="Avalonia.Themes.Fluent" Version="12.2.1" />
+    <PackageReference Include="Avalonia.Fonts.Inter" Version="12.2.1" />
+    <PackageReference Include="Avalonia.HarfBuzz" Version="12.2.1" />
+  </ItemGroup>
+</Project>
diff --git a/support/testing/tests/package/br2-external/avalonia/package/avalonia-hello/avalonia-hello.mk b/support/testing/tests/package/br2-external/avalonia/package/avalonia-hello/avalonia-hello.mk
new file mode 100644
index 0000000000..c68b566dc0
--- /dev/null
+++ b/support/testing/tests/package/br2-external/avalonia/package/avalonia-hello/avalonia-hello.mk
@@ -0,0 +1,28 @@
+################################################################################
+#
+# avalonia hello
+#
+################################################################################
+
+AVALONIA_HELLO_DEPENDENCIES = host-dotnet-sdk-bin avalonia
+
+# Published for the RID of the target, to get its libSkiaSharp.so
+define AVALONIA_HELLO_BUILD_CMDS
+	cp $(AVALONIA_HELLO_PKGDIR)/avalonia-hello.csproj \
+		$(AVALONIA_HELLO_PKGDIR)/NuGet.config \
+		$(AVALONIA_HELLO_PKGDIR)/Program.cs $(@D)/
+	cd $(@D) && $(AVALONIA_DOTNET_ENV) \
+		DOTNET_CLI_HOME=$(@D)/.dotnet-home \
+		NUGET_PACKAGES=$(@D)/.nuget \
+		$(HOST_DIR)/bin/dotnet publish -c Release -o $(@D)/publish \
+		-r $(DOTNET_RID) --self-contained false \
+		--source $(STAGING_DIR)/usr/share/dotnet/nuget \
+		-nodeReuse:false
+endef
+
+define AVALONIA_HELLO_INSTALL_TARGET_CMDS
+	mkdir -p $(TARGET_DIR)/opt/avalonia-hello
+	cp -a $(@D)/publish/. $(TARGET_DIR)/opt/avalonia-hello/
+endef
+
+$(eval $(generic-package))
diff --git a/support/testing/tests/package/test_avalonia.py b/support/testing/tests/package/test_avalonia.py
new file mode 100644
index 0000000000..1f5fda763e
--- /dev/null
+++ b/support/testing/tests/package/test_avalonia.py
@@ -0,0 +1,296 @@
+import time
+
+import infra
+from tests.package.test_dotnet_runtime import (
+    TestDotnetRuntimeAarch64,
+    TestDotnetRuntimeArm,
+    TestDotnetRuntimeLoongarch64,
+    TestDotnetRuntimeRiscv64,
+    TestDotnetRuntimeX8664,
+)
+
+
+class AvaloniaBase:
+    br2_external = [
+        infra.filepath("tests/package/br2-external/dotnet-runtime"),
+        infra.filepath("tests/package/br2-external/avalonia"),
+    ]
+    # The default input backend of Avalonia.LinuxFramebuffer uses
+    # libinput, that needs udev.
+    config = \
+        """
+        BR2_ROOTFS_DEVICE_CREATION_DYNAMIC_EUDEV=y
+        BR2_PACKAGE_LIBINPUT=y
+        BR2_PACKAGE_AVALONIA=y
+        BR2_PACKAGE_AVALONIA_HELLO=y
+        """
+    # Framebuffer of the virtio GPU and virtio input devices, for the
+    # kernels built by the tests
+    linux_fragment = infra.filepath("tests/package/test_avalonia/linux.fragment")
+    kernel_config = \
+        f"""
+        BR2_LINUX_KERNEL_CONFIG_FRAGMENT_FILES="{linux_fragment}"
+        """
+    # A display, a keyboard and a pointer, like a real device: libinput
+    # needs input devices.
+    emulator_options = ["-device", "virtio-gpu-pci",
+                        "-device", "virtio-keyboard-pci",
+                        "-device", "virtio-tablet-pci"]
+
+    def check_avalonia(self):
+        self.login()
+        libc = "musl-" if "_MUSL" in self.config else ""
+
+        out, ret = self.emulator.run("cat /sys/class/graphics/fb0/bits_per_pixel "
+                                     "/sys/class/graphics/fb0/virtual_size")
+        self.assertEqual(ret, 0)
+        bpp = int(out[0])
+        width, height = out[1].split(",")
+
+        # The application draws on the framebuffer until it is killed
+        self.assertRunOk("dotnet /opt/avalonia-hello/avalonia-hello.dll "
+                         "> /tmp/avalonia.log 2>&1 &")
+        for attempt in range(60):
+            _, ret = self.emulator.run("grep -q rendered /tmp/avalonia.log")
+            if ret == 0:
+                break
+            time.sleep(2 * self.timeout_multiplier)
+        out, ret = self.emulator.run("cat /tmp/avalonia.log")
+        self.assertEqual(out, [
+            # Text layout and shaping with the Inter font
+            "Text: True",
+            # Background color, rendered off-screen with Skia
+            "Pixel: 2050a0 Bgra8888",
+            f"Avalonia 12.2.1.0 rendered {width}x{height} on "
+            f"linux-{libc}{self.rid_arch}",
+        ])
+
+        # The background color must be on the framebuffer: XRGB8888 or
+        # RGB565, little endian. The pixel at the top right corner is
+        # read, as the mouse pointer is drawn at the top left one.
+        out, ret = self.emulator.run(f"dd if=/dev/fb0 bs={bpp // 8} "
+                                     f"skip={int(width) - 1} count=1 "
+                                     "2>/dev/null | od -An -tx1")
+        self.assertEqual(ret, 0)
+        pixel = out[0].split()
+        if bpp == 32:
+            self.assertEqual(pixel[:3], ["a0", "50", "20"])
+        else:
+            # Skia rounds 0xa0 to 19 (not 20) on 5 bits
+            self.assertEqual(bpp, 16)
+            self.assertEqual(pixel[:2], ["93", "22"])
+
+        self.assertRunOk("killall dotnet")
+
+
+class TestAvaloniaArm(AvaloniaBase, TestDotnetRuntimeArm):
+    # The Versatile Express of the builtin kernel has a PL111 display
+    # controller, and PS/2 keyboard and mouse. The root filesystem
+    # doesn't fit in 512 MB: use the maximum of the Versatile Express.
+    emulator_options = ["-m", "1G"]
+
+
+class TestAvaloniaAarch64(AvaloniaBase, TestDotnetRuntimeAarch64):
+    pass
+
+
+class TestAvaloniaX8664(AvaloniaBase, TestDotnetRuntimeX8664):
+    # Only the virtio GPU, without the standard VGA
+    emulator_options = ["-vga", "none"] + AvaloniaBase.emulator_options
+
+
+class TestAvaloniaRiscv64(AvaloniaBase, TestDotnetRuntimeRiscv64):
+    pass
+
+
+class TestAvaloniaLoongarch64(AvaloniaBase, TestDotnetRuntimeLoongarch64):
+    # The kernel also needs the configuration fragment of the .NET
+    # runtime test
+    kernel_config = \
+        f"""
+        BR2_LINUX_KERNEL_CONFIG_FRAGMENT_FILES="{TestDotnetRuntimeLoongarch64.linux_fragment} {AvaloniaBase.linux_fragment}"
+        """
+
+
+class TestAvaloniaBinArmGlibc(TestAvaloniaArm):
+    config = TestDotnetRuntimeArm.config + \
+        AvaloniaBase.config + \
+        """
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_ARMV7_EABIHF_GLIBC_STABLE=y
+        """
+
+    def test_run(self):
+        self.check_avalonia()
+
+
+class TestAvaloniaBinAarch64Glibc(TestAvaloniaAarch64):
+    config = TestDotnetRuntimeAarch64.config + \
+        AvaloniaBase.config + \
+        AvaloniaBase.kernel_config + \
+        """
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_AARCH64_GLIBC_STABLE=y
+        """
+
+    def test_run(self):
+        self.check_avalonia()
+
+
+class TestAvaloniaBinAarch64Musl(TestAvaloniaAarch64):
+    config = TestDotnetRuntimeAarch64.config + \
+        AvaloniaBase.config + \
+        AvaloniaBase.kernel_config + \
+        """
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_AARCH64_MUSL_STABLE=y
+        """
+
+    def test_run(self):
+        self.check_avalonia()
+
+
+class TestAvaloniaBinX8664Glibc(TestAvaloniaX8664):
+    config = TestDotnetRuntimeX8664.config + \
+        AvaloniaBase.config + \
+        AvaloniaBase.kernel_config + \
+        """
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_X86_64_GLIBC_STABLE=y
+        """
+
+    def test_run(self):
+        self.check_avalonia()
+
+
+class TestAvaloniaBinX8664Musl(TestAvaloniaX8664):
+    config = TestDotnetRuntimeX8664.config + \
+        AvaloniaBase.config + \
+        AvaloniaBase.kernel_config + \
+        """
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_X86_64_MUSL_STABLE=y
+        """
+
+    def test_run(self):
+        self.check_avalonia()
+
+
+# gitlab-runner: large
+class TestAvaloniaSrcArmGlibc(TestAvaloniaArm):
+    config = TestDotnetRuntimeArm.config + \
+        AvaloniaBase.config + \
+        """
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_ARMV7_EABIHF_GLIBC_STABLE=y
+        BR2_PACKAGE_DOTNET_RUNTIME_SRC=y
+        """
+
+    def test_run(self):
+        self.check_avalonia()
+
+
+# gitlab-runner: large
+class TestAvaloniaSrcAarch64Glibc(TestAvaloniaAarch64):
+    config = TestDotnetRuntimeAarch64.config + \
+        AvaloniaBase.config + \
+        AvaloniaBase.kernel_config + \
+        """
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_AARCH64_GLIBC_STABLE=y
+        BR2_PACKAGE_DOTNET_RUNTIME_SRC=y
+        """
+
+    def test_run(self):
+        self.check_avalonia()
+
+
+# gitlab-runner: large
+class TestAvaloniaSrcAarch64Musl(TestAvaloniaAarch64):
+    config = TestDotnetRuntimeAarch64.config + \
+        AvaloniaBase.config + \
+        AvaloniaBase.kernel_config + \
+        """
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_AARCH64_MUSL_STABLE=y
+        BR2_PACKAGE_DOTNET_RUNTIME_SRC=y
+        """
+
+    def test_run(self):
+        self.check_avalonia()
+
+
+# gitlab-runner: large
+class TestAvaloniaSrcX8664Glibc(TestAvaloniaX8664):
+    config = TestDotnetRuntimeX8664.config + \
+        AvaloniaBase.config + \
+        AvaloniaBase.kernel_config + \
+        """
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_X86_64_GLIBC_STABLE=y
+        BR2_PACKAGE_DOTNET_RUNTIME_SRC=y
+        """
+
+    def test_run(self):
+        self.check_avalonia()
+
+
+# gitlab-runner: large
+class TestAvaloniaSrcX8664Musl(TestAvaloniaX8664):
+    config = TestDotnetRuntimeX8664.config + \
+        AvaloniaBase.config + \
+        AvaloniaBase.kernel_config + \
+        """
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_X86_64_MUSL_STABLE=y
+        BR2_PACKAGE_DOTNET_RUNTIME_SRC=y
+        """
+
+    def test_run(self):
+        self.check_avalonia()
+
+
+# gitlab-runner: large
+class TestAvaloniaSrcRiscv64Glibc(TestAvaloniaRiscv64):
+    config = TestDotnetRuntimeRiscv64.config + \
+        AvaloniaBase.config + \
+        AvaloniaBase.kernel_config + \
+        """
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_RISCV64_LP64D_GLIBC_STABLE=y
+        BR2_PACKAGE_DOTNET_RUNTIME_SRC=y
+        """
+
+    def test_run(self):
+        self.check_avalonia()
+
+
+# gitlab-runner: large
+class TestAvaloniaSrcRiscv64Musl(TestAvaloniaRiscv64):
+    config = TestDotnetRuntimeRiscv64.config + \
+        AvaloniaBase.config + \
+        AvaloniaBase.kernel_config + \
+        """
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_RISCV64_LP64D_MUSL_STABLE=y
+        BR2_PACKAGE_DOTNET_RUNTIME_SRC=y
+        """
+
+    def test_run(self):
+        self.check_avalonia()
+
+
+# gitlab-runner: large
+class TestAvaloniaSrcLoongarch64Glibc(TestAvaloniaLoongarch64):
+    config = TestDotnetRuntimeLoongarch64.base_config + \
+        AvaloniaBase.config + \
+        TestAvaloniaLoongarch64.kernel_config + \
+        """
+        BR2_TOOLCHAIN_BUILDROOT_GLIBC=y
+        BR2_PACKAGE_DOTNET_RUNTIME_SRC=y
+        """
+
+    def test_run(self):
+        self.check_avalonia()
+
+
+# gitlab-runner: large
+class TestAvaloniaSrcLoongarch64Musl(TestAvaloniaLoongarch64):
+    config = TestDotnetRuntimeLoongarch64.base_config + \
+        AvaloniaBase.config + \
+        TestAvaloniaLoongarch64.kernel_config + \
+        """
+        BR2_TOOLCHAIN_BUILDROOT_MUSL=y
+        BR2_PACKAGE_DOTNET_RUNTIME_SRC=y
+        """
+
+    def test_run(self):
+        self.check_avalonia()
diff --git a/support/testing/tests/package/test_avalonia/linux.fragment b/support/testing/tests/package/test_avalonia/linux.fragment
new file mode 100644
index 0000000000..8f22b0c346
--- /dev/null
+++ b/support/testing/tests/package/test_avalonia/linux.fragment
@@ -0,0 +1,6 @@
+CONFIG_DRM=y
+CONFIG_DRM_VIRTIO_GPU=y
+CONFIG_FB=y
+CONFIG_DRM_FBDEV_EMULATION=y
+CONFIG_INPUT_EVDEV=y
+CONFIG_VIRTIO_INPUT=y
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
