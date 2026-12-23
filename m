Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D691606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:25:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=TKQQVQyQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=gDmBGHmF
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 093A640B9A;
	Wed, 23 Dec 2026 21:25:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WTbI8HVDtR21; Wed, 23 Dec 2026 21:25:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 4372D40B77
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798061145;
	b=T8AiiWY9gow3Rpb9OQ8Hqs0MvDskwljRjma25Lti76wtn34joYYvSrzH211VOBk+nKbv
	 dEcVEBlUCf1FjBKQa5PnT7/cnj5lDbfhYJh2fryHOeLTr5n7R/x0Ae0T+8hoIbfbTYF48
	 fEFOzuAkx0PIJ1rJVOSmuNiTbAo2NrVm6Q1onvs5YAg2gseNigfvxslbYypjtsyxNGtcX
	 tXAVOQu6BPzyo2CHlIAo14jlDe93+s7V3+8g05jSVADNwD3FFjWt1XrWxk3D//YuApBHn
	 8PydP16xDm+MLZPQicpIxHfv7ubzPCFzLs6dYLPCpSsIIoEjpeS6+ckZrXTxUdkDDuA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798061145;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=YpB7AsnDHMM+wIAQmsnE6l9774uPq+nAHPCKt5Ksi7o=;
	b=hC185a2nt7QKoTzfwrQaV8jBkGolK9V6FJrJevt33akTIaew8lNq6unMuenX2D85yZCf
	 IOOgbVLzbCa6aM42U+avHs4/tzxPJ0ZrpkXNdR1247KRT0LmX8XiIih6VTkfAjWnYbmIM
	 YNMosiYuL8DIa5J+zod25QKLNq4BiDLpHYwcUYRczjrHCx7tUeHIU5EK15OBLs3ECIytk
	 ys3ns89G8fHLOKAj61OkLZOmvoov5ATS28haE91pyyx+xbRpZ4Edzk/TE5ed8XrFNfISe
	 5XsO9wV5yXmv1+vJggeSfd6XnIIogPak2oiK1kmsa+TZwTYwa8aZ+e68UzqsY2YODeg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798061145;
	bh=YpB7AsnDHMM+wIAQmsnE6l9774uPq+nAHPCKt5Ksi7o=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TKQQVQyQU6V7YNMucSkzwlZyEQs3tv5+V64CO0YSUf4500Way4tsr26K51R+vnXMf
	 nFSkrrmtbiOh7/7jP4hC79vKLzXajCGZNUALBrSX+fDWHwoQsB0najDg1TnySb9ZoK
	 ipgANPrNJiY/lkelLa1/iJN0kXWsfTdRYz8psTTUqYQctIRDRewkxM27HfEsXMga5K
	 6VY5d6nvG9m5Q7dYOIyk55KN9pETnQhvctp2fF3k57Hu9ya+9yqk9XbGkt3q7ZmZGz
	 1f+DJo+kyd0uqvd6FDz6jA6sAPyHm7xjwpVQ6KdYwLilKP7f4LuBcP7y/aUU3FCj0a
	 orJ5LK4cButGg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4372D40B77;
	Wed, 23 Dec 2026 21:25:45 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 552283C4
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:25:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 470C7400E5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:25:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NzZzWuv3YSn4 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:25:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org A93944008F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.102
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.102;
 helo=smtpcmd02102.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=gDmBGHmF
Received: from smtpcmd02102.aruba.it (smtpcmd02102.aruba.it [62.149.158.102])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A93944008F
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:25:42 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gTq7xpYhNkTaPgTq8xQiUi; Wed, 23 Dec 2026 22:25:40 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798061140; bh=ARgc+6wgWSXlaHN7sPPvdbIs2oJhAZ1MHbclGwoRwbw=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=gDmBGHmFHddJri8zGBeNdgPuwRShieW3kYuyDIUPFMQ4S8xCyGu2jfsg4Rk+bqYA5
 +BvIlvsvLD/Hl/lWzRR+h+7s+0brY/AG+ZY8gkAjP3Z6DLdIJmgxdiAKN42HBa3JK/
 4VyZDz0GdslzB18RZ0JWgfhGl2kziI8Jp5Xxj45WyJ50BjDzF1TcrjifHyWJxa4ie9
 ktgrNIlna9MzBduIoRg9GzkjVwGB4JVBBeu95llEZqpJBWYLw1mCyZVRv6EzpRvNbT
 UsRWxjt5N04KQz6JVRFpX85BpZtyMYWN9gW3SuyeDJbKj83kXh47J+LTtsWs6AH0rv
 0zcCbZbZ5y3ow==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Vladimir Savelev <anykey196@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20260925165226.1502431-1-anykey196@gmail.com>
References: <20260925165226.1502431-1-anykey196@gmail.com>
Message-ID: <179806114008.1039469.4986791012688234068@benettiengineering.com>
Date: Wed, 23 Dec 2026 22:25:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfE+5rSakwAB6z7Pn4XpNMQ4tWL6tqv1VCHOZ2LroC8pLlfPsOPDEqJlQUoFyVW7An0ihoQ8OG/FjTiBQtpwVZy2Ndmkc5iS6S4LadgbvnAWS/Y2Wqinl
 bI+s8Kc6YfclvN9zEekdaULWPiPsxx3mjfc/3eE7iPb7Vq+oH1944pGLwloBOiAMUhybTElT53HtzL+U1LHwXWMVW4Z4ctg2IaYO0BiAVDgGNSJSmymBThJ1
 eaObtOvrKpXk7dKAj0hj5dD2IkcSba7m7K8g38T8cZU=
Subject: Re: [Buildroot] [PATCH 1/2] board/orangepi/orangepi-zero3: add
 SPI-NOR image support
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Vladimir,

> +# board/orangepi/orangepi-zero2w/uboot.fragment: the mtdparts/bootcmd there use
> +# the very same offsets, so both files must be kept in sync.

Please point this at orangepi-zero3/uboot.fragment. The Zero 2W example
uses a different kernel partition size. The Zero 3 boot command and
genimage layout agree on the 896 KiB offset and 5376 KiB length.
check-package also flags the units in the comments on lines 7 to 9 and
the missing blank line at line 24.

> +CONFIG_BOOTCOMMAND="sf probe; if sf read 0x48000000 0xE0000 0x540000; then setenv bootargs console=ttyS0,115200 root=/dev/mtdblock2 rootfstype=squashfs mtdparts=spi0.0:896k(u-boot),5376k(kernel),10112k(rootfs); bootm 0x48000000; fi; run distro_bootcmd"

If the SPI read succeeds but bootm returns, the fallback starts with
bootargs already set for /dev/mtdblock2. Could you verify SD fallback
with an invalid FIT and restore the previous bootargs if needed? I
checked the defconfig and layout only.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
