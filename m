Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96570606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:06:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=W/LbdiA5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=M5RxrZf4
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7531480E6D;
	Sat, 26 Dec 2026 14:06:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hIukIDHeVpzT; Sat, 26 Dec 2026 14:06:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B411280F1B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798293975;
	b=T0ZlXoR79MyOUh/fmR2U9Zz0GlmkeReH8pITgevf4yuNEX+SF/Kn+aGYiJvvUwQsiy0d
	 CGzPYe/eft2/imcCFRhUVyzVTakn5iG1xUUDUsCeq2AQ3wOPiONLLigt73LEoq+WseMM8
	 lZXbjaISoVR/xzhYXIJjUuqZqgx8AJxozERo9KjHfjCmRE0yNwqKelNlnPwi1Sc96l4Ri
	 I3ayOUx+d25SLQXgk0bKRqsIHIACoQU6hwWQLd7X73vqcbIUj2TnZZOUeZdv8XD2Hxru4
	 uA1G3Mskyub5w1B0smCQVsb3HY0/EritGD6OjqFeN8ZHlClAsD9cZEiL6VCWi8fTKOQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798293975;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=f7Bu636nzPuUQDtZd1WrcrA1YCDyXPxNHW3RefqnnoI=;
	b=K+HF4ohlKfI++v+p2CBlBVdgLEXfTPrhjbV6oPfbqBrjHVln82y0wBrMZZfiZ+gdCSjF
	 7CQ0SXyBCsjN4Ln6wOTfY8KoDFGzhkVUyT0ysp11Vk2LftO+md3PvEHB76V9kzxKqQNzV
	 BfYqoZHezPwf8D1qupZbdkWzfK4ChPOWxC/9DzHkFwCdlNXK6/Z0V2q3Y1u5xI7W0pYFk
	 nywJznutTAUmABZ8NR1L7Q2P1hLmQx7fQ1QOJM9rIp0nIA3ARfgkf4nSRPEsgBMhVpOZe
	 QUnJGlHR7PfWgIBKibXnN01zW6JJd+c2HX+vqlCcHjk97g/42sfxr3CYZk8YwkhnW1A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798293975;
	bh=f7Bu636nzPuUQDtZd1WrcrA1YCDyXPxNHW3RefqnnoI=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=W/LbdiA5jMpv2hNvZb+niHiUrFW5aNVw5T15UWisZ3RTR5o3jrX5x3d8f+aCv5eFY
	 qw2loXzdnI5GYnGpmPXRAWN2+d23nwytAH6FLmqluG0EVK3bmc32xapaLHVizg+Xii
	 tl20gYUl5kitk0EDN6z6TQJgAN56Sy9iArM+KnmxFyw725Vb6bBF/0cbpgLffJ0tQi
	 hiVfwqG3nWruj1MxZp8JTezWTcIDp4BY65YZoRI4OBLMhnuO6Gvr2GA0ITZmHOcqW5
	 V23VQgCMHy8glHXqspiRAgo8Ne+OT8xTPmCONDA0dBAZmRQoohKFdxwJDlTouqzw0M
	 zhjd+RU5zrnXg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B411280F1B;
	Sat, 26 Dec 2026 14:06:15 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2EDA62A8
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:06:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2083660606
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:06:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bWH3mMfczCiZ for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:06:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 1CB4760602
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=M5RxrZf4
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1CB4760602
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:06:07 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hSPLx7Wa1ct6mhSPPxIJT2; Sat, 26 Dec 2026 15:06:07 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798293967; bh=c9geDqSSyl1zHjeniA+Af87WXHA3Ju6VkxjSG19M+6Y=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=M5RxrZf4Jbgr6pbSdkPLpg7m9Bc7OSTOFKPxMNccE8UuoS4+j7teEH6HwEaYYhm5r
 uY+9ndeUfOUV8352+xCGDYNrRVkVF5gfmE3QejVyXzstAijaO5IGvCRsSkRH7nLCsL
 Aw/tvtl92wMGwAof2+POMVG7rz1pBDRiE6HgXxV4uxzzXDLEL38/XmHsRK9mKpEU8w
 fDZRZ4jRZHGakwd9Q7kCwRUpFdmDxWRm372Zii0z0fzwn5/OWuejS3ubhsiYZsoBwO
 zMYY4TpsYifWDs7KNrIq9Ly/EcfxIG84H8+eQk3F9iEssrAiM5GybH6WS+rBm21YHF
 HRCCd6G2scGqQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: florian.fainelli@broadcom.com
Cc: buildroot@buildroot.org
In-Reply-To: <20261028213744.511429-6-florian.fainelli@broadcom.com>
References: <20261028213744.511429-1-florian.fainelli@broadcom.com>
 <20261028213744.511429-6-florian.fainelli@broadcom.com>
Date: Sat, 26 Dec 2026 15:06:07 +0100
Message-ID: <179829396769.3112765.15912500271502966403@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfIO3BZB5SApmmA+gfbN9qb5cJRJCkuq2cdrCkHfIY5YGi6S/pbAq0JNXno9rJ8nUiWAJLReVrJCLgps6bU7GjosA2yUauLaIpkvKisI2H46r+H6RHFkC
 olS+DkVyrkEk03b0FieG+VG+jE8JARdrIX/uYjughxcJIwLkQWjopvu3PdK880xFpZmS6kZTysdn7V6hBHK9sGG9bETdmrRj5+vofb3v/WipWx1gOSYga7sx
 MTj4mgEHw3yiqwVhA07GPitkCCPafbYxCfdDM8lIJicKvTiRkX60Ie0Zsjo3SXvv
Subject: Re: [Buildroot] [PATCH v2 05/23] boot/mxs-bootlets: needs (BAREBOX,
 LINUX, UBOOT)_BUILDDIR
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

Hi Florian,

> +	sed -i 's,[^ *]zImage.*;,\tzImage="$(LINUX_BUILDDIR)/arch/arm/boot/zImage";,' $(@D)/$(MXS_BOOTLETS_BOOTDESC)

On current master this is in MXS_BOOTLETS_SED_ZIMAGE. Please keep the
suffix argument when resolving the conflict. I expanded the macro with
.board and got arch/arm/boot/zImage.board with this path.

    $(LINUX_BUILDDIR)/arch/arm/boot/zImage$(1)

I haven't built a bootstream.

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
