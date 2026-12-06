Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13122606A322
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 17:10:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=glkIuAIA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=AQjDW5oT
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D9DF0810BF;
	Sun,  6 Dec 2026 17:10:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SNowJJAOr1Zq; Sun,  6 Dec 2026 17:10:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7E05D81097
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796577046;
	b=MtWQ6YG2d2P4s9OrLmSgfyBLq+X3boOEHzCEV8PNjQpkivrn7/PGQgcV6bjLDEz+RZ9y
	 xqz8xugRg+HTy9TXK167S25t3VJGYcmMhfF2uijL4TMjWkjXYRPmymGcUZAHbLx4xhhfh
	 zxhn/wjVmsA48Y1TJU0V8q7sMzZ3yN95JYZ4DUdOeSgymv13Lh3ZQk+DzuMX93jb83chS
	 jxzyLOjT5+cLIdU3BcLN7IRs75CSx8eENXc6CSoCO1T8kQVUG3MmCzkmaqD2Aj4pzQsWp
	 Rk3YEDXAiF5N8OyNR60VtJUU3mPG9eIcuWXDRwzZDLDl9ydBSQXXcvixGgEGsqmqWSA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796577046;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=bqIb8d/gyokpaif+O08e3NCJAsu4gXPhtUeBda3l4Bg=;
	b=tE8fGfY5JRAodwUhRhzq8TBbASo/+St4wphJLGlUIXLXp7ydyel8ZceJL2aJwURiZnIi
	 tzC/rBYS+1/DnLvxmgecAclA/7OPJje+rZf042gTJQWlC9enpmPpnTUIvJ9MWerQV4v8o
	 N/P/B9BLsMkVmCaufw2uVVOTKho9L7tpFzSa/ODz6CODspftZp5FD3+S2xqRwnnHk+cMU
	 Z05iHWELxAAN4XPia6YvMNKCypP7xyjUJQXMEH4u1v10daX+9HkC8iAPdl6avIqcfYCi9
	 rSvZ2C0zQKzolgE5RTF5ZheXYrGAo4jFnbxXVVQTUQOUBljh/9RZaEeWe4+COGlW2/Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796577046;
	bh=bqIb8d/gyokpaif+O08e3NCJAsu4gXPhtUeBda3l4Bg=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=glkIuAIAloUaVzofvMM6bDkOHmD6wJg62EOV6gfmFxZJgkgmGicFQe8QaI3C2R+qD
	 qBpNzQu46+RmREhcOo0pidBUKE53htU3fZGbXVqKzJ2hNVzFh0PMJ3GlrmxN81q2rO
	 9ptlInppgj9OJaY/kLu8KVvhoAupFLvBWL2tMGQPbxschKd80C5+6uUu922Fpucsla
	 0S89VGxTFAeDUaC1NdlyowEBMCQfsbmVwXBXV4gqTBPsVeU7okh5k7qhvssXH1/zRx
	 F7PRjipp4WaKhzmcg+RMIfQO45pNq9BNbdhs5KVCJ2S6NAmz00KvIWAChgmAUQ/+Et
	 7LQ2TQiHnGgGQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7E05D81097;
	Sun,  6 Dec 2026 17:10:46 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 012962FF
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 17:10:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D8F02405E9
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 17:10:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3ymdk01r9hKT for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 17:10:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3FF554054D
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.101;
 helo=smtpcmd10101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=AQjDW5oT
Received: from smtpcmd10101.aruba.it (smtpcmd10101.aruba.it [62.149.156.101])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3FF554054D
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 17:10:39 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aFkyx3lj7W41baFkyx6ppf; Sun, 06 Dec 2026 18:10:37 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796577037; bh=gSXIz1K38comaffgJX1Fka7jtrND4hR/ihu1fY5nc6M=;
 h=From:To:Subject:Date:MIME-Version;
 b=AQjDW5oTIXByrF76gf/ubvSI9WYzGb7T7g/XLSZ6oMXk1gUhvWxgHFbtxP67m7575
 BBVKK2aWkz+/42GG123uNwVuwXfiiV8aXxlXtltrMSxBZ2TTK93668CcFPEvSpUhv5
 4pUhP1UaQfhRZUp+BbRC857JfaQ/BVzgiHLnIFLWdKDQB0tDKaKyl8QVdlVUYNCnvh
 lT9LGb0Uf3pol8Bi69oqNx4qSrNGi5wl1xKlhW7n9Uxa237QIZpgEK559yR1LOcfAk
 r47JZCcRR6mYcqLdWoG7BHjrB9iEF0vXZBZ12nY3MGuY9cDtbxw5FXqtA1+dj8nY2D
 Os49Uy4G0cP4A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Giulio Benetti <giulio.benetti+tekvox@benettiengineering.com>
Date: Sun,  6 Dec 2026 18:10:35 +0100
Message-ID: <20261206171036.2047267-4-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206171036.2047267-1-giulio.benetti@benettiengineering.com>
References: <20261206171010.2025053-1-giulio.benetti@benettiengineering.com>
 <20261206171036.2047267-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfLD+SWNBjZkHXT9UIAADO4hzoq3ZW2cmlADu9f5vUE/9oRvdy1J63AxJMJaOYqFblJ3vYpFvFEjhcUCYpjLCgK9rtd7/ZcFy/XadgoyZgCZ91OdpEe/j
 zTZoMlMT61Vt2mh4QLU2tEy8U0SCQGPZ0MoUcWLeQuZEdN5WUwTJ+8WqQcMp+PwklZpgUw16rFoq8b2OVChRuiNBRx1yKHmudtMv4VYHF48zIEtJ9ixvuqgj
 tp3YeCVq9eKB1k6mNVa7mAeqB7X1qdEA6C5erX034BFizZeLVai4jknR/fwggD0khz/azkc7T82A+kYrhEYNmA6Otfxc5jyPxwzHt4ozht29qqVg5TiLHUZS
 P4B37/VNXPejQQrhm0f1nwZIiMqvuyRjeBHstAp+Zyr+0VOsRyI=
Subject: [Buildroot] [PATCH v6 08/11] package/dotnet/aspnetcore-runtime-bin:
 new package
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

Add the pre-built ASP.NET Core runtime provided by Microsoft, the
Microsoft.AspNetCore.App shared framework that is needed to execute
ASP.NET Core applications.

Its tarball also contains the .NET runtime, that dotnet-runtime already
installs, so only the ASP.NET Core shared framework is installed, in the
same /usr/share/dotnet directory. It only contains managed code, but it
is precompiled (ReadyToRun), so there is a tarball for each architecture
and C library.

Also add an aspnetcore-runtime virtual package, so that a variant built
from source can be added later, like for dotnet-runtime.

The packages are added to the package/dotnet/ directory, and use the
version of dotnet.mk: the ASP.NET Core runtime and the .NET runtime
must have the same version.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti+tekvox@benettiengineering.com>
---
 package/dotnet/Config.in                      |  1 +
 .../aspnetcore-runtime-bin.hash               | 10 +++++++
 .../aspnetcore-runtime-bin.mk                 | 26 +++++++++++++++++
 package/dotnet/aspnetcore-runtime/Config.in   | 29 +++++++++++++++++++
 .../aspnetcore-runtime/aspnetcore-runtime.mk  |  7 +++++
 5 files changed, 73 insertions(+)
 create mode 100644 package/dotnet/aspnetcore-runtime-bin/aspnetcore-runtime-bin.hash
 create mode 100644 package/dotnet/aspnetcore-runtime-bin/aspnetcore-runtime-bin.mk
 create mode 100644 package/dotnet/aspnetcore-runtime/Config.in
 create mode 100644 package/dotnet/aspnetcore-runtime/aspnetcore-runtime.mk

diff --git a/package/dotnet/Config.in b/package/dotnet/Config.in
index 5b3e609d43..4e2ac93c9d 100644
--- a/package/dotnet/Config.in
+++ b/package/dotnet/Config.in
@@ -1 +1,2 @@
 source "package/dotnet/dotnet-runtime/Config.in"
+source "package/dotnet/aspnetcore-runtime/Config.in"
diff --git a/package/dotnet/aspnetcore-runtime-bin/aspnetcore-runtime-bin.hash b/package/dotnet/aspnetcore-runtime-bin/aspnetcore-runtime-bin.hash
new file mode 100644
index 0000000000..bc55a77adb
--- /dev/null
+++ b/package/dotnet/aspnetcore-runtime-bin/aspnetcore-runtime-bin.hash
@@ -0,0 +1,10 @@
+# From https://builds.dotnet.microsoft.com/dotnet/release-metadata/11.0/releases.json
+sha512  5a38a8168c6b24822c7755d282fcfeb81d6028ed475912b8cac100499b9bdd75b1ecb625042ee7236091d0eab5a370f8deb31ebee84e847ef84e5f5be4d400de  aspnetcore-runtime-11.0.0-linux-arm.tar.gz
+sha512  11a625c5a16627cfb301795670f3ee21deb40b0d1f16aca401251b3b5ab10205cb5ef84cdaa2725a4e6a9a627ecb9ee582318b76081503975fedab884ef7ea48  aspnetcore-runtime-11.0.0-linux-arm64.tar.gz
+sha512  d8db74f176c2e9d0074b5ef7469565d39fd40603af26ef4342cd539dd7038ecb85bb042ec203dd9fa7c689f37f940206e2f8befebceb7593be1fec3d60fd60e8  aspnetcore-runtime-11.0.0-linux-musl-arm.tar.gz
+sha512  1163ef70fc52191de898d64c3183a185d2ed0ed44fd61b512a27b8f3674f2c7b733da58e97e949135b4c72bd737799e79b019011ad49a806d970be79389e6301  aspnetcore-runtime-11.0.0-linux-musl-arm64.tar.gz
+sha512  63df27c6da3c6e0d95e575b9b17c655e4b92b06bec1ecc9992203501d29f6f9c7258af4b31be0aaa9659b1c7d0ecff3b393fa9c80b5bfffbdf9d0b95a6280feb  aspnetcore-runtime-11.0.0-linux-musl-x64.tar.gz
+sha512  4f94d65a7c534b82d25153e1c740d1a87d9bcbc9187935d69fb14f9dde5fb284e69302bde3fe2818ff96e9ac0c62d4385aaa68d8f6f3cb6002aa39c859a252f3  aspnetcore-runtime-11.0.0-linux-x64.tar.gz
+# Locally computed
+sha256  cfc21f5e8bd655ae997eec916138b707b1d290b83272c02a95c9f821b8c87310  LICENSE.txt
+sha256  d30078edf6426ec7ef9427b3048b407fee214d1eb7834a681a3a09290387d591  ThirdPartyNotices.txt
diff --git a/package/dotnet/aspnetcore-runtime-bin/aspnetcore-runtime-bin.mk b/package/dotnet/aspnetcore-runtime-bin/aspnetcore-runtime-bin.mk
new file mode 100644
index 0000000000..8b45f1b8c1
--- /dev/null
+++ b/package/dotnet/aspnetcore-runtime-bin/aspnetcore-runtime-bin.mk
@@ -0,0 +1,26 @@
+################################################################################
+#
+# aspnetcore-runtime-bin
+#
+################################################################################
+
+ASPNETCORE_RUNTIME_BIN_VERSION = $(DOTNET_VERSION)
+ASPNETCORE_RUNTIME_BIN_SITE = $(DOTNET_SITE)/aspnetcore/Runtime/$(ASPNETCORE_RUNTIME_BIN_VERSION)
+ASPNETCORE_RUNTIME_BIN_SOURCE = aspnetcore-runtime-$(ASPNETCORE_RUNTIME_BIN_VERSION)-$(DOTNET_RID).tar.gz
+ASPNETCORE_RUNTIME_BIN_STRIP_COMPONENTS = 0
+ASPNETCORE_RUNTIME_BIN_LICENSE = MIT, Apache-2.0, BSD-2-Clause, BSD-3-Clause, \
+	Zlib, CC0-1.0, Unicode-DFS-2016, Public Domain
+ASPNETCORE_RUNTIME_BIN_LICENSE_FILES = LICENSE.txt ThirdPartyNotices.txt
+ASPNETCORE_RUNTIME_BIN_CPE_ID_VENDOR = microsoft
+ASPNETCORE_RUNTIME_BIN_CPE_ID_PRODUCT = asp.net_core
+ASPNETCORE_RUNTIME_BIN_PROVIDES = aspnetcore-runtime
+
+# The tarball also contains the .NET runtime itself, which is installed
+# by dotnet-runtime: only install the ASP.NET Core shared framework.
+define ASPNETCORE_RUNTIME_BIN_INSTALL_TARGET_CMDS
+	mkdir -p $(TARGET_DIR)/usr/share/dotnet/shared
+	cp -a $(@D)/shared/Microsoft.AspNetCore.App \
+		$(TARGET_DIR)/usr/share/dotnet/shared/
+endef
+
+$(eval $(generic-package))
diff --git a/package/dotnet/aspnetcore-runtime/Config.in b/package/dotnet/aspnetcore-runtime/Config.in
new file mode 100644
index 0000000000..7df4050621
--- /dev/null
+++ b/package/dotnet/aspnetcore-runtime/Config.in
@@ -0,0 +1,29 @@
+config BR2_PACKAGE_ASPNETCORE_RUNTIME
+	bool "aspnetcore-runtime"
+	depends on BR2_PACKAGE_DOTNET_RUNTIME
+	depends on BR2_PACKAGE_DOTNET_RUNTIME_BIN_ARCH_SUPPORTS # pre-built
+	help
+	  The ASP.NET Core runtime (the Microsoft.AspNetCore.App shared
+	  framework), needed to execute ASP.NET Core applications.
+
+	  It is installed next to the .NET runtime, and is always the
+	  same version.
+
+	  https://learn.microsoft.com/aspnet/core/
+
+if BR2_PACKAGE_ASPNETCORE_RUNTIME
+
+# The pre-built runtime provided by Microsoft is the only provider
+config BR2_PACKAGE_ASPNETCORE_RUNTIME_BIN
+	bool
+	default y
+	select BR2_PACKAGE_HAS_ASPNETCORE_RUNTIME
+
+config BR2_PACKAGE_HAS_ASPNETCORE_RUNTIME
+	bool
+
+config BR2_PACKAGE_PROVIDES_ASPNETCORE_RUNTIME
+	string
+	default "aspnetcore-runtime-bin" if BR2_PACKAGE_ASPNETCORE_RUNTIME_BIN
+
+endif
diff --git a/package/dotnet/aspnetcore-runtime/aspnetcore-runtime.mk b/package/dotnet/aspnetcore-runtime/aspnetcore-runtime.mk
new file mode 100644
index 0000000000..4ae476e211
--- /dev/null
+++ b/package/dotnet/aspnetcore-runtime/aspnetcore-runtime.mk
@@ -0,0 +1,7 @@
+################################################################################
+#
+# aspnetcore-runtime
+#
+################################################################################
+
+$(eval $(virtual-package))
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
