Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75F37606A32F
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 21:42:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=W+niutJP;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=hY0E1PsG
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 50A2581E79;
	Wed,  9 Dec 2026 21:42:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id P6ddnB8rAMTq; Wed,  9 Dec 2026 21:42:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 59E7E81157
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796852573;
	b=GHKDp3CW4+hl0YT/2IuOLZ2lU3CANjN+/fMKlDIlEFJjDUNrPABFOMTaoPcownM1+GP6
	 qS+/SYeq83iT7679XsgFqNZOmMwsBNvCkCEXdKhQR6cT1tV/2b3SOTe5Z94c4+lMR6Ufc
	 A+zZW+/OH/gqUxqm4GtMnXdQQd04IGCPD1duatDZofyBD4On2YEzuRLsQbiHEwsTyrEBf
	 ntczbIblb2Pl7AGGDTMFwIz6jlBv2eXLWEDv2Uvt99NpqoJ+uUAgh2BmignaAjcAQaycR
	 PZLWZk/rfI1XjlSHxCoA6huRataBQaEW4GdZBglR6LmgnpETX0u2Q8/3VPcnQc6/WrQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796852573;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=JZqn1dUPbc8IkjEhc0asErLHxeQ79CdvjpTiPYuefhg=;
	b=YNt5QYVfTA1/H+CCfBTMbiPOilge6uxi8F01v0ClIvO7MjD1iblAjbIhKnzQMrJK84Rj
	 BBO2nXLBx4+kVXWXF7VH9UKlbWMEkFjm1Q+CP36qnKRp4u/pMHwsRsQyZRlzFJtPyn6fC
	 F6+Xk90AmRG2/hwrgk46+nsp+GKrOJUdmgRUwPnDcrHddtYXXV9sSth5NYN4DMwrPuc1x
	 Ur7MCIeS9BRTx2snMsYJowOsnaBIxbyYyIhEhAMeIKqfnmEuVZ1nUxtFPLgGjkpRUK3Nx
	 g59+asJ5LYn918exzXXcRYfqIODQeNq7LoJ7Mhz0xGaS2V3K5RxlCVt0glR8IuH+Alw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=hY0E1PsG;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796852573;
	bh=JZqn1dUPbc8IkjEhc0asErLHxeQ79CdvjpTiPYuefhg=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=W+niutJPT1FsEqQYg0qRgkfUySu6wVLz/hZZHyLiQdMG1oQpEOJaJgsQmpPofC+OW
	 hiXaaOxcSc0/lGJ6/QbPxoyWxfRS7bYwngqDyilk/MeX30hg3TnC1JeqZ3RETAtycU
	 thAuvf9wjymsa2geESTSbGScMj9kpTThOMXYoyGea77V/TDhSfUeiZgt7UgQ8jt9Od
	 lJke5IASHmVKm17bHMMH3Nu5/tZjfPaSIu+8f6cMIhKd61xwvYWT0nwB4o62rbnOCq
	 tOWG95m4B23SU6W3NA4ARWVxPggXGs0ZHgvgVx53Gn0JdHAg8LKv0iaCfpyYumaJgp
	 uUlBkNmOmpqhA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 59E7E81157;
	Wed,  9 Dec 2026 21:42:53 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 73737317
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 21:42:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 64C4B81248
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 21:42:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B0rGsBdVhWUE for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 21:42:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DE98480CA9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=62.149.156.87
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.87;
 helo=smtpcmd0987.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=hY0E1PsG
Received: from smtpcmd0987.aruba.it (smtpcmd0987.aruba.it [62.149.156.87])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DE98480CA9
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 21:42:47 +0000 (UTC)
Received: from localhost.localdomain ([80.183.149.96])
 by Aruba SMTP with ESMTPSA
 id bPQyxaphx2DgZbPQyx97TX; Wed, 09 Dec 2026 22:42:45 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796852565; bh=bg6wqwMCW7ypUIbSS3bsHtkhdo65S80RBbxrZ/4SkyI=;
 h=From:To:Subject:Date:MIME-Version;
 b=hY0E1PsGJhiFsRn2GL/MA3xFhr0LK2qnZppCtMnhZOtheZQ7Fk/uhz195MzIvzDl0
 mjvlOn6XI3Uszc0rbqC+2mgUXv4RMwaHgs+aJYTqbdaQv1B+6FAod5NxDGlaA5T5WY
 65sBvz05wUZEOqevd5r4lJOH4LfGojtKM6xzzlH+63S1f8tAEhkCjMIeunIBi6Zgh6
 eWJTPewbT8EM+Deikbz9V1BS435xO85uccPmPGGKwQtv9pfr7fieZqn4j4zcSnkd78
 ENPE9+WXGksiEVFgZehBwUfbdu73b54mKRpGxm6Zws3NvJob/oADWAPDh4kQcqGU3u
 8HvE5kur5wg3w==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Dick Olsson <hi@senzilla.io>
Date: Wed,  9 Dec 2026 22:42:43 +0100
Message-ID: <20261209214244.3306161-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfLbzD/WheSFuTVcEANgk6DAoSKwonJNOI6usjJ+k6Rt1ZuGvExuiIBZflov5HyBAD1sJAd8PzBvap4eSHS/hseVWfMfyP4z1XPF9Inmj+DreHtFlvHjO
 MWGvaBg3GZLWmUQkSMJkHgkaqOiD8trz2coQ4hy/yWAHX7eWFubPiIQfr7+SMYGyslTWQbnGHgnVBTKR2g7+G13TTmvNCvTcaJQMZ6Y6ssm3GGCiT+FcwbfL
 N7LulTSgT2tppSUo4NR0bNJCNcisQNi+xf7wkeoiku5K2wM0JuK9GGb/K313ojnHSWsOFbS0/zBflXaM648i/w==
Subject: [Buildroot] [PATCH] boot/edk2: use the target compiler for X64 on
 non-x86 hosts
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

For the IA32 and X64 architectures, the edk2 GCC toolchain takes the
compiler prefix from the GCC_BIN environment variable, not from
GCC_<ARCH>_PREFIX as for the other architectures:

  DEFINE GCC_IA32_PREFIX         = ENV(GCC_BIN)
  DEFINE GCC_X64_PREFIX          = ENV(GCC_BIN)

So the X64 platforms are built with the host gcc, which only works
when the host is an x86_64 machine. On other hosts, the build fails
with:

gcc: error: unrecognized command-line option '-m64'
gcc: error: unrecognized command-line option '-maccumulate-outgoing-args'
gcc: error: unrecognized command-line option '-mno-red-zone'

Set GCC_BIN to the target cross-compiler prefix for X64.

Fixes:
https://autobuild.buildroot.org/results/ac2/ac2dbcfa9238cb1ce0742a7a51cf9693fc1fa99b
https://autobuild.buildroot.org/results/d79/d7906ffcf87be6270047e4eb2e4f95317e39ff4a
https://autobuild.buildroot.org/results/b30/b303363fb87d26a0454358a24c490077f256bd46
https://autobuild.buildroot.org/results/b74/b745d02b197fff25e123baf58b490b8360debfb1
https://autobuild.buildroot.org/results/1f9/1f903f1da4239be9cd8782e7920a49f3a2b120f3
https://autobuild.buildroot.org/results/a41/a415f14cfaabdb2700f1bd960915daca12b6083c

Assisted-By: Claude Opus 5.5
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 boot/edk2/edk2.mk | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/boot/edk2/edk2.mk b/boot/edk2/edk2.mk
index 81a9dfddd3..63ed54d424 100644
--- a/boot/edk2/edk2.mk
+++ b/boot/edk2/edk2.mk
@@ -138,6 +138,12 @@ EDK2_BUILD_ENV += \
 	NASM_PREFIX=$(HOST_DIR)/bin/ \
 	GCC_$(EDK2_ARCH)_PREFIX=$(TARGET_CROSS)
 
+# For IA32 and X64, the GCC toolchain does not use GCC_<ARCH>_PREFIX,
+# but GCC_BIN as compiler prefix.
+ifeq ($(EDK2_ARCH),X64)
+EDK2_BUILD_ENV += GCC_BIN=$(TARGET_CROSS)
+endif
+
 EDK2_BUILD_OPTS += \
 	-t GCC \
 	-n $(BR2_JLEVEL) \
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
