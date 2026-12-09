Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C086606A325
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 21:42:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=aL3XCqoO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=KPTxVj/q
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4F5BB60B18;
	Wed,  9 Dec 2026 21:42:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NH2wy0B3TDqW; Wed,  9 Dec 2026 21:42:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 01BBE60B38
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796852577;
	b=r+e0jsMJWg1AYzAgbUb0KXaIaIZQJU7S19RJtiXyHaT+7911l11b8m7I5Z1juBllGiwo
	 tU6tdwUAL7qh89hE+Uh4IqIljNzBbXGVOzT/uOibckgquIgt5rWTtFdSPjM2I+bfnlTvL
	 S0tAOyMceFjZJTZGi+QpZWBum+kZ3DJSjWVEqp988anRrbXQS6U+8DeKrvpQmyGvgfPgw
	 SHsU7l7oJSbqf19qtuZTBfKOplDtxD2SYb94G4ahmtOoIZ+ykdC25c2WP4wzVd1ZCmVKn
	 Jox+uFMkh9EBBaGrOupIRpq/qN4gca5M8qq/hLsfyT9VWrla5Y7RpfySj8Rl8/gqlYg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796852577;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=hBMQuOSl+wlUKJVyAcTnjkB7oMz+IwXh4iAEU4tTnEk=;
	b=g6gRRufJXYtoDZeKNtZckwdF58CoP1OxzVYGaFMw2ZGuPjel3Owyv7QW3/73cCj+Uus4
	 ovOnlW6LGU8FoVImPDxzP7250OP50fGhOd0MyHT/kDMOKkH8/8RClwXTPoR3YUCviMK78
	 uQQHnD22NgeoK/75/T4+YRy87aK/EcER1I0U9biPEim5vwbTeyWwzoJ8CJeMM+Pp4/+CF
	 DCWaFQJtLE4s25ptYTNyP1h+lMH2gLAVFp9uXSmAclOmVpiWrtFpCtpQmyIAEtum1RW6G
	 dTbXTcgyU9udwmcPXHyvs6yO5CpdccQXI3pVop02e7kDzycyyijz16uzad0qYtPEmUQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796852577;
	bh=hBMQuOSl+wlUKJVyAcTnjkB7oMz+IwXh4iAEU4tTnEk=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=aL3XCqoOAGBEPBQIeilIG8gw6HU85S2TYSvmJ5zcnII8Su8z8KQQKe83cZCynBlsT
	 C+vMpmlRGytpLVy2FKcKi6uqj9cIcWozbAmqkSbc2cRiEppnl9h8HByqPiRtSFbhhI
	 hVYmIvG9PaClwmY4UYY4VXM/aGm++CFrb6RIBlZreWBgMsJh7hVbFzCeWemytwzL2z
	 /TCJAO0hYIxVa6VszdxpaJY55Q4jnm1IxPnufyMTv3+2XN8jpAIVEoMZwS9WgQwiK4
	 /J9iuk0UlpmVIirRSk4Ex0VW+dZKKJPRMBdGgZ95HHIsMDkVIkNp9vU8HYTjAvxNIz
	 vtbIsMhmkyp4w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 01BBE60B38;
	Wed,  9 Dec 2026 21:42:57 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id C90A4317
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 21:42:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id AF78240CB4
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 21:42:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Wy7qwzYvrAqh for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 21:42:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A38FA40CB5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=62.149.156.87
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.87;
 helo=smtpcmd0987.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=KPTxVj/q
Received: from smtpcmd0987.aruba.it (smtpcmd0987.aruba.it [62.149.156.87])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A38FA40CB5
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 21:42:52 +0000 (UTC)
Received: from localhost.localdomain ([80.183.149.96])
 by Aruba SMTP with ESMTPSA
 id bPR4xapl12DgZbPR5x97VC; Wed, 09 Dec 2026 22:42:51 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796852571; bh=LMpCwKU+ZoU4jGvhOKZZf5rjt5WuFEocbiG+zZjT5pY=;
 h=From:To:Subject:Date:MIME-Version;
 b=KPTxVj/qrUxUV7ck0XlK+rdmAhukOOTIuCmk6GhuvYF/E32CghhwJXIEKY/0vIcOR
 xAkuv6QhesB2oHit9/i03LFXNHmYxYXssgIAworWvEsUZZS0Rv5yDaNcpJc+OfZbwz
 3hjQrfBolSAZurHpHR9DR+AD6mEtw8XsYx88ySFlWqb+rVoMKwOWsmBmsgQjjliaKT
 ho4hQAiEsbR8g+0fbwyoLE0k7ay/WBsrfU3xAZA40Qb7jahrLn2pBryPepXI0ZKa1h
 moQlX7OJVD2pd+mMhxRKLWqpvyXRgAuF6oojiRSTEnO3ltQeX2viagahP1PdjadYZL
 avEZYT4aDbSzg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 James Hilliard <james.hilliard1@gmail.com>
Date: Wed,  9 Dec 2026 22:42:50 +0100
Message-ID: <20261209214250.3306286-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfApTEwEcy4XUwlGMEWVnr2sncWIIn26owErnJcsmaOjubHmDD9+nvNPEyR9ZM1L6gzLQmV+R6RPtRR4JdtEvCw+UTurQPL3qRPJecW4Ie0BqlKpUcSMK
 4+48N/81vifulT3pFrnF9k1FEPYPhwQDjkRh9IN/BsLsy3EJAvPZQZ4ETp8bTw6tyv/1l1tDcSa+Eux3c0jlczNkGJztGAMp1F+YQ0/qfc6JvOf7hdjwbxxD
 neaYGu3kYU6vzVq6iUV8tMb9mliLNGfJZfxNvdPNwICxm4eu/6wIDmIWxAvD4iaFhU7QF/rgHmabN9SwvucNhA==
Subject: [Buildroot] [PATCH] package/bpftool: fix build on arm64 with kernel
 headers >= 7.3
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

Linux 7.3 changed the arm64 asm/sigcontext.h to use the __u128 type
from linux/types.h. bpftool and its libbpf submodule bundle their own
linux/types.h, lacking __u128, which shadows the kernel one, so the
build fails with:

asm/sigcontext.h:81:9: error: unknown type name '__u128'; did you mean '__u32'?

Backport the upstream commits adding __u128 to both headers.

They are part of bpftool v7.8.1, but bumping to it would require
handling its new libcrypto dependency.

Fixes:
https://autobuild.buildroot.org/results/5c4/5c4b05dd0b73ce3960588aba704d46c6864b9406

Assisted-By: Claude Opus 5.5
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...8-bit-integer-types-to-linux-types.h.patch | 39 +++++++++++++++++++
 ...002-mirror-add-u128-to-linux-types.h.patch | 33 ++++++++++++++++
 2 files changed, 72 insertions(+)
 create mode 100644 package/bpftool/0001-include-add-128-bit-integer-types-to-linux-types.h.patch
 create mode 100644 package/bpftool/0002-mirror-add-u128-to-linux-types.h.patch

diff --git a/package/bpftool/0001-include-add-128-bit-integer-types-to-linux-types.h.patch b/package/bpftool/0001-include-add-128-bit-integer-types-to-linux-types.h.patch
new file mode 100644
index 0000000000..47a85f4a9a
--- /dev/null
+++ b/package/bpftool/0001-include-add-128-bit-integer-types-to-linux-types.h.patch
@@ -0,0 +1,39 @@
+From f618ab29c9b382b93735185082d28619d631a481 Mon Sep 17 00:00:00 2001
+From: Daniel Golle <daniel@makrotopia.org>
+Date: Mon, 7 Sep 2026 16:54:26 +0100
+Subject: [PATCH] include: add 128-bit integer types to linux/types.h
+
+Linux 7.3 declares the fpsimd registers in the arm64 sigcontext as
+__u128 instead of __uint128_t, see kernel commit d4bf9e08d412 ("arm64:
+uapi: Use __u128 instead of __uint128_t in UAPI headers"). The private
+linux/types.h in include/ shadows the kernel's linux/types.h while
+building libbpf, so with glibc, whose signal.h pulls in
+asm/sigcontext.h, the build fails with an unknown type name __u128.
+Add the __s128 and __u128 typedefs as the kernel's uapi and tools
+headers define them.
+
+Signed-off-by: Daniel Golle <daniel@makrotopia.org>
+
+Upstream: https://github.com/libbpf/libbpf/commit/f90a9c487d7542d91fa584b83b6a624a4fbeb341
+[Giulio: apply to the libbpf submodule]
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ libbpf/include/linux/types.h | 5 +++++
+ 1 file changed, 5 insertions(+)
+
+diff --git a/libbpf/include/linux/types.h b/libbpf/include/linux/types.h
+index b15252a..17dd757 100644
+--- a/libbpf/include/linux/types.h
++++ b/libbpf/include/linux/types.h
+@@ -12,6 +12,11 @@
+ #include <asm/types.h>
+ #include <asm/posix_types.h>
+ 
++#ifdef __SIZEOF_INT128__
++typedef __signed__ __int128 __s128 __attribute__((aligned(16)));
++typedef unsigned __int128 __u128 __attribute__((aligned(16)));
++#endif
++
+ #define __bitwise__
+ #define __bitwise __bitwise__
+ 
diff --git a/package/bpftool/0002-mirror-add-u128-to-linux-types.h.patch b/package/bpftool/0002-mirror-add-u128-to-linux-types.h.patch
new file mode 100644
index 0000000000..4e26b9718e
--- /dev/null
+++ b/package/bpftool/0002-mirror-add-u128-to-linux-types.h.patch
@@ -0,0 +1,33 @@
+From 29dc1d4d8902d13dfdf27b072b5f6f8527a6f689 Mon Sep 17 00:00:00 2001
+From: Yaakov Selkowitz <yselkowi@redhat.com>
+Date: Wed, 14 Oct 2026 11:10:27 -0400
+Subject: [PATCH] mirror: add u128 to linux/types.h
+
+This corresponds to kernel commit 224d80c584d3016cb8d83d1c33914fdd3508aa8c
+and libbpf commit f90a9c487d7542d91fa584b83b6a624a4fbeb341,
+and is necessary for building on aarch64 with latest kernel UAPI headers.
+
+Signed-off-by: Yaakov Selkowitz <yselkowi@redhat.com>
+
+Upstream: https://github.com/libbpf/bpftool/commit/3e1a35a9357b1790ee69f545bf6732e1ba68f1f3
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ include/linux/types.h | 5 +++++
+ 1 file changed, 5 insertions(+)
+
+diff --git a/include/linux/types.h b/include/linux/types.h
+index d2df5ed..f5ee0ed 100644
+--- a/include/linux/types.h
++++ b/include/linux/types.h
+@@ -10,6 +10,11 @@
+ #include <asm/types.h>
+ #include <asm/posix_types.h>
+ 
++#ifdef __SIZEOF_INT128__
++typedef unsigned __int128 __u128 __attribute__((aligned(16)));
++typedef __u128 u128;
++#endif
++
+ typedef uint64_t u64;
+ typedef __u32 u32;
+ typedef __u16 u16;
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
