Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 035FA606A333
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 22:53:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hOWC88ya;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=dHUf4qXL
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B57DE60A9F;
	Tue, 22 Dec 2026 22:53:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f7LNg-Vnpnpk; Tue, 22 Dec 2026 22:53:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C65C960A78
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797980002;
	b=llOi1LNyEQXa+nUu6pNnRR/ix/pVxd8sUPb9Ln7UZzS0hvzPBVgYXCBsHRHLNSP42iyc
	 +Zg0eBPhlnJ4ETcdgxAJmOJdOisrbSS3z+kR9GuLtx4xSj3T7hWatQDqGV6p34FtwVD9z
	 nsCrcM3JHlyZLgEaUrZdhDmUE2hb2Wq+GsmfNKVZl8IngQ2KCsvU4AACiBI5RJEAXI4tH
	 dVv6aVttouMPGTBBBinrZwgOYKp/ypPWra6I0h2mqOslK19EiuP4E2ulpztGOCFhOAyIy
	 hN14Zemo98x0s48xIAVSWJ2w/eFM3sFpxAu+IItgfFLM0+/LTJ+DB4PBGjgdXFiMB6w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797980002;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=oDxrEOzhDOZAAA4MPRr0ttQp8pdR823VGBytNOA9ZDg=;
	b=JwIk28MWEIMQnCn3hF8YvSvfYYgchdbbbFfutxfmLhtdHI3rmtbUBw8OZeLgMToLEwG1
	 6/gEcTzerwSLus6RVESosVVwu7cv4btp40W8MR6IVjhvc3R30U+mKiT67+JZMGq6IX51w
	 KsrLQ7/UaU7Q8ucV+uaDyxVy2Whtvrm03klbBw1fsniqGuORYXLiRJkdsEp8JSEJONowl
	 xGa4dVs1jXG4LJ4UwVSeBVn+2hricxb+v18HURnnwRegHqUVLAo3xnlXSYgH3WsLDFKvJ
	 mkTwPmZveU8lVUPqvsjIqGg3Eyhm66hSRLnbg7Q7Gizj2uogu2f2Ifhc3hRHaG5VBUw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797980002;
	bh=oDxrEOzhDOZAAA4MPRr0ttQp8pdR823VGBytNOA9ZDg=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hOWC88yaYUBQPvfUyH1KwHQCefL9EdKOURvB0kd+yLHM2eTFvhWpvW+vp26HoqiH6
	 +r7ya7Hg2Lm1kl7TihXn+NlQTqTeIVx47hRFH1lNjvN4tC3B+b4Je7GTmmfpW23F1j
	 BvphkzQAx0w5bT5w0Dfu0hpN7lEupZR16OYoe1anUSSTWnJ70Ulrq8OU0nf0y+bYHR
	 Vic5etn8FlRLOzJZcwLnQ7MDERSigiIw0JtJrKOPfd87v5mJ59KkvCRjkpv8VnKE3e
	 Wo6t825DGQtRl25JYE6oAmiIIbj3usTwfKi4LqubMJPOeruUhIhx9byCEBTTT2pqXO
	 gbpYjA/71W+mA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C65C960A78;
	Tue, 22 Dec 2026 22:53:22 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5866B30A
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:53:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3DF39403F0
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:53:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4hgIifwTjfef for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 22:53:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B2649403CE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=62.149.156.71
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.71;
 helo=smtpcmd0871.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=dHUf4qXL
Received: from smtpcmd0871.aruba.it (smtpcmd0871.aruba.it [62.149.156.71])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B2649403CE
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:53:17 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g8jLxCnBd83fQg8jMxUOZg; Tue, 22 Dec 2026 23:53:16 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797979996; bh=d0YMZNbjujwssFMYQvBzlmL+S8Pm5AgQO67psdJDxH0=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=dHUf4qXLpF7KRF728YG7wDIzJvDLkysffrdjwtAfr9b0i9aktfcGjmj+An4xmQUUQ
 wti0YOzBut0576qsX6F2XOKHDlhHqk+IGiGMCgCxaTphmB3W/RK+ikmdyRKnYfOFdh
 y/BTILySXmo6DoevtqhqqKcE2TxCfqu7feE5SrwfE+8jYYuQ6KcjG3Gqelm9W8JO3q
 YoU8DdNtmpX2peAKnOkwe4FuXSnqBUbRJqYjUTA3zrNzhtwPAnD9t7ONQjJJyVH8tc
 U9scNvG/DSycpuLUbWphte53Y+vHsGAAkdpvCTVFyYfnVQwv/6N0d9mKfNcoK1eu+W
 NlZ9FH+Nn14GQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Vincent Jardin <vjardin@free.fr>
Cc: buildroot@buildroot.org,
	thomas.petazzoni@bootlin.com
Date: Tue, 22 Dec 2026 23:53:15 +0100
Message-ID: <20261222225315.1490162-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260118222115.71411-2-vjardin@free.fr>
References: <20260118222115.71411-2-vjardin@free.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfMGi+R4qAXM1Hbd41jIynRH3I2iOGnMob5+wRjmuuuZ4PJzLnE1O2Xl4BNH6qPWCoLOshVdnxsFM7WWdmkvKoyWd1k4y/3ZwevGVofMduOqn/M+pmx1f
 grsp7kHWPBAoZ8BMQumkRtNFUGLOd5zXKFLh9QPx3uwwmAUGfG4dnZICbtHC0PXVIS2gnVRDBwcIGicHSWnIqeTfEWwnYOhpzxZDnQ9di11mhJhnCSk2Nolv
 8YpIMFrtE7Y8/aGLAkRbw1AmkghAe97HuFMeKq2WaLZVzfQ8oMZ3skxBOBpLO1B9
Subject: Re: [Buildroot] [PATCH v3 1/1] package/dot1ag-utils: new package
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

Hi Vincent,

On 18/01/2026, Vincent Jardin wrote:
> dot1ag-utils provides tools for IEEE 802.1ag Connectivity Fault
> Management (CFM) protocol testing and debugging.

this doesn't build anymore on current master (033496e3b6),
bootlin-armv7-glibc, BR2_PACKAGE_DOT1AG_UTILS=y:

  ethtrace.c:196:9: error: ignoring return value of 'pcap_compile' declared with attribute 'warn_unused_result' [-Werror=unused-result]
  ethtrace.c:197:9: error: ignoring return value of 'pcap_setfilter' declared with attribute 'warn_unused_result' [-Werror=unused-result]

and the same in dot1agd.c, dot1ag_ccd.c and ethping.c. Buildroot has
now libpcap 1.11.1, whose pcap.h marks those functions with
PCAP_WARN_UNUSED_RESULT, and src/Makefile.am has:

  AM_CFLAGS = -Wall -Werror -ggdb

The real fix is to check the return values (they can fail, and then
the tools would silently run without the BPF filter), and that should
go upstream. In Buildroot we usually also avoid -Werror, since a new
compiler or library version breaks the build, e.g. with something
like:

  DOT1AG_UTILS_CONF_ENV = CFLAGS="$(TARGET_CFLAGS) -Wno-error"

since automake puts $(CFLAGS) after $(AM_CFLAGS).

> +Upstream: not yet submitted

Please submit it, the fix is not Buildroot specific. Same for the
pcap return value checks.

> +diff --git a/src/dot1ag_eth.c b/src/dot1ag_eth.c
> +index 1111111..2222222 100644

The patch should be generated with git format-patch from a clone of
the upstream repository, not hand-written.

> +	source "package/dot1ag-utils/Config.in"
>  	source "package/dos2unix/Config.in"

These are network tools, so I think they belong to the "Networking
applications" menu rather than "Development tools".

> +https://github.com/Bumblebee-Networks/dot1ag-utils
> +Signed-off-by: Vincent Jardin <vjardin@free.fr>

Nit: an empty line before the Signed-off-by.

Also there's no changelog after the --- for v2 and v3, which makes it
hard to know what changed.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
