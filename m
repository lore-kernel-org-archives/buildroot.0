Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68DC0606A690
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 16:56:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=JJRtzR5f
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DEF17404C9;
	Tue, 29 Dec 2026 16:56:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WQzaObXHH8NS; Tue, 29 Dec 2026 16:56:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 3076B4046D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798563386;
	b=ZRHFL54bMrtd/G73XbEpYp45fEHXj3te/Q6eF7+xNxDNxNJbPeyqDHHDK9/5FDZkR3nO
	 gimKrvYShol7j7eMno2xkoUiu+swVCmtQCnwsQr5nCLHiieqviJAe+m/amcqqTQFtwOZn
	 xTLv9iiScPJehHAfBWeduVLsxHkmiok7Obe5bUbZ+Rq7p+ccC05Sb0Mp/Fc3aP4f+vL9k
	 Togd7YdlYCFi6Q/99y57IidRa0/WKLcAAbXd54PmWeta3y8p9fsYgEjvi12AtgxunXAd1
	 b9SaIVQx0KfF5WhPDRrcz096YbZyCymfnn/PSnd/fBHb4smu6QGIAQ8b4QNMu1cd/aw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798563386;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=LtaAdY6IsqTe5r9wnspu0RqsDbcE0UH223diK92+erk=;
	b=EZoZVVXCDUbjT6+md6Vze/JZvuIp1pXx40Zdoz7Y5yDcd5/b44bVOS4Pq6qci4TbtbDi
	 6LVXMpywdwSiHtv8cu3JWf0Pp7VSJXdyjpx1T438UBNMRiN0jjStWxx6fsFRFSMr/6o7t
	 EdxbwC6/q4aiUjlqBtweyrVDw8ylvbiJXfHmOkf4y1dUEAjHN7ZB5ho8CUo8j0nKJHwO4
	 7oLssyu9Gdn2UY5TDjcH2hRsR6YX6TuESPrhvWVYhkV3T9EKwrrYAxNJHakB/fDJdm9t+
	 spp89OwJVfhi8hxjLptqh8ZAxeBRtsqcG3feLWW+fNusTZP5gr49CuyLxj4o5zwwiQw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798563386;
	bh=LtaAdY6IsqTe5r9wnspu0RqsDbcE0UH223diK92+erk=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=JJRtzR5fEucZZrRWH6jKhQVla90IfQFIn5LanT88y1B6kLSJIf3tRO+jHKBJG9krZ
	 fZj/kC9CLfAOisFolwisRRQUx2fUmpJCqtoqz6N+aqfUmXuJd3mRMOBnyY+Kpcutbr
	 Pw0WOOx/rVQliDWGa8sSkgEPsZtzUHO/hthxqLQ1pa0vwnpJbJx9V0mz6cakQEyK5/
	 prylOUvmEnNphb2RQK0PcsI2NguEc2hS+pQCtmQqLUuvirGmENPEYfdPGEK0KJ/SKE
	 /uY01o4Sjd4by7TTS2X2oNakoshkhcF8XGWZRhK6yLtu2xtRM0pgkL5r7Sb8GyMWlj
	 +iiz7myadVQ2Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3076B4046D;
	Tue, 29 Dec 2026 16:56:26 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2D1C31A6
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 16:56:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1E75F80DA7
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 16:56:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id X9oePcUnjhn6 for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 16:56:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 4035F80D89
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4035F80D89
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 16:56:23 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 1B0CC1A1C9E;
 Tue, 29 Dec 2026 16:56:22 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id E31BA60772;
 Tue, 29 Dec 2026 16:56:21 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 2762111550051; Tue, 29 Dec 2026 17:56:16 +0100 (CET)
Date: Tue, 29 Dec 2026 17:56:16 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Message-ID: <azPmLPuV1Efst8GB@windsurf>
References: <6a4cf38cedcfdcce654ac19581917a11a8a31ca2.1798024579.git.giulio.benetti@benettiengineering.com>
 <5028ff9d5f2de16c1c8e8fa2f94e8ec876b501b7.1798024579.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <5028ff9d5f2de16c1c8e8fa2f94e8ec876b501b7.1798024579.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2 3/9] package/sane-backends: fix gphoto2
 build with C23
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 12:17:48PM +0100, Giulio Benetti wrote:
> If libgphoto2 has been built before sane-backends, its backend is built
> too and fails with a C library that provides the const-preserving
> strchr() of C23:
> 
> gphoto2.c:589:60: error: assignment of read-only location '*(const char *)strchr((const char *)*(folder_list + (sizetype)((long unsigned int)n * 8)), 32)'
> 
> Backport upstream patch to fix this.
> 
> Fixes:
> https://autobuild.buildroot.org/results/448/448abaa1c12a6d68f3fe190ea87128ab64945b70/
> 
> Fixes: 227378b5930b ("package/{glibc, localedef}: bump version to 2.43-10-gc3ceb93dc4")
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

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
