Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCDE0606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 14:57:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WQd1xLq3
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 86978406BE;
	Fri, 25 Dec 2026 14:57:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lSsPC1ZqclWe; Fri, 25 Dec 2026 14:57:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A3F87408A2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798210655;
	b=pySPgMe5CCvfnnhSg509ELIQMDRBzmfQHYH2N0QauXoUWAmizFumIoEFHeNpKpru7o/h
	 IvnD1Pb35Y3FG1wBKpRKdMPDBSflPUyyO42/0cG/SEno4Usj3M4JxDtxId5Pki8aUA6aJ
	 8yd2wmKmgcIVrk9fEV1r0tbUGvaBImcdIRAo6y8H6CtomQUuYfcv9tJ1TvHlRCccITFa3
	 6sN/GJnfUXHUSnHaCe0Oro57o0D+bS9S8yGbTcwzUp86ckttaSLP6UCZGEhWLWMwJUOjQ
	 b3J0lGCC8JZ1kJs1g325sN4p/ky1j1tGzLlrP7dBePxqOPbmIA41vI75xXQxtGoSCeQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798210655;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=r+Hj4YaCinqEVg0JodeHRrpKmlF9ra4OlMBQu98zgyg=;
	b=TeT03c7AJnRNt/2vMP/C4DmPDtmneCVjy7YGCikGHvoD6e/z3eUY6g24/JlE68MtHZeE
	 DHVYmgen+tojNJi//JhMi/kawdhYBrK7oGIsgYXt1PtVEXSyTFyRw7qp0xUcXIc4W2T6S
	 oGoI95eEjC4coTv77pzbxXH5EWtYak35m7AJjYaH246dyLl8Z3U7RXwxkMKuECg9Ucei/
	 3Qijhnc+XA62YeQaFAKqs6tF1abcj3A+/74coHZZK4D/4MzZvzOZvwywWIuaNe1JssHCG
	 I6vA/CWIMVtcnXsfOwX46sSnpav5HHt63JFgDTHomc3IikGKVsDnf2+2GgyPsBaI3TA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798210655;
	bh=r+Hj4YaCinqEVg0JodeHRrpKmlF9ra4OlMBQu98zgyg=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=WQd1xLq3IY9JXJXZOS/36yZNttECZPytW0L53tsLpgh2OsbnIvPjrIW65j0rPt2iW
	 gpe2FM7c0GLLotD/ovhK4zbGcOtUf1c37OOCJiUmQnQ88WWuUYDN3X7YypaUnpnAdy
	 FboeLe7Zthv1iJJpsaMGB6cBJ2L8stxOOqs50wandHiPMaD0QFRwdxNIbvfltFOK2P
	 Ro4ij9Mj2ClOkK68J41WNRyF8+2X+hAqRW/SKXt6i3GBHX+QwNkzvVf58dRBvNFOXc
	 B837ToG+XsXTUQhIef7qNGwx7AvbDKhRhxsusRn/4bNsC0atN4M7XH8Ruxs4NpVOca
	 AiONGC2JIrazA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A3F87408A2;
	Fri, 25 Dec 2026 14:57:35 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5ACC7345
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:57:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 40676400A9
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:57:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5vI431AdW73d for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 14:57:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 58FED40079
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 58FED40079
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:57:32 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 3FF701A1C09
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:57:31 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 0C1C7602EC;
 Fri, 25 Dec 2026 14:57:31 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 4139011550051; Fri, 25 Dec 2026 15:57:30 +0100 (CET)
Date: Fri, 25 Dec 2026 15:57:29 +0100
To: Marcus Hoffmann <buildroot@bubu1.eu>
Cc: buildroot@buildroot.org
Message-ID: <ay6EIsymZOe7dKYs@windsurf>
References: <20261212202938.17878-1-buildroot@bubu1.eu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261212202938.17878-1-buildroot@bubu1.eu>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] boot/grub2: honour BR2_SYSTEM_ENABLE_NLS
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 09:29:36PM +0100, Marcus Hoffmann via buildroot wrote:
> grub defaulted to NLS enabled, even if the global buildroot option
> disabled NLS. This installed ~6.3MB of message catalogue data onto
> the target if BR2_TARGET_GRUB2_INSTALL_TOOLS=y was set.
> Pass --enable-nls/--disable-nls according to the buildroot global
> NLS setting.
> Also add $(TARGET_NLS_DEPENDENCIES) to grub's dependencies now.
> 
> Fixes: https://gitlab.com/buildroot.org/buildroot/-/issues/60
> Signed-off-by: Marcus Hoffmann <buildroot@bubu1.eu>
> ---
>  boot/grub2/grub2.mk | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/boot/grub2/grub2.mk b/boot/grub2/grub2.mk
> index d34415d467..9edd5dd92e 100644
> --- a/boot/grub2/grub2.mk
> +++ b/boot/grub2/grub2.mk
> @@ -19,6 +19,7 @@ GRUB2_INSTALL_IMAGES = YES
>  # 0002-Revert-configure-Print-a-more-helpful-error-if-autoc.patch
>  # Target grub2 package doesn't use autotools-package
>  GRUB2_DEPENDENCIES += host-automake host-autoconf host-libtool host-pkgconf
> +GRUB2_DEPENDENCIES += $(TARGET_NLS_DEPENDENCIES)

I don't think it made much sense to have this dependency added here,
in the middle of the stuff related to autoreconf. So I've moved it
further up:

 GRUB2_DEPENDENCIES = host-bison host-flex host-gawk host-grub2 \
-       $(BR2_PYTHON3_HOST_DEPENDENCY)
+       $(BR2_PYTHON3_HOST_DEPENDENCY) $(TARGET_NLS_DEPENDENCIES)

Applied with this change. Would you mind taking care of closing the
Gitlab issue?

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
