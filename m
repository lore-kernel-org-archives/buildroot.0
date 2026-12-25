Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFBBD606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 18:47:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fZXPcNeL
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9F8D9406ED;
	Fri, 25 Dec 2026 18:47:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id N88Kb2w-ekZx; Fri, 25 Dec 2026 18:47:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 4795A406F0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798224464;
	b=X2HP825wHF3UyugQiUIhH+hk5BxR08k9Vjn2QmJnk0o0hGomSeHKVhNhH8Nvy+Qoj702
	 YGrsNvm61s9myDS4A774gKMymDzXg7s3tApkNCOcLCozIVPNVpm6ula4ncoV6fwMFFOTA
	 YiQZFgSjzXJ1j+Hpz2c8Nk/fY6hV+l1gjFU9aI+hNwGscz+SXlZlFhi27++tUqn8p6FFU
	 DZlYnekbIIu0xsGj15g7xxqSgbnJc4DtI2YvV9UsBsrwkV3lrus3lKxT5f7qNc53+L7fY
	 MPn01RRz3/KwVbyCKNQiI8T1dLpTFKxURahxZwxTrwHuPYh4wIlQFWp3Vh9o+DrCC3A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798224464;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=f3wzOzmMjodDGZZ8QoaEU90gn3t0T/QzphNalm2x56w=;
	b=ZEnlsznYA3WRNWYF7p+7fySuR+d75gnuXpGuIs3+Rj9bW1YQb09MXFDO9Phk7oWqfjCQ
	 GAbVQSesHK9DbLbgfYBaaO1H6LplSRL9UTq9jb5fs6dQlNBcwHIijoLH6sy94xvQMR9AP
	 G3U6kFMbrfwrujtlBc3hPfmSckIQjg182duXII/crUhr4jTPd6113lNCFUNgiyOFQmv52
	 HchJ24hy/Bz71d65BdiiDZ5SX1uNJKPK45MhG7mEkNc7sfVXX+pymc7BsCJkVaUwEtt3a
	 J1tJwB5Q9Dx/9jnYXbDR+xXtAjP/dOCQkolEMm/IQWsU1mB4jo4DGB9AvfohDLCiiwg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798224464;
	bh=f3wzOzmMjodDGZZ8QoaEU90gn3t0T/QzphNalm2x56w=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=fZXPcNeLE6XHKBdn+inoUAjH7C+9/+4enqmKRzNb+zfz96Oh+xVh4t/Papju3U/XK
	 ePZDmIEILuJ3JJL07k/GlKZuUjHrN0PwzoOVjrku2C9fsvYqTBoVNPMqjNrvTE2Fdu
	 G25L608tA2p0JWD4wCQeb+KaL7jASQSRYGFp3frbNTSUy+7siIBCAj9oEY9rSPPC41
	 tAFcnGUY9JbtY6GGQHOu3stO8JJ1Dk0Cdy2Ry8qP/iboU62SlJArwonVZbOa2/iWue
	 N6FW+upOA9JWURdqDR8HxZ3VhESC4Z9h2h2lKPF55GX4/5zz2vjAofHj2m7UU+eClQ
	 OQ2xul/QITQyw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4795A406F0;
	Fri, 25 Dec 2026 18:47:44 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C176822B
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 18:47:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A71728096F
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 18:47:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eHE1jNyiQ95X for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 18:47:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 581A4808D3
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 581A4808D3
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 18:47:40 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 1EF9B4E41ABC;
 Fri, 25 Dec 2026 18:47:39 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id D3AF2602EC;
 Fri, 25 Dec 2026 18:47:38 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 8435B11550051; Fri, 25 Dec 2026 19:47:37 +0100 (CET)
Date: Fri, 25 Dec 2026 19:47:36 +0100
To: =?utf-8?Q?L=C3=A9o?= DENIEUL <leo.denieul.yoshino@gmail.com>
Cc: buildroot@buildroot.org, Vincent Jardin <vjardin@free.fr>
Message-ID: <ay65uZlDboGbZ_LD@windsurf>
References: <ay0vS32rMDF3xP4x@leo-ThinkPad-P16s-Gen-4-AMD>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ay0vS32rMDF3xP4x@leo-ThinkPad-P16s-Gen-4-AMD>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v7] package/qoriq-cst: new package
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
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 03:42:19PM +0100, L=E9o DENIEUL wrote:
> NXP Code Signing Tool (CST) for QorIQ and Layerscape secure boot.
> =

> Signed-off-by: Leo Denieul <leo.denieul.yoshino@gmail.com>

Thanks, I've applied your patch, after making a few changes, see
below.

>  DEVELOPERS                                    |   3 +
>  package/Config.in                             |   1 +
>  package/Config.in.host                        |   1 +
>  ...pt-a-le-or-be-byte-order-prefix-on-S.patch | 287 ++++++++++++++++++
>  ...-a-single-PRI_KEY-for-the-KEY_SELECT.patch | 221 ++++++++++++++
>  ...rkh-file-to-write-the-SRKH-as-gen_fu.patch | 218 +++++++++++++

These patches are slightly large and not just fixing "bugs", so I hope
they will be accepted upstream soon so that we can drop them from
Buildroot.

> diff --git a/DEVELOPERS b/DEVELOPERS
> index 205cc2274c..baafd4be6f 100644
> --- a/DEVELOPERS
> +++ b/DEVELOPERS
> @@ -2223,6 +2223,9 @@ F:	package/freescale-imx/imx-sm/
>  N:	Lee Jones <lee.jones@linaro.org>
>  F:	boot/afboot-stm32/
>  =

> +N:	Leo DENIEUL <leo.denieul.yoshino@gmail.com>
> +F:	package/qoriq-cst

Final / needed.

> diff --git a/package/qoriq-cst/Config.in b/package/qoriq-cst/Config.in
> new file mode 100644
> index 0000000000..9a12564d07
> --- /dev/null
> +++ b/package/qoriq-cst/Config.in
> @@ -0,0 +1,12 @@
> +config BR2_PACKAGE_QORIQ_CST
> +	bool "qoriq-cst"

I've added an architecture dependency here:

+       depends on BR2_powerpc64 || BR2_powerpc64le || BR2_aarch64

as it doesn't make sense on other targets, and will avoid potential
build failures on other targets that we really don't care about for
qoriq-cst.

> +define QORIQ_CST_BUILD_CMDS
> +	$(TARGET_MAKE_ENV) $(MAKE) -C $(@D) \

I've added CFLAGS/LDFLAGS here, for consistency with the host build.

> +		CC=3D"$(TARGET_CC)" \
> +		LD=3D"$(TARGET_CC)" \
> +		CROSS_COMPILE=3D"$(TARGET_CROSS)"
> +endef
> +
> +define QORIQ_CST_INSTALL_TARGET_CMDS
> +	$(TARGET_MAKE_ENV) $(MAKE) -C $(@D) \
> +		MANPAGE=3D"" DESTDIR=3D$(TARGET_DIR) \
> +		prefix=3D/usr install

prefix doesn't exist in the Makefile.

> +endef
> +
> +define HOST_QORIQ_CST_BUILD_CMDS
> +	$(HOST_MAKE_ENV) \
> +	CFLAGS=3D"$(HOST_CFLAGS)" \
> +	LDFLAGS=3D"$(HOST_LDFLAGS)" \
> +	$(MAKE) -C $(@D) \
> +		CC=3D"$(HOSTCC)" \
> +		LD=3D"$(HOSTCC)" \
> +		CROSS_COMPILE=3D""
> +endef
> +
> +define HOST_QORIQ_CST_INSTALL_CMDS
> +	$(HOST_MAKE_ENV) $(MAKE) -C $(@D) \
> +		MANPAGE=3D"" DESTDIR=3D$(HOST_DIR) \
> +		prefix=3D/usr install

Likewise.

Applied with those changes. Thanks!

Thomas
-- =

Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
