Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A20B606A331
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 10:28:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=HoLWwnh4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=kBnenc+J
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AAB1240CE7;
	Sat, 19 Dec 2026 10:28:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PNWnxGtGeV-4; Sat, 19 Dec 2026 10:28:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5911840BDC
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797676098;
	b=fem4umBg06tz6A0AGzPpnSvhPVb24rwcQAVs6cLRkOwRYq91yDBiJwtChjev6Ywhef5/
	 M1xwPb7LbQSDbNdzcw4+/GgF5y2zZQ3LXdleXVLRqQVjWKiiZ/x37lRKyuzG2l4wcAJAS
	 1h4ns+XNzXSZw6MLjkr0310El/CVAlbTf2StMADnWl5xSIJon/zUfXMvQQStS6XoxT/2M
	 6UYhvX6HODb50du+fgLB3Hold5eQvABNlXlEC5hDduRk8w9AY/2KGKKbIv6CjRwvcmq8Q
	 h/Q04Ex9gQZzTRNBgTcxqsF3K8Q76DJHgXrIAKWLfx7e09HwyglUv3pahriOZX9rLLg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797676098;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=FkIdjw2OgiCga27s0VI3p043WuUSoqjcuSB2BgWy4tA=;
	b=EYzipj6PSZiZi74Fw3LJBrJWBSYc1Ck3OCGlwRwlbYwYNhI3olDHOU1mEvAvE7txGuX8
	 1s1fR9fdrOulRuwZDZxv6Zqio7mjsnenuJp3WiNc7oTkh5hdlKrhF1a7gBCFGVIFtcWCa
	 LFfxREmPsfqONBsuCP7TCnxJKEnHuiHdJQOVRq+ulq40jCcGG3UDumaFZPeCBsjyBgNZM
	 Y7n2WP5TZahsw2EwOGCArWrlpSFBPa5bZ1XFEWwIceXkGJ7i1CtclXl7laSD9GRuHnhKD
	 Nx5XjQwsXkm4A1eHmkXsMOLaHP/kCZ81XGFT1S5YHP6sZyJidpRsbSrifb0LypKPmMg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=kBnenc+J;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797676098;
	bh=FkIdjw2OgiCga27s0VI3p043WuUSoqjcuSB2BgWy4tA=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HoLWwnh44a6pUb2WRsQPch441NakfZU4JsPtKkoZoPdkkLn/0F3VB6e7XHkoPbIP5
	 I/XuvwA+56Y0h3TkQDHYspBMWexiDPXXf16TmthasANLJlrnIPlhIY1gyggfj9gpcG
	 ZzooaGupxvX+qcD5Fcy2OCQve6G3zDVr5boF4iQkXDcnbi40jt+QMzMv0GtgOPIhi2
	 NlSsQhD2zLudAjtFRr/AY1KiUed6NJyEj7se2PhDTgl7NVRCXQO+N8fHOFYWihOK1t
	 8ZmiWn5omPT08RSY23vGgIpPK27LTFzMjOsiP5IPWQ/SKo5A/qvPpUDpanu6+gTSiR
	 t4z3paD423IjA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5911840BDC;
	Sat, 19 Dec 2026 10:28:18 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id CBBA61A6
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:28:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BD70A40B3C
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:28:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LpMhegf3ptDh for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 10:28:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8139440B21
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=kBnenc+J
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8139440B21
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:28:14 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id erffxsgFAW4WderfgxMsbt; Sat, 19 Dec 2026 11:28:12 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797676092; bh=vwjdtjnPAh4peSbqDZVxEnL+r+DUdAbIexv1DSRUfLw=;
 h=From:To:Subject:Date:MIME-Version;
 b=kBnenc+JfQrdI9/brofJmDgwNOfeUfrHq3JM4sxl6h6KHaSYk0iFRZ3U8kDMTuwYt
 hIxzOJrsHEF+oU3piqLtDnHl+CD0rnEqEnmM5lZHI/bcxn3QDVqEc53JvteZ2ZbM/B
 2rBMIjKKfrlIpsDwuU9jOKCEsJ0UrsodJtScvw3yVwHOqAHvjjFk5meiAXvAsJq1HV
 KVNOOo+wkdbWFScoBfRn9dG3/qERl4gnYTZPedXUCA6lJNOhPqc0swInFUtI1X1xyk
 d+3Sbjl52QZFfjN8LJl+Dkj1iZYXm84b6Rueu59k3eONycY/I+U291hyrxC1og+zVT
 ByMFjWS9zJBvA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Bernd Kuhls <bernd@kuhls.net>
Date: Sat, 19 Dec 2026 11:27:52 +0100
Message-ID: <5fa5883b8d5e46d9b495381e53bb1397f8b5fdd5.1797676041.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <9ad454584a9dda96fdca5ed0c0417c3a0e93244c.1797676041.git.giulio.benetti@benettiengineering.com>
References: <9ad454584a9dda96fdca5ed0c0417c3a0e93244c.1797676041.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGux2s08qKqk3QZtbGUpOFnfu9MKRQdn2wM1qRc0T2Jby2R+cj93onNjvrokoJnk72j5AIMrSzk3VkV8BQC8EbUOuWBvnXyTuQXjGHmACKbfQ0HYmMyi
 noteA4f7XRnVuC2nFt2rG0cADXqV8wgzimGcxRk/etmCDZvaSQFpeuwAWETZTmyPQftevItCVMB9AWiG8dy+En1n9k2xxC3pkTjfp/4JWDfj5oHgkWl68wxf
 EIX2ZZvG7CwwlVCyrSPsaQ==
Subject: [Buildroot] [PATCH 02/15] package/libva: fix build with BR2_SSP_ALL
 and without PIC/PIE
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

meson checks if the linker supports version scripts by linking a shared
library built without -fPIC. With -fstack-protector-all this fails on
aarch64 and riscv64, so the version script is not used and the build
fails:

ld: va/libva.so.2.2400.0: version node not found for symbol vaCreateSurfaces@VA_API_0.32.0

Add a patch to build the code of the check with -fPIC.

Fixes:
https://autobuild.buildroot.org/results/d56/d569aff5afd7b1caf521aa0555c7d7d48ddcd749/

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...d-check-for-version-script-with-fPIC.patch | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 package/libva/0001-va-meson.build-check-for-version-script-with-fPIC.patch

diff --git a/package/libva/0001-va-meson.build-check-for-version-script-with-fPIC.patch b/package/libva/0001-va-meson.build-check-for-version-script-with-fPIC.patch
new file mode 100644
index 0000000000..9199fc0b28
--- /dev/null
+++ b/package/libva/0001-va-meson.build-check-for-version-script-with-fPIC.patch
@@ -0,0 +1,40 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Fri, 18 Dec 2026 23:57:51 +0100
+Subject: [PATCH] va/meson.build: check for --version-script with -fPIC
+
+The check links a shared library but builds its code without -fPIC. On
+architectures where the stack protector guard is a global variable, like
+aarch64 and riscv64, the link fails when -fstack-protector-all is used:
+
+  ld: testfile.o: relocation R_AARCH64_ADR_PREL_PG_HI21 against symbol `__stack_chk_guard@@GLIBC_2.17' which may bind externally can not be used when making a shared object; recompile with -fPIC
+
+The version script is then considered unsupported, and libva itself fails
+to link because the version nodes it uses are not defined:
+
+  ld: va/libva.so.2.2400.0: version node not found for symbol vaCreateSurfaces@VA_API_0.32.0
+
+Build the code of the check with -fPIC, as it's done for libva.
+
+Upstream: not submitted yet
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ va/meson.build | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/va/meson.build b/va/meson.build
+index 6005cf8..48001ca 100644
+--- a/va/meson.build
++++ b/va/meson.build
+@@ -61,7 +61,7 @@ libva_sym_arg = '-Wl,-version-script,' + '@0@/@1@'.format(meson.current_source_d
+ 
+ libva_link_args = []
+ libva_link_depends = []
+-if cc.links('void vaCreateSurfaces_0_32_0(void) {} void vaCreateSurfaces() {}', name: '-Wl,--version-script', args: ['-shared', libva_sym_arg])
++if cc.links('void vaCreateSurfaces_0_32_0(void) {} void vaCreateSurfaces() {}', name: '-Wl,--version-script', args: ['-shared', '-fPIC', libva_sym_arg])
+   libva_link_args = libva_sym_arg
+   libva_link_depends = libva_sym
+ endif
+-- 
+2.47.3
+
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
