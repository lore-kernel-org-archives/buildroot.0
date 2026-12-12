Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B776D606A31A
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 11:15:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rhlzXSuK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=usP2Lzbc
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A0C46606FD;
	Sat, 12 Dec 2026 11:15:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QsNG4Dc-qJcT; Sat, 12 Dec 2026 11:15:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DDE36606CB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797074132;
	b=HP26XnpZJlIelJEdByd8BdwlNsYWDuqk9KtDaFuxJF6NnUHzz+oq7a5ee60MlEbsj0Vw
	 Xis96P0tkME4gLvhzw1+h9Mo1lqFZYmzEQDZAKcp9F7RFwVZSKeQ0VFuAbtoIkXXOteon
	 zSwbeqAw0ZJRaAT46rElQHtoCwH3Qkh9wdP2ft2EDS6WVNK6X44UgdvM/cdF4YBgVE9xT
	 eM748Kgeg3MlOn8W0DuUemn/8AgZujWkd/6DQFWFBXL0U9rV/iCiZc8Lp5I8N1By8e5Ir
	 xxXabKIr+MVJMWOxtCRNgtSdnJBq15Tql2PnJlvrYhvIrBGpGfLbc2ghiSbZvCdJWTQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797074132;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-Id:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=u4wH5zzusus7xROZWb6lnQ9zPnzH939Yx+TXo361kr8=;
	b=qRSTxzGXTkQRVk67VlcFokHA5OEzcO0OO7pbhTgvEwev2QCLzNeU56WYj0S5NJWaIJyQ
	 6qhoXyms+/StGRbwh2F9VRu9oYTwEr10n4mCsAI9u6vVad/CjTprh1BHdLDzSUZcAeDYt
	 /REB8jrTXKiRtTLMiwhRKLcoLQg1Tl7gbDWMP8E/4BrDUYkSu22LZU1+iMX/TviC79sMS
	 Ywjb8K5ny0F68bAtqE/1zL2lvZt8y+0gKJ85415nQ3TNqdY+syaDCtYSSqt02kX8MexuG
	 ZdiFh3ZJWFYbP+Jb0Jy6dvC3zZqT3q7lJHhwLNRDTgJQPAZmGjY7ic+bEK6VBMAdCww==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=usP2Lzbc;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797074131;
	bh=u4wH5zzusus7xROZWb6lnQ9zPnzH939Yx+TXo361kr8=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=rhlzXSuK1LwefBuoH7EL6WMiZVh0OD6m6+HMBmA5t5x0crei23d1S6g2bMFCtsKcP
	 R2CP91WygCpAPTp2aEJlmNSm1us5gsJceqtGVeBUno75rQXY7yDGg35mvmb8kzWmpt
	 qkKaFlpfbmOvsmt7J/xWtTwfBt4i0l/ibJNuWGqarryjqbYlERixldR6PzDIjVkrrh
	 igLg54drvEj00aGTUIFslq0nf6IR4ma9wMvGnNXX5RGaT6iNvG+b7pPhEpcZPq8NYp
	 oOH4OMXkyJxeWMDrJBR7tQiAEam31kLz09fnziRnaCnYhfQnCxe/qOuJTy5wu4eTv7
	 GysPcdQvqi8mw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DDE36606CB;
	Sat, 12 Dec 2026 11:15:31 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4E541325
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 11:15:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4046B606CB
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 11:15:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QZgst3EqEAMn for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 11:15:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6B331606C4
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::62b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62b; helo=mail-ej1-x62b.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=usP2Lzbc
Received: from mail-ej1-x62b.google.com (mail-ej1-x62b.google.com
 [IPv6:2a00:1450:4864:20::62b])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6B331606C4
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 11:15:28 +0000 (UTC)
Received: by mail-ej1-x62b.google.com with SMTP id
 a640c23a62f3a-c5258ab8cf2so306236566b.1
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 03:15:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1797074126; x=1797678926; darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=hvBVy62bdoRfVkfXU81Ze2kZK87SA8SnPd1QQ7YSagQ=;
 b=usP2Lzbcbzo3/t9OLnTwp1DpxXSzkNLIFq0Tlv8jX0y+8F4eS/U8+WXX9SnIIn6JQ+
 GvRkOcJVMr7uFKwnz/nvMl6te+5YT/7YWkq+neXKbY+xOEVvfteToYeJsnenqGOiUPGP
 PdpfbjI0cdCeXAJXGb2yTSqmH6GJGq2ACn8RT0JwbwFsDTdxhlPeJ6i5oKO6FO1TLEse
 fsF8lSNOivuuiQqeet8afn/lB7hH69K7s7h0xhLSjG4vTPJbyqMQTPen6aWn8WOdznp0
 C8pWolSXmikvs52DmyaagisIhj4CXwHOQ2/1zNzhQAIph01vgDZxuT12f5YrvyZxYD6A
 SSqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797074126; x=1797678926;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hvBVy62bdoRfVkfXU81Ze2kZK87SA8SnPd1QQ7YSagQ=;
 b=mgdjiy0GZzSj7E9BuLJdaIlKXcm5nWbb42OpvrpGQDMLK2U+cNoP6Uvppey4aokBU5
 5cU5sYkL3Kx+ITFHHdePVjYyZqbK6pT7T4SYctHYpDr9X8dmhNXw5Bdyflt9CeZqsVSw
 MnyKRBGEzmdzs0kh2LzAIEO9lwJ6aljTs9u3Flqi0sadV6yYAXOOffhSNaO8KzqPApVm
 0Si20ANcD3gFW5JeqsxA29HWNAqPF8LCzd212bqV68Vxa4Rw5XTmGCoRd4D8ndPJ1sLq
 Jqjk0ALuA+7YLGlKCi0fVvtw1iUmH6S5IMmDSr+Dn2krQ2UYs+3iFWIlrMTwpsKSW5pg
 lXjg==
X-Gm-Message-State: APuU4Z9x289F/ct8cfnHKzAQHJFlkFIIgtHVK+DnodG2MtWawrYKXt87
 tG3OUsQvPp52NF+RzpPK0bpRGwKMvmkXY8z2seQenzk3MZU4x58htnHl2LiTJQ==
X-Gm-Gg: AZFdTZdjOE2FFCLA063YbMj9AW4VzPtMuXVbVZgcqOOrZBbl8pYoGM2ZxMfU5HVWu8P
 A0HyyR+LOLnpojVj2SI8AaWyQ2f1f70xKxb22tWazx78UZ/EU9AIkAb/Z7uy+/L3g7NWv/RdU7T
 tH86ExYxqTX4MjUcpy7BPO3hMibIJ62x0bfBlTuMlE15LsbSH3n/yeWdVWWFyNpGMtmJLP4Pbxu
 7BwtXeUqz/BokAsCUI4k6FeJEJp9wMaIDQq1JTSfbTTRTTuTMal9Tbc31NstoPcVXYdHHFdLGOY
 tO5c3kn8Es+nycSJpc8beARJDVT2eru9yISpxBB3wf9Z6R5OelDmnZ+3IzTHVxjCQn69C4Ew6Kg
 LfnNqiLOVMTsMun5P1JndCr/byRTPFt52GJJl2rcpSRa+TmJYORjtAxPScRcvALf2pKZHGN0A2F
 LfXrBlSWdnb21wgwWnJSRuWZjxYLZ/exAyNi041P1F/EbdBROWyDlmgPfHH42DpeTqUoNX9aTbz
 Ws/QR+fJSXaOEXbAH10LDmj/PsMDigdtJkaimCM9QAAkfB0BSUQckhMQR09n9dFunS4XIiaIC10
 e/cPFw3V3sixnaa/ndSAvAPg0ligBuJRU3/u9F2NlGF5zOj6mGCgf0tENvlSz84z0zPC360m3j5
 Z9I+GLuQPaJwYITHXh0sddm7XW/B3zw==
X-Received: by 2002:a17:906:a48b:b0:c55:448f:7d8f with SMTP id
 a640c23a62f3a-c55ede28a14mr83449666b.46.1797074125796; 
 Sat, 12 Dec 2026 03:15:25 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c55d099270dsm189197966b.46.2026.12.12.03.15.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 03:15:24 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: buildroot@buildroot.org
Date: Sat, 12 Dec 2026 12:15:24 +0100
Message-Id: <20261212111524.1682328-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/bcc: fix arm64 build with kernel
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
Cc: Romain Naour <romain.naour@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since Linux 7.3, the arm64 uapi <asm/sigcontext.h> uses __u128 for the
FP/SIMD registers. bcc builds a bundled copy of libbpf (src/cc/libbpf)
and puts its include/ directory on the include path, so libbpf's
private linux/types.h shadows the kernel's. It does not define __u128,
and every source that pulls in <signal.h> fails to build:

asm/sigcontext.h:81:9: error: '__u128' does not name a type; did you mean '__u8'?
asm/sigcontext.h:81:9: error: unknown type name '__u128'; did you mean '__u32'?

libbpf fixed this in commit f90a9c487d75 ("include: add 128-bit integer
types to linux/types.h"), but bcc only syncs its libbpf copy at release
time, so bcc 0.37.0 and current master still bundle the old header.
Backport the libbpf commit with the paths adapted to the bundled copy.
Updating the bcc submodule has been proposed upstream:
https://github.com/iovisor/bcc/pull/5620

This issue has been present since commit b216661a73f7
("{toolchain, linux-headers}: add support for 7.3 headers"), which made
7.3 the default kernel headers version. It therefore affects 2026.11
and later.

Fixes:
https://autobuild.buildroot.org/results/33d94c115bbc096976ebb82497c541265845ce3d

Fixes: b216661a73f7b8e21290a1bc9033e7f9b5fb230e ("{toolchain, linux-headers}: add support for 7.3 headers")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 ...8-bit-integer-types-to-linux-types.h.patch | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 package/bcc/0002-libbpf-include-add-128-bit-integer-types-to-linux-types.h.patch

diff --git a/package/bcc/0002-libbpf-include-add-128-bit-integer-types-to-linux-types.h.patch b/package/bcc/0002-libbpf-include-add-128-bit-integer-types-to-linux-types.h.patch
new file mode 100644
index 0000000000..12e6d4d8d2
--- /dev/null
+++ b/package/bcc/0002-libbpf-include-add-128-bit-integer-types-to-linux-types.h.patch
@@ -0,0 +1,41 @@
+From f90a9c487d7542d91fa584b83b6a624a4fbeb341 Mon Sep 17 00:00:00 2001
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
+Upstream: https://github.com/libbpf/libbpf/commit/f90a9c487d7542d91fa584b83b6a624a4fbeb341
+[Yegor: adapt paths to the bundled libbpf in src/cc/libbpf]
+Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
+---
+ src/cc/libbpf/include/linux/types.h | 5 +++++
+ 1 file changed, 5 insertions(+)
+
+diff --git a/src/cc/libbpf/include/linux/types.h b/src/cc/libbpf/include/linux/types.h
+index cfb558a..3560e95 100644
+--- a/src/cc/libbpf/include/linux/types.h
++++ b/src/cc/libbpf/include/linux/types.h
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
+-- 
+2.34.1
+
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
