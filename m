Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97636606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 11:18:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=NFVhK7W7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=LUezLZI0
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7731F605D3;
	Wed, 23 Dec 2026 11:18:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gETHmRFsLg_8; Wed, 23 Dec 2026 11:18:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6CB5760B00
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798024680;
	b=AgL/brNt6TGj7FB76Xps4JOuCAgRrD6VUJ4zxp6UcHhXR1KAelZV5UAF7rHRKsCvO/cg
	 8suybr+ToZB5SVlj4ma/J/g9DHHTpK7v3Pwm+/fK4YmhV6Tzv9unNFzBAPFryGEO4OmH7
	 HGQGzW1WRIxxC0XSZb5rlDeYasclGI1x2atxi07C0L/Gj2yPREFwpocRa/2Lq+gD13U+z
	 cnLKeSyW7MKyJI6wm91OQYizeA54BEr/AxRm7b50cIQi2PPOUx7cmqpI3ypPTOZSkTO5z
	 9aAnsSRTij99gCX6tCFe+E46gBpyohnyqhpGAMIJmyQgrNqzWONe6eh9s3CLAew8rWQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798024680;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=XuduMNSDvAWAprmcMudfl0i0xwQ3JJlO4006czVT5rE=;
	b=OMQDLHW2zPsNlvlV9vtbOhKDDTIkboNqo6EP/wM6IGBod/np+SgkR+ftRKhv6bZLG7Dd
	 3Cr3QoZvYy0WoAoz97tLOMsq+8woBnI6SEwZB9StxjDDuom3Cm6gn47bF9DxIqnl4y1jl
	 GTUE53vniPK5Xy1pwXZz+BE9sUcmPFdWFG6qlhkbijWq9iyEmco4vRYx1A4qCIDPGIBsa
	 H39hVvE2tFqAXKXkS2ErTaXhW2XBwiQCm/7Judp+QmHkzQmmDSI3OgXmRkrvdxdW7rMO/
	 MfeiO9URvUGZTQ0BnEfVAqH0w7aMl22pGvYdhQvRvVMhmv+iyt9AfFUQbSjP73OLJTg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798024680;
	bh=XuduMNSDvAWAprmcMudfl0i0xwQ3JJlO4006czVT5rE=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=NFVhK7W7MdNGWRQueXdae9SQ9fwqGtC8M0ngqNl3BY5sgoZH3tZobrCSViAk1rcRp
	 VmtTCbAx5nDAJs955Rv5yEi1wEZYuzCPoCoz+QQmWYhMgg63UwT+Cc8GrVRFv2Fvjr
	 hHsK8EeBWPL1SAyN4dHOQxa6IyOcvUnFaZ6QJxX5dzqGxzBv/hcY9ZMaXp121fwN2y
	 ltKDXDENUVa0l2sf0+4KPaZL8OYUhTvgtKdKyP9NRIs4YI93UC7dgQo3k7kACc/74/
	 eZiEtWdALelA57g8wA+XRBBE+eArqnqj6aVeSTkUQF0BQd5N0/u87aj0wbp57Gurv2
	 v1ob4NqQYyu8w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6CB5760B00;
	Wed, 23 Dec 2026 11:18:00 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 05811352
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:17:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EAF8F80B88
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:17:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nCmQarjY7gUr for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 11:17:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B6A0180AFE
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.131;
 helo=smtpcmd12131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=LUezLZI0
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B6A0180AFE
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:17:57 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gKM1xTesiV5J9gKM1xEgj7; Wed, 23 Dec 2026 12:17:57 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798024677; bh=ncBmIas7+RpKIqAcWt8g669rlzu+Ydak4SJU+UzcqPw=;
 h=From:To:Subject:Date:MIME-Version;
 b=LUezLZI0UkNF6ex5N3WWToqq8A8eaTisaorhU/JE5bunPimgv6B5oIcX3afdS1bpl
 TnUO2EOXfc2tgnGOKuWydpsLDP3MlKx15D5C+M36/eKPWViw7yFkX6E0SlrU26wGU7
 2fkmZLF4eAtWK+1MoqZa+qlWBsdbxBb3MZBdTp4HJ7d0R72v9WWgTfRxknMcT5vQ5L
 DQs1xkGgqz2DXjPpmBVsM6SjXMQ7KNK0ANTofFS9tCbspMHRmYW10+KsZGJ1Hbh9gc
 f4xN6SAmyTW8STPAm1cDdgJEbTHTuCzfd0isvMmFM+h888De/EJVH46i+QM2817n7E
 76d/+Psb6bB2g==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Bernd Kuhls <bernd@kuhls.net>
Date: Wed, 23 Dec 2026 12:17:46 +0100
Message-ID: <6a4cf38cedcfdcce654ac19581917a11a8a31ca2.1798024579.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfE/ygDtbCP1algWgUHyqddvgNz4Qr0ngzueAg+PtHnmRsgonW0jyORyCwWRsTDI/Q3okBcFBOLuLpr4oJSOpL9Ac6xlIxQAJB0B6QgzwWqqet9NppoSh
 2w3S+PLLWbEizrPfEYVAx88VoMCQTHTpIcHCxYFLufVdGR91nDjiLH7QjhYW/VglEHQCX8l16K33qMrU1zxwE8jkd5OahzRA1mYxxm1OwXDAPQIJCVsJn39I
 qqtfj9K5SOEBVskWmGH8TQ==
Subject: [Buildroot] [PATCH v2 1/9] package/libva: fix build with
 BR2_SSP_ALL and without PIC/PIE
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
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

Fixes: 17be7d028c19 ("package/libva: switch to meson")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---

Changes in v2 of this subset of series 2682 (originally v3)
- Identify the introducing commit as requested by Thomas Petazzoni.

https://patchwork.buildroot.org/project/buildroot/list/?series=2682&state=*

 ...d-check-for-version-script-with-fPIC.patch | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 package/libva/0001-va-meson.build-check-for-version-script-with-fPIC.patch

diff --git a/package/libva/0001-va-meson.build-check-for-version-script-with-fPIC.patch b/package/libva/0001-va-meson.build-check-for-version-script-with-fPIC.patch
new file mode 100644
index 0000000000..17a3e226f5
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
+Upstream: https://github.com/intel/libva/pull/907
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
