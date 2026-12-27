Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 480CF606A31F
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 22:58:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=oht72efW
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1615A605B1;
	Sun, 27 Dec 2026 22:58:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wcPCyTD4YNZN; Sun, 27 Dec 2026 22:58:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 202C0605ED
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798412331;
	b=X6nlW5P3Uamscnhi697i7zdWBLKIKvnTI4u2SQyfzLPV5F9sOH/2PLpLLiTCGxUkhmtG
	 CmHUMSohT8LttXMF9jEcM53J08lTdQWJ1oKxMDKLvDsNg4VWFNPJi2/ZExHcH6iEla6hn
	 uAzhnOQWIx7q9WF5WJj1yhqbGX9Yb2352/orugOQ/hNDi91dDChf4oCsBG6LCmugu3ul3
	 BAeodEQX/HQyM7OsWiCNMFnVOXOVzv2txDVnOe4MxryU5l2PD9FitYqxl57SR7aa+WPIH
	 MIdWvLzl3lGyyiviJj8VVm1euOiXTMBcdHAtAEz07ZSps520sU8zmZxJyXrNkW9C/LA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798412331;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=uyX+uV7B/QvCg1DPGfswDkaLXgeKmfPfNRBkjmO1W/A=;
	b=Gp6lsK7p+kSravsCnmFkOswqxolVm28aDaGW0JGD9+l0h6QF/4t3hpRdXLIPvDVc1eFC
	 8nEdlxm7aG5XTm4r9E+lFZbGMCvQjXNAeHBkEhQpsAb1JMPRd6CmNcW3za3hEn4izE51Y
	 0smD4Y/q8okE7OyKnN8rOADfwRBES0mXSVY6Dvm3HsR74Aq4K7JdFzyJCD8d/SoSk8ivP
	 R1SmVmILfUsaX4+n6RZI4BNYU+QD6x2UydIyY3q6LFsSVFN8rq4i7Oo7KICQmKT5oZhUj
	 lGvl0gHcct6TyzSZcF0wNEAMGgKJnadH3pa/4VmEJPb5AT1qrWRYmbiwOa/DfB7DtWw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798412331;
	bh=uyX+uV7B/QvCg1DPGfswDkaLXgeKmfPfNRBkjmO1W/A=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=oht72efWbe8a6Hcg0YMpYmsbTm7Hrxu2a6wo376slOHpkGgiE01w/gESunUrHuis6
	 oM6ZYRO8Fc0ViMN+Je0HUdnoVtHy5x5uXfuhAODF7iOxpHTxuzRebyNW/UtPiWzRep
	 CH+MdJ/ugxzubQlaanSlxHFfMiApTXVBUZSpfGTZkneN1FTDDp4X2DBt2XU0eyd7QG
	 dKXjDERS27Z+2HDRxP0FwXcMKRic+OQbIcnNo3vGjjAYrKu37fbQA4Qt3/FQEr/Aes
	 fYLcRUD1kIlLZojvIs1CFpwldENSAdsj1+/noaGVkANcxBMayJ/UHoD+cKOYUe1uR+
	 8SPmT75WfviVw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 202C0605ED;
	Sun, 27 Dec 2026 22:58:51 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 54DEB43
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 22:58:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3B48340531
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 22:58:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Tb7Lt8dLR8lp for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 22:58:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 427034052F
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 427034052F
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 22:58:46 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 36527C12D4F
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 22:58:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 57980604C9;
 Sun, 27 Dec 2026 22:58:44 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 8F1B011550051; Sun, 27 Dec 2026 23:58:43 +0100 (CET)
Date: Sun, 27 Dec 2026 23:58:42 +0100
To: Darryl Newberry <darryln@bitheadtech.com>
Cc: "buildroot@buildroot.org" <buildroot@buildroot.org>
Message-ID: <azGYAmHP3gr2Xenb@windsurf>
References: <AHK_6fFknkWnG3Iz8WZKEwD9_rVgqsUOgjqu-wpOl5DtVm_vQCm5eS4SILy34w4HfScRe8KDAWio4n1XGnID82uMrtIrQeNPK1HPWE68Beo=@bitheadtech.com>
 <TV5v93tJCMkWFuWyn705bhWk7crBvzx_nfamsgBJ5NOB2dAHEFWHakr42UbVthz5n8IwvqFfjVt0m151cIIC3QGtG36zCFsO59sc-a0qw1o=@bitheadtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <TV5v93tJCMkWFuWyn705bhWk7crBvzx_nfamsgBJ5NOB2dAHEFWHakr42UbVthz5n8IwvqFfjVt0m151cIIC3QGtG36zCFsO59sc-a0qw1o=@bitheadtech.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2] package/am33x-cm3: fix gcc c23 keyword
 error, update TI git repo url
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

Hello,

On Sat, Sep 12, 2026 at 09:13:24PM +0000, Darryl Newberry via buildroot wrote:
> From: Darryl Newberry <darryln@bitheadtech.com>
> Date: Sat, 12 Sep 2026 02:15:23 -0400
> Subject: [PATCH v2] package/am33x-cm3: fix gcc c23 keyword error, update TI git repo url
> 
> gcc now defaults to c23, where bool values are keywords, which breaks on typedefs in headers. Add -std=gnu11 to restore earlier behavior and allow the typedefs. 
> 
> Update Config.in to show upstream url.
> 
> Tested build with beaglebone_defconfig. 
> 
> Signed-off-by: Darryl Newberry <darryln@bitheadtech.com>

Since the C23 issue was already fixed, I applied from your patch the
other bit, updating the Config.in URL.

Thanks for your contribution!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
