Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42287606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 10:34:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZvtEeGgt
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2049C40540;
	Mon, 28 Dec 2026 10:34:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Qcyq0eFY004P; Mon, 28 Dec 2026 10:34:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 5064240573
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798454052;
	b=eqKuSex0TX3EImjRBKOPHEGI2jdz2DWxdd6NwA1ShBGm47XsKYCtVZ+fKnyo11MQID9Z
	 KNiEzUVUsN58jWSpcSyoafrToDsGXRXvZuPbZarYM6emgGgIPAMChHUI4sr2zvZNzu1P/
	 HB0G6Kk379W5p/Gzaul9XY+WvZQppMLW/fZhWWfG7HXm/GvVPwe3hNyZ1MxRg8ec5ttCo
	 /HZszmqrzAu2/8MV5yUIYKEIz7lY1huNj5Y5YE7o8NxNg3gPoMD6fspm1Yd/qiSuqB2IK
	 ovOL/fW571OQcLD8+TrCYA5YhWcA+uIXNWX+E52CN+VmGzm7TdW0RvB9WGDPyW+vR8A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798454052;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=K/Fbs3e0xja4IydAdVaLsGX5c/jP24x0Ly9tTXDVK4A=;
	b=FbhJJTpt7M81WPbkmM8uWGs0j958FJt1OCB0uYoij+MorH9vQokc0SHXlWAyV3tV94dL
	 e1aSx5N5dP6ymciMr8+teespo0mCF01ybOOvRMqz+WjU0fX9bKVOK66qjtk+zFGO+Y24W
	 OxvtFWTYDdceDbuuxseWyWJlANTh5Qli0XUSOGDqkZhuPRafwRsq6oKjpKbBVyZuIcN/x
	 6pa16SczEJliBZ3HvMdk/4XhXMJ+20p6G2Dg3i4+gA2wQylWlbKqyZWjJuiJm0DybL6Yw
	 UOLnbVvmsbejvMoLXt9NO1P140VteEF3PwAn9V4OBBr+NRbJGGs0DgeRiYYKbhqJegg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798454052;
	bh=K/Fbs3e0xja4IydAdVaLsGX5c/jP24x0Ly9tTXDVK4A=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=ZvtEeGgtgBNom60NrrDH/jUbGXV3y8Op/UJ6zZvopfuGM2pkl03ekaoIylBFXHqw1
	 FDHoFwXUSzoP6obT80QKm/dWpcvL3NG/5kKURDm0AvS+Eg9cvtIMmjzG42HIpKCgUl
	 2NIbpWkV2+ewpHtiW9tNJ76Nkdhry0SM29x8yiQuOsxXy43q0+8gWiUwdP64kTtumC
	 GvTgoL9iExNOPUTaOJnbiyHkIuUmwsLI7HX2JpV4L3ddUATPq+rHNiWrX8pQM25Zvh
	 c76/GXlmEp1991mpu9n9LuTWBVqfW8a+dGP4RZ8VGkD7DxJD9kAqX93z2R49WHWSa8
	 0ot6mN2YfTQqQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5064240573;
	Mon, 28 Dec 2026 10:34:12 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5684FD1
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 10:34:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3C79080ABB
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 10:34:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7YAkTy_4J9SL for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 10:34:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 65B3380A9B
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 65B3380A9B
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 10:34:10 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 4BC70C12D48;
 Mon, 28 Dec 2026 10:34:07 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 7C67A60776;
 Mon, 28 Dec 2026 10:34:08 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id C169A11550051; Mon, 28 Dec 2026 11:34:06 +0100 (CET)
Date: Mon, 28 Dec 2026 11:34:04 +0100
To: Flaviu Nistor <flaviu.nistor@gmail.com>
Message-ID: <azI7Gdu_IH-EV2tl@windsurf>
References: <20261209135027.40315-1-flaviu.nistor@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261209135027.40315-1-flaviu.nistor@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/python-cramjam: bump to version
 2.15.0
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
Cc: James Hilliard <james.hilliard1@gmail.com>, buildroot@buildroot.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 03:50:27PM +0200, Flaviu Nistor wrote:
> Signed-off-by: Flaviu Nistor <flaviu.nistor@gmail.com>

Applied to master, thanks!

Best regards,

Thomas Petazzoni
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
