Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9562A606A31F
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 00:04:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qYvbVoFx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=PMxKaK1C
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 39A7360BE4;
	Thu, 24 Dec 2026 00:04:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vmNJVixRAScO; Thu, 24 Dec 2026 00:04:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 95B9D60BC8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798070660;
	b=l3pL2z42g5ZxU/w73bORN9cHTcz65e8NR2JopHR+YbGA1g8NNNF3qRQ+WNC3w8fRalPa
	 PQ0nVJWxfp2LnmuxMb1H5QCSiq25fyGwWd9/ytHAQxH/TiC6F02ISloaBeEc/6hrDV4vM
	 xrJSuyKyW9/dnIf9+Xlf3SyEyUIIxuDXxFadLT+fkBWShkXPFMmgww7l4EouvnphwfYVP
	 MPB2lpSJ/waZ9UmH2hqFi/JdlNvwxvZoj7QCckBHMFNKvRCdBJEaa3qbSSB9JESmpMu/R
	 ke7soTTxAl558BwzSNAJQ5b7ZoUEXgwT18SzMZfqQPF8NX4JWk3hL8gFxWj6hbWUM1g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798070660;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=pG4w/zE62dCmMJ2D3s8hp9e86iQXeTB75UexfaK0qPw=;
	b=mVCJUSaN5YQVuB4GM/jZmZypynVeSraYwy2rp9+31kJ/WvHbYkexd2z2rj9o4aYfiRfJ
	 TEapLTHBwgIq0kDNK58VxQhtF3Mmpzk8lKbhmmfe348ve2GlYRjGuBKOAHtA8MfKpfNWZ
	 YGUx4nOMEcUvcZgOG2LgWlLvjQ5tjDaVgutEgrDRFRqM+P4l85ZRB0oYb1aLrX99daZOt
	 Vo51Uh+En0AvwGfimjlxHr0asOE11agSfhuCoXztKM1ulyEYqmrnro+zzdMRJd2EuPit5
	 FqcbLbSVtY2gsh5CC+o/MQ7xM1dS4eG7jVUzmZKUkDoJAHKlYfhbKlz1SGldLe6DYhQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798070660;
	bh=pG4w/zE62dCmMJ2D3s8hp9e86iQXeTB75UexfaK0qPw=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qYvbVoFxQtYMGzQBDC1gEJQ54fsFT3Sjl/RwhqWXLz0rVuaLIkM0cUfuFl/GabSR+
	 WdrMdIT2CFdjR0f3F4GSN6HJE7UPCW/aUXSJ0SHm707zax8gvMu2KbEndm8bHbhNbA
	 sGmXEG6uLxGOCqSbeXDdX2wL2z5soixvGFVZmQ5wC97uTXs1tgTrCH+4YTSag7eniF
	 8FEeZwILmjSXczf3nOsh0qgo3a2kQnh+2072d4FCgk0Agt8xPwpGiusiL/DSDI7q6O
	 5SGW5uPUbMcW5IlK9AB+NpFWB7/cFAs1d6hHHchmgeM6A5ZFBd/a65rpaCUvOrm0Fn
	 XiHAbZDEUPi5Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 95B9D60BC8;
	Thu, 24 Dec 2026 00:04:20 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2A8D92A8
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:04:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1C3FA40B77
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:04:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fO81Yw7_vkLi for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 00:04:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 0862D40BB3
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.102
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.102;
 helo=smtpcmd02102.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=PMxKaK1C
Received: from smtpcmd02102.aruba.it (smtpcmd02102.aruba.it [62.149.158.102])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0862D40BB3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 00:04:14 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gWJXxqAvNkTaPgWJYxQv2S; Thu, 24 Dec 2026 01:04:12 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798070652; bh=rjkVa+ZXvu3pLgpSe0iQ5bxz00Ie6xCh+2XrVuddn6U=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=PMxKaK1Cx/tkw2bkF9/3baelWbeEsxIhv2+sZiQuGT6cfSzNeX/xU8xtamocv4mRX
 H/QrRrT9RKeIUhN5MUusOLQvJHCHl0ZYBSybn24MM1c4k0IdQ0UOcb/rH53OqTRGeI
 8o5mmDONtl/M2Zm6aa98DgzB2SK04iOLanWM0cTcHDkSw7h7cEEz43jQyiArX/gd4A
 tpc3r39tleWayW8qQIA9BmyApeep/1tJ713FhvE20ZBxRDzFjsW87gd9JIVwwMU8K4
 mhkJRtujAMnRyu7nNY4erA94tEk+i92oY6DuaE5tmxXQsYfzC/5KBBVdLGHc46xODi
 jpMN3Hz1z1xjA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20251228152221.26838-1-dario.binacchi@amarulasolutions.com>
References: <20251228152221.26838-1-dario.binacchi@amarulasolutions.com>
Message-ID: <179807065242.901642.14246827211333400780@benettiengineering.com>
Date: Thu, 24 Dec 2026 01:04:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfMY7xMD3dkxIliZJ9pNFlVVetcxkqbpEPTHKFLErNXxcljENtN3JkNSZHBKayUvBD5cftkSNUAfuekMt4mxyfL2e1FJ/CbundYKDf9O6zHMhrvXFhrs0
 /usbPbmbFqNhwVThCIHOiKN6GA6MH10JrcG1IRNHub4gYdjykVIFPQhMRnEqqBe3BTpqLU5wwxbC4XA6jDfqHKTACAeXqztSOaAqOYxCeifz5X2a/xEnMI/T
 k70vq3AUghuPUl+DKM5LXWJt6+W80LYiv+uQU9YlNjgw7+VZztkK+FlzizCrS8yi
Subject: Re: [Buildroot] [PATCH 1/1] package/uboot-tools: add support for
 mkfwumdata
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dario,

> +HOST_UBOOT_TOOLS_DEPENDENCIES = $(BR2_MAKE_HOST_DEPENDENCY) host-gnutls host-util-linux

The host build passed and I generated a 120-byte v2 metadata file for
one image and two banks. Your newer v3 makes host mkfwumdata optional
and avoids pulling host-util-linux into every host-uboot-tools build
(https://patchwork.buildroot.org/patch/5053/). Could you drop the host
hunks here and send just the target support on top of that series?

> +config BR2_PACKAGE_UBOOT_TOOLS_MKFWUMDATA
> +	bool "mkfwumdata"
> +	select BR2_PACKAGE_UTIL_LINUX
> +	select BR2_PACKAGE_UTIL_LINUX_LIBUUID

With the target option enabled on ARMv7, olddefconfig selected libuuid
and the build installed an ARM executable in /usr/bin/mkfwumdata. That
matches the -luuid link in tools/fwumdata_src/fwumdata.mk in U-Boot
2026.07. Please also fix 'imeplementation' in the commit message.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
