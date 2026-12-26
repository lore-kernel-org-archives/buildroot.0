Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7B18606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 11:24:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=DX6BO/rN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 77AB0403F6;
	Sat, 26 Dec 2026 11:24:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LqoF6uGhrXRm; Sat, 26 Dec 2026 11:24:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9B50B4055C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798284274;
	b=LhkFKN00eceqMSgVV4QBgNfykKjXYZtCt8vPYdNbnFc8bfYmJhy+LWLq4XDmNZ0O75le
	 RcQSeJ+YtKScgMQuneFfVXyikNMP1hrirn7WEWi8VeB9K/uvw6XrFhWiLebjg9NC0eyd0
	 lTieRUDY/kXCOtokVFH2KlsUMfNlU8AU0w94ziNIhV0pxGorJgp2qbVQGdEabjq44zkUv
	 zucy5FEiuZ4xI+cipPluQAf8LWsLBG5YKcGOuV3OG8dGNhojfmWiMNiA8fYepUy7DRUTB
	 Js7sNY21hEKVxdNfRZDJNGHMH/Fw482301rCkqwbA/wfXsWxM0osgGPJi58O/Y/iaCA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798284274;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=tFpHB1rs/oO4poYvB73sY8F/tmafiTfMFSTXcAR6ybA=;
	b=oMsHWbIABcti/q2RJceKYa08WF1WcVwW9ju49w+RaopzsuGzF8zNWlUmq4rk1AjgA2FX
	 sHoKSKZbizVbMW/3pzVlbZ9KiHLz2C8R0TRNGSSqAEFUCxontF4FL+plWVhCcqwuwNItB
	 IymmLDIMP0vF2yW/f+mNy2xCyHfCoU8OSOwejWt9oxZsXRMXRqjZe/asM/lXNTJvjQrJv
	 hEhlJqXJeLZPPfwhEBNagcSmwXSnJ24PrhGwdxOoiUIpCXQKzXEfCvfHfa4dZW/GKRXlr
	 qwycoO+u31Qk9q1t8kU059cE6uLKy+n6KOt0PkkBEhO5xmRYmpU+oDqJKW22GdLJ/OQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798284274;
	bh=tFpHB1rs/oO4poYvB73sY8F/tmafiTfMFSTXcAR6ybA=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=DX6BO/rNlBRylt/tvU/qTykOUMu8+e1C6/SE2zrnKxzxAkl2hdMS+mqlB3jj/46d0
	 fdin+SkwVg1ZDTt42O6jygOCrEJAu7sQL7rwlbF2RcmFandl2VtFf7ufodJYZTkyhf
	 ADnQgkXDxhqOJnzDtQt2TVuldjymLLmxl7QsWoTTUh1TV1njDIE5Zz4IxGyfsmtDiI
	 X1gh/BaXD4ZfHkl69BWSEG6TLEuPFTSfAwqlRc/26CQEsnsFnkJVcTa3sykt2q1jQE
	 cayV65DR/gm7mWp58yIdhqDdGfZIrfhgyaDjqIvOND7ebv+Z0jkrv+FH4/lX+FDs+N
	 /OTWiyG7Bibwg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9B50B4055C;
	Sat, 26 Dec 2026 11:24:34 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id BE6CA2F5
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:24:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A46FD4055C
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:24:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ukQ4PZYjbzs4 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 11:24:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org CE412403F6
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id CE412403F6
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:24:31 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id D08BC1A1BD4
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:24:29 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 92620608A6;
 Sat, 26 Dec 2026 11:24:29 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id A1FA21155006C; Sat, 26 Dec 2026 12:24:28 +0100 (CET)
Date: Sat, 26 Dec 2026 12:24:27 +0100
To: Jean-Paul Etienne <fractalclone@gmail.com>
Cc: buildroot@buildroot.org
Message-ID: <ay-hfjUB1H99B9ms@windsurf>
References: <20261208-rock-pi-4b-v5-0-d7b535efcf14@gmail.com>
 <20261208-rock-pi-4b-v5-2-d7b535efcf14@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261208-rock-pi-4b-v5-2-d7b535efcf14@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v5 2/3] package/radxa-firmware: new package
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

Hello Jean-Paul,

On Tue, Dec 08, 2026 at 08:34:01PM +0100, Jean-Paul Etienne wrote:
> +################################################################################
> +#
> +# radxa-firmware
> +#
> +################################################################################
> +
> +RADXA_FIRMWARE_VERSION = 0.2.44
> +RADXA_FIRMWARE_SITE = $(call github,radxa-pkg,radxa-firmware,$(RADXA_FIRMWARE_VERSION))
> +RADXA_FIRMWARE_LICENSE = PROPRIETARY

The licensing of these firmware repositories is really crappy... Not
even a file telling you that you're allowed to distribute those
firmware files.

> +ifeq ($(BR2_PACKAGE_RADXA_FIRMWARE_ROCKPI4),y)
> +define RADXA_FIRMWARE_INSTALL_TARGET_ROCKPI4
> +	$(INSTALL) -m 0644 -D \
> +		$(@D)/radxa-firmware/lib/firmware/brcm/brcmfmac43456-sdio.* \
> +		-t $(TARGET_DIR)/lib/firmware/brcm
> +	$(INSTALL) -m 0644 -D \
> +		$(@D)/radxa-firmware/lib/firmware/brcm/BCM4345C5.hcd \
> +		-t $(TARGET_DIR)/lib/firmware/brcm

These files are also provided in the repo of
package/armbian-firmware/. Could you check if
package/armbian-firmware/ could be used instead (of course after being
extended to cover RockPi4?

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
