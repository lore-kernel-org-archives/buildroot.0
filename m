Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0411606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 13:18:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=UwSaFCMU
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DB414807B6;
	Wed, 30 Dec 2026 13:18:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MBtCYiJLZpx4; Wed, 30 Dec 2026 13:18:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 4DA2D807E1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798636710;
	b=h613Kj3FMlbKfSuk0iKieJsp1GG43Jh377TAqWitrGxkeE8G8TErdROAB9e03uMTOm+M
	 aA52AKPA7IBn3z8PeeTAdsD6l6suhWCbiGjW5rh4A892NIgAAldzrOv+lwXRoIc9R3/UJ
	 T9lXtHokzC9gJy/X3FBp4f7mDtN+rFAURS5Z0zJyGPU8cYH4yny+dSAoQRag3iOtQlNX1
	 xjuJc+n/6s9V+l7Z5H7m/MIk2TH+W1fd5RJanOn8odR/jaHHMhDDNvBI3QYS9Rdonu2Sv
	 HnohIWa3XTOHT15MGvaXLS02DQ3jc9mXauo9kwzJFOL+VXeKlW96tt4nYECgX523IhQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798636710;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=W+2Wzz191PIJO295zPaumcZ1HcWRlo8pX/e3InLiy1g=;
	b=pwl9cZkMjCuKUgBo3ilnxuCabnKLgtcZ0xGPQnq9/R9sWRTj3PE6f8IKIrimqn/n/V8u
	 oRRDgh2fEfQ0oNjZ/EM4K8+/YcQPZ80O9Bb2c5m/oSaIzp7MMJIkT1vpnDKwKY40S4ByY
	 7S2S4ugv/qQbC2xmjuyhKkS1SxfSV8wlNdnAV8sz5DtkwhBMe3iB/u/oyu3Q/KWI5qxmk
	 K7512pTevnZtlYN8ZGSodRo+g4stgFwuHGm9PJdZRRoYMImIehRUEdmL6hSkw8xPLWwou
	 uW3zbZmsFXK1NR/UKg1rhpZCFkv1KAVPMKmTqgjM20oyH1F20hHknm/dHz3LAyce/YA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798636710;
	bh=W+2Wzz191PIJO295zPaumcZ1HcWRlo8pX/e3InLiy1g=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=UwSaFCMU5GyfTqF7VNBFIKvBwy3xTuI715PkQQKjIyylqCi0/fBcj6ZQ3f/d4c/sQ
	 9tU9pVc8rAsvYeYw4QZiYRZIO5Co/5AwnDXx68bu86/smFqXoDXAhj7nXbxss6l+F8
	 8NBstA7L6sNmyyLdCn/wVcqqxt2G6+sQYXRVM7xEmRix7QFXaZdbvQvYiQ3FnFwFqg
	 b/zw2CP7OEQxu5JKDud3xR1d8u+c9qGdWTpikSlvrIu42QXjp1yhljq5x3dPPjQ20S
	 7gkPy7TyRe186QMkTiNc+GsQuLiYWwXkHVfT4OUP0uLnHMEe2bhP9AJuxbTp3zX+XT
	 LEkR0SQu4RmIg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4DA2D807E1;
	Wed, 30 Dec 2026 13:18:30 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 68464D32
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 13:18:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 59F07402E7
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 13:18:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uu7onUyh5Kbg for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 13:18:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9D32C402E6
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9D32C402E6
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 13:18:26 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 349571A1C73;
 Wed, 30 Dec 2026 13:18:24 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id EE5CF604C9;
 Wed, 30 Dec 2026 13:18:23 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id B715011550051; Wed, 30 Dec 2026 14:18:16 +0100 (CET)
Date: Wed, 30 Dec 2026 14:18:15 +0100
To: Michael Trimarchi <michael@amarulasolutions.com>
Cc: buildroot@buildroot.org, linux-amarula@amarulasolutions.com, 
 giulio.benetti@benettiengineering.com
Message-ID: <azUDehxfLivjtPe1@windsurf>
References: <20261230124832.885341-1-michael@amarulasolutions.com>
 <20261230124832.885341-2-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261230124832.885341-2-michael@amarulasolutions.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v3 01/29] sstate-cache: add configuration
 option and cache directories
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026 at 01:47:59PM +0100, Michael Trimarchi wrote:

> +config BR2_SSTATE_CACHE
> +	bool "Enable shared state cache (sstate)"
> +	depends on !BR2_PER_PACKAGE_DIRECTORIES
> +	help
> +	  This option enables a Yocto-style shared state cache (sstate).
> +	  When enabled, Buildroot will compute a state signature for each
> +	  package and cache its install output as compressed tarballs.
> +	  On subsequent builds with matching signatures, the configure,
> +	  build and install steps are skipped, and the cached install files
> +	  are restored directly.

Didn't read the rest of the patch series yet, but there's still no way
to skip the extract/patch steps when the cache already contains a
valid entry?

> +	  Note that this feature relies on Buildroot's existing per-package
> +	  file-list tracking (pkg_size_before/pkg_size_after) to determine
> +	  which files belong to each package. Per-package directories are
> +	  not supported with sstate-cache.

Isn't this last sentence incorrect now?

> diff --git a/Makefile b/Makefile
> index 88e0f7c602..aba5b9513b 100644
> --- a/Makefile
> +++ b/Makefile
> @@ -207,6 +207,12 @@ ifneq ($(BR2_CCACHE_DIR),)
>  BR_CACHE_DIR := $(BR2_CCACHE_DIR)
>  endif
>  
> +# Same for the sstate cache directory: remember an environment/command-line
> +# override before .config is included.
> +ifneq ($(BR2_SSTATE_CACHE_DIR),)
> +SSTATE_DIR_OVERRIDE := $(BR2_SSTATE_CACHE_DIR)
> +endif
> +
>  # Need that early, before we scan packages
>  # Avoids doing the $(or...) everytime
>  BR_GRAPH_OUT := $(or $(BR2_GRAPH_OUT),pdf)
> @@ -215,6 +221,9 @@ BUILD_DIR := $(BASE_DIR)/build
>  BINARIES_DIR := $(BASE_DIR)/images
>  BASE_TARGET_DIR := $(BASE_DIR)/target
>  PER_PACKAGE_DIR := $(BASE_DIR)/per-package
> +# default, before .config is included
> +SSTATE_DIR := $(HOME)/.buildroot-sstate-cache
> +SSTATE_HASH_DIR := $(SSTATE_DIR)/hashes

And that is needed? Why do we need those before .config is included?

>  # initial definition so that 'make clean' works for most users, even without
>  # .config. HOST_DIR will be overwritten later when .config is included.
>  HOST_DIR := $(BASE_DIR)/host
> @@ -500,7 +509,17 @@ export TARGET_DIR
>  export STAGING_DIR
>  export HOST_DIR
>  export BINARIES_DIR
> +# Use configured shared state cache path. The per-build state hash directory
> +# holds the dependency signatures of the current build and is deliberately
> +# separate from the shared cache hashes directory.
> +SSTATE_DIR = $(or $(SSTATE_DIR_OVERRIDE),$(call qstrip,$(BR2_SSTATE_CACHE_DIR)),$(HOME)/.buildroot-sstate-cache)

Hm, why do we need this SSTATE_DIR_OVERRIDE variable? Why isn't handle
like BR2_CCACHE_DIR?

> +.PHONY: sstate-clean
> +sstate-clean:
> +	@$(call MESSAGE,"Cleaning sstate cache for current configuration")

But is this actually useful? One would typically want to clean from
the cache the entries that are NOT useful, not the ones that are
relevant to build the current configuration, no?

In any case: needs to be added in "make help" if we decide to keep it.

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
