Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74AA9606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 15:33:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=eyc3n2/l;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Q8t3g0e5
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B45D2606C5;
	Sat, 19 Dec 2026 15:33:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tyoONB-Fo1qE; Sat, 19 Dec 2026 15:33:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A4B8F60667
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797694387;
	b=CgZrzJEfa2syNdoiThfv5xsDlawMpYf/G4mfmjYdBWKqRMm6tWWl1XlXgz5pkIRmHEpM
	 MHgWlBJywTiKvWs2xjIuWS+Io7HhBHyGp+KnHUFBRZx8ieanIWT3VLaJYatRjw1h1psze
	 c3z0PEi0kr+IZ2fRaoYUUUYVn3XTaL372tsJwuH0EoN0kFAfWG9BZ1nVr8mtXjKhiEujp
	 IsBQf9+qO7uuTubBwZLVp71HoBHRY3nnClhX/fQBAUrJwVBg96g9oTJ0O6wGYo9k3vmS2
	 EPP5jhlLIovkgHhQOxl6pDnJyLSNAwHl/FAkkl7q8mLeNbCuMhtxEFDWnFAmjXnFANg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797694387;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=sBF4e+fqZgU9wV5ekDjAajhvaxp7KUIC2pPYxPRcet8=;
	b=aELaY7Np0iCg6MWqtD6MOeGB9GVXu1zQl/h0N1rwW7gBwXtN9LpWDqB9ihXpFshi5vUg
	 oXVaAyai4vsfp/UvDDOQ/0cJFIJUkVownqX7htLyF1HzbqC/Ct+O7FSbxc/tS4THyagcq
	 aG46jbo0pSgncs0pEKjhMsX2K0DzguFq8lz8GzrgQnSx1OC5v6hU5SUp6d2/zIFaYcHvY
	 afRDyljXVAFQCE9HoAZFtwok1Hm6CCZaYkJdlZ53RZ/6DLz4cf0foob5hgeerednK7O+8
	 LpLr2i/oeu8gQjyBWyx8knJgrK562LtUk9nTCx4sLSl7ka79Ha7dWV1vw4aCfJe8X0w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797694387;
	bh=sBF4e+fqZgU9wV5ekDjAajhvaxp7KUIC2pPYxPRcet8=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=eyc3n2/liOFB2oy2c9m6Qzb2V+nENL7VErK6vtkGeyECcirYDABtuSxgywnbAbtdK
	 GvyhSrCcOJsiWNfeT2HAuHMK3iTOMOc3z9cuKRjchBkaCufmm1s8qeR3BRsBXtIzhO
	 jp5x63I7d/FCStCTEKaZmAhmBVmyAHHzuxuItKNE8N67wBuppbHG2uCzgoHxGn6ORt
	 rkoXDQP56Jmj+ls6SMgIbH8eAJqd+T2HVd7oxSPc5M6sVjcaK+WyaeXTXZm4a3u3+P
	 x2qmCfe4/SLYH25UMeyYwN96+Eavuz7Qzvu3sHImr9kWq//Qtgls2yNlemJdV8t/4Q
	 aiPGAV1eHUU9g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A4B8F60667;
	Sat, 19 Dec 2026 15:33:07 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6A9B83499
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:32:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4FFA081F53
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:32:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Bbwn9uWMFmcn for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 15:32:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B7FC781E71
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.116;
 helo=smtpcmd03116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=Q8t3g0e5
Received: from smtpcmd03116.aruba.it (smtpcmd03116.aruba.it [62.149.158.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B7FC781E71
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:32:55 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id ewQXxvTI0W4WdewQYxOEf9; Sat, 19 Dec 2026 16:32:54 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797694374; bh=7XKuNSFZqwbsnTsftaH2sj54eAiKRjnneLv1gWjgmpw=;
 h=From:To:Subject:Date:MIME-Version;
 b=Q8t3g0e5WfzBgTjx0Y48/yDpy7Aw8OAFIOOgMVmHmWAIgq10tmjtukUGb88NmKW6d
 w3ns7hgN9qfxx6P0JRNlYhhFLKWDJ1OteF+hC9+pZCrB1iWX17QmEwPuIjBMcUuagA
 17iDwuO0/iMrZIiVeD0MO6Z4UjN6QwztWnPHnv6QaHDpVLrrGSo4dgcq5XVxv3rFcS
 k6u0FlUL6yzE8BkV+ehRFj/N2VrJJVmaoXEodIoa5iULRQ0xp0eKpLuOv6ZnMhyiVM
 AzKrEn6VheyR3oZsqx7KSkEBY6sRp/lVo4ISla0vN4ElAHBX2uPMYIAuxKvxRQKKen
 ZG5PwIGReggBg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Bernd Kuhls <bernd@kuhls.net>
Date: Sat, 19 Dec 2026 16:32:33 +0100
Message-ID: <72cc0b08095a953bf427c5bcf6890c5fbeab4ca4.1797694348.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797694348.git.giulio.benetti@benettiengineering.com>
References: <cover.1797694348.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGNnw0swhXJa84eEIgcJ4D6U4VLIs3d1PDteKvgbqXLXdjwLu0z3WPky7V6tq5lXx3wI7b6YoLKLg9XGILbZXQlEP3XSnqAT++TidINXimdAtwuKIbel
 Bk4m9T7tMsTn7nLMZ2JQR7kA6PKfJyLrZoK5lV4edZCRirfW1gOzB7G2DJAgYY7zjuvmKUQGeVX7nV+4DZP3eOgyMePAwtHQotvxvlnxCxsrQIqYTbsF1kEN
 LsduUsKXk+5uQ8DbmVcXpQ==
Subject: [Buildroot] [PATCH v3 02/15] package/libva: fix build with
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

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v1 -> v3:
- add the upstream link to the package patch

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
