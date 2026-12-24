Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D541B606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 00:05:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=nwTeCX9o;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=bei9BdO0
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AC47960BD8;
	Thu, 24 Dec 2026 00:05:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id czLv6npQOBbR; Thu, 24 Dec 2026 00:05:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 90FA460BCB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798070738;
	b=oQkhQsj+xVVz9RsJAr9QJzQq+hc7vP5kOUv+BobZQR5NoUZ1OJ8YE4Tl502uorWZCJyR
	 kWilwzKZLadvGIWfk49yspIpwMjN8HYFTBz0ldO9z4RQnwMF+1qULAKjcNKFOLJysPm9U
	 qvzDbTS8mTAI456764fjm5UBGP5lQPTIPn2d/YNZMT4/sXP/KcX/zZtuEAV9UDyLezlKB
	 ZbwU70VyKEdNqK0PxMc8HqIxPMI5PwgYA8v2V6qqj2fCPyP5BxDsfB9nNJ6loE8tWB2pw
	 AIkQ3BsURkSLBdaOZ1/ymUnXVxoiNEL47TLy+Kqy3jqmMJY22px5I/ElhyY57OKmnQQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798070738;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=c2SqvIV52BXiZLt8ZMIXm0iyX7pYnyR1uUlf1c+Hf6k=;
	b=hOlGGghwHMd464igJaepf8jrfS/gTjzJR40f1XM5GsbfO1AeUlKfyhm+Q3ko25546oiy
	 k7n5qNy2NA1LcHLxnWX3bl2UkQ2rh27gw8lzr2rlpqmXUFddtz04DB8w55SXXuv7eEv4r
	 AZmIyzubUd10i3EIye0F72ku7THY7IkNDJypL0xh3+QgZWKjBpzlcHDwC4i1VOyg3zQmw
	 +PnzUr7QPj8CCW+71ncoCum6XtwbSYQEQpeoi8cdl/R5cSKv23pvrjxa7gDJ+ux0Ae/uf
	 ClUAW7D4ffk57gniy+gz2UIPzwRr3iBbv67SxtTKVnk/qFiAX8TH8XDrsjHeNUJvfjw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798070738;
	bh=c2SqvIV52BXiZLt8ZMIXm0iyX7pYnyR1uUlf1c+Hf6k=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nwTeCX9o/82YKBjOWvlJJm+2oUrwNyCEPGcNnGCrjdiZOK0fCHtMS5rSiySpsCxoi
	 ymn5XcX1eYCapp5dNPQKMoU0vfQlkT2tTNxgRKwX3OC1Q1oHQ6hwJ9KoLYFtgWuTZe
	 YyJVGp1+78CzL4xZ1mkKxUqjJadU2rZ5J5sxUKYu0Z8PeEJE0pM6WJAcs1Qrz+QLOx
	 uok1R4d3w0rhjdIO7oONo2ZUP3voYVHyYsUxkaDEOBKY8v3r6knH449YdKw7/4mWnF
	 L1k3qaiUipVmQpwbqTPWEWjqHh7p3lNcfSTrb1Rsez+d3R6+jOL7PiaZ5s3R4xgtVA
	 U91tU8J8l0aRA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 90FA460BCB;
	Thu, 24 Dec 2026 00:05:38 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5548E2A8
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:05:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 46BBE81006
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:05:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZT2_5WJyTU9k for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 00:05:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 30AE481004
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.102
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.102;
 helo=smtpcmd02102.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=bei9BdO0
Received: from smtpcmd02102.aruba.it (smtpcmd02102.aruba.it [62.149.158.102])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 30AE481004
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:05:34 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gWKoxqBHnkTaPgWKrxQvEk; Thu, 24 Dec 2026 01:05:33 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798070733; bh=nV8twS889f1pQsHjetnkFqDLirHY3WGTj4zXWyodHNo=;
 h=From:To:Subject:Date:MIME-Version;
 b=bei9BdO0XehNp3iA1Kg0m7UO51bRCHFnsgX98VKPKQtVUj9fIkkF4+yEzafIiXC8f
 mbSOa4s4hGmngXnTHo4RIPOkBExlekMkSZMZPK3KTMKVMDIC0pGMzJ93oJV7Qb3LAx
 UtepaRjJd/4RuVWqIvnLFt+NfG01VVn4XKA61v8bjdUKVsm2sxvZWb0yMB7q2ePJMv
 GSvWohavSgou8bWwDA5uvUEc+jSyjo/V6j4SZnSxkqstWGO0SgzTzAT0qZgJp3FQru
 cA2JVm2uFi/uSqFxVJZezqL8OD0LmtW+8uUfsfaSQIHRqNfIHT4xg7PpOyO17XcFi2
 JNkZDDQJ1VaKQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Bernd Kuhls <bernd@kuhls.net>,
	David du Colombier <0intro@gmail.com>
Date: Thu, 24 Dec 2026 01:05:20 +0100
Message-ID: <a0f8ede7342d098615dea579b7580ca4e8cd9497.1798070684.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <f5362e8da78003abbb8f03bd3c475f4ff821194a.1798070684.git.giulio.benetti@benettiengineering.com>
References: <f5362e8da78003abbb8f03bd3c475f4ff821194a.1798070684.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBXIaZ3x67nYC+ztOngffSNEz50IXKb3ingOGiE8auh0EQnKX8TCm4fZYYm+RJJRI5xcv15CpA/wH2g/+ukG4mNYCgCDCB0IESjjoJ5CD/82C6L9k7fi
 o70mBE8PiDW5YA6AAESJktd9aWHl/IVg0usZYFq0c7RQAplIi/POmC2JAh8qIK1OZuWxnkst5+uI1PG+Sf6PMCodL4rQTyRV8ezjn2EcHGZiRKC10UxfvIaN
 m0JeDjKA8G6ksWIIgh+6KFSlIIurterktYNM3nbJl88=
Subject: [Buildroot] [PATCH 03/10] package/x264: disable assembly on i386 at
 -O0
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

Without optimization GCC runs out of registers for the inline assembly
in x264_predictor_clip_mmx2() and x264_predictor_roundclip_mmx2().

Use the C implementation for this combination.

Fixes:
https://autobuild.buildroot.org/results/2bd1285ce6043883beac1bb37ce72e2902bd668a

Fixes: f48a81fed036 ("x264: new package")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/x264/x264.mk | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/package/x264/x264.mk b/package/x264/x264.mk
index bb5622cdfe..ec85bae65a 100644
--- a/package/x264/x264.mk
+++ b/package/x264/x264.mk
@@ -14,7 +14,10 @@ X264_INSTALL_STAGING = YES
 X264_CONF_OPTS = --disable-avs --disable-lavf --disable-swscale
 
 ifeq ($(BR2_i386)$(BR2_x86_64),y)
-ifeq ($(BR2_TOOLCHAIN_USES_MUSL)$(BR2_PIC_PIE),yy)
+ifeq ($(BR2_i386)$(BR2_OPTIMIZE_0),yy)
+# The MMX predictors run out of registers on i386 at -O0.
+X264_CONF_OPTS += --disable-asm
+else ifeq ($(BR2_TOOLCHAIN_USES_MUSL)$(BR2_PIC_PIE),yy)
 # libx264 uses large amounts of non-pic assembly code, resulting in text
 # section relocations, which are not supported on musl-libc's ld.so.
 X264_CONF_OPTS += --disable-asm
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
