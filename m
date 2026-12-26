Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B163606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 21:50:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=IstK2pnr
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3EC73605F9;
	Sat, 26 Dec 2026 21:50:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bKqjnE_LYPas; Sat, 26 Dec 2026 21:50:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 40C39605FF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798321846;
	b=c9MeC41IJtyz2QYXxppvHoHp0CR0OY9avjp35iVn6QIqZkSOTmQo580rGGN4IMG233/H
	 WvvykSPYb7mGL6dZc+QKP3qqmpUh6MYHEsqEEnkXN3rgPSzYCgpB2gJgVhDFB9NHnCfsx
	 2voHJVzfGzbdyeDBVGxB4pyV+uGBawrMVZWMcB8yByMrpzQ0KJyyWRnZObnuBsc1k61vE
	 9yLF8ItRe6Wk9JOeO/NpGBMUktoY73cXimdmwJtg81bKlhhnq6xHYo6t6qwvtZj9wrRgo
	 T27HQMQR5AeikK+Io8tateLP4AXoVJAUKXkBlyBSThRynh8j9VUeTHHhiugtCAYniDg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798321846;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=sJbGKk6AraVCHRyJ3wli6tNNpNgT8NOygNub5P+eoj8=;
	b=oB3G4GQF0QSmrBUPx4jInxTp5MesQmcjgVunBNxmzMZHnQICXgBxPSjS05pAes7haLbi
	 BcuFKSsRkxIH4Xqhnh2Coa6Gf0V6M4QUE+AjOxfgIqfoB3Q8fYah05ugT9KArY4wwpt0t
	 lnr0mspbZY+3MJCYxyhkWK7eBXe1Pivyak7+8inE4CExbLzQi65CPxkGc2hIoZpKw5WK5
	 FSkRA5xI9VQlfnpudrF5PIaITPlbh4b8FsrXZJG1sk2CNug2Q+aJeHvkkxEb9fi3hoXKG
	 BflFWzS1OL66xhP7XQmSsAlNu87VsJfba4LM6K2Q6i80MEmOvm9j7Lcg0Tg9Dfwx2iQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798321846;
	bh=sJbGKk6AraVCHRyJ3wli6tNNpNgT8NOygNub5P+eoj8=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=IstK2pnrVVPA2Q77n+4QqgMRrM0JHkuxN/yiZc8c4TS4PWFdU4kxsSzhAfPJtNaf5
	 oDkILrqy27/Xt/dV/Z/u2i+jDHl9rtfI+LBic1hO8HabNsYw2LYAO6cLx1RAUZeOI2
	 Otz5e1H6sbls8ZxzAB+ZnfXd1Cv5u0SRG4EjkDDQXtDjhV7jcANYOaFrr+fbmpKeaS
	 fF1cSIVMEI4uEZ4q7PjFXV4HS543SruDiuMucVXzMqGSnqbOBcIi/DBEUsczog3Vl7
	 8ZKaB5YYOBHlyIFLQ61MsahDRO6ssw1nDgvmZ7Jm7a74K/nMhwLO+8krkR8Fizw0DD
	 jnLKW74yOOSRw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 40C39605FF;
	Sat, 26 Dec 2026 21:50:46 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 983BA43
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:50:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9538C80C6A
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:50:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Z0ePvZriT_6z for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 21:50:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B521F80C50
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B521F80C50
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:50:43 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 9D096C072AF;
 Sat, 26 Dec 2026 21:50:40 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 93C21608A6;
 Sat, 26 Dec 2026 21:50:41 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id A57EE11550051; Sat, 26 Dec 2026 22:50:40 +0100 (CET)
Date: Sat, 26 Dec 2026 22:50:39 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, 
 =?utf-8?Q?No=C3=A9?= Rubinstein <noe.rubinstein@gmail.com>
Message-ID: <azA2rGZNAHOB8Vn3@windsurf>
References: <20261116100519.2527325-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261116100519.2527325-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/trousers: needs DES support in
 libopenssl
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

On Mon, Nov 16, 2026 at 11:05:19AM +0100, Yegor Yefremov wrote:
> trousers uses the DES ciphers of OpenSSL in its symmetric encryption
> code, so the build fails when libopenssl is built without DES:
> 
>   crypto/openssl/symmetric.c:172:64: error: implicit declaration of function 'EVP_des_cbc'; did you mean 'EVP_sm4_cbc'? [-Wimplicit-function-declaration]
>   crypto/openssl/symmetric.c:175:64: error: implicit declaration of function 'EVP_des_ofb'; did you mean 'EVP_sm4_ofb'? [-Wimplicit-function-declaration]
> 
> Select BR2_PACKAGE_LIBOPENSSL_ENABLE_DES when libopenssl is used, as
> other packages using DES already do.
> 
> This issue has been present since commit a83d41867c8d
> ("package/libopenssl: add option to enable some features"), which made
> it possible to build libopenssl without DES. It therefore affects
> 2021.08 and later, including all maintained branches (2025.02.x,
> 2025.11.x, 2026.02.x, 2026.05.x and 2026.08.x).
> 
> Fixes:
> https://autobuild.buildroot.org/results/d21a2d2d300b2ef317f11f74ed727f73fbfaa527
> 
> Fixes: a83d41867c8d69a77d5cd0a665aa216af5340359 ("package/libopenssl: add option to enable some features")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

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
