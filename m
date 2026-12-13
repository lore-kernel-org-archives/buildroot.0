Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0B85606A327
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 22:03:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=h6ZFt4Gv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=OdIHmb7n
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8F87380F26;
	Sun, 13 Dec 2026 22:03:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0bcED8_sZA4q; Sun, 13 Dec 2026 22:03:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3907780E86
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797199422;
	b=OJRLF7rvM90P2yexl22BlhHe30zTwXUa4Imtry8Shmrjwki4EbqOaiHfAMk81Cd2ASky
	 FaTqdT1tq8ggUb3YvbpsmibbT/KOzVzqF2cSA5GDYnclN0Eb+Hrmq9riEIzlwh2oCbVgm
	 nHPVG+Ntn5b0Pnf2pf2NTVjrxJvPL28O9lWZ2DQBz8+SZ5xemo8dcxdkEHO4CuDjdN4ax
	 xuph1f+lB5yAYJ7sKwg1V7bNGxDqP8gFJI7fdIz0ulEvEpT3tff23EuSwbxbnNqXKNWia
	 1SgO+1J9imri3m/Jt+E8XAmqphvjXW6t1Sn2G4+pvg4nCyDiOARwuPI4q0ctSmS1jVQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797199422;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=/8fRC9E1ESbONwy+S1S/WCUSuBpHC1n1MG0Ifxj+Kns=;
	b=EVphBiKQx+gLG1dxbpBlMlVZr47bEaJeq5pwWYKHbne6sSgWBgsEQPoOuVKTM7IzIyjJ
	 lLwC+Yf3ZT+fC/ZD/BvtJ+6WBaq5cg+ob0SFO1GspTac2XOR+n2wBVnYn+fnynxR9QrIt
	 19aIJluC10oq8gQDlYY8HdnL6B1tEdiUxmKamNZOECwa59IRFCyhBdZBTCtCG1FYIwZwO
	 afVw2LtsLWlbFEYoY3/jMCjvtTQsiY69+wNOXP7hFRuiyo8BYC8J04NGXwMLJ3PW06HyJ
	 rEaKaC7SzFhirinc700BiWN3jW+eRqneTxZCTLeDEoHFbUIHF+KvOWROuGvOPq7cBkA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=OdIHmb7n;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797199422;
	bh=/8fRC9E1ESbONwy+S1S/WCUSuBpHC1n1MG0Ifxj+Kns=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=h6ZFt4GvNrE+8CeuI4JApar27rDDbnWiKIAB01TREF3HK/uxco7wFwuJ4M2cttoOU
	 qL6tzwpqSfYwwlz20xmbjCbXVbc172c2n07OtgKAvGgu9GN2lyE83x4O5O8jJG9TpI
	 Tq8aEyRRB9YI1tybjqW22MYOu0kQUf/ImB6MViTosnlJIpg5iUxkigRfVYrNoksnCo
	 Z9datOM7wjwtEZP0DXFqtd5jJqaJ7sGd+Al5pmHI3smc6oCCGwg0owcNjforKKvJ9q
	 DftQ5p1BDc2KYsTbJwcOW92HvC40K4Cnh4bypGt3sLpjRWuMs+sgkKF//fwIHoPl0b
	 Gdxrn1dp5jdsw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3907780E86;
	Sun, 13 Dec 2026 22:03:42 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 592DE364
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:03:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3E59980E86
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:03:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PDll7J1_kwBp for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 22:03:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9CB8780DB3
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.147;
 helo=smtpweb147.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=OdIHmb7n
Received: from smtpweb147.aruba.it (smtpweb147.aruba.it [62.149.158.147])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9CB8780DB3
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:03:38 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id crfNxqTtSyeI3crfOxOxfK; Sun, 13 Dec 2026 23:03:38 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797199418; bh=Dp7rJ4Vk4vjKmBfs6f7s6zZ2AkAUVsCvEZIaPMOD4Lg=;
 h=From:To:Subject:Date:MIME-Version;
 b=OdIHmb7nJSTzUC2O2XJlCDsS2TzWYGD4ItR4ezzbbuRRCM6r88IFuGFg0lWxd9c9X
 0CRA+C0ocOCWteR9R4MScmYvpsih5vR57MkK4+0k36PyLtrgjvA+XM3aRZ6wXXXfCl
 /cOSaJyH+z2raHVu7avrmaTfoh2aXtgE+nCZnSpjPNeiiM/pAjXxevBAzLkJ5GKhAJ
 hPffAGYVG5dg0k+55379yd9SUj8T219fHh9ardA8V3v66wQsCaqUSlxZJAPPz5ZN3I
 h3Ignv8LlLM7DQNOEXAnqBF7xh+uU3YSYuyYdVMLWCXIH69UuemBNy9PecpANpmtOW
 3Fxg9xNAsKZpg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Sun, 13 Dec 2026 23:03:37 +0100
Message-ID: <684ac46a165e4fc31e29a4c4f522bd8ef0d79487.1797197848.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797197848.git.giulio.benetti@benettiengineering.com>
References: <cover.1797197848.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfDincbFvq2RXxQqI/a6FUECYp5Uc/gFtiJ1t51YgkRmaby/IoYYlxBCZ0kKNlFfV6epcDuitVkGbOoi9etv1H1dfxzHISZTXoLYCDyQ1dwZu2heTukxa
 y6JPQyctb4g4//wv/gmsjFGu9jUGXcAOUEwIJQLfuRW4e18tWaHFdDmastkBA5iFeFRx3WSDty/8qy+cwOT+c0hik+ifHKtCy1KPv3jiLIZqWUMWwRdHQ/Iz
 HeiejBKV7fFZYgBW8BZ/Mur0awbbScLIWiJC0IUCHzFwo9DTN2UGgrOwiyI3MucCmTYLJz2ILfNDmCKas54VGREmExzO64CTO/nIq2G4Ex0=
Subject: [Buildroot] [PATCH v7 09/17] support/testing: add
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
	NUMERIC_HTTP_ADDR,SPF_HELO_PASS,USER_AGENT_GIT,WEIRD_PORT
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
Changes v6 -> v7:
- check for 11.0.1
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
index fde7da33fb..335a1edb33 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1391,7 +1391,9 @@ F:	package/vim/
 F:	package/wilc-driver/
 F:	package/wireshark/
 F:	package/zlib-ng/
+F:	support/testing/tests/package/br2-external/aspnetcore-runtime/
 F:	support/testing/tests/package/br2-external/dotnet-runtime/
+F:	support/testing/tests/package/test_aspnetcore_runtime.py
 F:	support/testing/tests/package/test_dotnet_runtime.py
 F:	support/testing/tests/package/test_dotnet_runtime/
 F:	support/testing/tests/package/test_swugenerator.py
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
index 0000000000..e13c9de8b0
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
+        self.check_aspnetcore("11.0.1")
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
+        self.check_aspnetcore("11.0.1")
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
+        self.check_aspnetcore("11.0.1")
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
+        self.check_aspnetcore("11.0.1")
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
+        self.check_aspnetcore("11.0.1")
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
+        self.check_aspnetcore("11.0.1")
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
