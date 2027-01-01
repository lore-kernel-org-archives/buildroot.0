Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9794606CA5F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 18:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=nLv134fE
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 923E780C43;
	Fri,  1 Jan 2027 18:20:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id npAC26z2vm-b; Fri,  1 Jan 2027 18:20:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org BCC6D80C17
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798827607;
	b=sUQ6hSZ9NE5sCKrMrZDHXqXcTxCDENv14E5NWEMZms8OxdFjaAOKLEZS19W3TKqbieMw
	 SitY8pMJauBsA5X+8AioPLAM9G4chU+nLVvTRW1hD08f9aMATYT26ZQbWFjgT8LSX4Ebv
	 yf+n7LWBa5w07Uqnw5EC3WapbwLsRaR+k/h3E22XinpZvPX99hGvuyPIazu3C48WDK/T2
	 FjsMiboJKV2/P95S0HOWlIpie0/yhIt0gGxzkw6Z/v9wImVcrG4+re/4725MVkwthRMU6
	 yOQnonUfMf/BSrlQBNdBvKDdKTQ8mKd9hVGuOU1Vllv/jQVnYVOfoYlwtJtiwYlGMFA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798827607;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Ae/tCFhKtUhYETbtmtDMJ32FQDc65QkdNyX5STq96mI=;
	b=sROUX/0YRe5NXLjNTahTFlgx3Lo2Md9DnK8LCidy62IQDuJLrLZ4of+tJbVTQlIeVV9P
	 p9MA+D+/F/twcngAjQkdUuVbBt8zMWcv+7TA2/QJA8HR9b0EPhErTfIyqVwZumfzMxp7R
	 TJ3NWOc9lQDFwMJid/xZh/dkk3gK28uH8BzaZYjODB5/gx75gU8NIwVV5NkdT0QbYVgrB
	 1suHAfsd7wMmbOD5kgTpcjRVfaoS2fzsyg2Lr1TTdDr+zmlFzYLmbGdlIHOGwG2BLAQCx
	 lRak3FiGFgstYtXTbuaBwpj8rRTFuQjsQVnAvEzn7TMV3ryD+//qTmTjdJdGgPLOeRA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798827607;
	bh=Ae/tCFhKtUhYETbtmtDMJ32FQDc65QkdNyX5STq96mI=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=nLv134fEatcuL2FCeAicmv5N7fffgAnbAU7gKlSReWer+WOx2QYjg2bCpHszdOO5R
	 ztF2jBglWs3j+lxOuC0XfJgjgN6LaaRoa/yyU3jpySmOZalzkLfPJDPV681JILRY6j
	 DJTUaC03J/YkCPU93UIk9V+C0WCWPHK8Sl/Gzr06rajaKK+3mGUc2PPVu+Ob7qHSFU
	 msA/i39qfIoRsJDRsm21+fN4REi8O+YXVzLF589REFCzinY0UFZhcoN0sOF66PKc4b
	 45QuYk29iaaGQZNt4uQdql5BNGMeKck859R3dWySkpN3arbGxiNNpoB5C9SR+06jZS
	 7i39pnouXy7ZQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BCC6D80C17;
	Fri,  1 Jan 2027 18:20:07 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9AC6A960
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:20:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8B2DE406E1
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:20:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WvPPrEKUCIF3 for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 18:20:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 91EBE406C9
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 91EBE406C9
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:20:05 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 3C8EBC63445
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:20:02 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id F407C608D0;
 Fri,  1 Jan 2027 18:20:02 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id DDDF811550051; Fri, 01 Jan 2027 19:20:01 +0100 (CET)
Date: Fri, 1 Jan 2027 19:20:01 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Message-ID: <azfuTdKbvg_6UOG8@windsurf>
References: <20261222083950.198742-10-giulio.benetti@benettiengineering.com>
 <20261231151626.2497602-2-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261231151626.2497602-2-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2] package/pkcs11-helper: fix build with
 LibreSSL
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 31, 2026 at 04:16:23PM +0100, Giulio Benetti wrote:
> With LibreSSL, pkcs11-helper uses the OpenSSL >= 1.1 prototype for its
> ex_data duplication callback, but LibreSSL still declares CRYPTO_EX_dup
> like OpenSSL < 1.1 did, with a non-const 'from'. GCC >= 14 rejects this:
> 
>   pkcs11h-openssl.c:1112:17: error: passing argument 4 of 'RSA_get_ex_new_index' from incompatible pointer type [-Wincompatible-pointer-types]
> 
> Backport the upstream commit that uses the old prototype for LibreSSL.
> 
> The wrong prototype is there since the package was added, but it was
> only a warning before GCC 14. 2025.02.x supports GCC 14, so it is
> affected as well.
> 
> Fixes:
> https://autobuild.buildroot.org/results/4927901ba61cf219fb0004ee3e4735ba15d0dbaf
> 
> Fixes: dee4fbdf5a77 ("package/pkcs11-helper: new package")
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
