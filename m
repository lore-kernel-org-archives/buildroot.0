Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 636F6606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 09:25:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=AjpYOiDm
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3B10F80AEA;
	Mon, 28 Dec 2026 09:25:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Zysh0Mlu3zJ5; Mon, 28 Dec 2026 09:25:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 5BF1B80AED
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798449907;
	b=mRCPT6YKc+yjPD/OEjQMshwNE3n5xjDUM7ylkisuAono6vsjJvo2+D9Hb6DHtYN5Ibu0
	 6aWf8nUmy2gCw+k94WvLwfpdd0cMdl8iulKVOmlwimgqWXXWxxdb8Iql7JjIUO5TJKlXS
	 q2ZpKaVrj7nvQ7OK4QILjj09CferXGowAHruldlxrb630SQ9scY8EPo2oFOPVSvM9TuCR
	 EAHP8Zx6DDKBRhfg7BOzmcM7hcq4skO01tJipcBQlEFdwFhyWs4DhNy7qRz+1fi4hAyXx
	 eTMURST6Vkf3AJw1I0xHwKs2ss3D4MwJlUDUGVLcLP7TRfoTO2mmzr+KQiKI3gBJIyg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798449907;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=mL8wq+7ie1+iEgLvCuEZgtX4yDwM05Moz+LGO2Qq6zQ=;
	b=lkq8aR4cOVn4g1GBmbgGbiz3bOmuHuUCFQyR0uNPJkJzhc7x36b1v6bK/RcH9LzR4vJD
	 sK5vhZIme7k2DGG+5q2yOtCgHfcjSB6sNldupMydzBhjdinx1/ZABvRCTwEN4mtfnABjb
	 O+IVqEtRRhky28yEvgDb2bsC9eiWmT6jmx3LrVEBo/NAX+3zIeb0Gk5+ZK5oV+sUs7kSy
	 yh5S9ZN1+WRG2JKzIVh+kJv6qdHn2c/LH/ofbYuC0POBAHcENhE7gwe6A8U8oRbSh7GxF
	 LIAJSFqpG/+lwnqMYCINjk95FKJ4y64nBCwbwVg1fri6B5ts/W/aQlTfmeMpw0/HqdA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798449907;
	bh=mL8wq+7ie1+iEgLvCuEZgtX4yDwM05Moz+LGO2Qq6zQ=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=AjpYOiDmtpY3JUZDd1wqR8h2KFvVdG1EJNfPXjlLaUUK0g5eL53StYcy7vDZkK0Jy
	 wzWrbNIyUY26kggHiLj67pDyhtFi7rH4X4u1vlQWVJogKj7NX1kcWNtGRm/dauX/PO
	 09nFSy2vd8f/tMRG1uDwdZP21UyEk2A8WWxHNHj9+l1MWc3vNXruz2lvoCvtQaXusl
	 /O/GtNo7ZQxSkydsNRqPxziH9EL6tvyDv0TIklEBH8LS0AsOn+oNjhLjqtsNTan9AN
	 nQFnxdMWPWffZHxwfMKSCXfs8dBpAk+cUx/zQYq87LLR+GrKBRs+lx/KxDAvdH5S76
	 42mKmh5/9TasQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5BF1B80AED;
	Mon, 28 Dec 2026 09:25:07 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9B32C1A6
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:25:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 80D5F400D6
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:25:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2ROrckxw0p9o for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 09:25:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 9D9064008D
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9D9064008D
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:25:04 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 134251A1C76;
 Mon, 28 Dec 2026 09:25:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 888DB60776;
 Mon, 28 Dec 2026 09:25:02 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id C68461155006C; Mon, 28 Dec 2026 10:25:00 +0100 (CET)
Date: Mon, 28 Dec 2026 10:24:59 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Message-ID: <azIqrl6-BG4sSi1y@windsurf>
References: <20261225153608.1475408-1-giulio.benetti@benettiengineering.com>
 <20261225153608.1475408-4-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261225153608.1475408-4-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 04/10] package/dbus: check that C11 atomic
 operations link
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 25, 2026 at 04:35:58PM +0100, Giulio Benetti wrote:
> diff --git a/package/dbus/0001-meson-check-that-C11-atomic-operations-link.patch b/package/dbus/0001-meson-check-that-C11-atomic-operations-link.patch
> new file mode 100644
> index 0000000000..7c4f673f3c
> --- /dev/null
> +++ b/package/dbus/0001-meson-check-that-C11-atomic-operations-link.patch
> @@ -0,0 +1,41 @@
> +From: Giulio Benetti <giulio.benetti@benettiengineering.com>
> +Subject: [PATCH] meson: check that C11 atomic operations link
> +
> +On SPARC v8 the compiler provides stdatomic.h, but atomic_fetch_add()
> +needs a call to __atomic_fetch_add_4 from libatomic. Check that the
> +operation links before enabling C11 atomics so that the existing
> +fallbacks are used if necessary.
> +
> +Fixes: 88b57499846a ("sysdeps: Use C11 stdatomic.h where possible")
> +
> +Upstream: https://gitlab.freedesktop.org/dbus/dbus/-/merge_requests/620

Upstream's feedback is correct, this is not the right approach. You
should instead link with -latomic when it's available.

Thanks!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
