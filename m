Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FB5A606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 14:20:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=TeNXhiTm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=eGGYeNL8
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 640E16063A;
	Fri, 25 Dec 2026 14:20:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GrYEx6_oi3mN; Fri, 25 Dec 2026 14:20:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 393F960649
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798208418;
	b=punVKswwHLN01kXF5ZtyyKiViEnAAE5gQoh8UFulqCPigImZXbXtc23ezuRwO/oUjksr
	 K3qbFaBS6OFvXdhyBVBf8E+zzG9e/Lx+JBptJLlyKhF7H4l9ECYVP8+d7gBGYpuediUys
	 acQHBBSmDu8WWIaOI54azEVihtZ+Mb5sOAgzWIYDWncSyazziSz+VlD+nHJLrD14UH6oB
	 TD6Toouc6OsokU9Ixvzjnx4hoxRbkagmNZ7rxWj/SsH1La79SHVXrDskLQ4E0V66KID+F
	 DcQvm7zW2ZRa4WauXLtD77F8tf6JtXlqVQqqvGDOgbmRZm31rl91V3TGZ+RxKDidW6Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798208418;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:From:Date:To:Cc:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=Ebkj2YQX/h/nVB//UZdnKvm5SCOijTgr98PKO24PfzE=;
	b=r03rETIldzhwbLSudvuEZPXmYuQLNjcGLwwzOyMCx+0+kGuDD+pdzvJsHA7cYLWxj7BH
	 6cgDI1IulNXOkCcr0uN2E4piM5Rjr3/gEGkdywZwJZrnsMOhsDka3p2qdH195hJQiEHHI
	 uBdLiIgvYQx8aec0Bj+bfCNE7St9+U6McbBu6bYdsm28McmTuai5CBRaYdA7qKLcBt0sn
	 O8rTpiVbmzajXdxX75k+MxZnDxyBIxSAM5a6EFKsWUOyWVEqstshBO01t7QyLOKwwKXys
	 OEUvym9jmh2OiMaVCGiz0W/6JRAbhAKvd4hJnQFFmrv7ocet7YxhROt5xXRhao7jZ2w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798208418;
	bh=Ebkj2YQX/h/nVB//UZdnKvm5SCOijTgr98PKO24PfzE=;
	h=From:Date:To:Cc:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=TeNXhiTmTejp9kIWYYU3+jo1xXR6T0LMBZvbjdE2EX6ynfQ7AKtq5+dKj3yPJApZI
	 WEf8zU6gmcQP3nTOxxVzviYK3KY69h6OWYdLTJpl2bP6Ptmoemj5V9Rl9jA3k5zXCE
	 3OetWlgJxNoo/I+qJ1qv24iqQfrYs2C+cSBE4vlLFbjHJnBG0JaZ+Yt8z1n2FsPO6x
	 C0chd5EZeGu8lff6nXTMyC+8TYJN4JgaDNIxo91lL2nAoSdg+8FE1GsX2YmZJzC8gQ
	 MFO3VxfjYpOYYvm1Cn821oZIF5f+CvrnuOFbuFdOnZsTRfBtWe1fUYZDhs5m9p6VRN
	 w34usM6ZcTyrw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 393F960649;
	Fri, 25 Dec 2026 14:20:18 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9DDDF6C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:20:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9B8CF405DC
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:20:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J7nFVjUiHrZV for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 14:20:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2C1DB405DE
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=eGGYeNL8
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2C1DB405DE
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:20:14 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id h69Uxxgxlct6mh69UxFNtj; Fri, 25 Dec 2026 15:20:12 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798208412; bh=tIOHFjmsPtiA6i8XkrqNvM7jr7IJ3enu74tw+/C8seo=;
 h=From:Date:Subject:To:MIME-Version:Content-Type;
 b=eGGYeNL8s0k6SqHRnFhLXDYJdHsFdyw/CNgWmf9YCAmPmsScTaXpBbgSaAugbDEzC
 9liWLqEchzOys2TOEAoFcZ/BHPkIsJbPC4WwsP0cI6Vq1T1c0lD+WjUV/AQS9bxCbx
 jB91Jx5sBMVLjwJiUPKsvRSTIiVrQPoU8RgBGitnWpNkaiqkyNu8CoQXpYsn1Bssmz
 C9llB4oDQVj3SwkPSaHYRAAyS/Sie0dpUOHn90cEimaKo7Hz0XKIYmv0MuU8jPpmhn
 LPI+e/dDFc78b2nUeMkgWbpPPq1MRo7P6QGmrsejdItgqhnZgupYW9HCfSvjobpps8
 d4NKzHMJc7dew==
Message-ID: <1873076800b223660b967fecf288a0702349b67d.1798208409.git.giulio.benetti@benettiengineering.com>
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Fri, 25 Dec 2026 15:20:09 +0100
To: buildroot@buildroot.org
Cc: Romain Naour <romain.naour@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBp71Vnv/AL3vLKNephI0760Ganwp9a2hZPB8Vm4QAscKa+Rza4mA+sBSiQ7GZk+AybJGNGP31CHKS16MHdwHsvcOFK1PjD3/o1zVEFfCqrH+KTTiczv
 HW+GlHtoqVKhAwyKNGL28NthquOpZ35p+UgPxE/sra4b4BYCXrQTouRzqLD6W9M9jx6EthM3uiCZ7cuDeMhV+Gt9em66EAGj1zcgKr/RcgSsHjJY3KMeXRtI
 Rp2QU/DohmMjEhLBbn+9Az0aNle3y14sM4oIu3DK5ONn8x/MbDUtHMjiX8+XdDWlnApWshhEHibMLax4UV+Srg==
Subject: [Buildroot] [PATCH]
 toolchain/toolchain-external/toolchain-external-bootlin: remove gdb
 dependencies from staging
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

Since commit d98e15a3639d ("package/gdb: really fix build with GCC 15.x
by using external readline"), gdb, also when only gdbserver is built,
depends on readline, which depends on ncurses. As a consequence, the
2026.08 Bootlin glibc and musl toolchains, which are built with
gdbserver, ship in their sysroot the target readline and non-wide-char
ncurses libraries, headers, pkg-config files and terminfo database. The
2025.08 toolchains, built before that commit, did not have them, so
only master and 2026.11.x, which use the 2026.08 toolchains, are
affected.

These files conflict with the ncurses and readline packages. With
BR2_PER_PACKAGE_DIRECTORIES=y, the per-package directories of the
dependencies are rsynced in alphabetical order, so the toolchain one
comes after ncurses and its non-wide-char curses.h replaces the
wide-char one installed by ncurses with BR2_PACKAGE_NCURSES_WCHAR=y.
util-linux then links cfdisk against libncursesw but sees no wide-char
declaration:

disk-utils/cfdisk.c:1845:21: error: implicit declaration of function 'get_wch'; did you mean 'getwc'? [-Wimplicit-function-declaration]

The python3 bump to 3.15 hits the same issue [1].

The proper fix is to not ship those files in the toolchains, but until
new toolchains are released, remove them from staging after the
toolchain sysroot has been copied there. The hook is added through
support/scripts/gen-bootlin-toolchains, which generates
toolchain-external-bootlin.mk. The files are not copied to target, as
only the toolchain libraries are, so nothing changes there.

[1] https://lore.kernel.org/buildroot/20261029204953.1447140-1-bernd@kuhls.net/

Fixes: eeec7b495f6b ("tooolchain/toolchain-external: update toolchain-external-bootlin to 2026.08")
Fixes: https://autobuild.buildroot.org/results/159b64616a598c0840ecc13bcb9e1a93942fa691
Fixes: https://autobuild.buildroot.org/results/079d251cada3c23047d9d0c64541edc72360a4cf
Fixes: https://autobuild.buildroot.org/results/881061f4440d19f52b3981aad9f196dbb6205524
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Tested with the aarch64 glibc bleeding-edge toolchain, per-package
directories and wide-char ncurses: util-linux builds, cfdisk included.
This is needed on 2026.11.x too.

 support/scripts/gen-bootlin-toolchains        | 27 +++++++++++++++++++
 .../toolchain-external-bootlin.mk             | 23 ++++++++++++++++
 2 files changed, 50 insertions(+)

diff --git a/support/scripts/gen-bootlin-toolchains b/support/scripts/gen-bootlin-toolchains
index ee64a86902..1681e9414e 100755
--- a/support/scripts/gen-bootlin-toolchains
+++ b/support/scripts/gen-bootlin-toolchains
@@ -524,6 +524,32 @@ def gen_config_in_options(toolchains, fpath):
         f.write("endif\n")
 
 
+MK_REMOVE_GDB_DEPENDENCIES = """# The toolchain sysroot contains the (non-wide-char) ncurses and the
+# readline libraries, built as dependencies of the target gdb. They are
+# not part of the toolchain and conflict with the ncurses and readline
+# packages: with per-package directories, the toolchain directory is
+# rsynced after the ncurses one, so its curses.h replaces the wide-char
+# one installed by ncurses. Remove them from staging.
+define TOOLCHAIN_EXTERNAL_BOOTLIN_REMOVE_GDB_DEPENDENCIES
+\trm -rf $(STAGING_DIR)/usr/bin/ncurses6-config \\
+\t\t$(addprefix $(STAGING_DIR)/usr/include/, \\
+\t\t\tcurses.h eti.h form.h menu.h ncurses.h ncurses_dll.h \\
+\t\t\tpanel.h term.h termcap.h unctrl.h readline) \\
+\t\t$(patsubst %,$(STAGING_DIR)/usr/lib/lib%.so*, \\
+\t\t\tcurses form history menu ncurses panel readline) \\
+\t\t$(patsubst %,$(STAGING_DIR)/usr/lib/pkgconfig/%.pc, \\
+\t\t\tform history menu ncurses panel readline) \\
+\t\t$(STAGING_DIR)/usr/lib/terminfo \\
+\t\t$(STAGING_DIR)/usr/share/doc/readline \\
+\t\t$(STAGING_DIR)/usr/share/tabset \\
+\t\t$(STAGING_DIR)/usr/share/terminfo
+endef
+TOOLCHAIN_EXTERNAL_BOOTLIN_POST_INSTALL_STAGING_HOOKS += \\
+\tTOOLCHAIN_EXTERNAL_BOOTLIN_REMOVE_GDB_DEPENDENCIES
+
+"""
+
+
 def gen_mk(toolchains, fpath):
     with open(fpath, "w") as f:
         f.write("#" * 80 + "\n")
@@ -535,6 +561,7 @@ def gen_mk(toolchains, fpath):
         f.write(AUTOGENERATED_COMMENT)
         for toolchain in toolchains:
             toolchain.gen_mk(f)
+        f.write(MK_REMOVE_GDB_DEPENDENCIES)
         f.write("$(eval $(toolchain-external-package))\n")
 
 
diff --git a/toolchain/toolchain-external/toolchain-external-bootlin/toolchain-external-bootlin.mk b/toolchain/toolchain-external/toolchain-external-bootlin/toolchain-external-bootlin.mk
index 078548a2f8..f8a98b1e4f 100644
--- a/toolchain/toolchain-external/toolchain-external-bootlin/toolchain-external-bootlin.mk
+++ b/toolchain/toolchain-external/toolchain-external-bootlin/toolchain-external-bootlin.mk
@@ -1314,4 +1314,27 @@ TOOLCHAIN_EXTERNAL_BOOTLIN_SOURCE = xtensa-lx60--uclibc--stable-$(TOOLCHAIN_EXTE
 TOOLCHAIN_EXTERNAL_BOOTLIN_SITE = https://toolchains.bootlin.com/downloads/releases/toolchains/xtensa-lx60/tarballs
 endif
 
+# The toolchain sysroot contains the (non-wide-char) ncurses and the
+# readline libraries, built as dependencies of the target gdb. They are
+# not part of the toolchain and conflict with the ncurses and readline
+# packages: with per-package directories, the toolchain directory is
+# rsynced after the ncurses one, so its curses.h replaces the wide-char
+# one installed by ncurses. Remove them from staging.
+define TOOLCHAIN_EXTERNAL_BOOTLIN_REMOVE_GDB_DEPENDENCIES
+	rm -rf $(STAGING_DIR)/usr/bin/ncurses6-config \
+		$(addprefix $(STAGING_DIR)/usr/include/, \
+			curses.h eti.h form.h menu.h ncurses.h ncurses_dll.h \
+			panel.h term.h termcap.h unctrl.h readline) \
+		$(patsubst %,$(STAGING_DIR)/usr/lib/lib%.so*, \
+			curses form history menu ncurses panel readline) \
+		$(patsubst %,$(STAGING_DIR)/usr/lib/pkgconfig/%.pc, \
+			form history menu ncurses panel readline) \
+		$(STAGING_DIR)/usr/lib/terminfo \
+		$(STAGING_DIR)/usr/share/doc/readline \
+		$(STAGING_DIR)/usr/share/tabset \
+		$(STAGING_DIR)/usr/share/terminfo
+endef
+TOOLCHAIN_EXTERNAL_BOOTLIN_POST_INSTALL_STAGING_HOOKS += \
+	TOOLCHAIN_EXTERNAL_BOOTLIN_REMOVE_GDB_DEPENDENCIES
+
 $(eval $(toolchain-external-package))
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
