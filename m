Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F5D9606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 18:33:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=bFikKnCT
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4343C60617;
	Sun, 27 Dec 2026 18:33:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HBKH2Kvx1juU; Sun, 27 Dec 2026 18:33:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 74BDC6060B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798396423;
	b=MDFENYQy+UtAMi3plZf5TB8XerHdlYbcExkkyWSPteEIa2LeoGUJuHr0H5g8ILXspJK0
	 KnwxFyh1eodMqhA04TChbTrhH6EAiB3v3l5bDaHpr9DLfNtQo44eUrENTp24SiS6tU81X
	 eUhQ5stLj0Ws6VeM88JXr18PtR2CmdCXqGrpgg25hHIc+TrwYQyseU3E4Wu1wkiq6Ng5A
	 N9PSo/V2eEOANkvX7a+XpRWrFmbZSgNpT1HNyIjKJMpr7mxpy1HmXR1sej9QWH691g2/Z
	 3GBeyT2PHfoLAhZzLGF9jGN4TfGv+KwF1skktuyJagim7N9ZqydBPuvYy2ApNo2dzEg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798396423;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=TxuCVQnenV31f0CQROse/vQZbtT/NA1NvQtACmkY3Q0=;
	b=ldMgrl4p90GUkHaFydsGbVjRevRK2HzGyKhToqeI8CP4tsSsJ/wO2VjOKogykKz1uW1F
	 jOyuyr+2r1xodGFC9z/bSAris1rfOoMXSBNM7qdS+q7uJ1Tla0hUb9IeOqyoaESxQdtYQ
	 Ey8bOFW7JD7/9Ohw6Tpu31qPfU+yrtDMQ8631mAINTiGC5fh73ZSw1+XONcSHDpMayNA3
	 +U7RoUOsNNQ8J65TEZbUJJig09koKkBuHMdfqeUOs8oVZP8OvH8FUCh38UQg0Os3HJ2+Y
	 ZRsu54kDDJBXC9bBX3Gzkn1GM+4GpoKuUMmP1/8QfpPhcdF+WZMXifaWOcB14zCNZgw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798396423;
	bh=TxuCVQnenV31f0CQROse/vQZbtT/NA1NvQtACmkY3Q0=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=bFikKnCTISXB0Xk9G/n4z5CYh9PawdbpviLAOcJyyodZ8oub2WvjqLqeG9rtWvbZl
	 FwHAAbmlrHI+NsOYcjfcL8bvEu7YbmGw7bU/QZRRv/f9Uk0BFJScvQhGGCshCPzobh
	 ZsDujXMH2U/9tCS3KCXKoU868t9V0cRuPetJR222ZyaO04OHQtXiZK2lQSFzVNt3D1
	 oxG0cU9V8w7rn0IeQ3yn+TLGZsn6G7B6UM/66PZgoCLFxyPeCgHpEtARp/n0PTGeH5
	 wk9kAWnFh16p6koOvT62xR73CwnfDBMO2MqxDUTVDWa9Z1ZsfxQ2IUOV3zvQu1AQgM
	 93Gyz3DsZWGiQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 74BDC6060B;
	Sun, 27 Dec 2026 18:33:43 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id B6FEB2A8
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 18:33:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A82476060B
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 18:33:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DM_A7FGAKbgP for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 18:33:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 90DE8605D6
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 90DE8605D6
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 18:33:40 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 4A332C12D45;
 Sun, 27 Dec 2026 18:33:37 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 693D0604C9;
 Sun, 27 Dec 2026 18:33:38 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 35A0E11550051; Sun, 27 Dec 2026 19:33:37 +0100 (CET)
Date: Sun, 27 Dec 2026 19:33:36 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Mike Frampton <mikeframpo@gmail.com>
Message-ID: <azFZ8sZCnezR_xnV@windsurf>
References: <20261209184728.16110-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261209184728.16110-1-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/2] package/qcom-db410c-firmware: switch to
 the Linaro backup site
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

On Wed, Dec 09, 2026 at 07:47:26PM +0100, Giulio Benetti wrote:
> releases.linaro.org has been shut down: every URL now redirects to
> https://www.linaro.org/contact/, so the download returns an HTML page
> and the hash check fails.
> 
> Linaro keeps a backup of the 96boards releases on
> artifacts.codelinaro.org, which is also what meta-qcom now uses [0].
> The r1034.2.1 archive there matches the existing hash.
> 
> Fixes:
> https://autobuild.buildroot.org/results/1f9/1f900dccdf508c6a5c0280da1ad8afe6253b2324
> 
> [0]: https://github.com/qualcomm-linux/meta-qcom/blob/master/dynamic-layers/arm-toolchain/recipes-bsp/firmware-boot/firmware-qcom-boot-dragonboard410c_1036.1.bb
> 
> Assisted-By: Claude Opus 5.5
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Both applied to master, thanks!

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
