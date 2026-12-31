Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E22AA606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 11:12:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=IwWA3KV9
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AA5D5605AD;
	Thu, 31 Dec 2026 11:12:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aWDLp42hkwnB; Thu, 31 Dec 2026 11:12:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D5F90605E4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798715531;
	b=Ao6i105uiOP7/Sz+Non0gmSjPZ4PrspK/uVvSML8e+oRY3Mn5X/lia3LYhCaIeM+fLS5
	 M/P7aw5ElTj1p2se7M1ge8BLtLyCVWa5YhzADbyUkaiQD7tmnkOODSFbCG8gvqy0AVXwx
	 6TQTHQz7fHi41mbSaHE0pUPRsX83tv6FbXZ8rT0o5iNMPYo4hyeCeqSbCYLHtD5wFFXjy
	 +PyeX1D5JQpdkBcrJpliE0+qkn2fMTwU3f7Jp9W3irzPMIlrvClmAiQWlyz3iagUJ3gRK
	 jrda+zEmH79ONjOXXLnkoIp4eZdrTP1GlXYCNL9wq0PYLGf4CaJtI+GGb94zCumCyCw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798715531;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=ogVtycwpgdmYlP6Rezv9RLKOZGG/swyGKtvUDUNuRs0=;
	b=Cb/1Vg/aP0RCADtrwr/cl182/Zi+Bm6ZVr8dZUmZeuxUX/ZMV+uMwqVGQpJizJOa66Dv
	 HzzTQ6tf6V5jS450eMxgIso5Ip7c9E8tD8t9ERydkrcFeGb9hLzvnQdyB9pJU/LPR93QK
	 1bqVZeOjwnpp0MOFcueLgTmETtS311uPCEe/gTFxZ3sIl8dxXmk0GrNsaSQbtQQ+GwmOX
	 qy1PBvyRZQrxxj/T4eCSr0Nuqjp5b4L7CP5dHJ38GB5naAfRTUIMMcO2M+Axq9zbKjBEr
	 ftu7R9c2ttrUbl80zU51TWcWx41Qbm654+jY39Zi4fvlQDj60YcJWOb23D/B0WQiAYQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798715530;
	bh=ogVtycwpgdmYlP6Rezv9RLKOZGG/swyGKtvUDUNuRs0=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=IwWA3KV9ChXSS1OBna/9UdsIrbFd6yXcNtKJo/pyyXlQCM8bUzfGOgnCNOZOPUknX
	 2z/E5jKsKFx3Nb0EWVTBEsIsIZRCH8tQqRZd4uwlB7XOO5cp/+u9anPgAtX0vVMvBV
	 bY1tynqevxK7GbPkRRm4q2WW8t1Pakv1raHzx5Gqj7MbcmQ56zFfptzcQz4ea+Qp36
	 PyeLw2RrrYwjMj/JqdtW6RdfSN2n0bVL8Lr2vhMxnxCI9+M3YUsBuACgYpDGd3s+PZ
	 Cqdgr1ovqmYBajjXrV+Y4+jqbZ3F2oBDT1tnSIHDxNgPDleQqCA3OJWR5u62Uxt4oH
	 Kb3xGjgmkK9Ew==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D5F90605E4;
	Thu, 31 Dec 2026 11:12:10 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 46ECDD7
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 11:12:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2BF20605E4
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 11:12:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IE0ARD9ugD0D for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 11:12:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 8DCA1605AD
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8DCA1605AD
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 11:12:07 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 133B74E401FD;
 Thu, 31 Dec 2026 11:12:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id D38B55FB45;
 Thu, 31 Dec 2026 11:12:04 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 88D9C11550051; Thu, 31 Dec 2026 12:12:03 +0100 (CET)
Date: Thu, 31 Dec 2026 12:12:02 +0100
To: Michael Trimarchi <michael@amarulasolutions.com>
Cc: buildroot@buildroot.org, linux-amarula@amarulasolutions.com, 
 giulio.benetti@benettiengineering.com
Message-ID: <azY4LrH3eSJNxnVw@windsurf>
References: <20261230124832.885341-1-michael@amarulasolutions.com>
 <20261230124832.885341-3-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261230124832.885341-3-michael@amarulasolutions.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v3 02/29] sstate-cache: add deterministic
 package state signature script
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026 at 01:48:00PM +0100, Michael Trimarchi wrote:

> +# NOTE: the trailing '=' or prefix match ensures we match the resolved value
> +# line (e.g. BR2_GCC_VERSION="15.3.0"), not the choice menu entry
> +# (BR2_GCC_VERSION_15_X=y).
> +CONFIG_KEY_PREFIXES=(
> +    "BR2_ARCH="
> +    "BR2_ENDIAN="
> +    "BR2_BINFMT_"
> +    "BR2_GCC_"
> +    "BR2_BINUTILS_"
> +    "BR2_EXTRA_GCC_CONFIG_OPTIONS="
> +    "BR2_EXTRA_BINUTILS_CONFIG_OPTIONS="
> +    "BR2_TOOLCHAIN_BUILDROOT_"
> +    "BR2_TOOLCHAIN_EXTERNAL_"
> +    "BR2_TOOLCHAIN_USES_"
> +    "BR2_TOOLCHAIN_HEADERS_"
> +    "BR2_KERNEL_HEADERS_"
> +    "BR2_OPTIMIZE_"
> +    "BR2_PIC_PIE"
> +    "BR2_SSP_"
> +    "BR2_FORTIFY_"
> +    "BR2_RELRO_"
> +    "BR2_SHARED_LIBS"
> +    "BR2_SHARED_STATIC_LIBS"
> +    "BR2_STATIC_LIBS"
> +    "BR2_ENABLE_DEBUG"
> +    "BR2_DEBUG_"
> +    "BR2_STRIP_"
> +    "BR2_INIT_"
> +    "BR2_REPRODUCIBLE"
> +    "BR2_PER_PACKAGE_DIRECTORIES"
> +    "BR2_TARGET_OPTIMIZATION="
> +    "BR2_GLOBAL_PATCH_DIR="
> +)

Some additional thought on this. In order to make this safe, instead
of providing a list of options that should be part of the hash,
shouldn't we hash *all* options, except the ones that we know have no
impact or are separately handled (BR2_PACKAGE_*, BR2_TARGET_*, etc.) ?

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
