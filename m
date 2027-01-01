Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DD0B606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 22:49:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LN/7jrIU
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D385C60621;
	Fri,  1 Jan 2027 22:49:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8MEYPm9gM8el; Fri,  1 Jan 2027 22:49:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org DCAEF60623
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798843778;
	b=OeJDevhhbtMbcL/hbSjszzyJH3trnHHVYTLICHEugVyyXLbLU4Vnt2pDndZe/UvqPUQg
	 IDYF8NgAk8a8Z4YU9dd60/HyzMPjYdj6Lt5YemElVyZCBzqhBP/Jk7R6QcNjX3HpBes8/
	 9YA9QIlOwxz7o5hIqjmFsXovIxpaGjzKx5avB+lnXhOpS5Ja5gXe/+CtnC8tBJXo4j1D9
	 LHb+FjtJaczrtPHy7AXF/1vB/lOdIuqgqiDLiEPKHfo7ObrIemffHWSugdm1Cmp5vXn6J
	 7Yd2Ya2sdiYh0yy6vWiqiGNTxsyqEk7C+MvPdzpx6ktIuq0AeFFQFkrtt2nWq3JHjCA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798843778;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=n/yOd7sffBp3Hoe+eOr5/gEaiN3Yqh98SDJuIju5EaU=;
	b=QSCplcQWzFeaTpAfCq5gTLMCVAvUs/yh+22gVEqjP0RkNYCh5VRV+RRquFxNUJ462uWz
	 AbJ2rHyyzdAIS5NPgyilJLlKIHJvFK0FGTWIpP0Hek6MajtxwMTRzyVRUfFiCCpJq5Q15
	 jdQ9gkYO0Y5C7EOW9OrbtdUOvcNmq0QO1exmL0umor3ZPXfmqjkUtKVeSoNW9e/g2/ksD
	 iiMWClazvd30Razybthq+tYodb0UkjIh1E3gN3PE6bnc1mbzowPQyirPiY/g4ymfI9uc1
	 km7XwBrInEMO6LnvZOY3S4gL+Y/J2z7dEl5c02Kv8nBU9CAmCbYiVPRTEFGQqYv6iCQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798843777;
	bh=n/yOd7sffBp3Hoe+eOr5/gEaiN3Yqh98SDJuIju5EaU=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=LN/7jrIUG6p6/uQNesZ/JDz2msb7CTe5ettZe+igb5TPF1xLw8quHOKMyTkS3VDOP
	 yNVuRC5A5nkQWP4Od3ZdzLUiTSYhqiWqDLU81hPgIIN4spNzcWipdl+dxk2fWJy+Qk
	 u2bpO+An6KJojqqJbtdeAlUMkTBKI9ZWNqFuuTWpIujb1ja1p9cxQTNtMiAmO++VoT
	 C4qLuEY6Xc0gbJ1jW3JqfrmlRPgqbV4HAsR0iH8dAtyTv2N/Fn3bu77vXeL0MiwWKz
	 umoxtor23hFKzFeOktJbJTKmdSrQCrrZ4Gg1djfxm0wu0Vj9IunjXkEzn+LL8xvTed
	 W6gnvX1qNIGPw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DCAEF60623;
	Fri,  1 Jan 2027 22:49:37 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7E1C4106
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 22:49:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 62CC040076
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 22:49:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AdXsR8BzLSF1 for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 22:49:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 39ECA40071
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::636; helo=mail-ej1-x636.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ej1-x636.google.com (mail-ej1-x636.google.com
 [IPv6:2a00:1450:4864:20::636])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 39ECA40071
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 22:49:34 +0000 (UTC)
Received: by mail-ej1-x636.google.com with SMTP id
 a640c23a62f3a-c559e9bf774so1102541066b.2
 for <buildroot@buildroot.org>; Fri, 01 Jan 2027 14:49:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798843773; x=1799448573;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=k67q80qkjXks89+uPZlYN+hbUY7SC1kuodUKZb4B61g=;
 b=ckb7qWaXBjTN5ygxKhzuok7wYKXgt+qd903Y344Z06M+kQzQ8GWUGCy7T96l1a5dDi
 UJHDju+JJBMfpHDdrmtIrLM0kKIMFnMG9ccMOWQfFVz9JfcfhE2iZBk8+DkaS7FmUNKY
 h6sghyxrV1S8FS5REG2ApoL0xo74+RHGEnM6wGZy4bytmmBokppVNO3PTl+3QIzwnenh
 e5iwfmQyhd3ZPC5k10oO3Fx1JKiLTXIbgf8rdNc0TPkaimmUDbTDPpgG2Hmujq2mbCut
 eszT9f097oiGpJRC9qHzBbtV9uRNmHt4XcnyVE9NBLvXWBjTlwRG3nGnkh0tE77PHNDf
 oVdg==
X-Gm-Message-State: AB4q+uEXWxPianGrW9WErI4dEcKMmCkptar/vJQXjfsEc1kM+e9fOpl6
 ERvivH66G/6Ha9F0pwm/yLusoqqu1ybnOpJ0ukw/R5iJb4q8wwwr6Rvhr4Y+GQ==
X-Gm-Gg: AZFdTZcKS2SAfdBEjyDh68EGktlqYxW8X1XFdOI7asVvEnmTJ6sj+7QjCAbwQ9FO8ZT
 7UbvurXaK/HPTHj/wnE/njDgRrWU3SEcftLNwlYSUTQD9aoyykuj8plNEdTeV7+17VHy6PS8aKW
 HXcaI3uIEtPMmhXvXcp1wJ1rYzkZOVIoyyXfsL4dOls2LX8Vwju5GPy7JKT29usq0ykDGBMu4Yi
 KGwOuQuNsThwe4yJTwvD6zvX9avKHg8DWuu58xNhL/74yl5lP9CrjZwHhR56exOXWUmdV3vWvr5
 74QYLtyrsRgxUuYUzw9UfJcZsHzrlfTVyNXAsE0ZYx5phddIhL2/F6x1opwOqLdXdUnobFC0Fh0
 bVabFMuEb55G0S4IQ2anKYb4dydjh+09YclyZQ0qWJcffVJVfOY4L6Nas97CcWPAhhCqU6fT0Ur
 qjVpjVCGNI6PLjZYcWeElOBkmuHS68T+/GOipj35wFY5CF83kXgvSl/SiUn088rAiIj/RJ+Jdzk
 LTE8v8JrdelOt98hh+iGHWYhJrpTXKtlEpZH9ExJBCDvnxP1FRdPd2p+NyU8W+j/acg8g/4cJ0J
 pybYBXQvxwSvQ502+EYihR/XpFkh5QvBVNGoWsL/TNoh9XROHlLcP43Hb4kFYBZ/6gNOgUDz2RU
 Oj/j/UlVR4/RwZt6mUegEA8yeyCftRQ==
X-Received: by 2002:a17:907:3d44:b0:c58:3b17:c4fb with SMTP id
 a640c23a62f3a-c59ea7d3b85mr2039208466b.15.1798843772756; 
 Fri, 01 Jan 2027 14:49:32 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a6376f3sm1214191366b.64.2027.01.01.14.49.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 14:49:31 -0800 (PST)
To: buildroot@buildroot.org
Date: Fri,  1 Jan 2027 23:49:30 +0100
Message-Id: <20270101224931.2925046-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 1/2] package/libunwind: fix build in Thumb-1
 mode
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Yegor Yefremov via buildroot <buildroot@buildroot.org>
Reply-To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Backport an upstream commit that builds arm_local_resume() in ARM mode
on Thumb-1, as its ldmia restoring r4-r12 cannot be encoded in Thumb-1.

Affects 2013.08 and later, including all maintained branches.

Fixes:
https://autobuild.buildroot.org/results/2d5de71842f86b18e14094f3aeb95c3e849c3a21

Fixes: 79310d327586619866a672fbaecc5682a33a0937 ("arch/arm: add support for thumb(1) mode")
Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
Changes v1 -> v2:
- replace the patch with the merged upstream commit
- add Giulio's Reviewed-by/Tested-by
- shorten the commit message

 ..._local_resume-in-ARM-mode-on-Thumb-1.patch | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 package/libunwind/0001-arm-build-arm_local_resume-in-ARM-mode-on-Thumb-1.patch

diff --git a/package/libunwind/0001-arm-build-arm_local_resume-in-ARM-mode-on-Thumb-1.patch b/package/libunwind/0001-arm-build-arm_local_resume-in-ARM-mode-on-Thumb-1.patch
new file mode 100644
index 0000000000..cb55f54e89
--- /dev/null
+++ b/package/libunwind/0001-arm-build-arm_local_resume-in-ARM-mode-on-Thumb-1.patch
@@ -0,0 +1,43 @@
+From 26790089be81b7845b14f4fec861b45ff4f2af89 Mon Sep 17 00:00:00 2001
+From: Yegor Yefremov <yegorslists@googlemail.com>
+Date: Sat, 31 Oct 2026 08:55:20 +0100
+Subject: [PATCH] arm: build arm_local_resume() in ARM mode on Thumb-1
+
+When libunwind is built for Thumb-1 (e.g. -march=armv5te -mthumb),
+assembling arm_local_resume() fails:
+
+  Error: lo register required -- `ldmia r3,{r4-r12,lr}'
+
+Thumb-1 ldmia can only load r0-r7, so the register restore sequence
+cannot be encoded. Every Thumb-1 capable core also supports the ARM
+instruction set, so compile this function in ARM mode with
+__attribute__((target("arm"))). It is only reached through the
+resume function pointer, so interworking is handled by the
+indirect call. Thumb-2 builds are not affected.
+
+Assisted-by: Claude:claude-opus-5-5
+Upstream: https://github.com/libunwind/libunwind/commit/85f77b47d4c95b3bf53396753828ac4de2100cf1
+Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
+---
+ src/arm/Gresume.c | 5 +++++
+ 1 file changed, 5 insertions(+)
+
+diff --git a/src/arm/Gresume.c b/src/arm/Gresume.c
+index ed284e72..d3b38757 100644
+--- a/src/arm/Gresume.c
++++ b/src/arm/Gresume.c
+@@ -29,6 +29,11 @@ WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.  */
+ 
+ #ifndef UNW_REMOTE_ONLY
+ 
++/* Thumb-1 ldmia can only load the low registers, so build the resume
++   code in ARM mode.  */
++#if defined(__thumb__) && !defined(__thumb2__)
++__attribute__((target("arm")))
++#endif
+ HIDDEN inline int
+ arm_local_resume (unw_addr_space_t as, unw_cursor_t *cursor, void *arg)
+ {
+-- 
+2.34.1
+
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
