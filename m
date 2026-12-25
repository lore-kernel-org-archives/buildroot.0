Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97776606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 22:21:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qlkrmk4C
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 710AD40AF0;
	Fri, 25 Dec 2026 22:21:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JXCi68GymBNP; Fri, 25 Dec 2026 22:21:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 84E5340AF8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798237304;
	b=LSeJAtCwGgm5BO3H7aaX6qxPyLBrzRI46wHk6LbyVQgnczRmAR65PfoJ28zImghFHjNT
	 vgtQDw/u80mLSpF4DoYbI/tm7tT0pXzRFFMobZ+QDFf/W4pbVuEIOz0Cgd8qDV7mGind0
	 MdK+zxBBYNV0nCY+GVp8+5d1RQuN5PY0FpmG4ceCT4iCUNa4ca9a9pQHXxn8sHk7NoZYX
	 KMJh/2NYom5ZI31E/xPVVpRKvYIhBKfHgF1fAfFKvpqJLYS1i0EvQuk80VqmEpnxU5W+N
	 Vh7wU/SMN+BEmCDa4QrK06pk1OHYj9LzatsC9TZmMmaipJFB+w6o/G6VyLwscz272dg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798237304;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=LmFl034aPc794Bdn5GqW4cduzAPTqBy4HhgseENnuBQ=;
	b=EZ+GLuiXlv3pk1349vzEUTNMR1Mh7nZo0u2+1fxvEG5KMjPagg8Le0/UipYVX5i4ynHn
	 hR3FncFHiAw1u2Nu91tqKaEdMDpSYZYf1zv4zUU/Llp6h1ay+46gJi03lMwhYW+XQxT9k
	 5NpFkGOqTAoW4tesy1Oaz0x3yy2yqyh7cS9VV4gJnSY6TP3r3HtYXseRfrNeET6X4xzQY
	 /T6g44QbZBiT3uwNj6cm5oBoLDNLk7WNhsMQcT0BxPPW3LdAM1UC7oRpCP5Wba8X/E/Md
	 TaV5ZJHtNOB436CaFqczo8Kt5Y5EuzqDOYE/tgdnoTjqXhXm4kj4Jj+WuTReP3GdOng==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798237304;
	bh=LmFl034aPc794Bdn5GqW4cduzAPTqBy4HhgseENnuBQ=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=qlkrmk4C/0bcLBv4aOnbw/KFSTsCmqGLjKvx4AbcIvW/73P1KiecMOrpV9Pu5CF98
	 hwP3tdWPQ8BeTr4mN4PrGQWO+30ohYWYJ1+/DsTttbqgEjlO4HFJQ59AdXtsvvDTxX
	 KCRIfXvHBb3p7N8I8tOBtZ6XcmTjSuQJAhrvjdmYOg4f+yl50X2KW0pGNnFsVtr4km
	 ZB/bgQ9TiPyNL64s3uWscc0z+U7VLtMP4esiy7ginrq7sBzL8vxXSD7MpGLyPUzmH9
	 KY7uDlJO6EfacgsrIgD05W/t6izgOWAwMolQHtFXP2ZxiqKnzo4CNW375YH3MHiqcF
	 2dAv2cNnux8Pg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 84E5340AF8;
	Fri, 25 Dec 2026 22:21:44 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5F81E6C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:21:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 451536063F
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:21:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id m4-hoICPYRYt for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 22:21:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 577EC6063E
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 577EC6063E
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:21:40 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 6EDB51A1C17;
 Fri, 25 Dec 2026 22:21:39 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 43A4D602EC;
 Fri, 25 Dec 2026 22:21:39 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 131DF11550051; Fri, 25 Dec 2026 23:21:37 +0100 (CET)
Date: Fri, 25 Dec 2026 23:21:37 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org, 
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 James Hilliard <james.hilliard1@gmail.com>
Message-ID: <ay7r6LplaRF3qukh@windsurf>
References: <20230919042236.557974-1-james.hilliard1@gmail.com>
 <20261121165037.2913283-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261121165037.2913283-1-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v3] package/swupdate: add embedded lua
 handler config option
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

On Sat, Nov 21, 2026 at 05:50:37PM +0100, Angelo Compagnucci wrote:
> From: James Hilliard <james.hilliard1@gmail.com>
> 
> We are able to configure most swupdate options using a swupdate
> config file, however the embedded lua source option may need to point
> to a buildroot generated source path.
> 
> To simplify configuration of this swupdate option add a buildroot
> config option which will pass a source file path to swupdate when
> enabled in buildroot. We also need a config option to enable this
> feature in swupdate which the source file path config option will
> depend on.

So the idea really is that doing this from Buildroot allows Buildroot
to expands the path, and therefore allows to use
$(BR2_..._EXTERNAL_PATH) for example ?

> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> Co-authored-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
> ---
> Changes v2 -> v3:

Note: Giulio sent some comments on the v2.

> Changes v1 -> v2:
>   - pass path via make opts instead of kconfig

And... why?

> +ifeq ($(BR2_PACKAGE_SWUPDATE_EMBEDDED_LUA_HANDLER),y)
> +define SWUPDATE_SET_EMBEDDED_LUA
> +	$(call KCONFIG_ENABLE_OPT,CONFIG_LUA)
> +	$(call KCONFIG_ENABLE_OPT,CONFIG_EMBEDDED_LUA_HANDLER)
> +endef
> +SWUPDATE_MAKE_OPTS += \
> +	CONFIG_EMBEDDED_LUA_HANDLER_SOURCE="$(call qstrip,$(BR2_PACKAGE_SWUPDATE_EMBEDDED_LUA_HANDLER_SOURCE))"

I.e why does this gets passed though MAKE_OPTS instead of using
KCONFIG_SET_OPT?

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
