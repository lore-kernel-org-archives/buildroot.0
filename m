Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 046EE606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 16:23:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=QiQRXs6w;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=AC/dJZZl
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D88B780DA8;
	Fri, 25 Dec 2026 16:23:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QOeI5wuZe89N; Fri, 25 Dec 2026 16:23:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D849280DBC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798215804;
	b=OLyNRqH/Vyl4mDh/xnsbRjR9Bh5wsdkt2YTYA4+FhIU7RGnDghJXDjHfRrKj435HQ60T
	 TnCZNFJ3gAwCaPLIrWCWnCi7GgU8OcbIJGmROB59WV0W8bA4ivqbTH/wyWNOI6hIa8PkW
	 diizntG/2toDjjRLoPIKB2BHtIoj3zKinP7ScZvWPkWIY17eB2qPKCl/dCKvIW/Gi1XUT
	 mUKOKPVJksbxPaDxsJaUSl6EcQ2fY5ZAD4cpj9HznMWZlumLrwExxQuxQuCFeXc7SVjNF
	 OFOaxzDtOoI6LiTFi2prblsx27kXxQcE8onTr+tAUGRe465fKMldEL5fX7E5bsptyTQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798215804;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=pYIS/KSNu8jltqAoX4YZDomLoQ1mbRJmJCw6uZeZLq8=;
	b=kaaKyPfTQOzZQ2whXu8mM6l9j22IhHd5qfDys8kp4LIYsyWNAMUEqbk/lkf2gnDYwZQ7
	 ysvRg6Gvq5NYp8akyHJHwy95fRYK9GYq1FVB+Kt7/qhqws4/S+fRFE7Y2qE5kzemi9ekZ
	 HXnaDsDw8+2EPb6jApsXXwMzBPkI3fytFng38ZIW9mU+7dJ2sMG5PATc5HOI4AC4ELuqT
	 ju8syKQ/gQVbOoeKyee7Y8sxaSSnpnnzQm1yvc5W7up8C/Afa+MqwLXTP15pxpsGlvcJ2
	 ffN1L/toGklUWoLuoLTo4rxUoRvAVbkPULWP+YoJGoNxal07rzg38z3wW7fuzI3t57Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798215803;
	bh=pYIS/KSNu8jltqAoX4YZDomLoQ1mbRJmJCw6uZeZLq8=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=QiQRXs6wNTHFdm095af3NTYZSlhTskgUQFGPyHzFAeTGYQViMqdRyv53OsMn4gpjD
	 UCLCBetby958qCZqgT2ijWBzOrHC2OMaKM4HYiz12p+mVq/odT4pvTiBWGCaLmNlln
	 UzWR+KQL5xHf7/nuc53v0EZPPG50kZf3IVgDQ3bzaz8lVhoV8S0NofxyvMrI51Prc+
	 UaqRmMQ2bQeZp7ZLb4/RGkrKYSVb2VWBSPKgFGFVuiHdgPzk8MT+hRnpAspQFDsikh
	 NKDfiZszTCr2FpautRie8zfbq2RHaPGuo7z8tBdgdDotbozW40vEULIRc9Ou14L4jz
	 VLudxhqGnMj3Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D849280DBC;
	Fri, 25 Dec 2026 16:23:23 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id EB982389
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:23:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D209E400A9
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:23:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mYlyWMhPq50E for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 16:23:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 0CAFB40068
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.218
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.218;
 helo=smtpcmd01-sp1.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=AC/dJZZl
Received: from smtpcmd01-sp1.aruba.it (smtpcmd01-sp1.aruba.it [62.149.158.218])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0CAFB40068
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:23:15 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id h84Xxrm02LOpzh84XxrKRi; Fri, 25 Dec 2026 17:23:13 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798215793; bh=QfGbMD6buom/zdpHPZXp2BiKit6bDad/7vPSnLaj7zM=;
 h=From:Subject:To:Date:MIME-Version:Content-Type;
 b=AC/dJZZlXpN6L097tQQc+wY4u1F+7nwZqhOtxK8O8z8VnnzvDbtszxBb2bHDVWUfj
 dxN/FjupRj7wlADVIgdOCYK+r9Cp1VIuxnKBE73Y/kTbxr0IIOd4ub4Z4dM8VBdBWJ
 IQKfp8t/Rupe2ySmTyMqwKQnbbPlzW/Cd9ncEC9fswFnqgSWxw6PTP3Cz3J2JbdebN
 xphX5j4mdhXP/iDDwdjLd7cBYUXJfwl+fcAETL3f3WQt3A7tVsN81TaPnQuh3M1vdG
 kIH6A70EjV6mc6OB2/YbDwhsn90pYvKuKu9N2/naM5Csl0z/i5LQnA7P5WQ+AQ9P1T
 j8EX3qW1MT9QQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Romain Naour <romain.naour@gmail.com>, Julien Olivain <ju.o@free.fr>
Date: Fri, 25 Dec 2026 17:23:13 +0100
Message-ID: <179821579308.2548516.7751258016221681472.br-5213@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfFHTaBuOnrttWlOc/RM757hCe21nS2gGNdzl5alb/72tQFJBNoXGnYsfuN6iXzGRtbGldubL0+TNK151ZunJ+VA92PysrnpcALweJUslEO0/J3y7f56H
 tn6uDvjKl5z15pZcIkv8qUFkj5n7R6Q+6xUqIeVsWf7nSBfE68tJbhUJOMBRzXwVgqbcWUC9K33PRHu0R5lALpR6By6Bpp+6TscXqVOBojYnDulI8L2Px4eA
 D0xxcrqxO9BaQuhNh9bc/FcRUdv24RURqYgKVwJ7FnTP2WJvNf4uQWbfmpOplPWlVrWflHcdAMQxfcos6aOLW3HQCA0DDZcPz/2LDMgmAaw=
Subject: [Buildroot] [PATCH v2] package/gdb: don't pull in readline for
 gdbserver alone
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

gdbserver doesn't use readline. Selecting it pulls both readline and
ncurses into the target sysroot. When building an SDK, this also
exports the two libraries and their headers to SDK users.

This happens with the Bootlin 2026.08-1 toolchains. With per-package
directories, their non-wide curses.h can overwrite the wide-character
header from ncurses, breaking the build of cfdisk.

Keep --with-system-readline so that the top-level configure skips
the bundled readline, which fails to build with GCC 15 on GDB < 16.
The full debugger still selects and depends on readline.

The server dependency is also present in 2026.02.x. Its Bootlin
toolchains predate the regression, but SDKs built on that branch
can still pick up the unwanted libraries.

Fixes: d98e15a3639d ("package/gdb: really fix build with GCC 15.x by using external readline")
Fixes: https://autobuild.buildroot.org/results/159b64616a598c0840ecc13bcb9e1a93942fa691
Fixes: https://autobuild.buildroot.org/results/079d251cada3c23047d9d0c64541edc72360a4cf
Fixes: https://autobuild.buildroot.org/results/881061f4440d19f52b3981aad9f196dbb6205524
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v1 -> v2
  - Drop the Bootlin staging cleanup. Fix the gdbserver dependency
    at SDK build time instead, as suggested by Thomas.
  - v1 https://patchwork.buildroot.org/project/buildroot/patch/1873076800b223660b967fecf288a0702349b67d.1798208409.git.giulio.benetti@benettiengineering.com/

Tested with the Arm AArch64 toolchain (GCC 15.2.1). With GDB 16.3
the unpatched build installs readline and ncurses in the sysroot.
With this patch, GDB 15.2, 16.3 and 17.1 install gdbserver under
debug-root without either library in the target sysroot.

Existing Bootlin archives still need to be rebuilt and published
under a new revision before the autobuilder failures are resolved.

 package/gdb/Config.in | 1 -
 package/gdb/gdb.mk    | 6 +++---
 2 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/package/gdb/Config.in b/package/gdb/Config.in
index 0f4c6a6c3c..ff7afb8f13 100644
--- a/package/gdb/Config.in
+++ b/package/gdb/Config.in
@@ -50,7 +50,6 @@ if BR2_PACKAGE_GDB
 config BR2_PACKAGE_GDB_SERVER
 	bool "gdbserver"
 	depends on !BR2_TOOLCHAIN_EXTERNAL_GDB_SERVER_COPY
-	select BR2_PACKAGE_READLINE
 	help
 	  Build the gdbserver stub to run on the target.
 	  A full gdb is needed to debug the program.
diff --git a/package/gdb/gdb.mk b/package/gdb/gdb.mk
index cfec0585da..3fad2e2ae3 100644
--- a/package/gdb/gdb.mk
+++ b/package/gdb/gdb.mk
@@ -171,12 +171,12 @@ GDB_CONF_OPTS += --without-mpfr
 endif
 
 ifeq ($(BR2_PACKAGE_GDB_SERVER),y)
+# gdbserver does not use readline. Keep --with-system-readline to skip
+# the bundled copy, which fails to build with GCC 15 on GDB < 16.
 GDB_CONF_OPTS += \
 	--enable-gdbserver \
 	--with-system-readline
-GDB_DEPENDENCIES += \
-	$(TARGET_NLS_DEPENDENCIES) \
-	readline
+GDB_DEPENDENCIES += $(TARGET_NLS_DEPENDENCIES)
 else
 GDB_CONF_OPTS += --disable-gdbserver
 endif
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
