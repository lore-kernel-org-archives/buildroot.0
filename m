Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B6E1606A322
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 17:10:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=CFL/lUc8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=HbwyhcoE
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 27A5E80F42;
	Sun,  6 Dec 2026 17:10:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IjvWuuk6EX9P; Sun,  6 Dec 2026 17:10:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B129E8105C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796577044;
	b=kOsougJfrAe1QifmoCZiPBRohtdNV1CQGGJfDStcVlFjVSp7QwAI04qNhcfSt01VlNzt
	 gRfylzH5frMfxO8ipA/5H1xCcF5/UDcfL4ZxqI71wHlYHqeOPDyU3htc+TGls1g4wyeD9
	 ZulD2eL5fFxmT0vuSLzxoQAJWEUC1bZ+GIkbN4XXPTlM4LVKIvOTMvhxqW771r7MCgBgp
	 Ggfw+/c1Y5xuBLZMrV9z/42Yvv07GFa/5PRIgHC44ksiQvqMbqpEQ4/GDNyVNrYO0fLxe
	 n+09dAxQtYUCbqODCGnhYttePbFaEJMnhREWv2cHKmavQ2sY4KeQc0SAegA24QxK5aQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796577044;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=mAZRA6nxWYJNRX576JMv5ZRTO61MIzlqdS6FID9z08s=;
	b=XYenYNdkTKAhBBYyZFb1vivpsIQ1eQKqe+uzHURS2ZDJGNsQZqoSjbfCN7xn2qWn3onT
	 eevPIiYIENVmecrJiLJoho5LvdTvziGU1/QG5uzJzzM3ud8TW9Dzknvjb/SyvQXy2LSAU
	 VlaSYskmRQUfX6pDkEwN2KPvvt8zyy6ujmZrJoFOLW/pwcbFGCgyhj65bHjAuD6YUyX3a
	 KM/APkvx12Sw2PtajbjSzK+7Yo4ZSR8SmtQHd1CEsr+h4SMz8twUF18m032bH8tuM3p7P
	 +0jfZwOOvVmMzzuXv2HryQLrWOPGJ5/3lUOvOotIRlhun+DBgYGkwTehe08unZlulVw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796577044;
	bh=mAZRA6nxWYJNRX576JMv5ZRTO61MIzlqdS6FID9z08s=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CFL/lUc8tlU/fp5V8TlkdMre+D8pQF8mZpYg/JGZVdc5gj4BWJz4X2WLP2qULLOv6
	 9gpaYsr1pxRHNOjpwmafWJ3CF00McShVfm7z9jzlpPiTcEuuDGPVJJ+c9o0PNdgxbV
	 SA8DNFnzHFoDoWCvJxLCjGS5vqJjQmc2zyTb6zFSVBp0Py50SR8/1SUvfwFW9ybAO+
	 6p9eNO8caJRL/eFIKw8t9eZEhvAlSCuMuUwNlEusDiAeIVtRChtX7SUzopr12M1r3h
	 y3Hq/IsDq+bdS3xhSLxR5Ln7l3cPdjgpGwDxxBUPiMwemjmVao+o51rLjX51fbiRpm
	 ANiNfryHgMWjg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B129E8105C;
	Sun,  6 Dec 2026 17:10:44 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9BB932C7
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 17:10:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8DA8E60673
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 17:10:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sOiJTRyMkIo3 for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 17:10:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D5C2360690
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.101;
 helo=smtpcmd10101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=HbwyhcoE
Received: from smtpcmd10101.aruba.it (smtpcmd10101.aruba.it [62.149.156.101])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D5C2360690
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 17:10:38 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aFkyx3lj7W41baFkzx6ppj; Sun, 06 Dec 2026 18:10:37 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796577037; bh=XA6fVg/QI6TNZkS1fBkUeXVuIaCXVGS3NAANkBsOCGc=;
 h=From:To:Subject:Date:MIME-Version;
 b=HbwyhcoEeP+zyhyTNXdngLEc6qctdnnAPjrlC745APJgHdzbFozB3OdT8ciM9ANnl
 7F16jV3jRWaTD45qK6vtvW+2nSaMuSZSODK0UrEWoGyajfldZcPpn001G8MUkHZsdk
 +dj6+X2hZKJ5Cvv9La7FsEnsnCZYF9nVH+kMP5MeMHiQkHzl2gO6AVEiXjclr7AKVh
 jwmITOqKkEQU46CEiVr92qSWltX/cBdfjz5YwztxDYIKCgxrjYJJy1vd9zsXqo+FT9
 vYpCueRz2XyroPaUyFZrEjfTdgV5AohkDW7NtnXBtUBO8zeP1LI/adFZAOIdPU2be3
 g7o8v6EfK3mYw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Sun,  6 Dec 2026 18:10:36 +0100
Message-ID: <20261206171036.2047267-5-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206171036.2047267-1-giulio.benetti@benettiengineering.com>
References: <20261206171010.2025053-1-giulio.benetti@benettiengineering.com>
 <20261206171036.2047267-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfLD+SWNBjZkHXT9UIAADO4hzoq3ZW2cmlADu9f5vUE/9oRvdy1J63AxJMJaOYqFblJ3vYpFvFEjhcUCYpjLCgK9rtd7/ZcFy/XadgoyZgCZ91OdpEe/j
 zTZoMlMT61Vt2mh4QLU2tEy8U0SCQGPZ0MrUiBOVdNDZg8NRXShRJ3lzFe3HyGLI6a4RutKtCQ7YBexjC9H4yUTaxXbolGv21zfPXh1VeT1Ff9xYelq/WC3W
 v5+KWG5C9lsRtvI/amLMthqquv3Cic1fND9DtvmtOTq6xcjd2EVtASyjOfCPhauqP7w2A83AoGQgpT20YC7TMogDztuAzOkn44y1VPGizts=
Subject: [Buildroot] [PATCH v6 09/11] support/testing: add
 aspnetcore-runtime runtime test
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	NUMERIC_HTTP_ADDR,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,WEIRD_PORT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Build a small web application with the host .NET SDK, run it on the
target and check the replies to some HTTP requests. Test all the
combinations of architecture and C library for which a pre-built
ASP.NET Core runtime is available.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 DEVELOPERS                                    |   2 +
 .../br2-external/aspnetcore-runtime/Config.in |   1 +
 .../aspnetcore-runtime/external.desc          |   1 +
 .../aspnetcore-runtime/external.mk            |   1 +
 .../package/aspnetcore-hello/Config.in        |   6 +
 .../package/aspnetcore-hello/NuGet.config     |   6 +
 .../package/aspnetcore-hello/Program.cs       |  19 +++
 .../aspnetcore-hello/aspnetcore-hello.csproj  |   8 ++
 .../aspnetcore-hello/aspnetcore-hello.mk      |  25 ++++
 .../tests/package/test_aspnetcore_runtime.py  | 122 ++++++++++++++++++
 10 files changed, 191 insertions(+)
 create mode 100644 support/testing/tests/package/br2-external/aspnetcore-runtime/Config.in
 create mode 100644 support/testing/tests/package/br2-external/aspnetcore-runtime/external.desc
 create mode 100644 support/testing/tests/package/br2-external/aspnetcore-runtime/external.mk
 create mode 100644 support/testing/tests/package/br2-external/aspnetcore-runtime/package/aspnetcore-hello/Config.in
 create mode 100644 support/testing/tests/package/br2-external/aspnetcore-runtime/package/aspnetcore-hello/NuGet.config
 create mode 100644 support/testing/tests/package/br2-external/aspnetcore-runtime/package/aspnetcore-hello/Program.cs
 create mode 100644 support/testing/tests/package/br2-external/aspnetcore-runtime/package/aspnetcore-hello/aspnetcore-hello.csproj
 create mode 100644 support/testing/tests/package/br2-external/aspnetcore-runtime/package/aspnetcore-hello/aspnetcore-hello.mk
 create mode 100644 support/testing/tests/package/test_aspnetcore_runtime.py

diff --git a/DEVELOPERS b/DEVELOPERS
index eca9263b5c..498197ab08 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1378,7 +1378,9 @@ F:	package/vim/
 F:	package/wilc-driver/
 F:	package/wireshark/
 F:	package/zlib-ng/
+F:	support/testing/tests/package/br2-external/aspnetcore-runtime/
 F:	support/testing/tests/package/br2-external/dotnet-runtime/
+F:	support/testing/tests/package/test_aspnetcore_runtime.py
 F:	support/testing/tests/package/test_dotnet_runtime.py
 F:	support/testing/tests/package/test_swugenerator.py
 F:	support/testing/tests/package/test_swupdate.py
diff --git a/support/testing/tests/package/br2-external/aspnetcore-runtime/Config.in b/support/testing/tests/package/br2-external/aspnetcore-runtime/Config.in
new file mode 100644
index 0000000000..53c8719931
--- /dev/null
+++ b/support/testing/tests/package/br2-external/aspnetcore-runtime/Config.in
@@ -0,0 +1 @@
+source "$BR2_EXTERNAL_ASPNETCORE_RUNTIME_PATH/package/aspnetcore-hello/Config.in"
diff --git a/support/testing/tests/package/br2-external/aspnetcore-runtime/external.desc b/support/testing/tests/package/br2-external/aspnetcore-runtime/external.desc
new file mode 100644
index 0000000000..42362d6a0f
--- /dev/null
+++ b/support/testing/tests/package/br2-external/aspnetcore-runtime/external.desc
@@ -0,0 +1 @@
+name: ASPNETCORE_RUNTIME
diff --git a/support/testing/tests/package/br2-external/aspnetcore-runtime/external.mk b/support/testing/tests/package/br2-external/aspnetcore-runtime/external.mk
new file mode 100644
index 0000000000..2ccfa38486
--- /dev/null
+++ b/support/testing/tests/package/br2-external/aspnetcore-runtime/external.mk
@@ -0,0 +1 @@
+include $(sort $(wildcard $(BR2_EXTERNAL_ASPNETCORE_RUNTIME_PATH)/package/*/*.mk))
diff --git a/support/testing/tests/package/br2-external/aspnetcore-runtime/package/aspnetcore-hello/Config.in b/support/testing/tests/package/br2-external/aspnetcore-runtime/package/aspnetcore-hello/Config.in
new file mode 100644
index 0000000000..c904e1de5f
--- /dev/null
+++ b/support/testing/tests/package/br2-external/aspnetcore-runtime/package/aspnetcore-hello/Config.in
@@ -0,0 +1,6 @@
+config BR2_PACKAGE_ASPNETCORE_HELLO
+	bool "aspnetcore hello"
+	depends on BR2_PACKAGE_ASPNETCORE_RUNTIME
+	depends on BR2_PACKAGE_HOST_DOTNET_SDK_BIN_HOST_ARCH_SUPPORTS
+	help
+	  Simple application for testing aspnetcore-runtime
diff --git a/support/testing/tests/package/br2-external/aspnetcore-runtime/package/aspnetcore-hello/NuGet.config b/support/testing/tests/package/br2-external/aspnetcore-runtime/package/aspnetcore-hello/NuGet.config
new file mode 100644
index 0000000000..a3f3aea61c
--- /dev/null
+++ b/support/testing/tests/package/br2-external/aspnetcore-runtime/package/aspnetcore-hello/NuGet.config
@@ -0,0 +1,6 @@
+<?xml version="1.0" encoding="utf-8"?>
+<configuration>
+  <packageSources>
+    <clear />
+  </packageSources>
+</configuration>
diff --git a/support/testing/tests/package/br2-external/aspnetcore-runtime/package/aspnetcore-hello/Program.cs b/support/testing/tests/package/br2-external/aspnetcore-runtime/package/aspnetcore-hello/Program.cs
new file mode 100644
index 0000000000..ce935315de
--- /dev/null
+++ b/support/testing/tests/package/br2-external/aspnetcore-runtime/package/aspnetcore-hello/Program.cs
@@ -0,0 +1,19 @@
+using System.Reflection;
+using System.Runtime.InteropServices;
+
+var app = WebApplication.CreateBuilder(args).Build();
+
+app.MapGet("/", () => "Hello from ASP.NET Core");
+
+// JSON response and route parameter
+app.MapGet("/add/{a:int}/{b:int}", (int a, int b) => new { sum = a + b });
+
+// Version of the ASP.NET Core and .NET runtimes in use
+app.MapGet("/version", () =>
+    typeof(WebApplication).Assembly
+        .GetCustomAttribute<AssemblyInformationalVersionAttribute>()!
+        .InformationalVersion.Split('+')[0]
+    + " " + RuntimeInformation.FrameworkDescription
+    + " " + typeof(WebApplication).Assembly.Location);
+
+app.Run();
diff --git a/support/testing/tests/package/br2-external/aspnetcore-runtime/package/aspnetcore-hello/aspnetcore-hello.csproj b/support/testing/tests/package/br2-external/aspnetcore-runtime/package/aspnetcore-hello/aspnetcore-hello.csproj
new file mode 100644
index 0000000000..6c172ba030
--- /dev/null
+++ b/support/testing/tests/package/br2-external/aspnetcore-runtime/package/aspnetcore-hello/aspnetcore-hello.csproj
@@ -0,0 +1,8 @@
+<Project Sdk="Microsoft.NET.Sdk.Web">
+  <PropertyGroup>
+    <TargetFramework>net11.0</TargetFramework>
+    <ImplicitUsings>enable</ImplicitUsings>
+    <UseAppHost>false</UseAppHost>
+    <NuGetAudit>false</NuGetAudit>
+  </PropertyGroup>
+</Project>
diff --git a/support/testing/tests/package/br2-external/aspnetcore-runtime/package/aspnetcore-hello/aspnetcore-hello.mk b/support/testing/tests/package/br2-external/aspnetcore-runtime/package/aspnetcore-hello/aspnetcore-hello.mk
new file mode 100644
index 0000000000..015cda3c6a
--- /dev/null
+++ b/support/testing/tests/package/br2-external/aspnetcore-runtime/package/aspnetcore-hello/aspnetcore-hello.mk
@@ -0,0 +1,25 @@
+################################################################################
+#
+# aspnetcore hello
+#
+################################################################################
+
+ASPNETCORE_HELLO_DEPENDENCIES = host-dotnet-sdk-bin aspnetcore-runtime
+
+define ASPNETCORE_HELLO_BUILD_CMDS
+	cp $(ASPNETCORE_HELLO_PKGDIR)/aspnetcore-hello.csproj \
+		$(ASPNETCORE_HELLO_PKGDIR)/NuGet.config \
+		$(ASPNETCORE_HELLO_PKGDIR)/Program.cs $(@D)/
+	cd $(@D) && $(HOST_DOTNET_SDK_BIN_ENV) \
+		DOTNET_CLI_HOME=$(@D)/.dotnet-home \
+		NUGET_PACKAGES=$(@D)/.nuget \
+		$(HOST_DIR)/bin/dotnet publish -c Release -o $(@D)/publish \
+		-nodeReuse:false
+endef
+
+define ASPNETCORE_HELLO_INSTALL_TARGET_CMDS
+	mkdir -p $(TARGET_DIR)/opt/aspnetcore-hello
+	cp -a $(@D)/publish/. $(TARGET_DIR)/opt/aspnetcore-hello/
+endef
+
+$(eval $(generic-package))
diff --git a/support/testing/tests/package/test_aspnetcore_runtime.py b/support/testing/tests/package/test_aspnetcore_runtime.py
new file mode 100644
index 0000000000..b1588f839b
--- /dev/null
+++ b/support/testing/tests/package/test_aspnetcore_runtime.py
@@ -0,0 +1,122 @@
+import time
+
+import infra
+from tests.package.test_dotnet_runtime import (
+    TestDotnetRuntimeAarch64,
+    TestDotnetRuntimeArm,
+    TestDotnetRuntimeX8664,
+)
+
+
+class AspnetcoreRuntimeBase:
+    br2_external = [
+        infra.filepath("tests/package/br2-external/dotnet-runtime"),
+        infra.filepath("tests/package/br2-external/aspnetcore-runtime"),
+    ]
+    config = \
+        """
+        BR2_PACKAGE_ASPNETCORE_RUNTIME=y
+        BR2_PACKAGE_ASPNETCORE_HELLO=y
+        """
+
+    def check_aspnetcore(self, version):
+        self.check_runtime(version)
+
+        out, ret = self.emulator.run("dotnet --list-runtimes", timeout=60)
+        self.assertEqual(ret, 0)
+        self.assertIn(f"Microsoft.AspNetCore.App {version} "
+                      "[/usr/share/dotnet/shared/Microsoft.AspNetCore.App]",
+                      out)
+
+        # Run a web application built with the .NET SDK
+        url = "http://127.0.0.1:5000"
+        self.assertRunOk("cd /opt/aspnetcore-hello")
+        self.assertRunOk(f"dotnet aspnetcore-hello.dll --urls {url} "
+                         "> /tmp/hello.log 2>&1 &")
+        for attempt in range(60):
+            out, ret = self.emulator.run(f"wget -q -O - {url}/", timeout=60)
+            if ret == 0:
+                break
+            time.sleep(2 * self.timeout_multiplier)
+        else:
+            self.emulator.run("cat /tmp/hello.log")
+            self.fail("The web application did not start")
+        self.assertEqual(out, ["Hello from ASP.NET Core"])
+
+        # Routing, parameters binding and JSON serialization
+        out, ret = self.emulator.run(f"wget -q -O - {url}/add/2/40", timeout=60)
+        self.assertEqual(ret, 0)
+        self.assertEqual(out, ['{"sum":42}'])
+
+        # The application must use the installed runtimes
+        out, ret = self.emulator.run(f"wget -q -O - {url}/version", timeout=60)
+        self.assertEqual(ret, 0)
+        self.assertEqual(out, [
+            f"{version} .NET {version} /usr/share/dotnet/shared/"
+            f"Microsoft.AspNetCore.App/{version}/Microsoft.AspNetCore.dll"])
+
+
+class TestAspnetcoreRuntimeBinArmGlibc(AspnetcoreRuntimeBase, TestDotnetRuntimeArm):
+    config = TestDotnetRuntimeArm.config + \
+        AspnetcoreRuntimeBase.config + \
+        """
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_ARMV7_EABIHF_GLIBC_STABLE=y
+        """
+
+    def test_run(self):
+        self.check_aspnetcore("11.0.0")
+
+
+class TestAspnetcoreRuntimeBinArmMusl(AspnetcoreRuntimeBase, TestDotnetRuntimeArm):
+    config = TestDotnetRuntimeArm.config + \
+        AspnetcoreRuntimeBase.config + \
+        """
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_ARMV7_EABIHF_MUSL_STABLE=y
+        """
+
+    def test_run(self):
+        self.check_aspnetcore("11.0.0")
+
+
+class TestAspnetcoreRuntimeBinAarch64Glibc(AspnetcoreRuntimeBase, TestDotnetRuntimeAarch64):
+    config = TestDotnetRuntimeAarch64.config + \
+        AspnetcoreRuntimeBase.config + \
+        """
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_AARCH64_GLIBC_STABLE=y
+        """
+
+    def test_run(self):
+        self.check_aspnetcore("11.0.0")
+
+
+class TestAspnetcoreRuntimeBinAarch64Musl(AspnetcoreRuntimeBase, TestDotnetRuntimeAarch64):
+    config = TestDotnetRuntimeAarch64.config + \
+        AspnetcoreRuntimeBase.config + \
+        """
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_AARCH64_MUSL_STABLE=y
+        """
+
+    def test_run(self):
+        self.check_aspnetcore("11.0.0")
+
+
+class TestAspnetcoreRuntimeBinX8664Glibc(AspnetcoreRuntimeBase, TestDotnetRuntimeX8664):
+    config = TestDotnetRuntimeX8664.config + \
+        AspnetcoreRuntimeBase.config + \
+        """
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_X86_64_GLIBC_STABLE=y
+        """
+
+    def test_run(self):
+        self.check_aspnetcore("11.0.0")
+
+
+class TestAspnetcoreRuntimeBinX8664Musl(AspnetcoreRuntimeBase, TestDotnetRuntimeX8664):
+    config = TestDotnetRuntimeX8664.config + \
+        AspnetcoreRuntimeBase.config + \
+        """
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_X86_64_MUSL_STABLE=y
+        """
+
+    def test_run(self):
+        self.check_aspnetcore("11.0.0")
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
