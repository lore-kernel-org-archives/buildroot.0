Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 490C8606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 14:27:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gE1PxXmK;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=CgAydZ4s
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1C57A80BBC;
	Tue, 29 Dec 2026 14:27:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WO1UgNn9fQea; Tue, 29 Dec 2026 14:27:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 617F180848
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798554452;
	b=NBcav7o54tZMBS1uPq6FxBg2g+bwpBJPq74JZin6Um94H3jQVSe6kGMV21LYeSZbdxhE
	 ed1/p5b2FKV+FwUr5Y+aWnm6/0jP5OGyqnrCr5LawczoXK7WqGl9ac3pNw8Oyxasbx1++
	 rAZzsuyzb0P3v3UHJtAogriqB+rO7rOQslpiVQpaHWVHvbEC+AtIXpL/cKbJhDMsYzlB2
	 fqkr3NCnEbRFgn+3arI936pQAY8N/HtLfHyH0BM13dXEVqDA8cyTb77R0sdCeK3P0LEhv
	 IMIcckoC2TkeP5O598qwX18i4Eu12RvWoHSPMoyKrZ3Afy5/ZCYKEmLk7jbN+Vpm8aA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798554452;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:From:In-Reply-To:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Transfer-Encoding:
	 Content-Type:Errors-To:Sender;
	bh=3l8oilSFOstbj3rGu4CcE7vWEmHzKep7itXzEv21wf4=;
	b=FemuOOICaUewAkSgHRYjPgf7YOHpUh8RI4DHoMg1FkqF4VFkGm2NTEo3kPJuWkqxtRV1
	 BCRIPAUtmvitTnt4CjEbm2Z1hMwkrIcsiNNBfIEd1famHNhEOahzA8s1gfOZtCh3C7B93
	 mYYIiedmTGfcWe7E18kxeglhr/oT4A5nPiJKC1ZJ99WgvG/4DiYlLdWkAlFw3D9apxvHU
	 cMXOl0KvJbbcAhNMLgMd0x0PYfE/RIHpebeG4Rn0soyeHlHyTi36Z2cSZlHZ+hKUyc0zo
	 zsAnSI8A9Jd8myYzufl4Z07IEphb2UVFa1NJE8xHsCEsJqCNwYTGB13SIye6qS35k1g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798554452;
	bh=3l8oilSFOstbj3rGu4CcE7vWEmHzKep7itXzEv21wf4=;
	h=Date:To:References:From:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gE1PxXmKtPW457aczxKJE9wOykdEiDn1BoIzzKqAN9CgmsOuD2QUDkDpd5SBaZmLG
	 PeCv45wVVpxCxVKq3QO7pNjY7dPLjG+qQlWyNE3U3+oe+SmnEdDDJLKtOwtJUEvUff
	 2uQEk3ULK+Uduhb+26vgSqxkBV5GjF+eSjPOGz9vGNOCWiWZ/D78fiStePss3HJAHH
	 eqQiswl9dhO4CPSjiVw7SaiAokyQwwO/STXjJGvkwzPXOF7BqdRM+rx7ijglqZ9mCO
	 io9JSBFIJzrnALq4S55CsyNuY6ebCvihDGKmGz7+U03HFAw1rBieZfYdf60UrCKi4I
	 ssDXWEb9VhRAA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 617F180848;
	Tue, 29 Dec 2026 14:27:32 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2389D296
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:27:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0A347606F0
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:27:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fWK0HSA7Zf6H for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 14:27:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 29317606EA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=62.149.156.72
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.72;
 helo=smtpcmd0872.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=CgAydZ4s
Received: from smtpcmd0872.aruba.it (smtpcmd0872.aruba.it [62.149.156.72])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 29317606EA
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:27:28 +0000 (UTC)
Received: from [192.168.50.196] ([80.183.149.96]) by Aruba SMTP with ESMTPSA
 id iYAfxXDdk83fQiYAfxxwgK; Tue, 29 Dec 2026 15:27:26 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798554446; bh=46WCWwu9B+Hpaw9U31h/iQwagMWAZAwQ/1nobouOxAk=;
 h=Date:MIME-Version:Subject:To:From:Content-Type;
 b=CgAydZ4sb77cI3UKdDxDJWvfRrY9B7icEEXT08O4z8P7KPckaPSXuefPG21sVtPwn
 EkJcyuppPEnJbEJZTImZTQJmCUHpb3Li8VduxrQAUU8TX9jOEoBqKiZ1Zhk2Vhx3xO
 Tbv1PBO4AObYYSLaFrlOTaBLvWRTjiZBQOf06aAX3IrUQB1Uwh2hnzMB8e6i0itgKk
 hoBEnakUbPqiXYIOZ5iGwgJS2fA2R3MQN/86fQfm0SV2p6R7el+PC25PoXsjFPy6GC
 GvyYl5D4c0x2jKWnwsRMuv1/NDJp5luz/FnlIl9KY4SEf77JRKxF4nqHmWeMGxqwLQ
 f6MfJmJFrQi8Q==
Message-ID: <7e338544-5873-4746-93e2-2d510986ef40@benettiengineering.com>
Date: Tue, 29 Dec 2026 15:27:25 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: ~ysi-camerona <cameron.auser@yardi.com>, buildroot@buildroot.org
References: <179855307230.3767.17531364873984843933-1@git.sr.ht>
Content-Language: en-US
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
In-Reply-To: <179855307230.3767.17531364873984843933-1@git.sr.ht>
X-CMAE-Envelope: MS4xfBZ1iN9r1GmV4TBjOL0Pj8NFhJXohiKfqKBsKunuMYbUKTXD1Pa3M1aNLD79CUiZZ+vc+shL5c4BW8vbkOrI4jQLGXBpKzwG+g6lb8fAdXZlUt+Kkcr1
 2diaszwC4MNbM2Wt6T8OxeAglELdMMweAMBOP2dF0oXlFRCNfbI8/u2Rah4FXTw0fd862aawtrLPs42ruTBmLoe0Z1J6nLarPlIEgYFPiw4ySjrzCnpPOM2d
 nPiE5Y1wDTOASmvr1T38bQ==
Subject: Re: [Buildroot] [PATCH buildroot v2 1/1] package/rpi-pinctrl:
 create package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Cameron,

On 12/29/26 2:37 PM, ~ysi-camerona wrote:
> From: Cameron Auser <cameron.auser@yardi.com>
> 
> pinctrl supersedes raspi-gpio for GPIO control on Raspberry Pi boards.
> 
> Signed-off-by: Cameron Auser <cameron.auser@yardi.com>

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Giulio

> ---
> Changes v1 -> v2:
>    - Drop select BR2_PACKAGE_LIBGPIOD2 (suggested by Giulio)
>    - LICENSE -> LICENCE in LICENSE_FILES (suggested by Giulio)
>    - Add DEVELOPERS entry (suggested by Giulio)
>    - Bump to latest upstream (commit 0042bc49)
>    - Rebased on current master
> 
> Tested on a Raspberry Pi CM4 with the CM4 IO board.
> ---
>   DEVELOPERS                           |  3 +++
>   package/Config.in                    |  1 +
>   package/rpi-pinctrl/Config.in        | 10 ++++++++++
>   package/rpi-pinctrl/rpi-pinctrl.hash |  3 +++
>   package/rpi-pinctrl/rpi-pinctrl.mk   | 13 +++++++++++++
>   5 files changed, 30 insertions(+)
>   create mode 100644 package/rpi-pinctrl/Config.in
>   create mode 100644 package/rpi-pinctrl/rpi-pinctrl.hash
>   create mode 100644 package/rpi-pinctrl/rpi-pinctrl.mk
> 
> diff --git a/DEVELOPERS b/DEVELOPERS
> index 5d8bb02c96..a65d37976d 100644
> --- a/DEVELOPERS
> +++ b/DEVELOPERS
> @@ -620,6 +620,9 @@ F:	configs/ti_am62px_sk_defconfig
>   F:	configs/ti_am62x_sk_defconfig
>   F:	configs/ti_am64x_sk_defconfig
>   
> +N:	Cameron Auser <cameron.auser@yardi.com>
> +F:	package/rpi-pinctrl/
> +
>   N:	Carlo Caione <carlo.caione@gmail.com>
>   F:	package/jailhouse/
>   F:	package/sunxi-boards/
> diff --git a/package/Config.in b/package/Config.in
> index ba80002708..fa878ae399 100644
> --- a/package/Config.in
> +++ b/package/Config.in
> @@ -598,6 +598,7 @@ endmenu
>   	source "package/rng-tools/Config.in"
>   	source "package/rockchip-mali/Config.in"
>   	source "package/rockchip-rkbin/Config.in"
> +	source "package/rpi-pinctrl/Config.in"
>   	source "package/rs485conf/Config.in"
>   	source "package/rtc-tools/Config.in"
>   	source "package/rtl8188eu/Config.in"
> diff --git a/package/rpi-pinctrl/Config.in b/package/rpi-pinctrl/Config.in
> new file mode 100644
> index 0000000000..c4b0140983
> --- /dev/null
> +++ b/package/rpi-pinctrl/Config.in
> @@ -0,0 +1,10 @@
> +config BR2_PACKAGE_RPI_PINCTRL
> +	bool "rpi-pinctrl"
> +	help
> +	  pinctrl is a more powerful replacement for raspi-gpio,
> +	  a tool for displaying and modifying the GPIO and
> +	  pin muxing state of a system. It accesses the hardware
> +	  directly, bypassing the kernel drivers, and as such
> +	  requires root privilege
> +
> +	  https://github.com/raspberrypi/utils
> diff --git a/package/rpi-pinctrl/rpi-pinctrl.hash b/package/rpi-pinctrl/rpi-pinctrl.hash
> new file mode 100644
> index 0000000000..8c4c1c076a
> --- /dev/null
> +++ b/package/rpi-pinctrl/rpi-pinctrl.hash
> @@ -0,0 +1,3 @@
> +# Locally computed:
> +sha256  18c104af522e64251b9c72623d34a0a1926ed67537c7e4a9414bd130dbdbb9d9  rpi-pinctrl-0042bc493d71c86f15c502c3cf34a1e2bab62842.tar.gz
> +sha256  731da956431d1a7c5073e7ee5ebe01f54e359c5339310b32f0893c6fe6507d5a  LICENCE
> diff --git a/package/rpi-pinctrl/rpi-pinctrl.mk b/package/rpi-pinctrl/rpi-pinctrl.mk
> new file mode 100644
> index 0000000000..80f2c4b433
> --- /dev/null
> +++ b/package/rpi-pinctrl/rpi-pinctrl.mk
> @@ -0,0 +1,13 @@
> +################################################################################
> +#
> +# rpi-pinctrl
> +#
> +################################################################################
> +
> +RPI_PINCTRL_VERSION = 0042bc493d71c86f15c502c3cf34a1e2bab62842
> +RPI_PINCTRL_SITE = $(call github,raspberrypi,utils,$(RPI_PINCTRL_VERSION))
> +RPI_PINCTRL_LICENSE = BSD-3-Clause
> +RPI_PINCTRL_LICENSE_FILES = LICENCE
> +RPI_PINCTRL_SUBDIR = pinctrl
> +
> +$(eval $(cmake-package))

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
