Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42006606A322
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 06:51:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=P+1zHVyP
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1310D822FC;
	Fri,  4 Dec 2026 06:51:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5XNw8xdy-HGO; Fri,  4 Dec 2026 06:51:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1097C84ABD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796367094;
	b=WQTIBJtU3QkA/Kn/VkwxC6y6kJkx/lBoTdwd/yzUnp7R439sxDywzL8P3pkh759gsp8L
	 BpzoSPHE0vkFJwvBlpajbjcAQ2wlJogLskb5XJxVOUBUn9L3rF5uoeKM0Blu4gmfzWmqb
	 O/vt8DoeHc9Ur9kGsVTleoEGk4ueu/xtgZcLZwcY5vflFeJakMV/shifC5MJrR2BTI13A
	 PYTtcX09DqAi3Eja8Cim7wecvyY8lnIjgurcnaYq0tx5G3qnIHxgKx9pDlhTzorJ7RIfL
	 fG8bMRgbCY5RiFDIzBz44wFQoAA0DevLcEGzQC13tWMQxct0azJmfUSgrn7D9ozYBSw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796367094;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:Date:
	 To:Message-ID:MIME-Version:Content-Disposition:X-Operating-System:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=KrLV2SejEGYhtksFNO8KCIwsqJAoZXCCop3fV7wpMDg=;
	b=EY40jvotDgmkHA4sA3bIeKEbaWCNsFyynvftDiXILiC8TqSl0Wgr5SNyZn8QBthEinkf
	 erMpgu16qLEaxjOxcnHKcywepihevNjbMBD5/s1SyuHYiYQ3ue7I3s81VLztp3I2qNqER
	 SfBucj/5Okff8rk590+jBDcEFE9lbBi065wykAjqFYv7MrB1ZkjEdrVYyp6Z10+8IN+wJ
	 GS2jcl0Kk37YJFx2PGO6lihup5wsM9xvpDtjLi5tpqH1T70CNUK9Hu2SFJVaGYAe9GPEA
	 b22u4mibAwywY6COea5VeWMtIKVDNwuThxdPhnnHmEoc1nyXFM0LvpphKnE6spsalYA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796367094;
	bh=KrLV2SejEGYhtksFNO8KCIwsqJAoZXCCop3fV7wpMDg=;
	h=Date:To:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:From;
	b=P+1zHVyPXjH9WIU8Ex7+yAc613SfXO/d/RJdosgUzDU9pghOIykA1JVDvSJgU+QPA
	 bQb88UZHdPk1DKmt+lFEW5xlfbklKC2MyPXtHzGXSTs1bocWfuGqkZvDwPA33Nwr3E
	 6C0rrf/4YXv/Dza5TF8P90BIasOLXJ/F1F6nUjpMyA7i2KgRcyKd5swucvA1pSV9JG
	 2AW2ie3o9PDIWEZs5pssDB3gobjuYODL/AJqqf9fJnhCUPpmUhG1j7bCVgl3R+egyF
	 VSKGBY4KeBPlbzvTYsFLfOcyv7DmQ3KU4PqFLVSY0w53LRSqqFWzU6rwwCjttqUAbY
	 /V1znkN6FA4uQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1097C84ABD;
	Fri,  4 Dec 2026 06:51:34 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id BA269325
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 06:51:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B773D84ABD
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 06:51:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uqCoE-_bToAT for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 06:51:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BB5C884A6B
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=89.238.66.15;
 helo=helium.openadk.org; envelope-from=wbx@openadk.org; receiver=<UNKNOWN> 
Received: from helium.openadk.org (helium.openadk.org [89.238.66.15])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BB5C884A6B
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 06:51:31 +0000 (UTC)
Received: by helium.openadk.org (Postfix, from userid 1000)
 id D769B31E4F52; Fri, 04 Dec 2026 07:51:27 +0100 (CET)
Date: Fri, 4 Dec 2026 07:51:27 +0100
To: buildroot@buildroot.org
Message-ID: <axJi7xGSc1ISquSL@waldemar-brodkorb.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
X-Operating-System: Linux 6.12.113+deb13-amd64 x86_64
Subject: [Buildroot] [PATCH] perl-crypt-sysrandom: new package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Waldemar Brodkorb via buildroot <buildroot@buildroot.org>
Reply-To: Waldemar Brodkorb <wbx@openadk.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	TVD_SPACE_RATIO autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://metacpan.org/pod/Crypt::SysRandom

Signed-off-by: Waldemar Brodkorb <wbx@openadk.org>
---
 DEVELOPERS                                         |  1 +
 package/Config.in                                  |  1 +
 package/perl-crypt-sysrandom/Config.in             |  6 ++++++
 .../perl-crypt-sysrandom/perl-crypt-sysrandom.hash |  6 ++++++
 .../perl-crypt-sysrandom/perl-crypt-sysrandom.mk   | 14 ++++++++++++++
 5 files changed, 28 insertions(+)
 create mode 100644 package/perl-crypt-sysrandom/Config.in
 create mode 100644 package/perl-crypt-sysrandom/perl-crypt-sysrandom.hash
 create mode 100644 package/perl-crypt-sysrandom/perl-crypt-sysrandom.mk

diff --git a/DEVELOPERS b/DEVELOPERS
index 352459d070..ba69be0194 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -3556,6 +3556,7 @@ F:	package/mksh/
 F:	package/nim/
 F:	package/perl-cgi/
 F:	package/perl-cgi-session/
+F:	package/perl-crypt-sysrandom/
 F:	package/perl-log-message/
 F:	package/perl-log-message-simple/
 F:	package/perl-switch/
diff --git a/package/Config.in b/package/Config.in
index 67046f5794..2deb845260 100644
--- a/package/Config.in
+++ b/package/Config.in
@@ -841,6 +841,7 @@ menu "Perl libraries/modules"
 	source "package/perl-crypt-openssl-aes/Config.in"
 	source "package/perl-crypt-openssl-random/Config.in"
 	source "package/perl-crypt-openssl-rsa/Config.in"
+	source "package/perl-crypt-sysrandom/Config.in"
 	source "package/perl-data-dump/Config.in"
 	source "package/perl-data-optlist/Config.in"
 	source "package/perl-data-uuid/Config.in"
diff --git a/package/perl-crypt-sysrandom/Config.in b/package/perl-crypt-sysrandom/Config.in
new file mode 100644
index 0000000000..bfb242ca2f
--- /dev/null
+++ b/package/perl-crypt-sysrandom/Config.in
@@ -0,0 +1,6 @@
+config BR2_PACKAGE_PERL_CRYPT_SYSRANDOM
+	bool "perl-crypt-sysrandom"
+	help
+	  Perl interface to system randomness.
+
+	  https://metacpan.org/release/Crypt-SysRandom
diff --git a/package/perl-crypt-sysrandom/perl-crypt-sysrandom.hash b/package/perl-crypt-sysrandom/perl-crypt-sysrandom.hash
new file mode 100644
index 0000000000..a19282f3fe
--- /dev/null
+++ b/package/perl-crypt-sysrandom/perl-crypt-sysrandom.hash
@@ -0,0 +1,6 @@
+# retrieved by scancpan from http://cpan.metacpan.org/
+md5  1988f5297b80b73ba85aabd5b391d9f7  Crypt-SysRandom-0.008.tar.gz
+sha256  ab6ac0b737e83a45a13c4ba502c9286c73622609e09f1a21d63eddb1d6597726  Crypt-SysRandom-0.008.tar.gz
+
+# computed by scancpan
+sha256  351c4da481d3765bec4b499b035b89642f2d15d5c4555cdbc3df09c7f95e1bc2  LICENSE
diff --git a/package/perl-crypt-sysrandom/perl-crypt-sysrandom.mk b/package/perl-crypt-sysrandom/perl-crypt-sysrandom.mk
new file mode 100644
index 0000000000..da141b8504
--- /dev/null
+++ b/package/perl-crypt-sysrandom/perl-crypt-sysrandom.mk
@@ -0,0 +1,14 @@
+################################################################################
+#
+# perl-crypt-sysrandom
+#
+################################################################################
+
+PERL_CRYPT_SYSRANDOM_VERSION = 0.008
+PERL_CRYPT_SYSRANDOM_SOURCE = Crypt-SysRandom-$(PERL_CRYPT_SYSRANDOM_VERSION).tar.gz
+PERL_CRYPT_SYSRANDOM_SITE = $(BR2_CPAN_MIRROR)/authors/id/L/LE/LEONT
+PERL_CRYPT_SYSRANDOM_LICENSE = Artistic or GPL-1.0+
+PERL_CRYPT_SYSRANDOM_LICENSE_FILES = LICENSE
+PERL_CRYPT_SYSRANDOM_DISTNAME = Crypt-SysRandom
+
+$(eval $(perl-package))
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
