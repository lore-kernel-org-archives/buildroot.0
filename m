Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7B12606A325
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 12:02:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=V0xS+24N
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C341140574;
	Fri, 11 Dec 2026 12:02:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K5FQheBlAFm9; Fri, 11 Dec 2026 12:02:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CCA65405DE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796990549;
	b=m6Y/o4NLo3zzQtd+sc6vwIvalrtJceWXvwIMX84w2efrv6/bjIuGWLUToDrpLoEghSrc
	 +RE0eseYipR674LkZ/jvauCGp0e09BVoxADW+90pyTTsYOS+LvbSLAC9kg7e/1Au0uuH3
	 dHn/MycCVQF5WWxTNi3OmCTXzsVxnKfQPMYvmtQ9hXWKZOP3nafzHsIKHbXXTEryzCOYi
	 qsTbhZ2UzMlqk6rgq11i2vnb7jt3rf8tUoAxpvNAZtTQtyyGG7eIGJiTs0XFNJsXXeZqq
	 szrrcH3eGlXJoShilo5e0O7uWKyB2h8CYFFWvk91S5ue6vPDCMn4RhrpU078O8noOYw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796990549;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Cc:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Jvf3ZXINBNNho2LNuE3K8HYSMZ5RIH+FwkhIKaIjQsg=;
	b=RlmBOcjTQ3xrK+Rkgg9jicwXdGIws2CkbDydJuVRSxqUQsEIZ+CBZ92otLkCwEThlizn
	 HftYJzeoPvwvsarVFZsTbSYLq01bJBEKoENVoeY16aipiuudOVF8mhUtOvzmU0r17uaP7
	 RL8et2wpA5AjKkRQsyzJYRdbItjbI63QYalHTVUYa6J3a5JkrLGgIyhmMhykBn7xGBbvu
	 0fUm3A4dnbCZBeg94FYmd5bAspdUd19cbp5mL+Zok9yKAPSRiZHWCW1sEy/Dz5Q3JFqYx
	 ZPHXNg5bYzskDqxOZH0DICiF/AIZvJdl1qv9OaUof1F+9fgIAw91z2Xw0Adm6IEhKnw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796990549;
	bh=Jvf3ZXINBNNho2LNuE3K8HYSMZ5RIH+FwkhIKaIjQsg=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=V0xS+24N8QMh2G0nf6ZFV7mKW7y86pWpBy/Vsc8baO/Lls/Z7okPUlv+bu2DEnMwC
	 B3vw50CRPXryD0+OS4XfJA5sHjX+k6eQtQOt6k5yhoadk9WUkouda3O7gR3NO+MNRD
	 U8FT8MYycTiuP8P1P1aZIoh5TIyomilYZJ9jIzx0q8wBY7MzeXUQYdoXnvCXKSZWUZ
	 xk6pui91XUL17YWDdWiNtZjQ+/sKWxZ0+0MpH01ys0DO+DJIfS8HI1xRVAVjBlPG8g
	 0SGABYFMocgD6mCOJVADrL7L6/6T/9NgHJDUXypfKtfFS52vraHSL4G2cTBHOTC4U4
	 Mt3sNRaQ1wiaQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CCA65405DE;
	Fri, 11 Dec 2026 12:02:29 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 106461BF
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 12:02:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0E173405DE
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 12:02:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FMt-28LtNLLz for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 12:02:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AB4D940574
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.21;
 helo=mout.gmx.net; envelope-from=ps.report@gmx.net; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
 by smtp4.osuosl.org (Postfix) with ESMTPS id AB4D940574
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 12:02:27 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796990545; mf=PHBzLnJlcG9ydEBnbXgubmV0Pg==;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.net;
 s=s31663417:rsa-sha256:avYEeMt0jtX9tO0/+FduThfqMpjD
 g2s/+kFnQwwEiUAqApl1rOLWtDXlX+3kvcDgudT1zeRQAgaGgeGW4LR+CCaSoERN7eSifAfjXUP
 0fXK29kDRa9n0/t9ydJBVoWr3WQ/0nhCS56rVHvxLGiEc43P/RDCV0ybQBiLLUHE4NdxGHVqeE8
 qgv1PPjKwdX01dcr5naFyepr3SUsmaYO/yakQ4Y206eYhTvJRlvYDb6/12z2TxyTH6EpoFY6Aie
 +Pi5VCJIWgNANCcftPHhyy50ONV7aAKwOUlfoUGjUg3yozzi8Z+RspW9cb8eLMaVeVLNapyHG/p
 HNOH8qBnr4vtEg==;
Message-Instance: m=1; h=sha256: nbueI2/+EQZFYNNuhp+8cHNA9gLw9gOGwiZmzvTe4hM=:
 /0Mxpp2wI8n/XZTmEfKUKrgGwuQx2SAzffCXQ6BanFU=, sha512:
 C9qmRs6EROhzNNvPBizlyfzNFmmy2htUTyuGl23AOqCoIlX+GP0L/J1WnnmgCKGtT6Fi2PV5Otu7vP5tl9t7oQ==:
 2NKgUpf0NlEJCSlb054UiO7Dp40Zw97awqcVvIgDj7VdKTwVpGlXLDR/MUO6fhOlx1PCm1U/OmHKhUX4vPJZ8Q==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MuUjC-1yS1ic3Glu-00rZNv; Fri, 11
 Dec 2026 13:02:24 +0100
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Peter Seiderer <ps.report@gmx.net>
Date: Fri, 11 Dec 2026 13:02:22 +0100
Message-ID: <20261211120222.207691-1-ps.report@gmx.net>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:lx59qEBZfaALDdUgcs5PlsEinAlXmdifqfPhNEeR1C2aMrLJASJ
 yLcoxjAWpps8yT30IDATr/ZOIQBOfLQNE9vzk5QG+U2QkNvjr2f2ICjSdwacaoCFUe8ceMW
 EdYyL1MuBKa0JHAQOgomBLNbsq6o79gVJmTA1/1syz9a4QAfZLDXRXiscKo3EBc+wKRG2sS
 MgZgVcuY5Q4yUsBEkchJg==
UI-OutboundReport: notjunk:1;M01:P0:zrn82T+P0Wo=;kBIbflvVCBgFSP5xPgFzZYJwf6i
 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
 k7M=
Subject: [Buildroot] [PATCH v5] package/libressl: bump version to 4.4.1
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Peter Seiderer via buildroot <buildroot@buildroot.org>
Reply-To: Peter Seiderer <ps.report@gmx.net>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

- bump version to 4.4.1 (for details see [1] and [2])

- enable 'ENABLE_ASM=OFF' for aarch64, fixes (for some combinations of
  gcc/binutils/target-cpu):
  bootlin-aarch64-glibc-old/build/libressl-4.4.0/crypto/sha/sha1_aarch64_ce.S:105: Error: unknown architectural extension `sha2'
  bootlin-aarch64-glibc-old/build/libressl-4.4.0/crypto/sha/sha1_aarch64_ce.S:156: Error: selected processor does not support `sha1c q18,s19,v28.4s'

- add stack protector 'ENABLE_HARDENING=OFF' flag, fixes
  "undefined reference to `__stack_chk_fail_local'"

[1] https://ftp.openbsd.org/pub/OpenBSD/LibreSSL/libressl-4.4.0-relnotes.txt
[2] https://ftp.openbsd.org/pub/OpenBSD/LibreSSL/libressl-4.4.1-relnotes.txt

Signed-off-by: Peter Seiderer <ps.report@gmx.net>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v4 -> v5:
 - update from version 4.4.0 to 4.4.1
   (suggested by Giulio Benetti)
 - add Tested-by: Giulio Benetti

Changes v3 -> v4:
 - add 'ENABLE_HARDENING=OFF' flag unconditionaly
  (suggested by Thomas Petazzoni)

Changes v2 -> v3:
 - fix 'ENABLE_ASM=OFF' comment formating

Changes v1 -> v2:
 - enable 'ENABLE_ASM=OFF' for aarch64
 - handle stack protector/ENABLE_HARDENING flag
---
 package/libressl/libressl.hash |  2 +-
 package/libressl/libressl.mk   | 10 +++++++---
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/package/libressl/libressl.hash b/package/libressl/libressl.hash
index b64df284fc..00d5f26d3f 100644
--- a/package/libressl/libressl.hash
+++ b/package/libressl/libressl.hash
@@ -1,4 +1,4 @@
 # From https://ftp.openbsd.org/pub/OpenBSD/LibreSSL/SHA256
-sha256  57c8b2f8c6f9505587abaeddab003ea243d615edb7ed71957968121fc6316bd6  libressl-4.3.4.tar.gz
+sha256  290cdf1b53c086255dc302f118b98602a444e9ae6d11e9bfdd8c9b1b60aa3a22  libressl-4.4.1.tar.gz
 # Locally computed
 sha256  9853507b8821c3f277aa60bf554eade41441ef06b2df538d247183ad28789b7f  COPYING
diff --git a/package/libressl/libressl.mk b/package/libressl/libressl.mk
index 6d6de78213..372685265e 100644
--- a/package/libressl/libressl.mk
+++ b/package/libressl/libressl.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-LIBRESSL_VERSION = 4.3.4
+LIBRESSL_VERSION = 4.4.1
 LIBRESSL_SITE = https://ftp.openbsd.org/pub/OpenBSD/LibreSSL
 LIBRESSL_LICENSE = ISC (new additions), OpenSSL or SSLeay (original OpenSSL code)
 LIBRESSL_LICENSE_FILES = COPYING
@@ -13,11 +13,15 @@ LIBRESSL_INSTALL_STAGING = YES
 LIBRESSL_CONF_OPTS = -DLIBRESSL_TESTS=OFF -DOPENSSLDIR="/etc/ssl"
 
 # Otherwise fails to build with undefined reference to
-# `bn_mul_add_words'
-ifeq ($(BR2_powerpc)$(BR2_mips64)$(BR2_mips64el),y)
+# `bn_mul_add_words' or for some aarch64 combinations (gcc/binutils/target-cpu)
+# with "Error: unknown architectural extension `sha2'
+ifeq ($(BR2_aarch64)$(BR2_powerpc)$(BR2_mips64)$(BR2_mips64el),y)
 LIBRESSL_CONF_OPTS += -DENABLE_ASM=OFF
 endif
 
+# Avoid linking problem: "undefined reference to `__stack_chk_fail_local'"
+LIBRESSL_CONF_OPTS += -DENABLE_HARDENING=OFF
+
 ifeq ($(BR2_PACKAGE_LIBRESSL_BIN),)
 define LIBRESSL_REMOVE_BIN
 	$(RM) -f $(TARGET_DIR)/usr/bin/openssl
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
