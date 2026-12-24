Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8CB9606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 16:48:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XO5RLSxD
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BD78040654;
	Thu, 24 Dec 2026 16:48:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LC8uNVWKyqvQ; Thu, 24 Dec 2026 16:48:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org DA2C040656
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798130906;
	b=RhpsKCvUsiEpYuwBGYFDLVBrHKBNL1KAsAi9cnE8FuR07eZGL1PnuOlaLQAqFEGfCTqL
	 jlL0qr0HWXajguSpdV0nKC7GH/lSO70zcDk2vSqjF7m2a4K+AM/HO+OSuqbyp7zn5kjnR
	 SmpuOCK04nwfvEQfEoOdt+rKfEiW9BpsFA/WFz8VmrC+0lvn4s8PwaDzi3e6WC/+UP5d5
	 i9AeHd1O7HNbKeVX1oKv+4mu/4ZIocJ7JwwWkQbO5F8/LgIY9XWwQUtEZIuxgqljkw1au
	 f8WtsZmqPWiExK2lOW2/eX+XJ6vR9CI0iyIwb1u1wKQ6ipW9035Kd/o6kQJfX1neFtw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798130906;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=3J+L5Wun4EB117eqE+mkeqVBR6vrXgJLI6WK/00DEs4=;
	b=C4kqwEAJI6zAdSBMaCyNXL76fDPTPVw5iRRw16YruQy3uCN0Ynbyw1K7awJPWJ48MyBO
	 +MLrNiyUZiYOtQ4SFWDYtX5tcHLQeEl+Pjh0tiusUdh/qq2PbPajejw557Y3TSZGUgrmY
	 A8qtm3pZCPQGdONKLEt5dJgFAVfYz5wMVg6/6neiv1VT0GMTzm/JroEppuEXhIUH2GC38
	 vA7MgxaSsZAZUldNMmyXgxgujUqJGsxsGPxdL9ti0bsiKtTKgclt/s/nDEjznZzvmdC67
	 bkUxb1ZBAGsSCiymoTJLMLxZnudCiIXImmSjZZVzPeyQgBL5j8Eb5by/sn/gaG4GGaQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798130905;
	bh=3J+L5Wun4EB117eqE+mkeqVBR6vrXgJLI6WK/00DEs4=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=XO5RLSxDRmws0pNzf8M/yeen4XpErK+4NSes13iL554KpTtDOLdahuzPIMSjh9S7H
	 +ru/9/80+m97YlycGPwlz7WSn2SFea5GhAPSAuxR8YsBAkrSvnPIdqhVKsHLZOqtvb
	 UkOsv4RZWNLneKXI8Q6rzXQbn/LvpBzxVADhG0VwW6H+re8SsnCPnp5YUtDX1rc1Ju
	 Zrv9gjpWiRrKtOBjR288qE5fSlrdUZVuhzaSlaEKrIDlcIrlBG62sdCde49divWSd2
	 +54dXLAEzzKQxIn+ZH3LgIcHW6cbl0zgACidxBaNmgUAIid4uY/HHGdAwDl1LPyorP
	 WyPiG7ReJN59g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DA2C040656;
	Thu, 24 Dec 2026 16:48:25 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C8A0F3C4
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 16:48:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BA874809A4
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 16:48:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dQTbwwatsiDQ for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 16:48:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D008A8099D
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D008A8099D
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 16:48:23 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 33E73C0D61E
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 16:48:20 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id C3F8D608A0;
 Thu, 24 Dec 2026 16:48:20 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 95FBF115500E9; Thu, 24 Dec 2026 17:48:15 +0100 (CET)
Date: Thu, 24 Dec 2026 17:48:14 +0100
To: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
Cc: buildroot@buildroot.org, 
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Message-ID: <ay1My_lPgQrv6s3q@windsurf>
References: <20260508075302.159793-1-chakrabortyshubham66@gmail.com>
 <20261223102632.2511391-1-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261223102632.2511391-1-chakrabortyshubham66@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2] package/ace: bump to version 8.0.5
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 03:56:31PM +0530, Shubham Chakraborty wrote:
> For change log, see:
> https://github.com/DOCGroup/ACE_TAO/blob/ACE%2BTAO-8_0_5/ACE/NEWS
> 
> Switched ACE_SITE to the upstream GitHub release URL derived from
> ACE_VERSION because the Vanderbilt URL redirects to HTTPS with an
> expired certificate and Buildroot mirrors returned 404 for 8.0.5.
> 
> Switched ACE_CPPFLAGS from -std=c++14 to -std=c++17 and raised
> BR2_TOOLCHAIN_GCC_AT_LEAST_4_9 to BR2_TOOLCHAIN_GCC_AT_LEAST_7:
> ACE 8.0.5 requires C++17 or newer (NEWS and
> include/makeinclude/platform_g++_common.GNU lines 75-87 list
> GCC 7 as the minimum version with c++17). Removed the old
> Vanderbilt md5 hash line from ace.hash; COPYING hash is unchanged.
> 
> Tested using:
>  utils/test-pkg -p ace
>  (Result: 6 builds, 5 skipped, 0 build failed)
> 
> Signed-off-by: Shubham Chakraborty <chakrabortyshubham66@gmail.com>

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
