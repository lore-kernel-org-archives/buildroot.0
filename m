Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B2E6606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 14:31:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=AciBOOJW
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 23CE140624;
	Fri, 25 Dec 2026 14:31:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8D8eq2insCFC; Fri, 25 Dec 2026 14:31:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 495C640698
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798209096;
	b=Dn5gq2pV/ddCBRRiWbkmJGAi2oyVCsM//SzpijX7hGJUnkQl7ZbI/5UUWy4Ol4OJfCNE
	 q9Yc+JbVmdwzVDzcU4saHj0XYG3PzmeNBIRA5vJiq3veB0mgU/V7u+Eff+pqyf3KPheb6
	 xkexnzeNxBPmvnlBkyvhF4X0nRZcfiV22+vel+uUNRdkvNFjgby+xlntBVE1lhM6qcKJI
	 MW1mHB0dTDBLJCnPdjXRW55PFagopJYj/R0bQg1ld72vwO2K3AH02vtEkQ24pncmmXfGP
	 ucNjVX+9LfBW06lsFsSZbfdUQgg0oen6O+IVk1lbkhrqzUZVjUvcNxL5TYMAkbnjuNA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798209096;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=PCGeuu/dnm6yJq8Uf18wk6Z5LK0KL/NGzrlrGHnq+gE=;
	b=h+xcjs+fPKkKOF8kTenzD5DrybhkCX3g8V3HwjF7UTt7dl4Hl6DU65rEYXL1Mz3yjDPL
	 hbgmWhJB+9P5UUZN94kEF4JWV+Z+bgHGWvK567puu2LNc1yGutMIRTJisaDfz4bkrtwa+
	 +ZNlJVPPGES5FtB2FSwKourTnVhzsCTj5PFgFZgxEsPnK96R5vy4QvhWMQJJs1pSygOoD
	 NybTAv7R5CMhYyUfhxJQtxC58zYRcKAMQdbxoyjskYTyLNxh1GzH3OwzP5/Ma2xRfay0Y
	 XWZbYs6M2eGwVisZx2Paw+mrScwEe/fVKKA4anpZSWkgO8tGMEGZy7vMsDjAfbs/2QQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798209096;
	bh=PCGeuu/dnm6yJq8Uf18wk6Z5LK0KL/NGzrlrGHnq+gE=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=AciBOOJWnIlbiDWfxlpsmP6sd0TFt4A7WAfhsb9B7cJay6o7x4COMkd7At82rUIER
	 IZ1i+bjARgkiS2CP4dxw+r6cr1kP8HS0SmTvkr1UlUvuS5EV67usnaTyaQ3mPRSVaE
	 +LsM2L/SX/S5gwIOuqd5MGMXyXiJOaxdHv8H4rcwDH9XL409Q3u38IF7AjYVpZWPSo
	 jhq6wukPRz28UK3IU2/W0Ft8K7guGOklA8x2V98XSdmjeK1SIT4NbMhwn3UmVEd0no
	 UdrMTmdiiH1gKYhkqZaHqFi5kUUZV6XZL7D9EbeWpxIuTQPnJ9ucEhV9u0LYNoDI85
	 2Y/+/Dx361MiQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 495C640698;
	Fri, 25 Dec 2026 14:31:36 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id C7765266
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:31:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id AC8D840079
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:31:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 34Q15gS64S_X for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 14:31:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 9C468400E0
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9C468400E0
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:31:33 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 7BFA5C0D634
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:31:30 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 70824602EC;
 Fri, 25 Dec 2026 14:31:31 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 70A3F11550051; Fri, 25 Dec 2026 15:31:30 +0100 (CET)
Date: Fri, 25 Dec 2026 15:31:29 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Message-ID: <ay5-PcVhka2mddoa@windsurf>
References: <20261221170538.2149831-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261221170538.2149831-1-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/vim: security bump to version
 9.2.1563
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

On Mon, Dec 21, 2026 at 06:05:38PM +0100, Giulio Benetti wrote:
> It fixes the following vulnerabilities:
> 
> - CVE-2026-154491 / GHSA-hrrc-wp6p-3mc7 (fixed in 9.2.1540)
> - CVE-2026-155334 / GHSA-2x85-p3fc-4wmv (fixed in 9.2.1541)
> - CVE-2026-155335 / GHSA-f3v7-jmv2-27hx (fixed in 9.2.1542)
> - CVE-2026-155336 / GHSA-p5j4-cw3q-3rm2 (fixed in 9.2.1543)
> - CVE-2026-155337 / GHSA-32ch-fj3c-5m5h (fixed in 9.2.1544)
> - CVE-2026-155333 / GHSA-vm8h-xq7x-9f6x (fixed in 9.2.1545)
> 
> See: https://github.com/vim/vim/security/advisories
> 
> Assisted-by: Claude Fable 5.2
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
