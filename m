Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C91E4606A33F
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 22:03:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PP01ylt4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=AhoCVqcU
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8D46F80F4F;
	Sun, 13 Dec 2026 22:03:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id T3u9LQv6PF1N; Sun, 13 Dec 2026 22:03:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3E28A80EC7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797199426;
	b=cKTYYIkn68EnbOzc8S17B7nwJmR6KIh1VNEvrlAzQetEc3mxZDWM+I9Qft1o5A/O2EfA
	 2I6AZTcou0kZ3n0wFyEaG/SgBBMLxyGecZnUy3KrvnSUJSVfUVmli1fUePjJAgWdQepbQ
	 OkahqmbW2gVk525MrqU008RgLiebFD8Ejhg8iMw5hpb+9OX7TVlubEDbTpHsngqmveOuE
	 tYFkMgUdnEioO8NxvNU+sAP4S17CZ2NTDICFTlu6dQSuoI6unqbPVvOlFgPdL2NfmwVcC
	 xE3F5NsaeyqsCsKO/aY/JxjjIlHJUqEeaWqHc9EFbVztYXkjJhVrYTbFXRhEPXggYuw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797199426;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=HciKpP+5lhOhp1REDuSR9va7OUemjIhrJJuQHWfAvGk=;
	b=efSYFtXgYReJyOAnYU7XMiIwL/Iom61pdWN8rshAl/1dYbkUM2/VRc548nLnsGetZUtY
	 AOAe5sKgs8P5sqIUhTSdVFWKxsgxfiAL6JzL/MOsYA7MqCePDQnS7rH9FGPSTv1HNg3sC
	 8gynM5aYfMNKjh3R0KXUu3Nko6SV5g6BF4Tyt2q1U5jH18pcrDCznGGa3Xg+17HFVBKj1
	 9px267fCCYwhQGUhfDfLE0AqBaf+ofRGVbBT4otImkiUXo66+MlHkrlaJdKbuvYeV7H8I
	 R9uu6jkPPD3vjEyDw4T/d4Qt+/SVF7fPt/xFOuq0LYlPaL7pOxcnM29hReW3PN+MfHw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797199426;
	bh=HciKpP+5lhOhp1REDuSR9va7OUemjIhrJJuQHWfAvGk=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PP01ylt4Uj16B00OQ3L02osCkC3F4Un5Ciqu9Oo5fcxxhB9FrS4v+paHwzrF38cXN
	 oOa+ewaDFxi6PYAvRBea3EW8aPh/VhTyEq6rMkgFe6/hmO6DfW0dyMcDL5cENPOVLL
	 xHO1OxQgB1YMqzu56gvqGgOz8mG/rWC414jR419aHUOVDcQ+Y4VZHxwD99SozEBEfX
	 jGWNAc1sKj3Ar7+rL1+m9HqkUI5mVsRmDVU+8esnspetRg+BWcy2JA8VqNOAsOsleV
	 S/ihNU4W3/vhGJVan29qULVRtJKZ5hmP3BLSFgu3UMx0gXpWp2tI6dsWuRoteldLHN
	 HtzhMPO9fH6CA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3E28A80EC7;
	Sun, 13 Dec 2026 22:03:46 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id DF59BF3
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:03:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C53D240087
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:03:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id u8GpqgGdCVeR for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 22:03:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 350C2400E6
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.147;
 helo=smtpweb147.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=AhoCVqcU
Received: from smtpweb147.aruba.it (smtpweb147.aruba.it [62.149.158.147])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 350C2400E6
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:03:39 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id crfNxqTtSyeI3crfOxOxfF; Sun, 13 Dec 2026 23:03:38 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797199418; bh=vhRXEn/CEBlOJ5+GlkzZSgnQ/H/BbpSWxAvHDWdpLsE=;
 h=From:To:Subject:Date:MIME-Version;
 b=AhoCVqcU8HRBH71ACAR31wqL4gdHJBPblDnMi411E0wde9Z27l6rRUcPdOLywDh/i
 QwfiMP64WKJ/6wW9m0ZXAnFlzZiURbQVNSNP3AZEy/rReYFZUfXxpo2pbGIAnKJ5Ev
 2VDJdzshghT6m8hA9ejtKFx6zkWcZpgwHm0e9xiDieVmjdxPDeJ8CjD3kmfPwQdq/h
 G2cULDbhjpzFOgoX76DrCz5P03M55on28gQCEDbC9jDUTMLisuJ+cfdiY3+CkJTOZj
 NplOpL5xKETJ1zcp8owdVeSy7eTp71m1vbqt/Zr//C69O1q4hHBmrM9Hix4br33Cp8
 g7TB4rYIbKpBw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Giulio Benetti <giulio.benetti+tekvox@benettiengineering.com>
Date: Sun, 13 Dec 2026 23:03:36 +0100
Message-ID: <20cdfd9279f48f9b64329a7d0d4360fa09d2f8e9.1797197848.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797197848.git.giulio.benetti@benettiengineering.com>
References: <cover.1797197848.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfDincbFvq2RXxQqI/a6FUECYp5Uc/gFtiJ1t51YgkRmaby/IoYYlxBCZ0kKNlFfV6epcDuitVkGbOoi9etv1H1dfxzHISZTXoLYCDyQ1dwZu2heTukxa
 y6JPQyctb4g4//wv/gmsjFGu9jUGXcAOUEziTXhladMJg8A9H9WdjNJ2Vprf4whZPKH7e4EOiLoegBLz2qRiWtf3DBU8x75SeXY2UN1ggXo0MQkrNqlg05+f
 NbuqK1AtTtmWrZDxhXzCiNO6W41cSEUmogctJnnmk47hHGQc9sab9oDi9z+ZqXyExFtc0EPcG3aJUwCmPcshWNXbuSW5xbHoXjtEBcG3Q4B9lrcu0pJTYBEt
 ZypIVhEFFkNT6XM6tXdevjy4bAssxUT1/A/+1+ES8MrwBxjbENA=
Subject: [Buildroot] [PATCH v7 08/17] package/dotnet/aspnetcore-runtime-bin:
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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
Changes v6 -> v7:
- bump to 11.0.1: ThirdPartyNotices.txt has a new notice for
  ICU in 11.0.1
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
index 0000000000..0bcca0019f
--- /dev/null
+++ b/package/dotnet/aspnetcore-runtime-bin/aspnetcore-runtime-bin.hash
@@ -0,0 +1,10 @@
+# From https://builds.dotnet.microsoft.com/dotnet/release-metadata/11.0/releases.json
+sha512  946913f6f080e1a377d6205507b00d26103986e784f4636ddc4cf68b338705ed4377d827a515d3ec747902cc0775b5c9a7bc14db92a2abd30678c9555c0f35da  aspnetcore-runtime-11.0.1-linux-arm.tar.gz
+sha512  6eb30320c2dfeed911f0421bdde6d33b9f6ae1b176f296bde78932316644fb09f3235f8b090910e96f943851a38089ff02beed7fb88f5be0bffaa17341dba54c  aspnetcore-runtime-11.0.1-linux-arm64.tar.gz
+sha512  a8a75680e90c8a390c679ec22973a622644c363d57297bb20300939504e8009c0da7810531fb603517d7d4d46159923285ded063565610d2fc64d2dd7ed41628  aspnetcore-runtime-11.0.1-linux-musl-arm.tar.gz
+sha512  d8f5ad5e863ffdfafa457efb68edec09709575c75340317d3b4c4e38e05243f27cb40edab4f949abc2bc9f2bc3f8f9b3ba6ce3823ac96b13a8a68bc596a2b3ca  aspnetcore-runtime-11.0.1-linux-musl-arm64.tar.gz
+sha512  3d9660cc001f810ab9369cdb8da1b818493846885c18fb70366dc12feffadda468ef8843431ab7123192617591f0bbd240ceb55b22788391afc8c1d6dcb5c06f  aspnetcore-runtime-11.0.1-linux-musl-x64.tar.gz
+sha512  dd0209247d4d0502e72a41a4bee8466eb78e0c2684d9fe247c1cb6403d9f6f01fb289169a66d7cb4ac26f0aca0b88b987204278b5bada62066439d5534b851e9  aspnetcore-runtime-11.0.1-linux-x64.tar.gz
+# Locally computed
+sha256  cfc21f5e8bd655ae997eec916138b707b1d290b83272c02a95c9f821b8c87310  LICENSE.txt
+sha256  837cceee3c6c32726edbc08ae9f07c45be7d50191e318b7e2f9a2ec103723c29  ThirdPartyNotices.txt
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
