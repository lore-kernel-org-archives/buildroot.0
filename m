Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EB08606A31F
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 21:13:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ckYrOZOB
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4D2168084B;
	Sun, 27 Dec 2026 21:13:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iuJ0288fFJHu; Sun, 27 Dec 2026 21:13:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 5FD9880889
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798406004;
	b=L1JTqlCethiZ9VZMQENN3i52P1+iRPHIERSV5F1Xc93FO6Ut8DU869q/9FkRlGojAP54
	 l9QBdrWnush724VmZ+cvPLHui7qTmvg9vdEXZ5OxPtq0vgqJAm2ndlRISUtiQclZ/eKnx
	 vcSZn5CQ37gWxX/mjPZvkQw89j6MBm9SycA75JGSh7ZUldzHMYmO0AiCFM2dEM5XIzt7n
	 N6izVJoHJoytYnhFUDKVAnlK5mwWthVRbdJ/uyFMaEeTsk5x/w4kcKbRDWOdBmOsxMY4W
	 u7sEe3BNGqFRd244+e4v3WD/QJ4pvfkKYOX2mb+7Olg6GbCykjmngb7nSVLudRQ49gQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798406004;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=btBjvGXU49+THH2YmCVxLEqEcijxuWel4uNl/UwW9MA=;
	b=gLNKeKLDtgtoAp7Sn6o6uJd5B5SVOtHk7PIOBxyiiLogDXkH1b9NXIJ8ZQsp0l6up5M7
	 Ji14QAhBFpDWiVqMHgiKwDnVNl7GZFTYqMhy42clXy/5oDdy672OWci8FNYnIQZmUmYXC
	 tfqFb6EA9v2pVr4/aEkzw6p/mEBmsC/44kEJBHGLA7i2EpjVXaMogCEYNKJRa+8AHbXyR
	 90UEknn7oJUGgHNAflaAcAQPmo4g/oAQTfj3pC1g0T/ZjnZfigoBt/4EYvlRxnpx91eQh
	 KqL05rwsgLbPxLR2av8wfsh5qZfBju07BlG5n1N0ZHJ1H2WJu+zfNbu3IR9T/8BQSDQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798406004;
	bh=btBjvGXU49+THH2YmCVxLEqEcijxuWel4uNl/UwW9MA=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=ckYrOZOBnaR26VsXiMDVfrlssyzGDGw7xc+pWnsWcCgr9Q7mYi/9DFn3cn1K20xFH
	 9x/g/2klI6J+WEzC8qe94+DAQZPYWIRyk5PM3ECj+C7AymlExa9S7FVgnKHqpNZCop
	 e+lxfQw4d5RjplK6v5qGB9AIySYjqKStflM67tsseNYLKUj7Me7ehqbllWUGS1kFco
	 WxOF5g/V0ZN+y4XgkJsEY5KoxzY6TODBaOTOw9qvLNtxTo6HnKcLaZMpQbEtHoMCCZ
	 5Cw5SUNp7tIV9ks91SPxYeZ+6e7s0tzNGpFn6Ey+n5DRZCD6e92GwxKHXKGm2GRtxq
	 9+XjiLhvr9h3g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5FD9880889;
	Sun, 27 Dec 2026 21:13:24 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0D988D3
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 21:13:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id F3D1780889
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 21:13:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tHAmFUWkVRNO for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 21:13:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 297458084B
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 297458084B
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 21:13:21 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id E63E14E41AEA
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 21:13:19 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id A6533604C9;
 Sun, 27 Dec 2026 21:13:19 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 0A2ED11550051; Sun, 27 Dec 2026 22:13:17 +0100 (CET)
Date: Sun, 27 Dec 2026 22:13:16 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org, 
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Francois Perrad <francois.perrad.86@gmail.com>
Message-ID: <azF_Cr_FeW_O9ic_@windsurf>
References: <20261210170547.2547279-1-james.hilliard1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261210170547.2547279-1-james.hilliard1@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2] package/lua: link liblua.so against libm
 and libdl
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

On Thu, Dec 10, 2026 at 10:05:45AM -0700, James Hilliard wrote:
> The shared library uses math functions but does not link against libm.
> When libinput loads Lua, glibc can resolve a math IFUNC before libm is
> relocated. On x86_64 with Lua 5.4.9, libinput-list-devices --help then

It's actually "libinput list-devices --help" that fails.

> segfaults at startup with a diagnostic for the IFUNC symbol ceil.
> 
> Link liblua.so with -lm and -ldl. The latter is needed for dlopen on
> systems where it is provided by a separate library. Do not use $(LIBS)
> here: it can also contain line-editing libraries used only by the lua
> interpreter.
> 
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

I was about to apply this, but we actually already link with
-ldl. From lua.mk:

ifeq ($(BR2_STATIC_LIBS),y)
LUA_BUILDMODE = static
else
LUA_BUILDMODE = dynamic
LUA_CFLAGS += -DLUA_USE_DLOPEN
LUA_MYLIBS += -ldl
endif

and for the host:

HOST_LUA_MYLIBS = -ldl

shouldn't we simply be adding -lm here instead of patching the lua
build system? It would be more consistent with how we already deal
with -ldl, no?

Also, could you add a Fixes: tag pointing to the commit that we are
fixing, or if not doable, check if the issue exists on 2025.02 LTS and
indicate this in the commit log?

Thanks!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
