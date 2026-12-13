Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C06C606A327
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 22:03:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=psvtvwzR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=JnFxR3oy
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 576E66069F;
	Sun, 13 Dec 2026 22:03:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xznfFQWLWrhI; Sun, 13 Dec 2026 22:03:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4CE7060607
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797199396;
	b=hXFjTFlhNUOBR3cEhFSiHstcMrlUI4gZqrzTq+O2GJiPSRaMvhjS6eJKpE55bIIekvUT
	 Nis031ffUG7gvB5dNtb4osxAaEDQQZfhnM5nPDxdvm8c9x7hTd7PEwPCHqpMaHkS99F6d
	 dXD35yXq17/jhXT7kQsIiE5iWD7RLGW5qzEHINdNBEmnt6dxHBJ0QzF/HvZRMx+My26gS
	 Q3iC2ytPCZh+1kAO6Jl7Vp1aLraPC9jdims/Ipm/mpvp6TQlANvdPsGAJnEQxx12+0tYC
	 W9AdMYFFBUmuRdyi/zmBHJXvWWkhaxr/7Sg6Mq+s4fjVWlgTVSEznKw7hv8MN/7//Jw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797199396;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=VWN409EDFxCqyp3htHMNEBgu/sO8KCg1r+GG7A4/hdU=;
	b=nxZ34ni4NBzl/LM6C99q2ZmENpe+rPEUV+gQtrZNN6Kducqe27XAB/QXJq/4X4O5s9y5
	 cokAI0kAz4wCWice+aW6Uiqtf5aU7KHSy25TgWOIkmazP2kyt3tDqM7ltgv8HDZiJpWMy
	 I+53R4+5ws8yE39Kczzi8RR5ulN/OSlXvRuYcUHyiaDpDGTZ4a0agjykKiozvsl7I6aef
	 xE5OvpQnC9scYkVldtfLNaZ0fD2+uPUeQHVmvi9MNV0AudHtXL6J+EalUoVSaQrM6AS92
	 uk78RE1yJG/f1LQBmFj2Kw9unB3KeAeiQMvGbn0tuuJ8zokFtyvwnZTxV1+u9U7AXeA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=JnFxR3oy;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797199396;
	bh=VWN409EDFxCqyp3htHMNEBgu/sO8KCg1r+GG7A4/hdU=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=psvtvwzRgVb410Or7vVBl8cNYMLSEwl4eVodqwl7uVVG5uIsDAIoPJGavf4G1gMyh
	 4Mc4egV0Va4N6Fc6OOPlLFwlKUNskCeRMngTbNmSHlUn7GwvYn4ZOAbGkgIUwGGgOT
	 tjfB/rcxQEb4xUWOpkNOqFeSbI7Fl6ECG5vWl/txiUG5ZpJ5elnYi9+cBFn5S/FhLP
	 j6WHafwmB98commscRSkt3zuW2fzEcTlPCiGkCy+1LYkV8vHguu3s9mi/eyYTFux5A
	 11AlTt4OqPiv9nYBZgY+QRbwCx3B6Ql/ojFy9VYfhFo/N9vRzjadFBmkSSLG8XNiND
	 WiXJPZoizygww==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4CE7060607;
	Sun, 13 Dec 2026 22:03:16 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 539B9364
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:03:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 454F36068D
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:03:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L8UjDcJvUd11 for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 22:03:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AE2A560607
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.147;
 helo=smtpweb147.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=JnFxR3oy
Received: from smtpweb147.aruba.it (smtpweb147.aruba.it [62.149.158.147])
 by smtp3.osuosl.org (Postfix) with ESMTPS id AE2A560607
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:03:10 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id creuxqTegyeI3creuxOxc8; Sun, 13 Dec 2026 23:03:08 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797199388; bh=jnDWqXn+ixG6gyF63qtTfgw6Km78GvP0lPBZsbxQaNU=;
 h=From:To:Subject:Date:MIME-Version;
 b=JnFxR3oyGs+8SJ4cmRe6EyYfYP32NpVbsaMlfJUkNF0NnaP6sJyFi28+wLheaUBu7
 lJIN7mrD1M9A+Un8SVYiIBYv/holi9o38lMfHVbX8gQzo6Q4O8f4b1fSOyDvEWnjEa
 B6/USBKdTzDPe7lLee9eTRQPseVegD1MrHAhMh6K8qn/B1DNAk9YMnkPPvbgEgOkaC
 2Eeu2kqTcBhCTXs/qG8GVv7N/4+fe9SMV0qNetkfw+U+DxTzYfARnCEOTFSrPSRTfF
 BF04u9xnsNqUZkrbw5ZluhTD0NxDS0zIMdYGmA3EfYtu3m/RN23RZPsIJJIOXlQfw8
 Kbu8O3Jeey7PQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Giulio Benetti <giulio.benetti+tekvox@benettiengineering.com>
Date: Sun, 13 Dec 2026 23:03:05 +0100
Message-ID: <6fd71d7c2e51e69ffc97396c11c4fa72de59d276.1797197848.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797197848.git.giulio.benetti@benettiengineering.com>
References: <cover.1797197848.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBYbf9OCcEB8CYnRFoz4u4EDnlTw0mEXyjusq+XlaceIqdIjmk2QMWYoHqWsfwh/NgfIRBn5rr+lMMvrkknOLFqizILNPFsj244U94I+BqqmzA4itBNY
 xAU82mm788woX7Zo5MZ4KEn4UsM+h4tOSZxswYITxpLTUU83USbOte9G17SOC+k/zWw+6reRpw1h7qt6xzgtw+E31RVkRyqCbb7J1C0dufr8DrAW+CMl5uwr
 wf61rpCU4q1pY38gT6yLullHy6wKa+go/Vdxms2KghtSGbcgKHmx91xS9VKD0GFSJV6kew+3NS9nrE/qusvJcK70DKj79+pwkB6lsJVlfVlzctHO+ghWe/cv
 0cNqKwrvBrMN/Ry/oGAC3CPfEEsMYGGgXMqDAA9wmQ9dO8ux5io=
Subject: [Buildroot] [PATCH v7 02/17] package/dotnet/dotnet-sdk-bin: new
 host package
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

Add the pre-built .NET SDK provided by Microsoft, as a host package, to
build .NET applications and libraries. It is used by the dotnet-runtime
runtime test, to build the application that is run on the target.

Its version is in dotnet.mk, next to the version of the runtime that it
contains.

HOST_DOTNET_SDK_BIN_ENV is the environment to run it with: the SDK must
not depend on the ICU libraries of the build machine, nor leave build
servers running (compiler server, MSBuild nodes and MSBuild server).

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti+tekvox@benettiengineering.com>
---
Changes v6 -> v7:
- bump to 11.0.101, the SDK of 11.0.1: ThirdPartyNotices.txt has a new
  notice for ICU

Changes v5 -> v6:
- new patch
---
 package/Config.in.host                        |  1 +
 package/dotnet/Config.in.host                 |  1 +
 package/dotnet/dotnet-sdk-bin/Config.in.host  |  4 ++
 .../dotnet/dotnet-sdk-bin/dotnet-sdk-bin.hash |  6 +++
 .../dotnet/dotnet-sdk-bin/dotnet-sdk-bin.mk   | 41 +++++++++++++++++++
 package/dotnet/dotnet.mk                      |  3 ++
 6 files changed, 56 insertions(+)
 create mode 100644 package/dotnet/Config.in.host
 create mode 100644 package/dotnet/dotnet-sdk-bin/Config.in.host
 create mode 100644 package/dotnet/dotnet-sdk-bin/dotnet-sdk-bin.hash
 create mode 100644 package/dotnet/dotnet-sdk-bin/dotnet-sdk-bin.mk

diff --git a/package/Config.in.host b/package/Config.in.host
index 595caf9e7f..5ee4c5ec6a 100644
--- a/package/Config.in.host
+++ b/package/Config.in.host
@@ -30,6 +30,7 @@ menu "Host utilities"
 	source "package/dfu-util/Config.in.host"
 	source "package/dos2unix/Config.in.host"
 	source "package/dosfstools/Config.in.host"
+	source "package/dotnet/Config.in.host"
 	source "package/doxygen/Config.in.host"
 	source "package/dracut/Config.in.host"
 	source "package/dtc/Config.in.host"
diff --git a/package/dotnet/Config.in.host b/package/dotnet/Config.in.host
new file mode 100644
index 0000000000..9a193ee06f
--- /dev/null
+++ b/package/dotnet/Config.in.host
@@ -0,0 +1 @@
+source "package/dotnet/dotnet-sdk-bin/Config.in.host"
diff --git a/package/dotnet/dotnet-sdk-bin/Config.in.host b/package/dotnet/dotnet-sdk-bin/Config.in.host
new file mode 100644
index 0000000000..6e26422ffa
--- /dev/null
+++ b/package/dotnet/dotnet-sdk-bin/Config.in.host
@@ -0,0 +1,4 @@
+config BR2_PACKAGE_HOST_DOTNET_SDK_BIN_HOST_ARCH_SUPPORTS
+	bool
+	default y if BR2_HOSTARCH = "aarch64"
+	default y if BR2_HOSTARCH = "x86_64"
diff --git a/package/dotnet/dotnet-sdk-bin/dotnet-sdk-bin.hash b/package/dotnet/dotnet-sdk-bin/dotnet-sdk-bin.hash
new file mode 100644
index 0000000000..5e0e272fab
--- /dev/null
+++ b/package/dotnet/dotnet-sdk-bin/dotnet-sdk-bin.hash
@@ -0,0 +1,6 @@
+# From https://builds.dotnet.microsoft.com/dotnet/release-metadata/11.0/releases.json
+sha512  cb8d2352cd729ecfdbf77df0f4fcd35304913bf4a6ad446c07a83b88190a51ec95a643372deca51e5d5ae24a7e539f347daefb7f8b3a20daf7c84d7d6847de7e  dotnet-sdk-11.0.101-linux-arm64.tar.gz
+sha512  295c0ef8402bc44557afca3ec502aae5cff0fd3b0311e3aa617b15b04d5346bec039012c109fc27f116ab4db2b96f3af0846d72b38dfc5fd7d1aa2c0fc2d6c06  dotnet-sdk-11.0.101-linux-x64.tar.gz
+# Locally computed
+sha256  cfc21f5e8bd655ae997eec916138b707b1d290b83272c02a95c9f821b8c87310  LICENSE.txt
+sha256  837cceee3c6c32726edbc08ae9f07c45be7d50191e318b7e2f9a2ec103723c29  ThirdPartyNotices.txt
diff --git a/package/dotnet/dotnet-sdk-bin/dotnet-sdk-bin.mk b/package/dotnet/dotnet-sdk-bin/dotnet-sdk-bin.mk
new file mode 100644
index 0000000000..1ed7c21c08
--- /dev/null
+++ b/package/dotnet/dotnet-sdk-bin/dotnet-sdk-bin.mk
@@ -0,0 +1,41 @@
+################################################################################
+#
+# dotnet-sdk-bin
+#
+################################################################################
+
+DOTNET_SDK_BIN_VERSION = $(DOTNET_SDK_VERSION)
+DOTNET_SDK_BIN_SITE = $(DOTNET_SITE)/Sdk/$(DOTNET_SDK_BIN_VERSION)
+DOTNET_SDK_BIN_SOURCE = dotnet-sdk-$(DOTNET_SDK_BIN_VERSION)-linux-$(if $(filter aarch64,$(HOSTARCH)),arm64,x64).tar.gz
+DOTNET_SDK_BIN_STRIP_COMPONENTS = 0
+DOTNET_SDK_BIN_LICENSE = MIT, Apache-2.0, BSD-2-Clause, BSD-3-Clause, \
+	Zlib, CC0-1.0, Unicode-DFS-2016, Public Domain
+DOTNET_SDK_BIN_LICENSE_FILES = LICENSE.txt ThirdPartyNotices.txt
+DOTNET_SDK_BIN_CPE_ID_VENDOR = microsoft
+DOTNET_SDK_BIN_CPE_ID_PRODUCT = .net_sdk
+
+# Only a relative symlink is installed in $(HOST_DIR)/bin: the host
+# resolves it, and finds the SDK and the runtime next to the real file.
+define HOST_DOTNET_SDK_BIN_INSTALL_CMDS
+	mkdir -p $(HOST_DIR)/share/dotnet-sdk $(HOST_DIR)/bin
+	cp -a $(@D)/dotnet $(@D)/host $(@D)/packs $(@D)/sdk \
+		$(@D)/sdk-manifests $(@D)/shared $(@D)/templates \
+		$(HOST_DIR)/share/dotnet-sdk/
+	ln -sf ../share/dotnet-sdk/dotnet $(HOST_DIR)/bin/dotnet
+endef
+
+# The SDK needs to write in the home directory, use NuGet packages from
+# a local directory only, and must not depend on the ICU libraries nor
+# leave build servers running.
+HOST_DOTNET_SDK_BIN_ENV = \
+	$(HOST_MAKE_ENV) \
+	DOTNET_ROOT=$(HOST_DIR)/share/dotnet-sdk \
+	DOTNET_CLI_TELEMETRY_OPTOUT=1 \
+	DOTNET_GENERATE_ASPNET_CERTIFICATE=false \
+	DOTNET_NOLOGO=1 \
+	DOTNET_SYSTEM_GLOBALIZATION_INVARIANT=1 \
+	MSBUILDDISABLENODEREUSE=1 \
+	MSBUILDUSESERVER=0 \
+	UseSharedCompilation=false
+
+$(eval $(host-generic-package))
diff --git a/package/dotnet/dotnet.mk b/package/dotnet/dotnet.mk
index 4ad227d907..7b4f422ff8 100644
--- a/package/dotnet/dotnet.mk
+++ b/package/dotnet/dotnet.mk
@@ -7,6 +7,9 @@
 # All the .NET packages have the same version
 DOTNET_VERSION = 11.0.1
 
+# The .NET SDK that contains this version of the runtime
+DOTNET_SDK_VERSION = 11.0.101
+
 DOTNET_SITE = https://builds.dotnet.microsoft.com/dotnet
 
 # The .NET runtime identifier (RID) of the target, <OS>-<architecture>
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
