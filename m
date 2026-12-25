Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62B56606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 22:13:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Iubu6rFP
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 358F340680;
	Fri, 25 Dec 2026 22:13:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id O5a0FocsUyVb; Fri, 25 Dec 2026 22:13:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 6D41B40647
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798236815;
	b=ILQfyXACfxM8+Phw9kbHs9ynrtYM/qpwdoROTdwbXGb/XEo3TyUihmn7FjQWnovAtCdx
	 0YgTJwjGNt/A/Xu9aFN14dDbD2tSECI9DpUBJbk1IV4m8MXaBvDT/7ozDup/qLkS/uyDZ
	 nZGmeEsrzL35dRmg145dAlQLtdXIwLw7Fys5vvsum3jggoMR8EOyp66A+n7ktI4FF3CN7
	 rYZ4vRDh9WIWcjJiAS9yB8Z93CL2wWKCSaEqGo5ow7J6IB/UF0vYtbMu//wnrkbgtJMLh
	 Xf1xia/bAZiPb2Jh9rvhR4mRQ/ZT7cQ5AqzBWQu+cOVEFDMfsZMj+mUJ7SMFzz35WNQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798236815;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=HRKww8GEpdav3uRSbr9M9GJHbqO/vCCgVshz1ZI40QQ=;
	b=PgAzCGpDaR+3birOPy9Odw/G7ZV/hyqzmIoiiZtDXl00dAskDH747HoxZclnGb9JVnXg
	 trO85QPyIS8z5BeS7FuAURCvjm5z2NRoJHCFS+G0JMpFIE5l7r9AR00kdNQHLAVKdWVRY
	 5rSmOaerbAKqpXqK+TvAegnYuwMgTPB4aZrKD/ZHoUk0mRlRAjjLWbt9y0TKORRM4NVMD
	 YyXeKTNBDzg+bRtsJUBgao236gDGy0nPLNY+EpNWO9XeDufX4mvhIr9EC05pSJ6WSlo3T
	 7MIbYpxreZZtljrIlNr34vYWQVcgfVSnW23i+QDMH6U/QeHVN8B4J+WH3RCbEhk3lxA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798236815;
	bh=HRKww8GEpdav3uRSbr9M9GJHbqO/vCCgVshz1ZI40QQ=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Iubu6rFPUbT2Mx/ZTpN4iIQWbP+2NwzuX9pfbxqCcg/YkLRR/0Z4A6+MeSBdfKyir
	 jTK0J7/i2dy0CBroqVAriCepy62r2wbUajsc1LlqBg/qwcB3M4cJTlZKZsz/6IJlST
	 pBrx9FYuMxQRac++VBoJ5Xrsth3V9RnYGmlZb6RiJKocPYUaiS1IPV8ZPSwOYSypQ2
	 u3vwKyLu1OtNU2boQBGTZZnzcb61UH7wpnXovmMJDUVXqGibf+AO8fUzxgTSeSUByp
	 jAf23CK3i4eKHaFhlNAqY4Akv7vE6+q4m/RZcKByog9KqEZaQWj5RsQss61orKRPIA
	 mYT2X6Pkl7QBg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6D41B40647;
	Fri, 25 Dec 2026 22:13:35 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1FA526C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:13:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1148840647
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:13:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 96eo9T35cPrq for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 22:13:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 274B240644
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 274B240644
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:13:32 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 368D91A1C17;
 Fri, 25 Dec 2026 22:13:31 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 053F3602EC;
 Fri, 25 Dec 2026 22:13:31 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id B5C8F11550051; Fri, 25 Dec 2026 23:13:29 +0100 (CET)
Date: Fri, 25 Dec 2026 23:13:28 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org, Edgar Bonet <bonet@grenoble.cnrs.fr>, 
 Ludovic Desroches <ludovic.desroches@microchip.com>,
 Simon Dawson <spdawson@gmail.com>
Message-ID: <ay7qhfTA98rc3P0B@windsurf>
References: <20261111154553.673632-1-angelo.compagnucci@gmail.com>
 <20261111183756.2235235-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261111183756.2235235-1-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v3 1/7] boot/at91bootstrap3: bump 3.x series
 to 3.10.4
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 11, 2026 at 07:37:50PM +0100, Angelo Compagnucci wrote:
> The patch fixing the build with GCC 15 is not upstream in 3.10.4 yet
> and applies as is: copy it to the v3.10.4 directory. The v3.10.3 copy
> stays, used by the defconfigs that fetch v3.10.3 from git
> (acmesystems_acqua_a5_* and at91sam9x5ek_*).
> 
> Release notes:
> https://github.com/linux4sam/at91bootstrap/releases/tag/v3.10.4
> 
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
> Tested-by: Edgar Bonet <bonet@grenoble.cnrs.fr>
> Acked-by: Edgar Bonet <bonet@grenoble.cnrs.fr>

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
