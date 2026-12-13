Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 641F0606A338
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 22:03:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XH7SdOCO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=LboXZH/9
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 11E3380F23;
	Sun, 13 Dec 2026 22:03:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lZ29A0GCjJko; Sun, 13 Dec 2026 22:03:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5599D80CB6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797199399;
	b=PgXaMx6Cbg9wlbG0Cymi2eoFC7MFQXgByvUJALYXghqzZs/YKTucGfX36NMe09uRQVyt
	 8fRwSA6UWKgxTSN1pon/xMyh3jQmy4YN5/0W/taCfUatapxJOyJhJNC7z35rfmX73mzrt
	 Idub2i/4qWa0Ur4wAEFIBfwEsUm/kt8EVDOnTqFuSLvYpk39rfwHoqFmSgws92/Nml+9E
	 A5y2bupnVM4VDdtdyqnajaqbXZCa5IPIEo+Yw8PQt1HgNjyjrDHlToCnRLUljbjPcxoli
	 AWZbKrF8w/kR7l+4pHGz1UV0u0xP+BJz2LVsf4e3mHwoYbxjs2ZlJvUD21iN5Eio/7g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797199399;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=FxjzyFs87BLqMJ6s+1vSy3SQSKhhIE252HJNgzgCayE=;
	b=Uvm5q0Ya92G3n82YtkA0bBsXxsYRA9pyFqQHGRJ6p/lnv2fQj7lyjAkT+zhS00/VG39/
	 iE1Vbhx5Qb+gGOgzM8idLd6iHG/4nw1fg340peZ3g8bWg0nopHwYZc1lMRV/EX+KuTktY
	 BorVkFzz+IblH9sCgiecUi6snGzWef8e5O6qDgV08BWj+SqUDKNObsjy5rE8daKVGLqND
	 rBs+Us/WgxrEAe23akF1PaY8sUAqtb698EkbK5WitcgsoIghKqctdrXldBkQEbClt851W
	 uZ2BjF1LV9w9+Exqumou9/EVS2wvmaojEToJ1pennsQWsEnPXcb833BW6rK1N3cZRwQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797199399;
	bh=FxjzyFs87BLqMJ6s+1vSy3SQSKhhIE252HJNgzgCayE=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XH7SdOCOMIDSn2V4MEPz07xeP4hrFbQXxMTET4QPfkYty8jUFBhW92hSDl8srOKPc
	 SwkXMBQeGMkrsrFgYecYF0+BlDsUqsxv2ZjwNRl0lTA7YO3+sBJs6d/+ye8IUFt9sj
	 2ESHgCwLNGl2Sk/XdZhthcATt6XXlc3a1aTDfrNnZ8uNIzcICEUQ5QezjAVqEfRBNK
	 EMSlkJ6yn1enXZZiNulGG3ood8deTqOEFEvQMb8n0Z718RUEpfIpoLD2/poWUpFBPz
	 FQX/mmdYj8S+aj8UKI8OeSv5uExtkD7mdt3B6/L6QGfTdZ4u1fZYVhtu2Clvak9sSK
	 VQX4WAOvZuY4A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5599D80CB6;
	Sun, 13 Dec 2026 22:03:19 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 72F4B364
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:03:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 596C060607
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:03:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wMO8FVoW-CMn for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 22:03:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C0CF26063F
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.147;
 helo=smtpweb147.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=LboXZH/9
Received: from smtpweb147.aruba.it (smtpweb147.aruba.it [62.149.158.147])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C0CF26063F
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:03:11 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id creuxqTegyeI3creuxOxcC; Sun, 13 Dec 2026 23:03:09 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797199389; bh=+wyU6fffWTHf4X3K75kMcD+cq36U2jydzVLpgJPR7Ro=;
 h=From:To:Subject:Date:MIME-Version;
 b=LboXZH/9t4jS+tjUTqS38uoeIETXiDmQoT7WKJsbmXLTmjMvHxuml8maryq+Ly8DR
 OIx2hyabn5AN5T4Fa3ijg8qbjrlI1RFTDYwcJ+KuKG5WMoQj6y2XPyuT5h6nUUgAI4
 DPioILXJwVfDEMDMj2sJYtzE1WkVueh/TW5vMH6gwVbmMcW2F7KEyZBMl3jG7C5Rld
 OR+Q0MnjVZhuK5/5qoQsxHH13LkSqal4xUtdbvdLhtHwWeurabZHE8eDtSjanr563q
 ErYpaOvIeShCDs5Ty2dyjKlqOqLMGkDFkingIf153bTIxp5E9CAdxVYmal4+Hfyy2U
 QzBJakitZnOHQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Sun, 13 Dec 2026 23:03:06 +0100
Message-ID: <4522fd3814542aa611d10bfa68f40fe358d4e45b.1797197848.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797197848.git.giulio.benetti@benettiengineering.com>
References: <cover.1797197848.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBueQyGzEnQNtGiai3RoUbNSKZM2g8G2xXHCIxmbfU5xy+y0YIYyzq/yygyKdZ77NY3XpL/RQHFyxDm2/j0DBu7rsoeoGYqMw8HXg2qauRZ9TvTrTWR+
 RQ/Z5nGAFeZQIZrnu7c8Tb4EElw/jp93ujKyeTQhFDxKWgRD6yJLKX58KGJIQE2S8SbBNTvUmS30YqJaoCBNFq00rrIVzzrkgWgqnEF0dzNMUksv0vG27kwg
 hamjSLoD84+zGobNM/ZxBIQM62zjJ5xg/axSdYRBXvcJH+mJw2JiBV2BAuZErMwm5cv7oXGbGI0NwSXdNnAElhkjxajmb+bVCwwOzUxvFSk=
Subject: [Buildroot] [PATCH v7 03/17] support/testing: add dotnet-runtime
 runtime test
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

Check that the pre-built .NET runtime can be found and executed by the
dotnet host, without any environment variable or install_location
file, that the host reports the RID of the target, and that the ICU,
OpenSSL and Kerberos options install the libraries loaded at runtime,
on ARMv7-A hard-float, AArch64 and x86_64, with glibc and musl. Also
check that the files that are only used for debugging and for LTTng
tracing are not installed.

Then run a small application, built with the host .NET SDK, that uses
the JIT, the GC, threads, P/Invoke, ICU and OpenSSL: the dotnet host
commands above don't start the runtime itself.

On x86_64 a Haswell CPU is emulated, with AVX2 and without AVX-512 like
many real CPUs: the runtime uses AVX2 when it is available, for example
in the GC.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v6 -> v7:
- check for 11.0.1

Changes v5 -> v6:
- build an application with the host .NET SDK and run it on the
  target: the dotnet host commands don't start the runtime itself
- emulate a Haswell CPU instead of Nehalem on x86_64, to also test the
  AVX2 code of the runtime
- check that createdump, the debugger libraries and the LTTng tracing
  provider are not installed

Changes v4 -> v5:
- only 11.0
- also test musl, AArch64 and x86_64
- use the Bootlin toolchains, and build a kernel for AArch64 and x86_64
- check the RID reported by the host

Changes v3 -> v4:
- new patch
---
 DEVELOPERS                                    |   2 +
 .../br2-external/dotnet-runtime/Config.in     |   1 +
 .../br2-external/dotnet-runtime/external.desc |   1 +
 .../br2-external/dotnet-runtime/external.mk   |   1 +
 .../package/dotnet-hello/Config.in            |   6 +
 .../package/dotnet-hello/NuGet.config         |   6 +
 .../package/dotnet-hello/Program.cs           |  58 +++++
 .../package/dotnet-hello/dotnet-hello.csproj  |  11 +
 .../package/dotnet-hello/dotnet-hello.mk      |  25 +++
 .../tests/package/test_dotnet_runtime.py      | 209 ++++++++++++++++++
 10 files changed, 320 insertions(+)
 create mode 100644 support/testing/tests/package/br2-external/dotnet-runtime/Config.in
 create mode 100644 support/testing/tests/package/br2-external/dotnet-runtime/external.desc
 create mode 100644 support/testing/tests/package/br2-external/dotnet-runtime/external.mk
 create mode 100644 support/testing/tests/package/br2-external/dotnet-runtime/package/dotnet-hello/Config.in
 create mode 100644 support/testing/tests/package/br2-external/dotnet-runtime/package/dotnet-hello/NuGet.config
 create mode 100644 support/testing/tests/package/br2-external/dotnet-runtime/package/dotnet-hello/Program.cs
 create mode 100644 support/testing/tests/package/br2-external/dotnet-runtime/package/dotnet-hello/dotnet-hello.csproj
 create mode 100644 support/testing/tests/package/br2-external/dotnet-runtime/package/dotnet-hello/dotnet-hello.mk
 create mode 100644 support/testing/tests/package/test_dotnet_runtime.py

diff --git a/DEVELOPERS b/DEVELOPERS
index a498bf5ab7..956bcaf730 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1391,6 +1391,8 @@ F:	package/vim/
 F:	package/wilc-driver/
 F:	package/wireshark/
 F:	package/zlib-ng/
+F:	support/testing/tests/package/br2-external/dotnet-runtime/
+F:	support/testing/tests/package/test_dotnet_runtime.py
 F:	support/testing/tests/package/test_swugenerator.py
 F:	support/testing/tests/package/test_swupdate.py
 F:	support/testing/tests/package/test_swupdate/
diff --git a/support/testing/tests/package/br2-external/dotnet-runtime/Config.in b/support/testing/tests/package/br2-external/dotnet-runtime/Config.in
new file mode 100644
index 0000000000..ebe5cdb432
--- /dev/null
+++ b/support/testing/tests/package/br2-external/dotnet-runtime/Config.in
@@ -0,0 +1 @@
+source "$BR2_EXTERNAL_DOTNET_RUNTIME_PATH/package/dotnet-hello/Config.in"
diff --git a/support/testing/tests/package/br2-external/dotnet-runtime/external.desc b/support/testing/tests/package/br2-external/dotnet-runtime/external.desc
new file mode 100644
index 0000000000..2e2dc56ec8
--- /dev/null
+++ b/support/testing/tests/package/br2-external/dotnet-runtime/external.desc
@@ -0,0 +1 @@
+name: DOTNET_RUNTIME
diff --git a/support/testing/tests/package/br2-external/dotnet-runtime/external.mk b/support/testing/tests/package/br2-external/dotnet-runtime/external.mk
new file mode 100644
index 0000000000..4762304cd4
--- /dev/null
+++ b/support/testing/tests/package/br2-external/dotnet-runtime/external.mk
@@ -0,0 +1 @@
+include $(sort $(wildcard $(BR2_EXTERNAL_DOTNET_RUNTIME_PATH)/package/*/*.mk))
diff --git a/support/testing/tests/package/br2-external/dotnet-runtime/package/dotnet-hello/Config.in b/support/testing/tests/package/br2-external/dotnet-runtime/package/dotnet-hello/Config.in
new file mode 100644
index 0000000000..ad008868d0
--- /dev/null
+++ b/support/testing/tests/package/br2-external/dotnet-runtime/package/dotnet-hello/Config.in
@@ -0,0 +1,6 @@
+config BR2_PACKAGE_DOTNET_HELLO
+	bool "dotnet hello"
+	depends on BR2_PACKAGE_DOTNET_RUNTIME
+	depends on BR2_PACKAGE_HOST_DOTNET_SDK_BIN_HOST_ARCH_SUPPORTS
+	help
+	  Simple application for testing dotnet-runtime
diff --git a/support/testing/tests/package/br2-external/dotnet-runtime/package/dotnet-hello/NuGet.config b/support/testing/tests/package/br2-external/dotnet-runtime/package/dotnet-hello/NuGet.config
new file mode 100644
index 0000000000..a3f3aea61c
--- /dev/null
+++ b/support/testing/tests/package/br2-external/dotnet-runtime/package/dotnet-hello/NuGet.config
@@ -0,0 +1,6 @@
+<?xml version="1.0" encoding="utf-8"?>
+<configuration>
+  <packageSources>
+    <clear />
+  </packageSources>
+</configuration>
diff --git a/support/testing/tests/package/br2-external/dotnet-runtime/package/dotnet-hello/Program.cs b/support/testing/tests/package/br2-external/dotnet-runtime/package/dotnet-hello/Program.cs
new file mode 100644
index 0000000000..390481115d
--- /dev/null
+++ b/support/testing/tests/package/br2-external/dotnet-runtime/package/dotnet-hello/Program.cs
@@ -0,0 +1,58 @@
+using System.Globalization;
+using System.Runtime.InteropServices;
+using System.Security.Cryptography;
+using System.Text;
+
+// Exercises the runtime itself (JIT, GC, threads, P/Invoke) and the
+// libraries that it loads at run time (ICU, OpenSSL).
+
+Console.WriteLine($"Hello from .NET {Environment.Version} on {RuntimeInformation.RuntimeIdentifier}");
+
+// P/Invoke into the C library
+Console.WriteLine($"getpid: {(Native.getpid() == Environment.ProcessId ? "OK" : "FAIL")}");
+
+// GC: many allocations, with references between objects
+var nodes = new List<Node>();
+for (int i = 0; i < 500_000; i++)
+{
+    var n = new Node(i);
+    if (nodes.Count > 0)
+        n.Next = nodes[i % nodes.Count];
+    nodes.Add(n);
+    if (nodes.Count > 50_000)
+        nodes.RemoveRange(0, 25_000);
+}
+GC.Collect();
+Console.WriteLine($"GC: {(GC.CollectionCount(0) > 0 ? "OK" : "FAIL")}");
+
+// Threads, and loops that are hot enough to be compiled again by the
+// tiered JIT
+long total = 0;
+Parallel.For(0, 4, i =>
+{
+    long sum = 0;
+    for (int j = 0; j < 2_000_000; j++)
+        sum += j % 7;
+    Interlocked.Add(ref total, sum);
+});
+Console.WriteLine($"Threads: {total}");
+
+// ICU: culture data is not available in the invariant mode
+var it = CultureInfo.GetCultureInfo("it-IT");
+Console.WriteLine($"ICU: {1234567.89.ToString("N2", it)} {it.DateTimeFormat.GetMonthName(12)}");
+
+// OpenSSL
+var hash = SHA256.HashData(Encoding.UTF8.GetBytes("Buildroot"));
+Console.WriteLine($"SHA256: {Convert.ToHexString(hash).ToLowerInvariant()}");
+
+sealed class Node(int value)
+{
+    public int Value = value;
+    public Node? Next;
+}
+
+static partial class Native
+{
+    [LibraryImport("libc")]
+    internal static partial int getpid();
+}
diff --git a/support/testing/tests/package/br2-external/dotnet-runtime/package/dotnet-hello/dotnet-hello.csproj b/support/testing/tests/package/br2-external/dotnet-runtime/package/dotnet-hello/dotnet-hello.csproj
new file mode 100644
index 0000000000..8243a8f6d2
--- /dev/null
+++ b/support/testing/tests/package/br2-external/dotnet-runtime/package/dotnet-hello/dotnet-hello.csproj
@@ -0,0 +1,11 @@
+<Project Sdk="Microsoft.NET.Sdk">
+  <PropertyGroup>
+    <OutputType>Exe</OutputType>
+    <TargetFramework>net11.0</TargetFramework>
+    <ImplicitUsings>enable</ImplicitUsings>
+    <Nullable>enable</Nullable>
+    <AllowUnsafeBlocks>true</AllowUnsafeBlocks>
+    <UseAppHost>false</UseAppHost>
+    <NuGetAudit>false</NuGetAudit>
+  </PropertyGroup>
+</Project>
diff --git a/support/testing/tests/package/br2-external/dotnet-runtime/package/dotnet-hello/dotnet-hello.mk b/support/testing/tests/package/br2-external/dotnet-runtime/package/dotnet-hello/dotnet-hello.mk
new file mode 100644
index 0000000000..c74ae2f72e
--- /dev/null
+++ b/support/testing/tests/package/br2-external/dotnet-runtime/package/dotnet-hello/dotnet-hello.mk
@@ -0,0 +1,25 @@
+################################################################################
+#
+# dotnet hello
+#
+################################################################################
+
+DOTNET_HELLO_DEPENDENCIES = host-dotnet-sdk-bin dotnet-runtime
+
+define DOTNET_HELLO_BUILD_CMDS
+	cp $(DOTNET_HELLO_PKGDIR)/dotnet-hello.csproj \
+		$(DOTNET_HELLO_PKGDIR)/NuGet.config \
+		$(DOTNET_HELLO_PKGDIR)/Program.cs $(@D)/
+	cd $(@D) && $(HOST_DOTNET_SDK_BIN_ENV) \
+		DOTNET_CLI_HOME=$(@D)/.dotnet-home \
+		NUGET_PACKAGES=$(@D)/.nuget \
+		$(HOST_DIR)/bin/dotnet publish -c Release -o $(@D)/publish \
+		-nodeReuse:false
+endef
+
+define DOTNET_HELLO_INSTALL_TARGET_CMDS
+	mkdir -p $(TARGET_DIR)/opt/dotnet-hello
+	cp -a $(@D)/publish/. $(TARGET_DIR)/opt/dotnet-hello/
+endef
+
+$(eval $(generic-package))
diff --git a/support/testing/tests/package/test_dotnet_runtime.py b/support/testing/tests/package/test_dotnet_runtime.py
new file mode 100644
index 0000000000..4c6b452850
--- /dev/null
+++ b/support/testing/tests/package/test_dotnet_runtime.py
@@ -0,0 +1,209 @@
+import os
+
+import infra
+import infra.basetest
+
+
+class TestDotnetRuntimeBase(infra.basetest.BRTest):
+    br2_external = [infra.filepath("tests/package/br2-external/dotnet-runtime")]
+    config = \
+        """
+        BR2_TOOLCHAIN_EXTERNAL=y
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN=y
+        BR2_PACKAGE_DOTNET_RUNTIME=y
+        BR2_PACKAGE_DOTNET_RUNTIME_ICU=y
+        BR2_PACKAGE_DOTNET_RUNTIME_OPENSSL=y
+        BR2_PACKAGE_DOTNET_RUNTIME_KRB5=y
+        BR2_PACKAGE_DOTNET_HELLO=y
+        BR2_TARGET_ROOTFS_CPIO=y
+        # BR2_TARGET_ROOTFS_TAR is not set
+        """
+
+    def check_runtime(self, version):
+        self.login()
+
+        # The dotnet host must be in the PATH, and must find the
+        # runtime in its default location, without any environment
+        # variable or /etc/dotnet/install_location file.
+        out, ret = self.emulator.run("dotnet --list-runtimes", timeout=60)
+        self.assertEqual(ret, 0)
+        self.assertIn(f"Microsoft.NETCore.App {version} "
+                      "[/usr/share/dotnet/shared/Microsoft.NETCore.App]",
+                      out)
+        self.assertRunOk("test ! -e /etc/dotnet/install_location")
+
+        # createdump and the debugger libraries are only installed
+        # with BR2_ENABLE_RUNTIME_DEBUG, and the LTTng tracing provider
+        # is not installed.
+        fw = f"/usr/share/dotnet/shared/Microsoft.NETCore.App/{version}"
+        for f in ["createdump", "libmscordaccore.so", "libmscordbi.so",
+                  "libcoreclrtraceptprovider.so"]:
+            self.assertRunOk(f"test ! -e {fw}/{f}")
+
+        # The host must report the RID of the target, including the C
+        # library, that it uses to find the native assets of the
+        # applications.
+        libc = "musl-" if "_MUSL_STABLE=y" in self.config else ""
+        out, ret = self.emulator.run("dotnet --info", timeout=60)
+        self.assertEqual(ret, 0)
+        rids = [line.split()[1] for line in out
+                if line.strip().startswith("RID:")]
+        self.assertEqual(rids, [f"linux-{libc}{self.rid_arch}"])
+
+        # The libraries loaded at runtime by the runtime must be
+        # installed.
+        self.assertRunOk("ls /usr/lib/libicuuc.so.* /usr/lib/libicui18n.so.*")
+        self.assertRunOk("ls /usr/lib/libssl.so.* /usr/lib/libcrypto.so.*")
+        self.assertRunOk("ls /usr/lib/libgssapi_krb5.so.2")
+
+        # Run an application built with the .NET SDK, that uses the
+        # JIT, the GC, threads, P/Invoke, ICU and OpenSSL.
+        out, ret = self.emulator.run("dotnet /opt/dotnet-hello/dotnet-hello.dll",
+                                     timeout=120)
+        self.assertEqual(ret, 0)
+        self.assertEqual(out, [
+            f"Hello from .NET {version} on linux-{libc}{self.rid_arch}",
+            "getpid: OK",
+            "GC: OK",
+            "Threads: 23999980",
+            "ICU: 1.234.567,89 dicembre",
+            "SHA256: e9dc6df8a582eb46f15a2b2384e428d1"
+            "060411de8f7b62758d34967f1eb47c9b",
+        ])
+
+
+class TestDotnetRuntimeArm(TestDotnetRuntimeBase):
+    rid_arch = "arm"
+
+    # The .NET runtime needs ARMv7-A with the hard-float ABI on ARM,
+    # so infra.basetest.BASIC_TOOLCHAIN_CONFIG can't be used.
+    config = TestDotnetRuntimeBase.config + \
+        """
+        BR2_arm=y
+        BR2_cortex_a9=y
+        BR2_ARM_ENABLE_NEON=y
+        BR2_ARM_ENABLE_VFP=y
+        BR2_TARGET_GENERIC_GETTY_PORT="ttyAMA0"
+        """
+
+    def login(self):
+        img = os.path.join(self.builddir, "images", "rootfs.cpio")
+        self.emulator.boot(arch="armv7",
+                           kernel="builtin",
+                           options=["-m", "512M", "-initrd", img])
+        self.emulator.login()
+
+
+class TestDotnetRuntimeAarch64(TestDotnetRuntimeBase):
+    rid_arch = "arm64"
+
+    config = TestDotnetRuntimeBase.config + \
+        """
+        BR2_aarch64=y
+        BR2_TARGET_GENERIC_GETTY_PORT="ttyAMA0"
+        BR2_LINUX_KERNEL=y
+        BR2_LINUX_KERNEL_CUSTOM_VERSION=y
+        BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="6.18.21"
+        BR2_LINUX_KERNEL_USE_CUSTOM_CONFIG=y
+        BR2_LINUX_KERNEL_CUSTOM_CONFIG_FILE="board/qemu/aarch64-virt/linux.config"
+        BR2_LINUX_KERNEL_NEEDS_HOST_OPENSSL=y
+        """
+
+    def login(self):
+        img = os.path.join(self.builddir, "images", "rootfs.cpio")
+        kernel = os.path.join(self.builddir, "images", "Image")
+        self.emulator.boot(arch="aarch64",
+                           kernel=kernel,
+                           kernel_cmdline=["console=ttyAMA0"],
+                           options=["-M", "virt", "-cpu", "cortex-a57",
+                                    "-m", "1G", "-initrd", img])
+        self.emulator.login()
+
+
+class TestDotnetRuntimeX8664(TestDotnetRuntimeBase):
+    rid_arch = "x64"
+
+    config = TestDotnetRuntimeBase.config + \
+        """
+        BR2_x86_64=y
+        BR2_x86_corei7=y
+        BR2_TARGET_GENERIC_GETTY_PORT="ttyS0"
+        BR2_LINUX_KERNEL=y
+        BR2_LINUX_KERNEL_CUSTOM_VERSION=y
+        BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="6.18.21"
+        BR2_LINUX_KERNEL_USE_CUSTOM_CONFIG=y
+        BR2_LINUX_KERNEL_CUSTOM_CONFIG_FILE="board/qemu/x86_64/linux.config"
+        BR2_LINUX_KERNEL_NEEDS_HOST_LIBELF=y
+        """
+
+    def login(self):
+        img = os.path.join(self.builddir, "images", "rootfs.cpio")
+        kernel = os.path.join(self.builddir, "images", "bzImage")
+        self.emulator.boot(arch="x86_64",
+                           kernel=kernel,
+                           kernel_cmdline=["console=ttyS0"],
+                           # A CPU with AVX2 and without AVX-512, like many
+                           # real ones: the runtime has code paths for both.
+                           options=["-cpu", "Haswell",
+                                    "-m", "1G", "-initrd", img])
+        self.emulator.login()
+
+
+class TestDotnetRuntimeBinArmGlibc(TestDotnetRuntimeArm):
+    config = TestDotnetRuntimeArm.config + \
+        """
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_ARMV7_EABIHF_GLIBC_STABLE=y
+        """
+
+    def test_run(self):
+        self.check_runtime("11.0.1")
+
+
+class TestDotnetRuntimeBinArmMusl(TestDotnetRuntimeArm):
+    config = TestDotnetRuntimeArm.config + \
+        """
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_ARMV7_EABIHF_MUSL_STABLE=y
+        """
+
+    def test_run(self):
+        self.check_runtime("11.0.1")
+
+
+class TestDotnetRuntimeBinAarch64Glibc(TestDotnetRuntimeAarch64):
+    config = TestDotnetRuntimeAarch64.config + \
+        """
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_AARCH64_GLIBC_STABLE=y
+        """
+
+    def test_run(self):
+        self.check_runtime("11.0.1")
+
+
+class TestDotnetRuntimeBinAarch64Musl(TestDotnetRuntimeAarch64):
+    config = TestDotnetRuntimeAarch64.config + \
+        """
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_AARCH64_MUSL_STABLE=y
+        """
+
+    def test_run(self):
+        self.check_runtime("11.0.1")
+
+
+class TestDotnetRuntimeBinX8664Glibc(TestDotnetRuntimeX8664):
+    config = TestDotnetRuntimeX8664.config + \
+        """
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_X86_64_GLIBC_STABLE=y
+        """
+
+    def test_run(self):
+        self.check_runtime("11.0.1")
+
+
+class TestDotnetRuntimeBinX8664Musl(TestDotnetRuntimeX8664):
+    config = TestDotnetRuntimeX8664.config + \
+        """
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_X86_64_MUSL_STABLE=y
+        """
+
+    def test_run(self):
+        self.check_runtime("11.0.1")
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
