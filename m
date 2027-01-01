Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81999606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 18:22:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jcd2XkVg
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4F69F406FE;
	Fri,  1 Jan 2027 18:22:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SF4ibZuI3DN8; Fri,  1 Jan 2027 18:22:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 5CFE740708
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798827762;
	b=D8IFKGIFTOsdSxu9gOmPtDAuN7buqPeg6SBn54hdGJPbH/hOHMF7il71zBTmFMn8AOA8
	 /EDpyNe7SDMFXiPyywdSnWJRyyRAMOgtTKkQOnxgkvmYg5jvVVvdXC5Mmf1VXSFu6Yhou
	 dMjTWONOCTZ1BmakELaPVQtCepcox5bJqeN+K8ez+1e3I+epz+bBBudcamCM7TFL+v5Ns
	 S00cCssXnm0cDSQFE75qkI84nxcVj+V3+c3pApAEKN2Cs3JmeWB2Hrf8tkGmD0jt5rTeP
	 7rb5BpYP4Bzg0yTIu3pH7j9ECiEwIf1Y1XPvN3N812exqmHonEoMcu3y+d8gv4AiQ8w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798827762;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=V+X80E56iNBviu0CHEi4i+iXYPS3+FSrkeV8FGQvD/0=;
	b=BkPeFlFNhm5iuSUcp4nokmLO6oZLly4CSClhK+jqILDyQWkA0Ez8hS7K6KvKKs6od2oh
	 7xPpKb7XvJ6G7ZcTWG3QX1HSnocB+ZT9zp5Zbl2FR6k+8uMYgrj3MZXYMzMzYyquiH28w
	 sYnAOaKDb1QOhFCTk2fFe6jl2ZBg+pPVuSaTCLUD9MFx5PD0Pa/lsNGbtBN92PDN52Qm8
	 ee+f3PYAlGLCqzo4mapSI9phgpkBw1vsHSEiX0ukZLpV+B3UGTIPwQTx/rBBOuok14OZy
	 A2yz09zhVn0MjiPSlM5tEKM7dBPkp3h8ueRPzIYBRIakkTvzILeAkww73EmWqsZWaDg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798827762;
	bh=V+X80E56iNBviu0CHEi4i+iXYPS3+FSrkeV8FGQvD/0=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=jcd2XkVg+wQIoc/YlfWqCZjbwjLUxW3ondd7h3JnWwPlhkmTB5Y1s1NMBAo+d0O1z
	 ozV1x2ZGXolGSRD+uylwELJTOcM2gig+rfXOqTC/tmmg9c98N/YetBRslaNaoqmN/M
	 bS3LgVoGbndd2WcpqE2DDLmTZKBawhU74qFnY+BPg7p0jnFEkvCWzAPvzuwiBRhmKs
	 ucET+wK6tMR7XM9sb39Ua/2GZmqLvB7TYWxqbHamyUkMIHEibipPdYggk0F64MLq0+
	 nlZkktRKMGgwvtjJlDsLqNlnacaHl6gISeja5H4r1U7aTBM9iAksjtAAf+h76rL2Kp
	 QpPD9VcWvvKKg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5CFE740708;
	Fri,  1 Jan 2027 18:22:42 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 7A350960
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:22:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6C0BA80B3D
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:22:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QivTMLxpx7Do for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 18:22:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 8D4E280AD5
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8D4E280AD5
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:22:39 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 11D7F1A03C9;
 Fri,  1 Jan 2027 18:22:38 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id CAA49608D0;
 Fri,  1 Jan 2027 18:22:37 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 8F9CB11550051; Fri, 01 Jan 2027 19:22:36 +0100 (CET)
Date: Fri, 1 Jan 2027 19:22:35 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Gilles Talis <gilles.talis@gmail.com>
Message-ID: <azfu6Oz0XLuximxt@windsurf>
References: <20261222083950.198742-11-giulio.benetti@benettiengineering.com>
 <20261231151626.2497602-3-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261231151626.2497602-3-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2] package/httping: fix uClibc build with
 gettext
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

On Thu, Dec 31, 2026 at 04:16:24PM +0100, Giulio Benetti wrote:
> main.c defines _GNU_SOURCE only after including libintl.h, which pulls
> in <features.h>, so the define has no effect. uClibc declares
> strcasestr() only with _GNU_SOURCE, so with gettext enabled the build
> fails:
> 
>   main.c:2061:42: error: implicit declaration of function 'strcasestr'; did you mean 'strcasecmp'? [-Wimplicit-function-declaration]
> 
> glibc declares strcasestr() by default, so it is not affected.
> 
> Backport the upstream commit that defines _GNU_SOURCE first.
> 
> The wrong order came with the bump to ffb9201, which is in 2025.02.x.
> Before GCC 14 it was only a warning.
> 
> Fixes:
> https://autobuild.buildroot.org/results/1e4ddfbfc24e9e19aa89e698b7d344666569d3a2
> 
> Fixes: 605d17e56fe7 ("package/httping: bump to version ffb9201042813c58d020df41697f6445df96f438")
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
> Reviewed-by: Yegor Yefremov <yegorslists@googlemail.com>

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
