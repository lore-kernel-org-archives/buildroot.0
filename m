Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51923606A31F
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:06:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZsWFdgkx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=c6mh2Jy8
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2F0DA80F4D;
	Sat, 26 Dec 2026 14:06:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MDUwlfH6iTo6; Sat, 26 Dec 2026 14:06:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 2BB5A80F38
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798293991;
	b=ZaTEvWfoAH/vDshm/Qx9EwDHU2ZmdUnxyPo105AMJ3+kVnlDbMA9rjtutpocyD99FdDV
	 KoE3qbP2p6mQ5eAoze+5elBAuN10DkbulI9+dh5ygFEgjlozDkM61xuRpiGQG9b25gBmb
	 h8iGc7GJxlfaRBMS6NE4lS4euD3mwLSV6Z4TOorNDlcMZmSTsu4IVMsw7upc6vR1C253u
	 brdOpERGscsARv95U8Lun46ieFA/dzQpO0VhG/ZuejSk/PRuAQK8jiE48tDH8imvL6iYm
	 NkeLMhTkq8PJLCTs+dK0XZNAb/JWUhcZtdao9YvFvoP6dY978BzwuIRhUrHOvdztN7g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798293991;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=Y607NoAE2dPqHOumpTpQopPXtoT0eu8oFppIOM8QuD0=;
	b=Lb1wt8YsX/3AErD5yys2HbvFxBXBrEeJCBCfx22uD+g1x0d0u2bH7IPc3G7duMDw25sI
	 ArbgyWVj0khVKpHH+F1N+5wGxcBdYXCGs2BO94tExVnXq56386uqk4DKXEy60sTsU1vuk
	 sZy5tdhCLtJhWVQCqh5/IPSC4j52U40vy+K247Uc5rakD5lCwZFSCHPlNwUuH/4yuBqGd
	 fFUEb91JUKzjwc+txM2qWd9mXLsGtrPQxK1Z37KEphTndwlo0KT4is7PlqCyiEJtsaqVr
	 2LR5UlcdMb4wB7ME3JSZiecc2uMMpWteC1mAVrGPDyginBm0mPjHtv7ADlHaGVvMfcw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798293991;
	bh=Y607NoAE2dPqHOumpTpQopPXtoT0eu8oFppIOM8QuD0=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZsWFdgkxdnqO1c9Ihp2cUc1zXPjvcvV5AViUWx5lF+Tz5sMN2OOKFu1u68PqR1+Lo
	 29+YC05tEuOELyImXj+jorYFbdoRxbUzVrNZsRr20pfrCp44pFukjctYX5UkhPq1As
	 myla8pILsiTPOajOsEAjqW9qznVF4ZDnEp8JXlr7boB1yUUiNulRlBHNYq3pzBsprg
	 4Zz9wSLn9h/aqPoX7e4ipitGNHipK1FhpmdD3SqD1J5Nkt+ujQBDdUfxqtHWIBLWcm
	 fFkvphn42xT3Yzkta4QDbo8FLXlOjHn2hk07ojGZcFdGoeLDptdNGLruxvRKI5d+K0
	 HGtOF6fUVjJ7g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2BB5A80F38;
	Sat, 26 Dec 2026 14:06:31 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 4BD1C2A8
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:06:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3CE7A40980
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:06:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Z-BJx3P781pV for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:06:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 544EA40713
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=c6mh2Jy8
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 544EA40713
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:06:29 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hSPkx7WkVct6mhSPkxIJXE; Sat, 26 Dec 2026 15:06:29 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798293989; bh=x9VwZ+9/gvXz+u3LutA6+oj/UVr2zhDI3fyZZ/rC3Ho=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=c6mh2Jy8OQiRJG0e/lqcPaCrrnDshSMJOyBvZrxAFgbivlrSMjHmw9/0sCFsGXZtn
 QSEq7RdsUEY6KRETN9vohG8lCtN5mMoL2/kV8NVU0p4DL8uB5E1UE7G+nqbkxUk4Ft
 /544SiKT9VM8q+OtCt+j6aPRdsN+bCxUZGhQ4X42zVyHRuLmdYcMwixGlE8v5hRT4e
 XBsYeFj1tvNUwvAwvmfkfO7YST9gp5JiyWMVr4WlMtJPbfjB3SS5y3pPPOAd+Qs94W
 +cWUST966nECggBJfdBe+jalzkBL49HK+Y4pCDzOayhkhCDqSJRqCk3pJHWcl0a/wK
 rx+SRDf0gbPaQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: florian.fainelli@broadcom.com
Cc: buildroot@buildroot.org
In-Reply-To: <20261028213744.511429-9-florian.fainelli@broadcom.com>
References: <20261028213744.511429-1-florian.fainelli@broadcom.com>
 <20261028213744.511429-9-florian.fainelli@broadcom.com>
Date: Sat, 26 Dec 2026 15:06:28 +0100
Message-ID: <179829398897.3112765.2228316726086760657@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfKl+mfGalm1+mhoI2DhNXm0sKv4PFNHdup6esdXjrHcRcNw36DTOnrFfwMPX5XJGGkrpY2MVcgymNFnWUWKPhaSQC/epOl7TIMoXJOfh8j/r0Wg0qAVP
 77TKbGzT45QgXiDYsypjWrO2WDv82yV/joBlg0F1IuWWqjTJ3o1ZGtluy0m1rSzpQS74Wd9k/rIpGAasGwyRfAVQ6hqYOEUIZpf9aZRI8qLSFNG31xopuu+i
 hc4gkK0mot6Afw8S/iQtHqAc0ulwTz/ghq6bPcevddaGh4JS7MZf8ogjy1wr1gJo
Subject: Re: [Buildroot] [PATCH v2 08/23] package: use <pkg>_SRCSUBDIR where
 <pkg>_SRCDIR used to include _SUBDIR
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

Hi Florian,

> +	if grep "^all:" $$($(2)_SRCSUBDIR)Makefile > /dev/null; then \

The Hare test joins SRCSUBDIR and Makefile without a slash. With an
empty SUBDIR the expansion already ends in a slash, but with SUBDIR =
src the test becomes srcMakefile. The make command below uses -C and
looks inside src. This also predates the rename. I used
$$($(2)_SRCSUBDIR)/Makefile instead. I tried that with hare-dbus. The
probe then used src/Makefile and still found the root path with no
subdirectory.

On 16/23 (package/{ffmpeg, libvpx}: use $(@D) instead of $(pkg_SRCDIR) when possible)

> +	(cd $(@D) && rm -rf config.cache && \

I compared the expanded configure recipes for FFmpeg 9.1 and libvpx
1.16.0. Both still remove config.cache from the package root. Neither
currently sets a subdirectory. I'd keep this conversion limited to
packages with that layout. I expanded the two recipes separately after a
dry run stopped at host-nasm. I didn't compile either codec package.

On 19/23 (packages: replace $(PKG)_DIR with @D where possible)

> +	$(INSTALL) -D -m 0755 $(@D)/php.ini-production \

I checked the install paths while rebasing. The ncftp and pciutils
commands expand under their own package trees. The PHP command also
copies php.ini-production with mode 0755. That mode predates this patch.
I'd leave any change to the mode for a separate fix.

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
