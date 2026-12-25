Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 163AA606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 18:22:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=D3fzerwH
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D72C480AD0;
	Fri, 25 Dec 2026 18:22:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NqBc_8wAFHv7; Fri, 25 Dec 2026 18:22:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D23F580CED
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798222955;
	b=EV9LD5f49nPsm5ZCT4vB53fxCJgQJoPq3GQI8vQ2sNCC2/Zrqf3OPNyYyWflspiGa9E7
	 M75hi9vZ5Ki0V50SJRU3jkVqYukV9eweixo/sB1eKYQ5SXf63Twi2fxhbu0VQ48jCNxo/
	 zFi2w7mbiZSFetY3Ski6mggwkbgccOD+8d+qaJ/rj8fKFuWdjrDjLMf3b58HPWZ11aEaM
	 uy780qiMgtdJCwCZRVvC89yDKx2atCu8aEP+JMLGBF6mHJhbkf+mjC7b55n3vXRvZ6s3h
	 72SQz8rbHQ5r7+eqptZAhBYpWM7miNSk7TqN7P+gylAQp/U3m3gKxtmwSvuUdRVaJJg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798222955;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Cc:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=0CaT3JqZ21oIr6rJp+FtFXy9JoA4SBrqz3+yGx2xXjk=;
	b=QJ/ENqs4ZWtyNcNzL6quDrfnk2KhmJyz4c2VW5v8S0n/OA28b2pHwHPzm4dz8qE0RoAn
	 pfD5LFPLc8re6sMSunv1I+o96/lM4ZZJJVrNo4oOpIUAQFo05WI51cclUGPJ8dRYTaCyX
	 8t4VKMeeS7nyU8Zq/6EZ1uvkvzScSXbDRfOZ8xpduSKgAJcJwdIDQBXMxATxO7XU03a+p
	 2BPo92qIBLwGNk/fE9+DlkU76VeG+37C6KaqveJ8hdmjzjHTpi5A/xJ548+lS+6BPo1Kf
	 tHwW5hPLx+uWh9rnQcjpJOFD/AW/FGWBgRltuSlz2VfLS996YfyROU783DDHrk4F2Lw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798222955;
	bh=0CaT3JqZ21oIr6rJp+FtFXy9JoA4SBrqz3+yGx2xXjk=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=D3fzerwHTXZPIEAEFDR6IK0iDE84g9tEWKWRrY3d5mOsK+wjxa5Am/QiZyNMSzNle
	 jcHUVVJ+fIYgNXk8F7ZSC2Rjui/ZNK6y8aY1jkLy1G1ysC4svHb+PeFhl0HhBvgrho
	 rqvCJNiTCxwsitmcE8VFiloLTh2pAgrDb7naslcxrkgPZI3g6xUC9doZT2qAhaK4dJ
	 V8yY4k6eqO4crlhHzMfXPaIcj9w10I5VZh5j/Hbh78TYEt1lkrwgQwBY7UG+SKE9iv
	 f5uYAFDHqL/eSTZH0jNfxw0w2SzttbwjMv69r4fbjlRaxCVlYg8fruXmAl7YvOIY/A
	 mMC7oB948U0Pw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D23F580CED;
	Fri, 25 Dec 2026 18:22:35 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 63F5E6C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 18:22:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4A10280AD0
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 18:22:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zmMGDCCcZVEI for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 18:22:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6E53A80CED
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.15;
 helo=mout.gmx.net; envelope-from=and@gmx.li; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6E53A80CED
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 18:22:31 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1798222950; mf=PGFuZEBnbXgubGk+;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.li;
 s=s31663417:rsa-sha256:EHjTVKDtN3UYayDQ8sLpuqZ1GK5m
 W0m6r7nlcAjDOv/xsQnNugGI6tGz/JyY3kCM7nnOkDe4f72RU8ST7cKzxIdFMkmLWuzkToFOyG3
 LiXOIjePTVaB38PR3uwCvb7ZUvDkIfWTZqfrmaeA6xfhfAPW4lI1S6OPaDXMEGQ1NRDlAjinP1+
 Nid6eNBkU4WzXswN5KEGF13bQ78oAfZwCUkILmHA6wmMpK6UptcZkCHoTA/hrFeZCMQHsqugZT9
 EYfvf7X+Y/tgL1bREBbuKzYs8ibffBE36b5CT6Jdab2aQ1qpitq6gz5jfFhOUPT77SUwIBzeUY5
 GZTDOuOH9H4d+A==;
Message-Instance: m=1; h=sha256: PAtyJA1NNFnRddkPmhSyWnqkgwTMkA+evCLTqBQC7mE=:
 d23nSTHfiGzFQ0nPMhekMAAFtRahTRawJdVUKE5tVhs=, sha512:
 rB9aMnfFE+UnW5DjZ4tWJMecKKz0dPCCxlFRxKqZOBB4nFz05b3F5JGP3XhfXBX3p6lT+BMAy/WVqdwJCAzGSg==:
 anF+jSUhVC8wx86oLmRMX9R/OlscdbYecE8dSDlo7rYcMHu2mgr9Lj1vbcOkkT+WWZ5bqJOJaXsKaUfruaYt7g==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MZCb5-1xueRT0dmr-00Xj7g; Fri, 25
 Dec 2026 19:22:30 +0100
To: buildroot@buildroot.org
Cc: Andreas Mohr <and@gmx.li>
Date: Fri, 25 Dec 2026 18:22:04 +0000
Message-ID: <20261225182204.10120-1-and@gmx.li>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:NPUATH5yn02wb6lOYV5pR9JUbHZF6BU1slyrKqq1XLWVA4KUCUB
 QAVNxvspMZ2CfBzUOtjC42wgcuCDQQgu8GsfKgQdzaB22PcvmXIiCMkgTyViq89H2Z4N2FS
 b8y7eO9M/1+ht5g1g3bHgmrnLXby+PWUj3bpP1aBQqw+zGukzL98dOM0jVmSf9VAjn6c+lk
 DkYh5yqYyK+wFwLN+ufFg==
UI-OutboundReport: notjunk:1;M01:P0:t3FlQOJFEbw=;3FgB1IDk2apoJ0NXuFt6ZBETGRL
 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
Subject: [Buildroot] [PATCH/next v4 1/1] package/cryptsetup: add argon2
 implementation choice
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Andreas Mohr via buildroot <buildroot@buildroot.org>
Reply-To: Andreas Mohr <and@gmx.li>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Support argon2 implementation choice for less dependency and lightweight builds.

The internal reference implementation may be slower, set default to system libargon2

(configure: Argon2 bundled (slow) reference implementation will be used, please consider to use system library with --enable-libargon2)

Signed-off-by: Andreas Mohr <and@gmx.li>
---
Changes v3 -> v4:
  - remove "performance" hint from help text
  - rename label BR2_PACKAGE_CRYPTSETUP_SUPPORT_ARGON2_INTERNAL_SSE to *_OPTIMIZE
  - add BR2_X86_CPU_HAS_SSE2 dependency to BR2_PACKAGE_CRYPTSETUP_SUPPORT_ARGON2_INTERNAL_OPTIMIZE

Changes v2 -> v3:
  - set default LUKS2 pbkdf to pbkdf2 if argon2 is not available

Changes v1 -> v2:
  - forgot to remove main BR2_PACKAGE_LIBARGON2
---
 package/cryptsetup/Config.in     | 27 ++++++++++++++++++++++++++-
 package/cryptsetup/cryptsetup.mk | 15 +++++++++++++--
 2 files changed, 39 insertions(+), 3 deletions(-)

diff --git a/package/cryptsetup/Config.in b/package/cryptsetup/Config.in
index 50fa2540ad..90e2fa4f09 100644
--- a/package/cryptsetup/Config.in
+++ b/package/cryptsetup/Config.in
@@ -10,13 +10,38 @@ config BR2_PACKAGE_CRYPTSETUP
 	select BR2_PACKAGE_UTIL_LINUX_LIBUUID
 	select BR2_PACKAGE_UTIL_LINUX_LIBBLKID
 	select BR2_PACKAGE_JSON_C
-	select BR2_PACKAGE_LIBARGON2
 	help
 	  This tool helps manipulate dm-crypt and luks partitions for
 	  on-disk encryption.
 
 	  https://gitlab.com/cryptsetup/cryptsetup
 
+if BR2_PACKAGE_CRYPTSETUP
+
+choice
+	prompt "argon2 support"
+	default BR2_PACKAGE_CRYPTSETUP_SUPPORT_ARGON2_SYSTEM
+	help
+	  Use cryptsetup internal reference implementation to save space on embedded systems.
+
+config BR2_PACKAGE_CRYPTSETUP_SUPPORT_ARGON2_SYSTEM
+	bool "system library (default)"
+	select BR2_PACKAGE_LIBARGON2
+
+config BR2_PACKAGE_CRYPTSETUP_SUPPORT_ARGON2_INTERNAL
+	bool "internal reference implementation"
+
+config BR2_PACKAGE_CRYPTSETUP_SUPPORT_ARGON2_INTERNAL_OPTIMIZE
+	bool "internal optimized implementation"
+	depends on BR2_X86_CPU_HAS_SSE2
+
+config BR2_PACKAGE_CRYPTSETUP_SUPPORT_ARGON2_NONE
+	bool "none (not recommended for LUKS2)"
+
+endchoice
+
+endif # BR2_PACKAGE_CRYPTSETUP
+
 comment "cryptsetup needs a toolchain w/ threads"
 	depends on BR2_USE_MMU
 	depends on BR2_TOOLCHAIN_HAS_SYNC_4
diff --git a/package/cryptsetup/cryptsetup.mk b/package/cryptsetup/cryptsetup.mk
index 11657bf557..548e1ffc55 100644
--- a/package/cryptsetup/cryptsetup.mk
+++ b/package/cryptsetup/cryptsetup.mk
@@ -9,7 +9,7 @@ CRYPTSETUP_VERSION = $(CRYPTSETUP_VERSION_MAJOR).9
 CRYPTSETUP_SOURCE = cryptsetup-$(CRYPTSETUP_VERSION).tar.xz
 CRYPTSETUP_SITE = $(BR2_KERNEL_MIRROR)/linux/utils/cryptsetup/v$(CRYPTSETUP_VERSION_MAJOR)
 CRYPTSETUP_DEPENDENCIES = \
-	lvm2 popt host-pkgconf json-c libargon2 \
+	lvm2 popt host-pkgconf json-c \
 	$(if $(BR2_PACKAGE_UTIL_LINUX_LIBS),util-linux-libs,util-linux) \
 	$(TARGET_NLS_DEPENDENCIES)
 CRYPTSETUP_LICENSE = Apache-2.0, CC-BY-SA-4.0, GPL-2.0+ (programs), LGPL-2.1+ (library)
@@ -23,7 +23,18 @@ CRYPTSETUP_CPE_ID_VALID = YES
 CRYPTSETUP_INSTALL_STAGING = YES
 
 CRYPTSETUP_CONF_ENV += LDFLAGS="$(TARGET_LDFLAGS) $(TARGET_NLS_LIBS)"
-CRYPTSETUP_CONF_OPTS += --enable-blkid --enable-libargon2 --disable-asciidoc
+CRYPTSETUP_CONF_OPTS += --enable-blkid --disable-asciidoc
+
+ifeq ($(BR2_PACKAGE_CRYPTSETUP_SUPPORT_ARGON2_SYSTEM),y)
+CRYPTSETUP_DEPENDENCIES += libargon2
+CRYPTSETUP_CONF_OPTS += --enable-libargon2 --disable-internal-argon2
+else ifeq ($(BR2_PACKAGE_CRYPTSETUP_SUPPORT_ARGON2_INTERNAL),y)
+CRYPTSETUP_CONF_OPTS += --disable-libargon2 --enable-internal-argon2
+else ifeq ($(BR2_PACKAGE_CRYPTSETUP_SUPPORT_ARGON2_INTERNAL_OPTIMIZE),y)
+CRYPTSETUP_CONF_OPTS += --disable-libargon2 --enable-internal-sse-argon2
+else ifeq ($(BR2_PACKAGE_CRYPTSETUP_SUPPORT_ARGON2_NONE),y)
+CRYPTSETUP_CONF_OPTS += --disable-libargon2 --disable-internal-argon2 --with-luks2-pbkdf=pbkdf2
+endif
 
 # cryptsetup uses OpenSSL by default, but can be configured to use libgcrypt,
 # nettle, libnss or kernel crypto modules instead
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
