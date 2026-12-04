Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9456606A322
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 13:03:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MUJjEqAL
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C6D0640E7E;
	Fri,  4 Dec 2026 13:03:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Fx9M-q09Z3QS; Fri,  4 Dec 2026 13:03:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9E02040E92
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796389397;
	b=UOi2nLWCLhqpI5c3q8dIMS3I0zDuwnVZubjsYDSr7/6sg+/EprGmEreZvWLNjmx5EP90
	 EDAgNEkocU/fzrM8SiQ5aFMzcpgnxQxNDV6B7TKDeRrvgfb9x1AX6e9eg4BwVeXe2PgRT
	 7xvP9GDDKHOFg88I9bv+0CjOxv1uDjD1vlcFXolSKFNyJBqDfHpnrwvOvwxy1448yZa98
	 Jg5ai8j+KW7QJBSEvxlR7w98vnmCs4Bnwprc0ZrczkePEH5FvzgNUMF9GleCJOtH4oHbP
	 Q19vL7bj0eSjdNKv44N4ALhDoBX9n7z2rcwAXG2+r9txz2NxiVXlZzAYOlG+g5G9sYQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389397;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=q4rzsJdrr35byvvLdfNx2RTFVNQD4IzebH4aj3aCtFQ=;
	b=Qx/4du13SrL0fDdOZYDHUqlV98HOMeUvudjurZlp+wk5ffwAELYtu1/c+jrI4QG2Gzbc
	 f+KMYNImbGKl/iG8g4AO23fGuOrwaXh2NFyh/F0CumhtxhnexMI3Cr4/OzV0pLcjc74Bq
	 MOHL3OH6ZefE61a8R/mDAgZzmnEnIz9GZB4CSrogf82e8K4j0l5wdgwU1hPpbv/73TxoY
	 TQ9WHTP2nX7WpUPaYvn70SixbcdKHMaWWErcqsYfJafmWFGAlY+TWHWDEsw09jEj1pqSf
	 ze7lMJQ0H3NIiOujh7wDI4tPPHnhjUHgZTj+jrGy8faOBWxmPcf1whC/QznFIbpSxWg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796389397;
	bh=q4rzsJdrr35byvvLdfNx2RTFVNQD4IzebH4aj3aCtFQ=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=MUJjEqALiW6e6R4/siVVZsZbCex/oHSq+WVMhru8xB22spIseBIeQmM6UXmKdy186
	 711vgzCaLxmPmDI7mER7scsp7024UmsR0GyetF8xZM2kVT0AuKR2IkaXmJy5iLiL8t
	 Cqz5+Z+C4JcnujS0u4fJOLiRv/BzHl7MXabfT+Qr7CMYo1kVDq79nTyWpXg/Sp++ii
	 THM3O6U8GVhygABP6jQP6lYz8K7gQR+2x9mMLZLTNtpnfchsQ5TSunPLDWJrrp3i87
	 cRPXZt786L9KBNUlBb0BAKa5Bl+RPgHbVZeibNWSIk85FBGaWoDLfXXmbX5G2m/pXz
	 yig6lwCIa1V3Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9E02040E92;
	Fri,  4 Dec 2026 13:03:17 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 64384E0
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:03:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9823C616B0
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:03:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F1r8N-_LUorb for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 13:03:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 828A161BB6
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42e; helo=mail-wr1-x42e.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wr1-x42e.google.com (mail-wr1-x42e.google.com
 [IPv6:2a00:1450:4864:20::42e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 828A161BB6
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:03:11 +0000 (UTC)
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-48e09aa5264so580482f8f.2
 for <buildroot@buildroot.org>; Fri, 04 Dec 2026 05:03:10 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796389389; x=1796994189;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=WVgTdI8f6LRH2srT1x40f+TRNRqxBu71Q5LNojnpidw=;
 b=DmjqToKuUiC3oGxVqbdTcUTt9eX3EmSiCb56c7Th39sxszVWbHD+/qoDZU9Vey82CS
 M5eeDBEDEwvJTiysrD+e81iwFAeRggjbQvKHI7EVi9GCQBqCGTAZjuNJl8HItz8vK7Qv
 hJQlTDl0RvI1CZK4u0LR0eypV+waRVTk2KR7F8+zAL9F/+Q1ypojO5fwYxj9lyT7FBBq
 9dYmys4/4pDVu2RO4SSjrNC4hnlugA/ACFmpM2MXlUJcN4iFL4X9qKOnMKBVHZaWI3g6
 5CRxHsh1/fAD2fK1+3VL3buwHhpFVg6MXTnjFD32PMErNpdbPzjX7loTEjAMy0ZUB1sr
 n1Tg==
X-Gm-Message-State: APuU4Z8prpsbjMtmWFsb2sAa9JBsJO01iMEuOQ5UNbO1EEXSi7mjcQir
 S9tJZLOciCuSFVVfILhZbrzuPvsfYJ6sTTL/ksdEG84vBmaO2HOPx98upV8daPpfj5DN00Wq27z
 57pURXuY=
X-Gm-Gg: AZFdTZddiq+8X7PVCcqLDJA8YcszXPKcEmuIuSmGH44VtmtiD/3cRj779eAN/2AowjU
 DHfANnpXcBnlxVjtaoQTjJYy04ggcm+1i8CAaAdXHjGaC1hZ5n8vcx1I6EPNq95IkFj+bkjcX40
 lh0DLBHXhRjme8oJJwpKDPRtVkrxsYxDXW80O8BRoeEsDr9tATfLEYEZr7FpnbcrL/JIk9gAJN7
 9yOHsQWdlfUZdTsQ+CCdplGsMB1DqbGxbAX4VG+JYpVbfDwh5JV0Qhpbp4oYW44LtNP03nyVOYD
 PPtgtIJc7o3GaQSHdcXGVZqzTpNsjcDpArYIR2LX2/j1FnGOgfzFw9meQPP07rJ3QkyLH2vz/VK
 TXhwD/MZOS+NlURvV3qUWRqahT96WZEDFrkr5urDEFg/8C4WYv/nCtoIJEt40JFcDA06dpMz+JJ
 f/hGg+D3l/vi+erMQ+ct5MrY2cZ4N98LrV31Ne2FPA2P1zg1TbsRk6ceEbiwvcSWJ4N+DYmU7Hy
 i9wRVCxBgo4QvYKF1sjtuZzT8Up+qNUthy8MMoiRmYQKKyMjqBFhTJJWEu5YBxv4E8BGBQmKbq6
 cAjeVOm8sZzzFagGPSSA396BXKASRZk=
X-Received: by 2002:a05:600d:6504:10b0:4bb:e992:1ddc with SMTP id
 5b1f17b1804b1-4bbeb8f5c3amr26493745e9.31.1796389389367; 
 Fri, 04 Dec 2026 05:03:09 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbeb6b5fdesm28933615e9.2.2026.12.04.05.03.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:03:08 -0800 (PST)
To: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Fri,  4 Dec 2026 14:03:05 +0100
Message-ID: <20261204130307.1526188-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261124172409.1613791-2-giulio.benetti@benettiengineering.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 2/2] package/kvmtool: fix build with Linux
 7.x headers on arm64
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: =?utf-8?q?Rapha=C3=ABl_M=C3=A9lotte_via_buildroot?=
 <buildroot@buildroot.org>
Reply-To: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In reply of:
> Starting with Linux 7.x headers, arm64 <asm/sigcontext.h> and
> <asm/ptrace.h> use __u128, but kvmtool's own include/linux/types.h,
> that shadows the kernel UAPI one, doesn't provide it, so the build fails
> with:
> 
> .../sysroot/usr/include/asm/sigcontext.h:81:9: error: unknown type name '__u128'; did you mean '__u32'?
> 
> So let's add a local patch that adds the __s128 and __u128 types to
> kvmtool's include/linux/types.h.
> 
> Fixes:
> https://autobuild.buildroot.org/results/6d4/6d4c05915d6785064cc28c1680d85c6343ebb22c/
> 
> Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Applied to 2026.08.x. Thanks

> ---
>  ...-types.h-add-__s128-and-__u128-types.patch | 43 +++++++++++++++++++
>  1 file changed, 43 insertions(+)
>  create mode 100644 package/kvmtool/0001-include-linux-types.h-add-__s128-and-__u128-types.patch
> 
> diff --git a/package/kvmtool/0001-include-linux-types.h-add-__s128-and-__u128-types.patch b/package/kvmtool/0001-include-linux-types.h-add-__s128-and-__u128-types.patch
> new file mode 100644
> index 0000000000..85021eb570
> --- /dev/null
> +++ b/package/kvmtool/0001-include-linux-types.h-add-__s128-and-__u128-types.patch
> @@ -0,0 +1,43 @@
> +From 3dbb804b934a58ed38e83025c963e97db58d8ebf Mon Sep 17 00:00:00 2001
> +From: Giulio Benetti <giulio.benetti@benettiengineering.com>
> +Date: Tue, 24 Nov 2026 17:09:57 +0100
> +Subject: [PATCH] include/linux/types.h: add __s128 and __u128 types
> +
> +kvmtool's include/linux/types.h shadows the kernel UAPI <linux/types.h>,
> +so the __s128/__u128 types it provides are missing. Starting with Linux
> +7.x headers, arm64 <asm/sigcontext.h> and <asm/ptrace.h> use __u128
> +instead of __uint128_t, so building kvmtool against them, where
> +<signal.h> pulls <asm/sigcontext.h> in, fails with:
> +
> +.../sysroot/usr/include/asm/sigcontext.h:81:9: error: unknown type name '__u128'; did you mean '__u32'?
> +   81 |         __u128 vregs[32];
> +      |         ^~~~~~
> +
> +So let's add the __s128 and __u128 types the same way the kernel UAPI
> +<linux/types.h> does.
> +
> +Upstream: https://lore.kernel.org/kvm/20261124163248.782815-1-giulio.benetti@benettiengineering.com/
> +Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
> +---
> + include/linux/types.h | 5 +++++
> + 1 file changed, 5 insertions(+)
> +
> +diff --git a/include/linux/types.h b/include/linux/types.h
> +index 5e20f10..039174c 100644
> +--- a/include/linux/types.h
> ++++ b/include/linux/types.h
> +@@ -17,6 +17,11 @@ typedef __s16 s16;
> + typedef __u8  u8;
> + typedef __s8  s8;
> + 
> ++#ifdef __SIZEOF_INT128__
> ++typedef __signed__ __int128 __s128 __attribute__((aligned(16)));
> ++typedef unsigned __int128 __u128 __attribute__((aligned(16)));
> ++#endif
> ++
> + #ifdef __CHECKER__
> + #define __bitwise__ __attribute__((bitwise))
> + #else
> +-- 
> +2.47.3
> +
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
