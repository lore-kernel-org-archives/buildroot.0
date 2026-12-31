Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E786606A684
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 13:01:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=HnUbvabJ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 367B860765;
	Thu, 31 Dec 2026 13:01:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BbiJd2-xBRlS; Thu, 31 Dec 2026 13:01:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 51C9960802
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798722096;
	b=WAGT9E0aIhau2Xr0yE3E9xE4/tipU6Ua0pdGrO2TeDgiRR+jvBWeENU22n28e+C2JS/T
	 juIsgUt9tODnICkBw5nDEVrKUf25ZbYRYizD+HnyHGwU/f0QVjaEFnP+54QVlZyuodVg4
	 kYCaZLjl36ASz7/oJRWpsXqE2airZo0wnd/cHEp7T2v6sxEaYDMRcUKIRu7RdW+6jRbsQ
	 11MpKjxEB9FZgVl5ZGO9vYt93NDLxSjisE96Nfik35gy2y/EjjLgDf1In/s0wmZi0wq/N
	 lNvvDgllXzSpJMT5Vdeatbcj9XZVC2sSpgyGSTafrcDukKqLCI722McDYX80Q53L2Dg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798722096;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-Last-TLS-Session-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=F/xY2aRIxeB+CIgHlbQwOdlNLy9qLJMwxRwahTktnbc=;
	b=lkC0GEAGetz6Vk76qBwmX4fqTCP5/evqbXsSeMMPDoCBS0EUdqOD0XyYpB9OFiATT/Ef
	 t5M47DQ8RCKjUY47IN7d07fed1RQ1DFf+aWekAazXeXGVYIADZIFcCkkMPv8Trzzw/oAu
	 Br7A5+XDgEbKWBh2p4HbvETZNjd+mbZKxMuL75s4YAF8lbVB3ZowsM0Vn797m4I2cOo4n
	 ySlCaYw8H5e/0t/XIZAgf4IONZd0w0Ouul6rmpYU04uPB+LcEFLKk4+smMkzhXfarO+pQ
	 4tOU33bWG8xMrewEhYvJasfnr+XGVW1nqzxgwVXgrV/k0nt70s5+I+Q94JtqpO83egw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798722096;
	bh=F/xY2aRIxeB+CIgHlbQwOdlNLy9qLJMwxRwahTktnbc=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=HnUbvabJpw8ZmHs5tlvh9yFYiH4rUXo9f1XQKIeQDtNxyz3puRISH0gnPqLbDW1lc
	 eVWV1JV0VPPuJ7GgT/gnO4o6zX9uOLLJevlfPS1725XQorDojRVvoDWw1zNzYGbxah
	 qoyWc0tkuPDrgoBHn7SD24+H6+zyALa1GAS0o3//ZaEuzlmk/butTsTXolxT6aSXgO
	 GOZW4rmRmt56TqifzCcNa1CbpYekgf4CT3qDa3v5Cz3BupnfiShDKx02G9yF4MsJJm
	 s7XCmm7H8ZLvQ36kyOHNn9zEOGK0b1TWyNQ818r1nVSfcQcntSu8u/uzFiciTaxQAJ
	 vXhRWEJ94V9eQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 51C9960802;
	Thu, 31 Dec 2026 13:01:36 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 45C9B43
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 13:01:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3767E4005E
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 13:01:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ECL7D8tOYdkj for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 13:01:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 9ADCD40048
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9ADCD40048
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 13:01:28 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id BA86A1A0206
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 13:01:26 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 8893360343
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 13:01:26 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 4621011550051; Thu, 31 Dec 2026 14:01:24 +0100 (CET)
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Thu, 31 Dec 2026 14:01:18 +0100
Message-ID: <20261231130121.49176-1-thomas.petazzoni@bootlin.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH 1/2] package/mender-connect: propagate
 dependencies of mender
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When mender was updated to version 5.2.0, which is now written in C++
instead of Go, the new dependencies of package/mender were not
propagated to package/mender-connect, even though mender-connect
selects mender.

This commit properly propagates those dependencies, which also to fix
the following autobuilder failure:

Makefile:588: *** boost is in the dependency chain of mender that has added it to its _DEPENDENCIES variable without selecting it or depending on it from Config.in.  Stop.

Fixes: https://autobuild.buildroot.org/results/11ec9d85bb2458328367b836bd9e20e464ab3543/
Fixes: 34c6f77f89aee44e4e324646c3700c79442e2f8c ("package/mender: bump to version 5.2.0")
Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
---
 package/mender-connect/Config.in | 26 +++++++++++++++++++++-----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/package/mender-connect/Config.in b/package/mender-connect/Config.in
index d478e468c2..fd3735f24c 100644
--- a/package/mender-connect/Config.in
+++ b/package/mender-connect/Config.in
@@ -2,9 +2,14 @@ config BR2_PACKAGE_MENDER_CONNECT
 	bool "mender-connect"
 	depends on BR2_PACKAGE_HOST_GO_TARGET_ARCH_SUPPORTS
 	depends on BR2_PACKAGE_HOST_GO_TARGET_CGO_LINKING_SUPPORTS
-	depends on BR2_TOOLCHAIN_HAS_THREADS # libglib2, mender
-	depends on BR2_USE_WCHAR # libglib2 -> gettext
-	depends on BR2_USE_MMU # dbus -> fork()
+	depends on BR2_USE_WCHAR # libglib2, mender
+	depends on BR2_USE_MMU # libglib2, dbus, mender
+	depends on BR2_INSTALL_LIBSTDCPP # mender
+	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_4_7 # mender
+	depends on BR2_TOOLCHAIN_HAS_THREADS_NPTL # mender
+	depends on BR2_TOOLCHAIN_SUPPORTS_ALWAYS_LOCKFREE_ATOMIC_INTS # mender
+	depends on !BR2_TOOLCHAIN_HAS_GCC_BUG_64735 # mender
+	depends on BR2_PACKAGE_SYSTEMD # mender
 	select BR2_PACKAGE_DBUS # runtime
 	select BR2_PACKAGE_HOST_GO
 	select BR2_PACKAGE_LIBGLIB2
@@ -27,8 +32,19 @@ config BR2_PACKAGE_MENDER_CONNECT
 
 	  https://github.com/mendersoftware/mender-connect
 
-comment "mender-connect needs a toolchain w/ threads, wchar"
+comment "mender-connect needs systemd"
 	depends on BR2_PACKAGE_HOST_GO_TARGET_ARCH_SUPPORTS
 	depends on BR2_PACKAGE_HOST_GO_TARGET_CGO_LINKING_SUPPORTS
 	depends on BR2_USE_MMU
-	depends on !BR2_TOOLCHAIN_HAS_THREADS || !BR2_USE_WCHAR
+	depends on BR2_TOOLCHAIN_SUPPORTS_ALWAYS_LOCKFREE_ATOMIC_INTS
+	depends on !BR2_PACKAGE_SYSTEMD
+
+comment "mender-connect needs a toolchain w/ NPTL, wchar, C++, gcc >= 4.7, not affected by gcc bug 64735"
+	depends on BR2_PACKAGE_HOST_GO_TARGET_ARCH_SUPPORTS
+	depends on BR2_PACKAGE_HOST_GO_TARGET_CGO_LINKING_SUPPORTS
+	depends on BR2_USE_MMU
+	depends on BR2_TOOLCHAIN_SUPPORTS_ALWAYS_LOCKFREE_ATOMIC_INTS
+	depends on !BR2_TOOLCHAIN_HAS_THREADS_NPTL || !BR2_USE_WCHAR || \
+		!BR2_INSTALL_LIBSTDCPP || \
+		!BR2_TOOLCHAIN_GCC_AT_LEAST_4_7 || \
+		BR2_TOOLCHAIN_HAS_GCC_BUG_64735
-- 
2.98.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
