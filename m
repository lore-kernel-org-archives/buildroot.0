Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 119AA606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 18:22:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=puxDKUpG
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D685C40586;
	Sun, 27 Dec 2026 18:22:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h9Ode_50eByq; Sun, 27 Dec 2026 18:22:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D4EDD40592
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798395763;
	b=UTFEu8uTPs5AoNW4s3yd6F5XjYowHAKEXT62OULVDySeKH1bhk2uFqYlKeoSp5q5v8VX
	 gSQYtAqiTMsOJHmTu+u/W/BIvpFV4Ij+8rxYYzmU+akLVfHlh4Ze2IItr0aQmahAZuRS/
	 f0i1JoL5c75+3f/rpNaZU0NtiLilZuaP6IAc9ti8Noj9sqiQW9yJ+C6WuLhrkNCh5M4W2
	 voDoHzY/rOROF47WZNkzTyEtMY+0Ol1Fs3QCbAlwOnc1au+IPUv1iyrEytgJZUkADgP6t
	 n9S0qPMl0sAgRc+jm9CjgTOKbon3KuS/VHNpjKBJpaLgOMTQZ3z7FKkJjAv9w0UCNNg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798395763;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=dQQXSignp4KZER479sah/vXpswmR0hw1DC8pDHmR7Q8=;
	b=o8RtpTSSUCPA0c7q5A3E2d5Sc6f6JSQW2D/KHh6EhzLqNa6i321tQj8CSAoLRliA/e8r
	 oy8D49cOKLM7gxcOkhJXAGq523vSQrRu3GNZhndnNhUJRELXwk7ejQBrokySZAB59qCMF
	 dcBE9aCA5usB6HsXwrEh66R5sxnYSPNFQTNVIkGKl8SRUwLfScPlf6/kwqvPYpqLFXCSQ
	 yp8NZR2+GbVf6ew3lw5v62ibo8YNIvFwBjY9pTkODg7EM9QFX0MWJLu3ZmPU11W1tvAlM
	 HtLRWjRgLlEG+X7NTprIl7RXLrcQMG4pDXg+MDpuYtNf3zYTyOC+SZ1aAFZW5MbcJBw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798395763;
	bh=dQQXSignp4KZER479sah/vXpswmR0hw1DC8pDHmR7Q8=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=puxDKUpGMOlsJNJjuoI1RyKjxBrMM5TIQbvAawdI5kSX1l4hntAysYStU+I374yu8
	 vo9fwcrJWUOQLmoNRb6CqsLEqQLRucwg3HjrHKxVPhJAdqfKDwIOAOz/9boH4HVHtv
	 1x/3KNINFA58Ir1Nkh6iIwPSq64D+P3YsQVq+fC5faS3qD85sOQx1zP22Ls0qkrOjM
	 EkL446FUaz2KWk3dZj8ywniNoG5gkIolo75vZQxa0++1Hc/5f0mWC8iwyIY7yKy44j
	 TeBAXIeaQ3M8tfl9V7usmWzx6iVvmjGKBXZFaBVaDpiOwy2Ne8Z0OoLH4KfwZY72DJ
	 BCbW/D7Prku9g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D4EDD40592;
	Sun, 27 Dec 2026 18:22:43 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 96F37A66
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 18:22:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7D22940586
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 18:22:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id viCQ67kkhY8Q for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 18:22:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 88F3A40592
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 88F3A40592
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 18:22:40 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 66480C12D45;
 Sun, 27 Dec 2026 18:22:37 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 89F2D604C9;
 Sun, 27 Dec 2026 18:22:38 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id ADFDA11550051; Sun, 27 Dec 2026 19:22:35 +0100 (CET)
Date: Sun, 27 Dec 2026 19:22:35 +0100
To: Fiona Klute <fiona.klute@gmx.de>
Cc: buildroot@buildroot.org, 
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Romain Naour <romain.naour@gmail.com>
Message-ID: <azFXFgyRhXfWbeT1@windsurf>
References: <20261215135247.1198535-1-fiona.klute@gmx.de>
 <20261215135247.1198535-3-fiona.klute@gmx.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261215135247.1198535-3-fiona.klute@gmx.de>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 2/3] Makefile: build SDK archive in a
 reproducible way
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 02:52:46PM +0100, Fiona Klute via buildroot wrote:
> The mk_tar_gz function in support/download/helpers already exists to
> build reproducible source archives, reuse it for the SDK archive.
> SOURCE_DATE_EPOCH is only set if the build is configured with
> BR2_REPRODUCIBLE=y, use the current time otherwise.
> 
> Signed-off-by: Fiona Klute <fiona.klute@gmx.de>
> ---
>  Makefile | 11 +++++++----
>  1 file changed, 7 insertions(+), 4 deletions(-)
> diff --git a/Makefile b/Makefile
> index 4a45cd2a2b..c8cd90c7a9 100644
> --- a/Makefile
> +++ b/Makefile
> @@ -627,10 +627,13 @@ sdk: prepare-sdk $(BR2_TAR_HOST_DEPENDENCY)
>  	@$(call MESSAGE,"Generating SDK tarball")
>  	$(if $(BR2_SDK_PREFIX),,$(error BR2_SDK_PREFIX can not be empty))
>  	$(Q)mkdir -p $(BINARIES_DIR)
> -	$(TAR) czf "$(BINARIES_DIR)/$(BR2_SDK_PREFIX).tar.gz" \
> -		--owner=0 --group=0 --numeric-owner \
> -		--transform='s#^$(patsubst /%,%,$(HOST_DIR))#$(BR2_SDK_PREFIX)#' \
> -		-C / $(patsubst /%,%,$(HOST_DIR))
> +	. $(TOPDIR)/support/download/helpers; \

I don't really have a good suggestion, but it feels a bit random to
include support/download/helpers here in the middle. But OK, why not.

> +	cd $(BUILD_DIR); \
> +	TAR="$(TAR)" \
> +	mk_tar_gz $(HOST_DIR) \
> +		"$(BR2_SDK_PREFIX)" \
> +		@$(or $(SOURCE_DATE_EPOCH),$(shell date +%s)) \

Are you sure date +%s is the right incantation? My understanding is
that date +%s returns a timestamp in number of seconds since Epoch,
while mk_tar_gz expects an ISO8601 date (YYYY-MM-DDThh:mm:ssZZ).

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
