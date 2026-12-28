Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 243A7606A682
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 08:43:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rXvKGo2s
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 01EB66067E;
	Mon, 28 Dec 2026 08:43:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hcrws3EFhEvO; Mon, 28 Dec 2026 08:43:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C3045605F1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798447427;
	b=hGiWM4Wh45jrkK+DMzPuXiHECMULoPzLp1XRstUJqQ04gkb+PBpx8+rTzwAoQ2vLNu6u
	 Z3qWsCQr+hwot/XjFwRH+tTJ+R1ZtYCmYSnHthPHjkx/vNycSU/P0g6653Ng0D1GLDUOo
	 5d4Zx6K4MPA4pY23aVqZ0zqz8Bq3KULJ/P4XCnoIeePupLVbGaZfOUk6yVbp+Z2x18Bfh
	 HBxCn3bjd223z8u69gLXXsKnlF6Rv3XKgmjkZETvAhSldrtSDXUCOpJJpPx8cdgEYfE5h
	 H5sHGRzXAsW/z7+05dydq0HKNUPt0UEDXDHpdtcK4D0PfR9ZZjV8dfJL5z+v/JatF/w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798447427;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=2g9u2q8QAXJurj2yHXSCzyKqmPRIV6DlA++DMBc0tC8=;
	b=AH54/DK0oBilP/3Ly3Db+AYcu3PVUWjA7Ubg/xxxjffhn36V8E4Rd/Zkza7a+ADRpYzI
	 2ayqMr7CflS50le1YS1CcXY0bi2yUc16BcWKEcqjrn4129YRLoMhGL6V277I+IxETXonZ
	 SIX1TzUP0AhUCPnwlREqKSozTUiSPrybKmZRX03oVJtC6Yr/HzbsN4cJSBpYOQwZ9JQNE
	 w1RUWPQHCOnZjeD1VyZmjGrBkK8MxE+fLcnMdCvoh435fKf52lP3E6fYTTHXolK6E37mV
	 n6nJgZ1nmn0NtyWSo8FS850u/vBvvXbG/6EC/QpVKO4u67flKggxAeD14zrS6NOsEBg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798447427;
	bh=2g9u2q8QAXJurj2yHXSCzyKqmPRIV6DlA++DMBc0tC8=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=rXvKGo2siWniSbF8usyj86573cpwTmixo+3QiijS86p0dn4nTHLFw1268YJhmj3KC
	 UWj9LlxYhkoVML1CSW2cO/hICBHcK/auXsDVtgv9KBSqwxT51iOPbrz1v+7V/P3jlY
	 Dqgq6h22+AmWEtr/li00u7pwWeaypZJ1m/AJMMQRfJ5PpyFLFEvx4S7zrHVgYT1eCs
	 4+1UXIuK4AKMws0bWVEek0xyE+xpID4NbuuOxVOS78XZr0zeaZQiXAb0XymL8yWPpD
	 +hGQQN4x1JAzXOfVuy1i79AAqW9ey9wRpeBBfTa3z0Enec6YXYe5s1AueuVPmr/jBq
	 ZJgw/RXfniOXw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C3045605F1;
	Mon, 28 Dec 2026 08:43:47 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5FA19D1
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 08:43:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 44F37404EB
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 08:43:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NaQn3pgpNpgY for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 08:43:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 73B8E4046D
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 73B8E4046D
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 08:43:43 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id E945B1A1C76;
 Mon, 28 Dec 2026 08:43:40 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id B55F060776;
 Mon, 28 Dec 2026 08:43:40 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 5D1CD1155006C; Mon, 28 Dec 2026 09:43:38 +0100 (CET)
Date: Mon, 28 Dec 2026 09:43:36 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org, 
	Francois Perrad <francois.perrad.86@gmail.com>
Message-ID: <azIhNOjc-ighNyzQ@windsurf>
References: <20261227224813.232717-1-james.hilliard1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261227224813.232717-1-james.hilliard1@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v3 1/1] package/lua: link liblua.so against
 libm and libdl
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

On Sun, Dec 27, 2026 at 03:48:13PM -0700, James Hilliard wrote:
> The shared library uses math functions and dlopen(), but its link
> rule only passes the object files to the compiler. Lua's Makefile
> includes -lm and $(MYLIBS) in $(LIBS), but only uses $(LIBS) to link
> lua and luac. Adding -lm to LUA_MYLIBS would not affect liblua.so.
> 
> Commit ce823a0f5b4c ("package/libinput: bump version to 1.30.1")
> exposed this problem by enabling Lua plugins. On x86_64 with glibc
> and Lua 5.4.9, "libinput list-devices --help" segfaults because glibc
> tries to resolve the IFUNC symbol ceil before relocating libm.
> 
> This also affects 2025.02 LTS, even though its libinput does not
> use Lua. In a program not linked against libm, calling
> dlopen("liblua.so.5.4.8", RTLD_NOW) fails with "undefined symbol: sinh".
> 
> Link liblua.so directly with -lm and -ldl. The latter is needed on
> systems where dlopen() is provided by a separate library. Avoid using
> $(LIBS) as it can also contain line-editing libraries used only by
> the Lua interpreter.
> 
> Fixes: 46913a2d4f5a ("lua: Migrate to gentargets and improve it")
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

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
