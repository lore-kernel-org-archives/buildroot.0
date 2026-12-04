Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18E12606A330
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 13:04:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BrgulZE1
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D785161CB3;
	Fri,  4 Dec 2026 13:04:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1mZ4uNPjjAlY; Fri,  4 Dec 2026 13:04:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AD3456064A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796389450;
	b=Kwsac+ggmF2AtWv4WBO7Y+tPygVznZ59mthP6TJMDR2RgvBEiYppTbZOudFuFL81pDNB
	 3SFIJ4frLhfRBgJEY3wVOz/6c39Ui/o3nvlmtnJx8qMbW2dH1jhjJGZL29N97n9S3sUfI
	 PWdTYdWjBpcDWatFNmW8oI+ZNA0vJlWQcbSrmj47jZwahuTl8wLu48TG9H/lBoSKArl0d
	 /c04r3bEmMnkSlcFNlzPK9S/SlrMvgwXoDSyz+2AeyI2Esm/9x0Ni1YmbY9oi8WIRv3v2
	 QoVnrThzaOkNle+24hRsw0/DjhaTgkyU23hi63yvIOG72e8e/rOV6Mcd/Z24Ii4tvgQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389450;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=5zuu5G2jvG6sTyMza8H3hXJOla4ZqRt+OvAmGR1IItM=;
	b=HMZe+FsA4TLxuwv1waBlidT7fvgTeR5mWq2rwxjnaa5OU6qziyz1VLpdTHWdhx2wYS5N
	 zXPjvKqiBFnytu3Au6rH/sT2f0hC/VcLGq8MHFpNmpnPhV/M6Sl+by3U9dbp9RLmHJL5N
	 tqbii5SyFm6Pbt5wcuWoETeW1e6ht1E3HM3+R8A3tr/6JtvJulxnGEo+wPLSJdsMEZUEz
	 oTnasjJRgwhDKSaoI60o3E+V/Iko23lbfAL+zDyH3Qsl6yBQ8JbJ2Y6Kr4uSG8DOnUnBN
	 OfBi0E6xYhBnXNJmgIyl21Qdo/9mYYGRAl9HDNPUHbcuI/sIoZQDMAdPwtsvujaBL+Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796389450;
	bh=5zuu5G2jvG6sTyMza8H3hXJOla4ZqRt+OvAmGR1IItM=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=BrgulZE1HbtdSkUKctDzPuh1A9nK6KBnBWpUk1ioB+V030X1AYPTvGF7bGVlwByrw
	 zTjyWZmDoHznopx070Sg9v2DQXOlugGU9RCRiJj8gCBhRNiw1Ewp44XliqVh9OP077
	 deh5UscOEwC1bJxSR/Hcx/wp97quykcTdDJoulPnk1pG+kyNrJtbdN9ia6ufJ0vLam
	 8H+ZIbFzBky25vH1VR7mPlcnSOrFz93i9hPKKct8VfdBcCWngJSS2QpYuHSUjJ45en
	 xvshSNpkk01P+9Jb8/mLmGY/k5WtmM3Th3J1MHMgr1Xkf0Tj2MsPXWnHmv7jgCF3vR
	 Emyadu/LaSy4Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AD3456064A;
	Fri,  4 Dec 2026 13:04:10 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 29D73120
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:04:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0FFF161C7C
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:04:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OI_70J1476ez for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 13:04:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C536761C42
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42e; helo=mail-wr1-x42e.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wr1-x42e.google.com (mail-wr1-x42e.google.com
 [IPv6:2a00:1450:4864:20::42e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C536761C42
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:04:06 +0000 (UTC)
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-4ac109a8a12so555705f8f.3
 for <buildroot@buildroot.org>; Fri, 04 Dec 2026 05:04:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796389445; x=1796994245;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=iSrdHIOAyyq+M5R1nhw9RROoTagwXlpwgWtptdjhQ/Q=;
 b=1UJBHGwiQ35WakKFM03W7yLrn7BWNb7GUVztBeM1eFtPUqpsh+7nlR7M2SqIMzVdk5
 r2oRG64WNvkaB93agc9CjhPgY0AsbejcI5VxN4r+tRhf5RxF3AHX2lDTNtCLDNaLp9O8
 2rsB5vEyzjlUD11fjK92AGk2252WvZOlMTrTlyt6WIHjubBR9lwwtD4799uST3oxcQE4
 2T8d4ihxcRnV1DKbq5GC0gfk96DAqVBXPlRoNXsA14B8VNIELzvlHnGf47g1ZvjmrdjA
 IUgTk7pXU6F4zFPOJ/GlET14c7TtGmovaOCwYMsakWQaU5EJGlqoHz4hLFa5mPRTKprL
 IIVg==
X-Gm-Message-State: APuU4Z8a0bP7f8E7I4VRwQBSs2PBJXgoQaqkYKIrLpdN0eNEMMHMSjE7
 hhMzhnTvHP7ELaHmRd0Ww93njsLxyY1DWzyglyZTvUdSbhlS76QPjPnliOceuNj9fvk4N6DzWzh
 7PuCe8xI=
X-Gm-Gg: AZFdTZeWgkFxy27Zfzz/G/MA5XpGmgRjXOsXcG7vaUDBeL7hhgXK3LM6HX1U9wAmANq
 pngN9pDlSLUyWKBpiC2yMQuz6EIWE7qm36UHhqeyfcOwXBd+YbD4bnUINWJ3AtCSJk78KHZ78H/
 BTB+EYJpBecFD/0O2aRDqGyxQlUin089YwjwK9Oyj+Mx1LESQ7VBsBdzy073Ws5yd7yu8NtBEKL
 tHDPORYksAtImMWfBSII+mLPXIwWX3u4avNjyanDxIlwpWYaRD2pSf8pwusNtP+/YXYwzVlDK28
 4owwCZpLPm87PRkihvWdYlaFR7hx0NXmJloTxhBIz8zVix37JsDAVT1UWeQyf34aaD8AE08CdUW
 LSxCtuwcf3BasbZ3RkjUX+t+T2Y6sDJ1CTBydbGD2I/i3CZYKb9dBAH7eDI4a8o4nxldvM0JoBo
 qxcbyrgfANl5LnvEDMxhgRbXYaL2rEnOMJSZz0yjEvE9NoKV/YOkNc/re5vD/z2gFG2mCzlVD+6
 voVlnV8/aT9NB17YuPwjK7wQkBTIZJ+1Y2rm2xD3bxTVUgnze2Tt2vrpmrGuN0ISem2cEgMJgvO
 Avamc2bZex2RpHPi0BncSDrATFkehNA=
X-Received: by 2002:a05:6000:4710:b0:4a7:ed95:7c95 with SMTP id
 ffacd0b85a97d-4d1eb7d82d2mr4194474f8f.51.1796389444872; 
 Fri, 04 Dec 2026 05:04:04 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1723b8ab8sm5249879f8f.20.2026.12.04.05.04.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:04:04 -0800 (PST)
To: buildroot@buildroot.org,
	Thomas Perale <thomas.perale@mind.be>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Fri,  4 Dec 2026 14:04:01 +0100
Message-ID: <20261204130403.1526848-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261130130420.222096-1-thomas.perale@mind.be>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 2025.02.x 1/1] package/wireshark: security
 bump to version 4.4.20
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
> Fixes the following security issues:
> 
> - wnpa-sec-2026-111 RTSE protocol dissector crash. Issue 21585. CVE-2026-130469.
> - wnpa-sec-2026-112 NBAP protocol dissector crash. Issue 21630, Issue 21632. CVE-2026-130468.
> - wnpa-sec-2026-114 ERF file parser crash. Issue 21635. CVE-2026-130466.
> - wnpa-sec-2026-115 Ascend file parser large loop. CVE-2026-130465.
> - wnpa-sec-2026-116 MsgPack and NNTP protocol dissector crashes. Issue 21746. CVE-2026-130464.
> - wnpa-sec-2026-117 Android Logcat file parser crash. Issue 21639. CVE-2026-130463.
> - wnpa-sec-2026-118 Multiple protocol dissector and file parser hangs. Issue 21747. CVE-2026-130462.
> - wnpa-sec-2026-119 IEEE 1609.2 protocol dissector crash. Issue 21640. CVE-2026-130461.
> - wnpa-sec-2026-120 Multiple protocol dissector crashes. Issue 21749. CVE-2026-130460.
> - wnpa-sec-2026-121 Tektronix K12xx file parser large loop. CVE-2026-130459.
> - wnpa-sec-2026-122 IrDA protocol dissector crash. Issue 21658. CVE-2026-130458.
> - wnpa-sec-2026-123 Matter protocol dissector crash. Issue 21675. CVE-2026-130457.
> - wnpa-sec-2026-124 ERF file parser crash. Issue 21682. CVE-2026-130456.
> - wnpa-sec-2026-125 Kafka protocol dissector infinite loop. Issue 21684. CVE-2026-130455.
> - wnpa-sec-2026-126 IEEE 1905 protocol dissector crash. Issue 21683. CVE-2026-130454.
> - wnpa-sec-2026-127 OpenWire protocol dissector crash. Issue 21676. CVE-2026-130453.
> - wnpa-sec-2026-129 Multiple protocol dissector infinite loops. Issue 21752. CVE-2026-130451.
> - wnpa-sec-2026-130 Multiple protocol dissector crashes. Issue 21753. CVE-2026-130450.
> - wnpa-sec-2026-131 TLS protocol dissector memory leak. Issue 21693. CVE-2026-130449.
> - wnpa-sec-2026-132 Exported PDU protocol dissector crash. Issue 21695. CVE-2026-130448.
> - wnpa-sec-2026-133 Exported PDU protocol dissector crash. Issue 21702. CVE-2026-130447.
> - wnpa-sec-2026-134 ACN protocol dissector crash. Issue 21754. CVE-2026-130446.
> - wnpa-sec-2026-135 Multiple protocol dissector crashes and infinite loops, and memory leaks. Issue 21755. CVE-2026-130445.
> - wnpa-sec-2026-136 Multiple protocol dissector crashes. Issue 21757. CVE-2026-130442.
> - wnpa-sec-2026-137 Multiple protocol dissector crashes. Issue 21758. CVE-2026-130443.
> - wnpa-sec-2026-138 Multiple protocol dissector crashes. Issue 21759. CVE-2026-130440.
> - wnpa-sec-2026-139 Multiple protocol dissector crashes. Issue 21760. CVE-2026-130439.
> - wnpa-sec-2026-140 Dissection engine crash. Issue 21726. CVE-2026-130441.
> - wnpa-sec-2026-141 Multiple protocol dissector crashes. Issue 21762. CVE-2026-130438.
> - wnpa-sec-2026-142 PROFINET protocol dissector crash. Issue 21745. CVE-2026-130444.
> - wnpa-sec-2026-143 Multiple protocol dissector crashes. Issue 21763. CVE-2026-130437.
> - wnpa-sec-2026-144 Multiple protocol dissector memory leaks. Issue 21764. CVE-2026-130436.
> - wnpa-sec-2026-146 Protocol dissector crashes. Issue 21768. CVE-2026-130434.
> - wnpa-sec-2026-147 SCTP protocol dissector heap disclosure. Issue 21712.
> - wnpa-sec-2026-148 iLBC audio codec crash. Issue 21779.
> - wnpa-sec-2026-149 AMR audio codec crash. Issue 21772.
> 
> For release note, see:
> https://www.wireshark.org/docs/relnotes/wireshark-4.4.20.html
> 
> (alternative to commit 0ef30085a250786b9747a80d1c929f1c00b08026)
> Signed-off-by: Thomas Perale <thomas.perale@mind.be>

Applied to 2025.02.x, 2026.08.x. Thanks

> ---
>  package/wireshark/wireshark.hash | 6 +++---
>  package/wireshark/wireshark.mk   | 2 +-
>  2 files changed, 4 insertions(+), 4 deletions(-)
> 
> diff --git a/package/wireshark/wireshark.hash b/package/wireshark/wireshark.hash
> index b17f4bcf17..4b59e30674 100644
> --- a/package/wireshark/wireshark.hash
> +++ b/package/wireshark/wireshark.hash
> @@ -1,6 +1,6 @@
> -# From https://www.wireshark.org/download/src/all-versions/SIGNATURES-4.4.19.txt
> -sha1  46c2805407197048d90dc7eac9f0a4a19d13815a  wireshark-4.4.19.tar.xz
> -sha256  0499dddc0aeea500bc65196714e1e01097742efbc479a2d67a9a8b5dd57d6d04  wireshark-4.4.19.tar.xz
> +# From https://www.wireshark.org/download/src/all-versions/SIGNATURES-4.4.20.txt
> +sha1  abe99d7634885b4fc5fdff59727325f5ea5db2f9  wireshark-4.4.20.tar.xz
> +sha256  4965dbf1a9565ce1e38114fc1d286beee7faacc9a566fd12d8d951448f16c8dc  wireshark-4.4.20.tar.xz
>  
>  # Locally calculated
>  sha256  edaef632cbb643e4e7a221717a6c441a4c1a7c918e6e4d56debc3d8739b233f6  COPYING
> diff --git a/package/wireshark/wireshark.mk b/package/wireshark/wireshark.mk
> index c394f85beb..9773d0b919 100644
> --- a/package/wireshark/wireshark.mk
> +++ b/package/wireshark/wireshark.mk
> @@ -4,7 +4,7 @@
>  #
>  ################################################################################
>  
> -WIRESHARK_VERSION = 4.4.19
> +WIRESHARK_VERSION = 4.4.20
>  WIRESHARK_SOURCE = wireshark-$(WIRESHARK_VERSION).tar.xz
>  WIRESHARK_SITE = https://www.wireshark.org/download/src/all-versions
>  WIRESHARK_LICENSE = wireshark license
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
