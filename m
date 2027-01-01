Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D5E3606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 23:25:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=HcN4bknb
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E3ECD60626;
	Fri,  1 Jan 2027 23:25:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OeoIAdqvKVYA; Fri,  1 Jan 2027 23:25:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 07F4E6063F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798845920;
	b=keQRfrTCK0w02M+fNZIvQ0UVjdlBGnJut4qk61Iv4Fm6CabE45z0/17aIKO/VQtkwfnY
	 FmuYvHDnjLdUVjeizvo5SkjU37rrSmchqh9SMSETRYegx3O+gkVhZd9XvC+1NO8UoSCrD
	 L3iquM7QEPrmUDd5epM51qr9Vt0BoyTsMXuIwra9//NOZP/CR37Nap5wlAbA55dFXgzt+
	 5l1xQVZf9dF+D83pv1N1v/6Z8dtkg6A19cm+hKWqiQ+DE66QYxwNeVFGWEDBRUQdERLFH
	 Gn+w4RhxPAcqTaVDEuOLYskk92uET2V0nS6UmGPPJUKVdC94Tv3QETePmEij6n2jeUw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798845920;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=whpXrnc5Yg5Jz70CcZW8if2gjZI/bdj9b1oKIZNfzok=;
	b=BZqn9Mw9cNKEnDAwIXF96IEWUxCO8pQ1Y0WbTXLQX/fGq3+7MlEYItCPw9Si3mTqHVeR
	 x2uqiImBWlQF7hCDbrk0hDlN4wv37ldg35k5+CJs2X8p2zdNPr0OAPt9R8nEkUlUxA9Wx
	 E1HKr7QedRE6uWDcCpWLbidsvqDArE538HpLYL7W6y5khfOSoiOBwC6oxKFJ/rXwIK7U5
	 njYKgNmEL/lkpxD1uBzWMvmpVTP/AlOK9h4uhf3VkqLFuNJ4foYWpEJqeXwrvIPEkjCYx
	 5K6D2oNk1Hszh78dkp10WGGQdw/jviZYZKHkSz4xI44C/5WHFkDrG6A6/rrtKu6deQg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798845920;
	bh=whpXrnc5Yg5Jz70CcZW8if2gjZI/bdj9b1oKIZNfzok=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=HcN4bknbzfw6o2SAcLXe72dyLtW34B/Rv7694q8SvQ6ffnlBAVtW54PWgiA38w25B
	 JYRdR9OlzCYFILhY4SyCDGt4h5EYUtayZsJ1SKrPbpjujLDKKKMqqMX/ILfFb7Ac87
	 U9o6oPvEPxYuDcEFeIOBCwkblSbGMESXnfOAIyXvfGO0riKms/o0RP+MoogezjoY6G
	 mRWhgI0kNoITOLfjRXDTZa+DIadQOegwoEwtzL6ssNip9WBfTm16vld4oCYWf5+dwn
	 0qrUUArS5nmtwF+Gc49QDJqqLScEbgQ8+729B1b5ZHVUoFmG7CQO1iULqTfTDY40WO
	 Qpaxy2LMNaAZg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 07F4E6063F;
	Fri,  1 Jan 2027 23:25:20 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id CBA55D7
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:25:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B0CEF6063F
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:25:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n0ZdYS7e23SD for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 23:25:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org A6BD760626
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A6BD760626
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:25:16 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id E2D591A03D6;
 Fri,  1 Jan 2027 23:25:14 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id B023D608D0;
 Fri,  1 Jan 2027 23:25:14 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 953D011550051; Sat, 02 Jan 2027 00:25:12 +0100 (CET)
Date: Sat, 2 Jan 2027 00:25:12 +0100
To: Thomas Perale <thomas.perale@mind.be>
Cc: buildroot@buildroot.org, Francois Perrad <francois.perrad.86@gmail.com>,
 =?utf-8?B?SsOpcsO0bWU=?= Pouiller <jezz@sysmic.org>, 
 Marcin Niestroj <m.niestroj@grinn-global.com>
Message-ID: <azg108zXBbPp6O6h@windsurf>
References: <20261106163355.833305-1-thomas.perale@mind.be>
 <20261106163355.833305-2-thomas.perale@mind.be>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261106163355.833305-2-thomas.perale@mind.be>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 2/3] package/strongswan: force libopenssl
 usage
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

On Fri, Nov 06, 2026 at 05:33:54PM +0100, Thomas Perale via buildroot wrote:
> Building the strongswan package with LibreSSL will result in the
> following error:
> 
> ```
> openssl_util.c: In function 'openssl_wrap_private_key':
> openssl_util.c:163:30: error: 'EVP_PKEY_ED448' undeclared (first use in this function); did you mean 'EVP_PKEY_DSA2'?
>   163 |                         case EVP_PKEY_ED448:
>       |                              ^~~~~~~~~~~~~~
>       |                              EVP_PKEY_DSA2
> ...
> ```
> 
> This can be reproduces with the following defconfig:
> 
> ```
> BR2_TOOLCHAIN_EXTERNAL=y
> BR2_TOOLCHAIN_EXTERNAL_BOOTLIN=y
> BR2_PACKAGE_LIBRESSL=y
> BR2_PACKAGE_STRONGSWAN=y
> BR2_PACKAGE_STRONGSWAN_OPENSSL=y
> ```
> 
> The OpenSSL option had been introduced in strongswan in 2013 [1]. Before
> the introduction of LibreSSL [2] in 2017.
> 
> In version 5.7.2 the upstream project added support for Ed25519/Ed448
> (part of buildroot commit [4]). LibreSSL doesn't support ED448.
> 
> This commit assume that the strongswan project doesn't support LibreSSL
> as it appears there isn't any conditional checks for LibreSSL in the
> codebase.
> 
> The oldest autobuild error goes back to 2022 [5].
> 
> [1] 89719fce71 strongswan: new package
> [2] be76f4dd20 libressl: new package
> [3] https://github.com/strongswan/strongswan/commit/cbf07ab5b0b644c7bf5f7177efabc841b230b551
> [4] da912a3d2a package/strongswan: bump to version 5.9.0
> [5] https://autobuild.buildroot.org/index.php?reason=strongswan%25&symbols[BR2_PACKAGE_LIBRESSL]=y
> 
> Fixes: https://autobuild.buildroot.org/results/f2f/f2f8dfc1ea5c598b04e9e4e9f2504c633d4edfbc
> Signed-off-by: Thomas Perale <thomas.perale@mind.be>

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
