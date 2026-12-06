Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9FBE606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 17:10:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Jy/dQNSP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=LGs3AISj
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 485AD80F2C;
	Sun,  6 Dec 2026 17:10:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id u94WT7P3EzJi; Sun,  6 Dec 2026 17:10:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0574580F48
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796577020;
	b=P5KjSAIGPCyAaqwaH651oMWhKl9tMehMySz0yn8CClE/3yhWsbdqAXaV7W0wX4hczyan
	 LBvR/GpiLKJZ8CHpCf9gVFxeol8SE/kilpNwb+sIsv7uGn8PCkfbviTHzdhPPU+gIptd6
	 YzbwCPvBHdkbEsgt1k7mQOaaEob0QRJhEzIJOgvVXGJFgjK+/RtlcSlj8sSLDsuTSX7fS
	 mSzjdFxFykMPlzs1uvTpbqLxFttJ1Wu/MTo1Zt8QDu9qFhva8DEadS8ZuObPc0inBQTWb
	 V7twoQTDGn02JQKDrm8svHYWidSWNqGt9sipUiqOoI/2/nh0Wq3ODH6zZki3NdPJH7w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796577020;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=b0HFU4WMmfReXFbn0n8xQK6oHTeImMn2QmExHatvNkg=;
	b=JKsZN1VueyhFGw2SpFt6fzEpa3SzeH7hmtcAvdV4B/ULw1XQQyaZ43T6FlX2ak+fYVsy
	 8SVgL9Y2PA5kIRTpuqLzjPrI8LrL07DT6kD4FTyyeKbzpIx6Sk3m43FWpOX4bVwEXU+e4
	 ruEe5fpTbcxq2pcNZ0EabanGN/alzRVHTfHLxQ1VgIkjCW8qi1GQFQzAAGtULbFj9hCvT
	 24INr5YRoxhTqlQ0/ZuIrxlDxnKDV8dhKQlph5uTWlGz3Xzy2KarI89p79nzGM2TqcMI7
	 JriX3R7LStiD2Bwi7tf6DhXb+fNF8nd8DguTUea7Y1ItaBgAV5trpgUspuXoFzlG0cQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=LGs3AISj;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796577020;
	bh=b0HFU4WMmfReXFbn0n8xQK6oHTeImMn2QmExHatvNkg=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Jy/dQNSPK9VIFYTNVoOh00BRLMFC5PCOnCU8cqMmE5gosZjvZGufRs/GVnfuPTaiX
	 pKPB3sBulyej1bbpw8EBq6hS7GOxLKZOuTKcHmotTGw5myqQcAvUUhJtp78X9vlrex
	 UcP4NgiX5EfVSvZR2SZ6m6l3BZY5ug9T93ip1eEb/IpnIdSNxgfyVJX/6AcuNGInEz
	 YGr17F6k2g2/B9k12fP3v04YKJV+s1OuaaAwkagv5/1sAD8IucJXlY4t83oUE8Jy6J
	 NiAkqqD7DQmHPH1707JYTvCMN8K5kIjASrA++MQ+8lr1XlaBmzpiQ4vuvEe3L6Wrre
	 53DRqdNGx0G8w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0574580F48;
	Sun,  6 Dec 2026 17:10:20 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1CFE32C7
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 17:10:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 03C5080F29
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 17:10:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wfUyOGjIW7kB for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 17:10:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8248A80F26
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.146
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.146;
 helo=smtpcmd13146.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=LGs3AISj
Received: from smtpcmd13146.aruba.it (smtpcmd13146.aruba.it [62.149.156.146])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8248A80F26
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 17:10:13 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aFkYxvOinmE5TaFkZxhL9j; Sun, 06 Dec 2026 18:10:11 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796577011; bh=HUDK5n5Eo5mdnT0muPTwXoZKYOY8vVXYfRUsiRS0zuk=;
 h=From:To:Subject:Date:MIME-Version;
 b=LGs3AISj9vHX8SHl0kGxandng/gE+9OQV2BF/bUL824oVBEsfAsVHtY+28CBSX3dG
 lB8F1HH1EjA2F+8IgrdnYC+kqcwY8L06nvEMUEoswaZ8BEvDGb3EcwGbT0n4uey73i
 KmdHkVZkD4oRRw77FhdMY6oPfXIFbGxuzOqxy+jynqDAabg7IVdas6LX3c0Usse3eb
 qFCd2c8Zxq4wCppR1I+H1M25AM0+s7Ipq0Z431ecMryvnS628O9hG6tL8In8rIXXil
 uQ3aEU4e/0XkE4QaMyp+GyjWMoU60VyQmDTj+M1uCmPxuXwktxVWI9Dv44sO1jhZ2+
 eAjjorjLF5Ppg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Giulio Benetti <giulio.benetti+tekvox@benettiengineering.com>
Date: Sun,  6 Dec 2026 18:10:08 +0100
Message-ID: <20261206171010.2025053-3-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206171010.2025053-1-giulio.benetti@benettiengineering.com>
References: <20261206171010.2025053-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHeWxFMTFMflvyUyKzI7xa8diRQNqndTBhVNGE8LEMuEWrU9s7shs3LDmRXt5TDHqmvOZEM2UkTR9Yeqv6tgZtbNbhjTi68L6GwLnShlKHM0rdxk+S7A
 1hCN0B/m0k2ppJLQrEDdvohVbN0OK2FbVUFFdDgu4oDs/+6NXu5JTnd+hC5K0A/sg7GGV+S2QkiuPCTF+qvko+6Fc57/m1pA6jvcQeAdxnrRhHXbkza3AAo7
 rs8mkrKo7MJsGpW2AkUO0ayn+A8GJIWJVh/Xw6Qz0Ec16r3Oa0OZLoYL910OaDYA3+ssqF7aqtEC6lKxh4m1/mvyfOZIXj5mWcyNWZ9cgarpqiMpHnloos45
 GTeIyWP9Qr3uH/FM/+4r/+tLJss7GkNMfi/nLHbGKHeswd85ZA8=
Subject: [Buildroot] [PATCH v6 02/11] package/dotnet/dotnet-sdk-bin: new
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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
index 0000000000..9ebc0bb56a
--- /dev/null
+++ b/package/dotnet/dotnet-sdk-bin/dotnet-sdk-bin.hash
@@ -0,0 +1,6 @@
+# From https://builds.dotnet.microsoft.com/dotnet/release-metadata/11.0/releases.json
+sha512  cfa248bb1377606e868602fb5b4d66fa16b7546156593937d1982f7f2142e6ded76d71c4a26efdab99f87c46ab40c3c672ab1b57ef7fa25449efe5b140a55af4  dotnet-sdk-11.0.100-linux-arm64.tar.gz
+sha512  1bec9cca2ec689b1e80245b84f2b53c9441d1aa6daccf2ceb27490768bffa95954fa585bd275def31069d874d543d9ba9e6591fe9ade2dbd9f34ec5c0fd0050c  dotnet-sdk-11.0.100-linux-x64.tar.gz
+# Locally computed
+sha256  cfc21f5e8bd655ae997eec916138b707b1d290b83272c02a95c9f821b8c87310  LICENSE.txt
+sha256  d30078edf6426ec7ef9427b3048b407fee214d1eb7834a681a3a09290387d591  ThirdPartyNotices.txt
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
index 3037ba2271..87dfe696f6 100644
--- a/package/dotnet/dotnet.mk
+++ b/package/dotnet/dotnet.mk
@@ -7,6 +7,9 @@
 # All the .NET packages have the same version
 DOTNET_VERSION = 11.0.0
 
+# The .NET SDK that contains this version of the runtime
+DOTNET_SDK_VERSION = 11.0.100
+
 DOTNET_SITE = https://builds.dotnet.microsoft.com/dotnet
 
 # The .NET runtime identifier (RID) of the target, <OS>-<architecture>
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
