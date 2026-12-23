Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9647606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:40:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=IdogBnNT
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C22BA810A6;
	Wed, 23 Dec 2026 21:40:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ahaz3hOggc4z; Wed, 23 Dec 2026 21:40:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org CFE6381098
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798062020;
	b=oWmieMhVJ9sfQ6uWZfzAUOl1MAWKi8sK00jdVjSxSg3LUQFi+mKhWbsV7wjgYwLTPqSX
	 hJzQqeJWNMmD1Mm3Wl6AL62xs6IpE/CBP/e1110+Uw6tjDsinVjRg0HfrP/dM0QqGh5cU
	 3icJCTLggIoeKUu0iMoOZMxQwgQQvOzMgOPrluS5EyLc4I13jadO/xw7BaJ+c53YQnXgC
	 5QOjC+/rfEQRmQpzwcIX0U6uzcqTW0jstwlv4JKEZ7OVHkJ/VDr3tIBWSMKqCi3Fp06SM
	 9kdhN4iYNCgyL0hHOGhvQGOsQMgeqqqNRXMqZgNQBkoG3bt7TK4+mkL9YRU9Io1gbRA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798062020;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=WwEhCcAxnjv/ZZ26OSEGiLq5i2MCMPNiHQfiRoE39+M=;
	b=VZtjcntF0Cg2czc1zvXLmE59qG6+QFu9uOz7bW/uzFiDhrv/QxAQMdE68EPuykA0wMpu
	 eaFAOQl9/rVfgPif4IgEn2d8Ou7IyCVmIFRKh8aDNUDG+K+h7RsMUWYdYmom1bzluF8jh
	 UJ10HFKgwGjDD66IGspXOGjECntf7igK8s2HrHv2EPc7kRzNR78Cgvl47qbVt9duVwpTK
	 psOOgS88hp3OpSxGYANwc2VTxwg/nrQkSrwXRJm5NjVVVxG2b7a29NRHEACBlZRjKSopI
	 myc23JiKdRdDJ4TD6mWoMNEzFyhjp7C8atpllKNbmPK4ISnyJDmdMMfyYQoXLVdUA8g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798062020;
	bh=WwEhCcAxnjv/ZZ26OSEGiLq5i2MCMPNiHQfiRoE39+M=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=IdogBnNTW/e9+2x3Ja3hB+DKsGJEy5/WM7Fqx5+6qBPI9vaseU7c7IKGgKj2iUc29
	 BA5iJr1h0ohgAJMl4+C+bRRXVRIxXoMiM6gs+w8VhY41SB8vacpHRX4Qbio2dMTZNl
	 dNO5sZto/nA/1fw+vsdTvjmF5VCYUPMAYPAP2TzhhJtQuhykWFK8wrpDnXuN8zrdFw
	 1Y/ZPWdZgJcor7Q5yOjU9gXRbEKcB6iGEqInwdnb4y/HNXljvEnucV7EmGNgNq1lpI
	 nSl9fS63PJKuoFoH6TJmcZlnYyM1+bxhxbM/xQOM8+bGA1nDHU5pdNeb7/4dbXfwig
	 qG9s6ne3V+8kw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CFE6381098;
	Wed, 23 Dec 2026 21:40:19 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 7EFE51A6
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:40:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6524880A83
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:40:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uNyOZcv9Na36 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:40:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 729E28109A
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 729E28109A
 for <buildroot@busybox.net>; Wed, 23 Dec 2026 21:40:17 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 5BDAC1A1BCE;
 Wed, 23 Dec 2026 21:40:15 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 2992A6088F;
 Wed, 23 Dec 2026 21:40:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 4CC06103C0F75; Wed, 23 Dec 2026 22:40:09 +0100 (CET)
Date: Wed, 23 Dec 2026 22:40:08 +0100
To: Francois Perrad <francois.perrad.86@gmail.com>
Cc: buildroot@busybox.net, Francois Perrad <francois.perrad@gadz.org>, 
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Message-ID: <ayw-t3jn7IxaqZ0e@windsurf>
References: <20261223160815.289562-1-francois.perrad.86@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261223160815.289562-1-francois.perrad.86@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2] package/lsb-release-minimal: new package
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 05:08:14PM +0100, Francois Perrad wrote:

> diff --git a/package/lsb-release-minimal/Config.in b/package/lsb-release-minimal/Config.in
> new file mode 100644
> index 000000000..a0614cf72
> --- /dev/null
> +++ b/package/lsb-release-minimal/Config.in
> @@ -0,0 +1,7 @@
> +config BR2_PACKAGE_LSB_RELEASE_MINIMAL
> +	bool "lsb-release-minimal"
> +	select BR2_PACKAGE_BUSYBOX # runtime (cat, cut, tr, getopt)

This forces busybox, while coreutils can be used as an
alternative. Can we instead do like opkg-utils, i.e:

	select BR2_PACKAGE_COREUTILS if !BR2_PACKAGE_BUSYBOX

or do we need the "getopt" from Busybox in any case because it's not
part of coreutils?

> diff --git a/package/lsb-release-minimal/lsb-release-minimal.mk b/package/lsb-release-minimal/lsb-release-minimal.mk
> new file mode 100644
> index 000000000..fdbd5facf
> --- /dev/null
> +++ b/package/lsb-release-minimal/lsb-release-minimal.mk
> @@ -0,0 +1,38 @@
> +################################################################################
> +#
> +# lsb-release-minimal
> +#
> +################################################################################
> +
> +LSB_RELEASE_MINIMAL_VERSION = 12.1
> +LSB_RELEASE_MINIMAL_SOURCE = v$(LSB_RELEASE_MINIMAL_VERSION).tar.gz
> +LSB_RELEASE_MINIMAL_SITE = https://codeberg.org/gioele/lsb-release-minimal/archive
> +LSB_RELEASE_MINIMAL_LICENSE = ISC
> +LSB_RELEASE_MINIMAL_LICENSE_FILES = LICENSE.txt
> +
> +define LSB_RELEASE_MINIMAL_INSTALL_TARGET_CMDS
> +	$(INSTALL) -m 0755 $(@D)/lsb_release \
> +		$(TARGET_DIR)/usr/bin/lsb_release
> +endef
> +
> +ifneq ($(BR2_PACKAGE_COREUTILS),y)

ifeq ($(BR2_PACKAGE_COREUTILS),)

> +define LSB_RELEASE_MINIMAL_CAT_BUSYBOX_CONFIG_FIXUPS
> +	$(call KCONFIG_ENABLE_OPT,CONFIG_CAT)
> +endef
> +define LSB_RELEASE_MINIMAL_CUT_BUSYBOX_CONFIG_FIXUPS
> +	$(call KCONFIG_ENABLE_OPT,CONFIG_CUT)
> +endef
> +define LSB_RELEASE_MINIMAL_TR_BUSYBOX_CONFIG_FIXUPS
> +	$(call KCONFIG_ENABLE_OPT,CONFIG_TR)
> +endef

Why don't you group all of these in the same define?

define LSB_RELEASE_MINIMAL_NO_COREUTILS_BUSYBOX_CONFIG_FIXUPS
	$(call KCONFIG_ENABLE_OPT,CONFIG_CAT)
	$(call KCONFIG_ENABLE_OPT,CONFIG_CUT)
	$(call KCONFIG_ENABLE_OPT,CONFIG_TR)
endef

Also, when you send a v2, could you please provide a changelog, and
ideally reply to the review you got. Giulio did a review, you sent a
v2 which took into account his first comment, but you totally ignored
his second comment, without even replying (or mentioning in a
changelog why it wasn't taken into account).

Thanks a lot!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
