Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB601606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 15:52:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=KMuvwDfC
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 963686062A;
	Fri, 25 Dec 2026 15:52:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rB6zR6mjNDUz; Fri, 25 Dec 2026 15:52:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org AC57E6062C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798213971;
	b=mb9gaQyqCPigYjy2XE9N6yh7bkB+ja18XZsSITdK7laFh89wZNFsKT6NlnmBGrD1RFLk
	 KP2UPMsMBjDufnigvcA5qDelL8EplGjoSM8cpbEzqK+nNzS89oM4Xue83VCfiNXtT1qs4
	 uCsSYLJ9QEyTdZ4gce5P13jWNQXhlB7sOUSGDyhHNnT2IC4B2CQTClszgAau2jNbPeWcn
	 0wFHgrcs8T2A0rIfz5pg+PeFtPMauXkVjv6lEq8dYFy8uurjldoF3+/Oew8xy7cBEe1/I
	 rLH5Thpyv1CBb4P5eAXf7MxJ43DvHACfTDEm/XoYwFJPNApk1IEad5CBZw/tYKRmp+w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798213971;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=os3NqBJOunpwNYcaJEqi7cUHDnH77DDmGHyS/FsIaX4=;
	b=Rjzsc/u1Sdlm2oihsbfGSuATLp2Ce6LdX+CuZJyNCnUdMQ3ueEIOwB3TlaKOOkTOOrj/
	 31EGPlmviWFRPOCZBBHCZNTImZ0xLUatOY4n1w/Hs7kjZiNbYMLv0ap68gKJJ4GWyg0mw
	 5lWT9z+1HoMnWs0tHxFPyBH+yLKuHJZhTwitPL1XPdCydBH9jkULMfExIrwxdwXvhKmsE
	 ZFqiJKVpAuGoId+GRZnk/6FyVL5yvmvMFQQCVDJuR2mPtO5w/N3irripqog/E/1zSC76r
	 DFkvKB4AyrT/m/yYBxpN2gr+WeNTFltwTW9/K9SwHxoWPrAptcBlVTPUBtqcAZi2b/w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798213971;
	bh=os3NqBJOunpwNYcaJEqi7cUHDnH77DDmGHyS/FsIaX4=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=KMuvwDfCp/CTqrTFp211AGp2SUuzyL7+u7n2L3hPrnbA8RtHX3XENjzSN9QNuydFj
	 /xXnRVZUas9DOnfvtuPxNAoUl/2sEGrt7H594W/vgF3RG3+7qthvmQwfh3xwUaHwbB
	 /cmleb9mOpi817JnrHpd1/4ea/3NX9bjOVojCVB08VDOCtOl3ETrKoRpNnKWNqiiXW
	 oodiqDU55D8cX6uFKNNOB61M5CKEKoF33nW53YE4d2QzSSe7owVXqPS1GUccvCyZOA
	 oXqPfq4skIDjvjW4BoD1VYkrB/kYGhLFI4by96ZFwlqnMr2mu9VCA3Qe4V0KHmWNOm
	 GWjv5nbgA2VAQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AC57E6062C;
	Fri, 25 Dec 2026 15:52:51 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id CA91422B
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:52:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A785D60614
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:52:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0jRgnBzRrjJF for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 15:52:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org AA5A960601
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id AA5A960601
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:52:47 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 828841A1C0D
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:52:46 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 50578602EC;
 Fri, 25 Dec 2026 15:52:46 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 7DA3711550051; Fri, 25 Dec 2026 16:52:45 +0100 (CET)
Date: Fri, 25 Dec 2026 16:52:44 +0100
To: Julien Olivain <ju.o@free.fr>
Cc: buildroot@buildroot.org
Message-ID: <ay6RSL1xw_LXtRIo@windsurf>
References: <20261220210712.230470-1-ju.o@free.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261220210712.230470-1-ju.o@free.fr>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/1] configs/*_dev_defconfig: remove
 defconfigs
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 20, 2026 at 10:07:12PM +0100, Julien Olivain via buildroot wrote:
> The following *_dev_defconfig are selecting many development packages:
> 
> at91sam9x5ek_dev_defconfig
> at91sam9x5ek_mmc_dev_defconfig
> atmel_sama5d27_som1_ek_mmc_dev_defconfig
> atmel_sama5d2_xplained_mmc_dev_defconfig
> atmel_sama5d3_xplained_dev_defconfig
> atmel_sama5d3_xplained_mmc_dev_defconfig
> atmel_sama5d4_xplained_dev_defconfig
> atmel_sama5d4_xplained_mmc_dev_defconfig
> microchip_sam9x60ek_mmc_dev_defconfig
> microchip_sama5d27_wlsom1_ek_mmc_dev_defconfig
> microchip_sama5d2_icp_mmc_dev_defconfig
> microchip_sama7g5ek_mmc_dev_defconfig
> 
> Quoting the Buildroot manual [1] about defconfigs: "No specific
> package should be selected: the configuration should be as minimal
> as possible".
> 
> Also, those defconfigs did not received updates in the past years and
> are all using end-of-life kernels (ranging from 4.19 to 5.15).
> 
> All those defconfigs still have their "minimal" counterpart, without
> "dev_" in their name, with the exception of
> atmel_sama5d27_som1_ek_mmc_dev_defconfig
> 
> This commit removes all those "dev" defconfigs.
> 
> [1] https://gitlab.com/buildroot.org/buildroot/-/blob/2026.11/docs/manual/adding-board-support.adoc?plain=1#L14-17
> 
> Signed-off-by: Julien Olivain <ju.o@free.fr>

Applied to master, thanks!

Best regards,

Thomas Petazzoni
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
