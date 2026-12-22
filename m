Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B12BF606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 18:39:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=X6mFtrOn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=C+AHCUSZ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8D4DA60A9E;
	Tue, 22 Dec 2026 18:39:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MHIG6lK_MEIP; Tue, 22 Dec 2026 18:39:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8477C60AA8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797964772;
	b=E8qRBPjJmAuLx7DHgYyBOdbFXqTSOfFxs7WEwwsTxgH3atkev2/21oxpA5DKdrK8R7EN
	 /IyYh2JSRF5lj/vo3hzAQdv/6q5fnVuyY8DT9Prr5cycV0lJTmlcT9/paoniWNwtwIPL7
	 LIB8dso7MuLtlr/vD0O8PKhNfpACGqiGtKm7kkVF+kCBs6fNxuyQDz5AfjMKIuhCuYPAC
	 43XfoO/RFswr+oqzjRsEldrZBMT4Da0b/ortCiQUJpbDNQP6UNAn97lEKI3m6JNKj13PA
	 wMX3NVE1kjDwcOS9dN2y75xd/BuTURaT5hR4pfa3e/sfzFGrsXJIVpOwDheA4ZA4UGg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797964772;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=EvaORfzhG3saGY6uY9QMtmVz+70nAhzR7i8VLmADgDQ=;
	b=bVZFoMncjXbVNBDerRov+nRFFlnr5g286Pbfe8sCyNH6CPTUsuJJxYGo5qS8cZaoI9vP
	 TO4bx4ri0EwXeb+VyMAHZGFGNAXkiBM6zhGgFwbmMFs0XIMuYZAwZsFfZaABFUF/lyOLV
	 bPUYYaBew1+CvTVi0yTMltFiCBBfNuR4x594KzmICdq9TF6bHC9y9h/0YTZc8SZYwJrGT
	 +ksTyrQU1Zh+qob4GN8k6fMO2M54+bKGKcdcb0iyy8KeXr9KmeHONx7bxOC9sA0y9JHLr
	 J+6fdBe2Yy+ek4hjBiUjOIseFunYJaT3NKqNB+9Kg/JgbLBwV7IEKio/qya1n5POowQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797964772;
	bh=EvaORfzhG3saGY6uY9QMtmVz+70nAhzR7i8VLmADgDQ=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=X6mFtrOnvoepFv3iZjC8cfoEqFCmZGL3RdTkSv0/DN37PDG84t3JiWY5440AH7M56
	 mc2V/x8ilkIcWpaMUx1pcgS3WaZtzIPIh8FW1w83LOdcJKN1s7WpnQ0LZ0XhUEeuE8
	 Ot21alx7P3YJ7gX723AK6sqjmBefvx1/99Jwk8Ew6lCBinjj0YWuySzfYDbQJYd3XZ
	 viOfx3QnPgY4gmaWG2pR8KD48tzu2fa+ulLN7JAxoeFruWeJGRF5/PR1A1m6TAJehh
	 vQxGcU8UeMaBEl0pFCUb78DovPBkKxUiZj0Aadb5DCzd+FBJDx/UKe0uHdG7s+XUzN
	 Z04sX/xiOjfXw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8477C60AA8;
	Tue, 22 Dec 2026 18:39:32 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7ADBA105
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:39:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 60A2540674
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:39:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1E8qcTjtp49w for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 18:39:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 53D7C40635
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=62.149.156.71
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.71;
 helo=smtpcmd0871.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=C+AHCUSZ
Received: from smtpcmd0871.aruba.it (smtpcmd0871.aruba.it [62.149.156.71])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 53D7C40635
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:39:30 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g4llxAWJx83fQg4llxTXNe; Tue, 22 Dec 2026 19:39:29 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797964769; bh=ZaIf3hvMtW0EK1F3kGdbnzSBpJ4il2wdpRHqM4ADrqA=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=C+AHCUSZMEwX9UNifXoU9XMgLKq6QQBIDROxUcd967IHCDlr+oWq/+DtYPRtyxY7r
 TaUfxa/H9sBMJmwHwA9ieeVrBWKgLh8TH8lpSL8o3fYe7v07BiDGFfocrT9xUiCDJC
 VyRFIi6qze3ukl0Yh7nJSixe/GVvf9bClGVEkmUgT26MSi3sLi/PVuLAwLd+vdLgQw
 yGTT4p3qKuXPOhepfRAuf1LRwxE/vReCEWzNMT031qvToPf5yRtFClfzMXLBASPGNb
 d76zVbWVSGCAVDYKh3USI5TLfwBle86LAlFTjef6Xyqnp/z4ULWvi7f0f13K/yw3gW
 XxMBUCGiG6/Nw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: chakrabortyshubham66@gmail.com
Cc: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 19:39:29 +0100
Message-ID: <179796467284.2252777.15067427184367798632@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222134652.702500-2-chakrabortyshubham66@gmail.com>
References: <20260315064349.10601-1-chakrabortyshubham66@gmail.com>
 <20261222134652.702500-1-chakrabortyshubham66@gmail.com>
 <20261222134652.702500-2-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBY2BQ32Agby7rJMFHzfcqCcgyi/DMEhx/BEsQqdQBdqgP568whrB9aa9LqziaVeBm9lWpLnKHqTCHTqcFe748yhjD2pd5cVuLBzbVeMbH/TC8iiS6/Q
 PM85hbhu1n0pQYAh4PS3Bs/kipBm7NRwmYS5TvFMq9MNS6WtkZMkD5rPRTHgWa2A0yneFzpSOiukljX8L9fQu/1dLlV1A74awWeuVxJ0iXo/jZ5FtUNOcdQb
 scq0W6Nywi7/OhhklhnDqwOuBohG5ZBLP2T3uxLwHLc=
Subject: Re: [Buildroot] [PATCH v2 1/2] package/libnetfilter_conntrack: bump
 to version 1.1.1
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shubham,

> Removed 0001-conntrack-fix-build-with-kernel-5-15-and-musl.patch since
> it was already merged upstream:
> https://git.netfilter.org/libnetfilter_conntrack/commit/?id=21ee35dde73aec5eba35290587d479218c6dd824

I checked the 1.1.1 tarball. The netinet/in.h include has moved from
internal/internal.h to internal/proto.h, before linux/icmp.h, so we
can drop the local patch.

I built libnetfilter_conntrack and ulogd with both the Bootlin ARMv7
glibc and x86-64 musl toolchains. The staged pkg-config file reports
1.1.1 in both builds. I also built conntrack-tools on x86-64 musl.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio Benetti
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
