Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32D1D606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 10:26:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rez2obJ2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ZzzLuC7u
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D4A2C41104;
	Sat, 19 Dec 2026 10:26:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id z3cfqM-Nuzwr; Sat, 19 Dec 2026 10:26:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DCF34410FE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797675986;
	b=jRVDwHvuArjzcWaT7oKDzFhQ+MNl3Y2IS2iTa1wkt1Laiw09WzuQaKO3KXNUP/ym0LBD
	 UBtCJwCYwmxtAqS8IPP46iua7AhyPaVQmyOdEnrlpX8LcPkkYh7HQAxhXpx/8Qw1QJK7W
	 odEItWmwfOW+PePwd6FONpgfaEQw+MPjs5P7zVmAV+GZbDHTOCN5pvyQgi36/FBgzxN6w
	 FrjFSYFlpaAZqQMWJ/0nPPoPsXEynR1WlWcLtNdHLUFZeliN+1A5TiHlGCcKvugv0VHvZ
	 msNZt45TRvOgig8sL2/iK4muJPRxlQQk+fflKSkCM2ZTwpi4v+miynb4y0VR7D00M3w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797675986;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=dBTwXFJPPzmtV0WaFBLArfSqAKvyhJTVXTJ1nST8ZPY=;
	b=a5SYkA5ZvSE88PAnkpml/w2FAxX+8zuHAsfEQdj6PX0OoU5qVV6hX9uFx8YZwPKcVi6C
	 BoERYzJsFj+vamApxogfCSWtSxTXbKoGs2fJ/0/wGHzB9QRF+45OmFFPK1QlScxpuje8H
	 UBBCym14OAXYpXcu+27LTVHOR4pLTwqpnCrmpqLDaNDkw5C4JfXspWnFlO3X7h33wmBwT
	 YF8PuKi/8/XBokE36m8RwDaEaoOabKRw1mTdBvpJ4Q1+NOBPQ8sBPlmiqx7ny7NJ1Potz
	 8tb3ztsBYDPi0kC/RpwE3sSoastB1kTYumtW62sUuLMBO4HHQdUq3fWBtoFS/Dxo+XA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797675985;
	bh=dBTwXFJPPzmtV0WaFBLArfSqAKvyhJTVXTJ1nST8ZPY=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rez2obJ26bBGK9E7yqeAfDofo6+Kjb8efycN6OpnBbNeG/Y0YbMCsKN9B4LrCrDLD
	 cVyOcJ8C+w3fXW+u5a3TmjQ5h2bhdsGm8VPWsx4aSF8KLEoZbzSfXeyL5B5ndhUU74
	 dYcnNUe42dp15Suygq90PFa4Y18LfqOopBYo1mUSm9j4blu/ndb6rlmCH11vQKS8oS
	 oMDSA30L/IYY4DBRfFqIFL0Pr6YaJEaoZIg18Y5/8fgSWtQ89OlaniOln4FO9e7RkG
	 1q1/I1NMMYawvvqYUzNY+EA8xW02x6CEaSNZex/jEFSeze01fS6CZtYa5roUj6WUF4
	 DjiJIEHSC2zUA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DCF34410FE;
	Sat, 19 Dec 2026 10:26:25 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id B69C6E4E
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:26:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B486F6065D
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:26:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n6mGgMlzt0Nz for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 10:26:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 00F916066B
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.117;
 helo=smtpcmd11117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=ZzzLuC7u
Received: from smtpcmd11117.aruba.it (smtpcmd11117.aruba.it [62.149.156.117])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 00F916066B
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:26:21 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id erdrxKqV56VSherdrxLNdL; Sat, 19 Dec 2026 11:26:19 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797675979; bh=6LOlCB9M/VpepkZ3x7KFixUbCiXmzHhjp9JrdOyXAZA=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=ZzzLuC7u1FEGLLrq0Apj6T4TftDuYvIPfACx4MFj6gXo9PEn1GgeTB2UPBNBNSHvq
 q5LlDYNZ5xulLiHPDlNgCcZTxiEYZjl1dMQF/WO0N/K9mW+TQV8/7iIavmao0AUukA
 nMHzsjkmfi6DKoY70Iy7V5mnDZR5L+cKpAuUElS4OLHxRMVy8NEXpreOYu9nWbLtT0
 sB4pQ0+sDb04Z9zSPAc9C71myQoyCWwG8ZWlQ3GgPcyYTM282YAlQW9TRl568MhtAD
 ejWgyiu4ZxZUKPDf6PgIyy5gqz0SOZYIMSHjIsXpZGT/KNhb0B6ywgSIA0yMzm+haL
 HP1GiZ2rwMVMA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
Cc: buildroot@buildroot.org, Bernd Kuhls <bernd.kuhls@t-online.de>,
 Fabrice Fontaine <fontaine.fabrice@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Sat, 19 Dec 2026 11:26:19 +0100
Message-ID: <20261219102619.365439-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260303192343.1332911-1-chakrabortyshubham66@gmail.com>
References: <20260303192343.1332911-1-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfOJ3+J20FVRLo0pwjarmgOkjNC7I51744Kc1ZYWZwfylFGGRwNKBHfxuCeenS21gNzqa8RIKOWYtrUwbjfOeY5R5BvxNresGHNHc84SwIEOY8OWPbl63
 GhKvybUyDvPxTY9f8eg2bAe2+lPdVP9zPKNzucuGIJJOz99rBNnXcIxGvUpTScv8CiG5I7oHSX/AuBgU6eLjVAoD4DImVemA1LatvUEyk+AXJCurgdBUwtg/
 n+crpJ30+OGJyaPYM1tVTbb6vgs5SSZG/KxZX9yu/RfD9XHdfYK2rx+ar8t490StgDL6CEVOJ9PKOXpdVeK6qAeIwAcXwkR7ZFI3nSosZsPgNDBQ4cE8OSCh
 c1erkTz0/g+ci0637SzTGqZcHlTxdItsnWK4DLGal0TYzwzYz2Q=
Subject: Re: [Buildroot] [PATCH 1/1] package/slang: fix statically building
 with musl
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shubham,

On 03/03/2026, Shubham Chakraborty wrote:
> This fixes the build failure when using musl libc by adding
> the missing -lncurses, which solves the issues  undefined references.

which build failure? Please add the error and, if there is one, the
autobuilder link, as well as the configuration to reproduce it. I
could not reproduce any failure on current master (7f6f6680ee) with:

  bootlin-x86-64-musl
  BR2_STATIC_LIBS=y
  BR2_PACKAGE_SLANG=y
  BR2_PACKAGE_SLANG_SLSH=y
  BR2_PACKAGE_READLINE=y
  BR2_PACKAGE_NCURSES=y

slang.mk already handles this case:

  ifeq ($(BR2_PACKAGE_READLINE),y)
  ...
  ifeq ($(BR2_STATIC_LIBS),y)
  SLANG_CONF_ENV += LIBS="`$(STAGING_DIR)/usr/bin/$(NCURSES_CONFIG_SCRIPTS) --libs`"

so without your patch slsh is already linked with:

  ... -lslang -static -lreadline -L.../sysroot/usr/lib -static -lncurses -lm

and with your patch it just gets a second -lncurses.

> +-STATIC_LIBS	= @TERMCAP@ @LIBS@ @M_LIB@
> ++STATIC_LIBS	= @TERMCAP@ @LIBS@ @M_LIB@ -lncurses

This is unconditional, but ncurses is an optional dependency of slang.
With the same configuration as above minus readline and ncurses,
master builds fine while with your patch applied:

  x86_64-linux-gcc static_objs/slsh.o static_objs/readline.o -o static_objs/slsh -static -L.../slang-2.3.3/src/objs -lslang  -static  -lm -lncurses
  ld: cannot find -lncurses: No such file or directory
  collect2: error: ld returned 1 exit status
  make[2]: *** [Makefile:106: static_objs/slsh] Error 1

So as is this patch introduces a build failure. Also -lncurses is
wrong when ncurses is built with wchar (libncursesw), that's why the
.mk file uses $(NCURSES_CONFIG_SCRIPTS) --libs.

> +From 5a90d40e1b2c3d4e5f6a7b8c9d0e1f2a3b4c5d6e Mon Sep 17 00:00:00 2001
[...]
> +@@ -25,1 +25,1 @@

The patch has not been generated with git format-patch (the hash is
made up and the hunk has no context lines), and "Upstream: N/A" needs
a reason.

If you still see a failure with current master please send a v2 with
the error log and the defconfig, and handle it in slang.mk through
LIBS, where the ncurses case is already handled.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
