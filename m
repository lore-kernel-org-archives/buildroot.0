Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC020606A697
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 16:58:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Sv25kQim
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 782FD4029F;
	Tue, 29 Dec 2026 16:58:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4jzEmE28q0ww; Tue, 29 Dec 2026 16:58:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 8A983402B7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798563498;
	b=UesYim72oIS9+RC2ezzkr912HTrZLWostcuvzUQz1QASNbzH/R1eswNFpbHdzkzTI8Fd
	 ndkLCleE2x2CyCUzWnyveQcSTieIK77UHnVlrfLJaGabvIbI9HKpbFjcGMxOROEd4nHaI
	 W8/yCQYvgGSADR3xb9UFTonuh8z/Pt+qZefKOO7udDlYnCCfcgUmUWas23sSfuu/+ogJd
	 Cog1veEIGmF1bW7vQ+1dKbnjXD5Abr1+Z8E3l05gdKY/CNTLNXplFAJ2t1kQvIuXhBvfJ
	 QMN9jt4RFCzsgftEPgsq4ngcEnkySxVpUy9gHkbk/e26MrwLgJvCXHKdxFZchHG9fJQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798563498;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=/oy3uUv6Qcn/nPH7jfqmFWKtMa1YL3NbBa5YP8cxQps=;
	b=Ky+RJOCPfUUX8clXVkUi9k7h/sANUhnQ18daKSrFDqs6lIk0svXs63dRoLO07t7UZ8Dx
	 vEjXMxouwQO47TJURkwoIlFr1M7q/QCVQRkw2zcB/RBCEjG1J9rUExx7XkWfjfwKITN2U
	 cyJNSKrVTRevFHdqaIBbe9qM5BuaN/h+7v2cU9j9a8XGg/GrnggkUITHcQBsE1Qmv5cWu
	 fZj95fAegDJibLlO6N9OQ90bRsuuKoqzD2aq0IRT3+X0+6rv6282naRfVKgANFvGFaMKs
	 crQpI+34V9DOaAHBsFS2NNmCgRKWKv8xosFQcVTWVCcM0FMbBdyXyCT2CyYzP6R7WzQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798563498;
	bh=/oy3uUv6Qcn/nPH7jfqmFWKtMa1YL3NbBa5YP8cxQps=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Sv25kQimj9+1W1uEUV+hjzs0p++yohdc+xbvOKSjkbqLr7ugCSNtgVTNRD1fuloKx
	 VxAKB5X6Zb5NQU4lW6yEfZ//sjEVQdNOqNL3iJekhX6zhAdvTbinJYsrZazgkNyg+Q
	 pCqOnYnDouhTmz93OqJI/78bxAqGVgOeFhVBUHd+UGqd9qnu+/pviIYpTY4v2sqQh1
	 JWJmtNdUmeYyz80ghLCQUXL8p8UU8pHX5uEPlO/3DlJsSO8P+8yQoryGKntQ5Yulrr
	 La6xCAY8meskGynEdnwpMvkEFTD3fC3e6hD4YYxNaxKN4Z2y7FRVxiK8li8oLptobC
	 zRJxp1GukrMXQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8A983402B7;
	Tue, 29 Dec 2026 16:58:18 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id F39F143
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 16:58:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E3E21402B7
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 16:58:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K1zngWPci2la for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 16:58:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D9C264029F
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D9C264029F
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 16:58:16 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id B13B24E41A58
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 16:58:14 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 7A5E560772;
 Tue, 29 Dec 2026 16:58:14 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 9E1EB11550051; Tue, 29 Dec 2026 17:58:13 +0100 (CET)
Date: Tue, 29 Dec 2026 17:58:12 +0100
To: Rhidian De Wit <rhidian.dewit@openpixelsystems.org>
Cc: buildroot@buildroot.org
Message-ID: <azPmRpKj1nGp_TKJ@windsurf>
References: <20260901071121.834356-1-rhidian.dewit@openpixelsystems.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20260901071121.834356-1-rhidian.dewit@openpixelsystems.org>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] Avoid segfault on x86-64 with invalid EFI
 boot entries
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

On Tue, Sep 01, 2026 at 09:11:20AM +0200, Rhidian De Wit wrote:

> diff --git a/package/rauc/0001-Check-if-bootcurrent-is-valid-before-using-it.patch b/package/rauc/0001-Check-if-bootcurrent-is-valid-before-using-it.patch
> new file mode 100644
> index 0000000000..a70ab29fa0
> --- /dev/null
> +++ b/package/rauc/0001-Check-if-bootcurrent-is-valid-before-using-it.patch
> @@ -0,0 +1,41 @@
> +From 48a0c8b2e647fe34cc53a4b55a43d4106fe45735 Mon Sep 17 00:00:00 2001
> +From: Rhidian De Wit <rhidian.dewit@openpixelsystems.org>
> +Date: Mon, 24 Aug 2026 10:04:24 +0200
> +Subject: [PATCH] Check if bootcurrent is valid before using it
> +
> +Upstream: https://github.com/rauc/rauc/pull/2029

My understanding is that your PR has been replaced by
https://github.com/rauc/rauc/pull/2102, which was merged. It consists
of 5 commits. I tried cherry-picking the first one on top of the RAUC
version we currently have in Buildroot, but encountered conflicts.

If you're interested in getting this merged in Buildroot, could you
provide a backport of https://github.com/rauc/rauc/pull/2102 on top of
the current version of RAUC in Buildroot?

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
