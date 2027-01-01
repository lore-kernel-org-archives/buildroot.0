Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 553F9606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 17:01:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LiFz8S94
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2B50B60727;
	Fri,  1 Jan 2027 17:01:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gfcZX1lDY9iz; Fri,  1 Jan 2027 17:01:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D88136074F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798822882;
	b=GKCF135XLz6MFSba+3xnbGx9VZ8zta1xTX0yEh4ffiph7DCiWkcaGapH3LC2ZoXQDfN5
	 v2R0ZEQtXVh6Fwh9D11TzcIhQ+qalBgfBXH50qNGtYQ7/AoXHfpL7EVvHuUykxc1IimfN
	 dFdZU/6eDUZl2rlFQYnhApAVGtLeyKQIQvbc63q2HcLWHZf1xEEQuJty8zkyQUahzI4TC
	 5YLgVkZis6+zs25Ql4go322RFtLddZ5+8Cd2/Wznb021znhJ32akQtw7Xv2d4O+CWPd22
	 w8MXumFSDvdKmNSa7+CXzXy+FdRSsaNvj7VaoafAl30VnavBnWBArMZdgIhZVb70D0A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798822882;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-Last-TLS-Session-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=xdTtElfQp3HBfqshdiwrTlocnmfyYpgDWe4JLLFcwkk=;
	b=N5ovN/6nqFeBuwvCh+QwS2ovfwO2n1w+YiWcuNVTSQMalvQ533/UZeDYfxx9UCesAMOi
	 S2UOn1nsnTXGHWcD9m5Ol8KYE3W29qI1wVfshC7ch35wDlwFiJ00A2X/1E8E5ftGdIahq
	 yrUl3fJruuORA+h+YN7jvDsGMVv+fkVuWkC6kbgRcWtciAdNxRJ+HPN/lWwLParCZhAhO
	 oYUkJVVNYMA50XpQstaFn0jknhpoKHW7/h+tQOUw8WMvanJkmoI0WcbHaAyefBt0XwE0z
	 owKaH1to5w2metJuYi/wEATMphKglWdI4tdn7rLQvMAWhQvuTKpGgymkD/VcWWWeF9w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798822881;
	bh=xdTtElfQp3HBfqshdiwrTlocnmfyYpgDWe4JLLFcwkk=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=LiFz8S94UBLsx2JETqIs1uoGRNI6gGFtqkp6OnkoV/BZYwNtOsLbXiD26qaLAb/UC
	 qVQ7DekWTq2hom5D0kgtoRqFMhBQEoNbLY4PQwkfqePlDHrb8B91TOywcJ9YHJacBO
	 1Amx0Z5UR5h9WEGhYZrr3xIr/Gr3q1cNRWQJZCgFADYQAl8vA5hs1j7r7D8niynjL4
	 8pfmXMkQlyAXyxt365HdfE62YqhK1QRhG9gTwzZdWqom/OjjSi1eVpTlCJj9uxoH+7
	 sgV9il8wzCBZkBCfx1FbzZcmrFaEwzIs096n40070T/jkZM0rBKM1B7FPTFYdSq9zL
	 Y3T6ufSOP05dA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D88136074F;
	Fri,  1 Jan 2027 17:01:21 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 75413D5D
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 17:01:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 66D716074F
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 17:01:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XD6N_DWKbDmB for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 17:01:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 06D0660727
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 06D0660727
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 17:01:18 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 39225C63443
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 17:01:15 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 1E16F608D0;
 Fri,  1 Jan 2027 17:01:16 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 68ED411550051; Fri, 01 Jan 2027 18:01:13 +0100 (CET)
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Doug Kehn <rdkehn@gmail.com>
Date: Fri,  1 Jan 2027 18:01:02 +0100
Message-ID: <20270101170102.1310080-1-thomas.petazzoni@bootlin.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH] package/sp-oops-extract: remove package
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sp-oops-extract can no longer be downloaded: its upstream Maemo
repository is unreachable (connection refused), and there is no
alternative upstream location.

Rather than keeping a dead package, remove it.

Fixes: https://autobuild.buildroot.org/results/94ec0850c36eb8d88be5d4a46c11ae7f43b331cf/
Cc: Doug Kehn <rdkehn@gmail.com>
Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
---
 .checkpackageignore                           |  2 --
 Config.in.legacy                              |  7 ++++
 DEVELOPERS                                    |  1 -
 package/Config.in                             |  1 -
 ...akefile-more-cross-compiler-friendly.patch | 22 -------------
 .../sp-oops-extract/0002-stdint-cleanup.patch | 33 -------------------
 package/sp-oops-extract/Config.in             |  6 ----
 package/sp-oops-extract/sp-oops-extract.hash  |  3 --
 package/sp-oops-extract/sp-oops-extract.mk    | 22 -------------
 9 files changed, 7 insertions(+), 90 deletions(-)
 delete mode 100644 package/sp-oops-extract/0001-Make-the-Makefile-more-cross-compiler-friendly.patch
 delete mode 100644 package/sp-oops-extract/0002-stdint-cleanup.patch
 delete mode 100644 package/sp-oops-extract/Config.in
 delete mode 100644 package/sp-oops-extract/sp-oops-extract.hash
 delete mode 100644 package/sp-oops-extract/sp-oops-extract.mk

diff --git a/.checkpackageignore b/.checkpackageignore
index a3db16690f..cf39fd3ab9 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -782,8 +782,6 @@ package/sox/0002-configure.ac-put-back-disable-stack-protector.patch lib_patch.U
 package/sox/0003-configure.ac-fix-static-linking-with-id3tag.patch lib_patch.Upstream
 package/sox/0004-configure.ac-fix-static-linking-with-magic.patch lib_patch.Upstream
 package/sox/0005-configure.ac-fix-static-linking-with-sndfile.patch lib_patch.Upstream
-package/sp-oops-extract/0001-Make-the-Makefile-more-cross-compiler-friendly.patch lib_patch.Upstream
-package/sp-oops-extract/0002-stdint-cleanup.patch lib_patch.Upstream
 package/spandsp/0001-configure.ac-fix-AVX-SSE-and-MMX-options.patch lib_patch.Upstream
 package/speex/0001-thumb2-support.patch lib_patch.Upstream
 package/squid/S97squid Shellcheck lib_sysv.Indent lib_sysv.Variables
diff --git a/Config.in.legacy b/Config.in.legacy
index cafc751bfd..04cd69fb68 100644
--- a/Config.in.legacy
+++ b/Config.in.legacy
@@ -146,6 +146,13 @@ endif
 
 comment "Legacy options removed in 2027.02"
 
+config BR2_PACKAGE_SP_OOPS_EXTRACT
+	bool "sp-oops-extract has been removed"
+	select BR2_LEGACY
+	help
+	  sp-oops-extract has been removed, as its upstream repository
+	  is no longer available and the package cannot be downloaded.
+
 config BR2_PACKAGE_FLUTTER_ADAPTIVE_SCAFFOLD_EXAMPLE
 	bool "flutter adaptive scaffold example has been removed"
 	select BR2_LEGACY
diff --git a/DEVELOPERS b/DEVELOPERS
index 04e48a73b7..df8a145597 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -942,7 +942,6 @@ F:	configs/friendlyarm_nanopi_neo_defconfig
 
 N:	Doug Kehn <rdkehn@gmail.com>
 F:	package/nss-pam-ldapd/
-F:	package/sp-oops-extract/
 F:	package/unscd/
 
 N:	Dushara Jayasinghe <nidujay@gmail.com>
diff --git a/package/Config.in b/package/Config.in
index ba80002708..d5992de2a5 100644
--- a/package/Config.in
+++ b/package/Config.in
@@ -243,7 +243,6 @@ menu "Filesystem and flash utilities"
 	source "package/nfs-utils/Config.in"
 	source "package/nilfs-utils/Config.in"
 	source "package/ntfs-3g/Config.in"
-	source "package/sp-oops-extract/Config.in"
 	source "package/squashfs/Config.in"
 	source "package/sshfs/Config.in"
 	source "package/sunxi-tools/Config.in"
diff --git a/package/sp-oops-extract/0001-Make-the-Makefile-more-cross-compiler-friendly.patch b/package/sp-oops-extract/0001-Make-the-Makefile-more-cross-compiler-friendly.patch
deleted file mode 100644
index 67153c27bc..0000000000
--- a/package/sp-oops-extract/0001-Make-the-Makefile-more-cross-compiler-friendly.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-Fetch from: https://github.com/Schischu/ptxdist_sh/tree/master/patches/sp-oops-extract-0.0.7
-
-From: Bernhard Walle <walle@corscience.de>
-Date: Wed, 21 Mar 2012 15:55:06 +0100
-Subject: [PATCH] Make the Makefile more cross-compiler friendly
-
-Signed-off-by: Bernhard Walle <walle@corscience.de>
----
- src/Makefile |    2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/src/Makefile b/src/Makefile
-index cf5b550..e05eb1f 100644
---- a/src/Makefile
-+++ b/src/Makefile
-@@ -9,4 +9,4 @@ distclean: clean
- 	$(RM) $(TARGETS)
- 		
- sp-oops-extract: oopslog.c
--	gcc -Wall -s -o $@ $^
-+	$(CC) $(LDFLAGS) $(CPPFLAGS) $(CFLAGS) -Wall -o $@ $^
-
diff --git a/package/sp-oops-extract/0002-stdint-cleanup.patch b/package/sp-oops-extract/0002-stdint-cleanup.patch
deleted file mode 100644
index 255fe8a8ce..0000000000
--- a/package/sp-oops-extract/0002-stdint-cleanup.patch
+++ /dev/null
@@ -1,33 +0,0 @@
-consolidate use of stdint types
-
-Change u_int*_t to uint*_t for compatibility with a larger number of C
-libraries.
-
-Signed-off-by: Doug Kehn <rdkehn@yahoo.com>
-
-Index: sp-oops-extract-0.0.7-1/src/oopslog.c
-===================================================================
---- sp-oops-extract-0.0.7-1.orig/src/oopslog.c
-+++ sp-oops-extract-0.0.7-1/src/oopslog.c
-@@ -64,8 +64,8 @@ static int try_to_check_for_bad_blocks(v
- 
- int main(const int argc, const char *argv[])
- {
--	u_int32_t *count, maxcount = 0xffffffff;
--	u_int32_t *magic_ptr, magic_value = 0x5d005d00;
-+	uint32_t *count, maxcount = 0xffffffff;
-+	uint32_t *magic_ptr, magic_value = 0x5d005d00;
- 	
- 	unsigned char *charbuf;
- 	unsigned long size;
-@@ -137,8 +137,8 @@ int main(const int argc, const char *arg
- 		errx(-1, "%s is something weird", device);
- 
- 	charbuf = buf;	
--	count = (u_int32_t *) buf;
--	magic_ptr = (u_int32_t *) (buf + sizeof(u_int32_t));
-+	count = (uint32_t *) buf;
-+	magic_ptr = (uint32_t *) (buf + sizeof(uint32_t));
- 
- 	for (i = 0; i < (size / OOPS_PAGE_SIZE); i++) {
- 		pread(fd, buf, OOPS_PAGE_SIZE, i * OOPS_PAGE_SIZE);
diff --git a/package/sp-oops-extract/Config.in b/package/sp-oops-extract/Config.in
deleted file mode 100644
index d4e0252c89..0000000000
--- a/package/sp-oops-extract/Config.in
+++ /dev/null
@@ -1,6 +0,0 @@
-config BR2_PACKAGE_SP_OOPS_EXTRACT
-	bool "sp-oops-extract"
-	help
-	  A tool for extracting OOPS/panic logs from MTD.
-
-	  http://maemo.org/packages/view/sp-oops-extract/
diff --git a/package/sp-oops-extract/sp-oops-extract.hash b/package/sp-oops-extract/sp-oops-extract.hash
deleted file mode 100644
index 666cce784e..0000000000
--- a/package/sp-oops-extract/sp-oops-extract.hash
+++ /dev/null
@@ -1,3 +0,0 @@
-# Locally computed:
-sha256  85601a569af1f4584db75fad21d3a70e377ce12d1bccad7dbe1112abd3b43d93  sp-oops-extract_0.0.7-1.tar.gz
-sha256  c38aee9e3c8c4d5d594ff548a1be05453023016d6286931f6512db215ec1fd42  COPYING
diff --git a/package/sp-oops-extract/sp-oops-extract.mk b/package/sp-oops-extract/sp-oops-extract.mk
deleted file mode 100644
index a3ff46c5bb..0000000000
--- a/package/sp-oops-extract/sp-oops-extract.mk
+++ /dev/null
@@ -1,22 +0,0 @@
-################################################################################
-#
-# sp-oops-extract
-#
-################################################################################
-
-SP_OOPS_EXTRACT_VERSION = 0.0.7-1
-SP_OOPS_EXTRACT_SITE = http://repository.maemo.org/pool/maemo5.0/free/s/sp-oops-extract
-SP_OOPS_EXTRACT_SOURCE = sp-oops-extract_$(SP_OOPS_EXTRACT_VERSION).tar.gz
-SP_OOPS_EXTRACT_LICENSE = GPL-2.0
-SP_OOPS_EXTRACT_LICENSE_FILES = COPYING
-
-define SP_OOPS_EXTRACT_BUILD_CMDS
-	$(TARGET_MAKE_ENV) $(MAKE) -C $(@D) $(TARGET_CONFIGURE_OPTS)
-endef
-
-define SP_OOPS_EXTRACT_INSTALL_TARGET_CMDS
-	$(TARGET_MAKE_ENV) $(MAKE) -C $(@D) install \
-		DESTDIR=$(TARGET_DIR)
-endef
-
-$(eval $(generic-package))
-- 
2.98.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
