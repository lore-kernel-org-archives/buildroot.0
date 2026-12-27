Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8085A606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 17:38:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qEU4NEy2
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4DE9C40534;
	Sun, 27 Dec 2026 17:38:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xFeOWX8KDBxU; Sun, 27 Dec 2026 17:38:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 80F88404FF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798393133;
	b=ncGCO7M6FDSQEris2+PUrJIXe5TXetaauLu0vbuZtgAvIVNHLqUGZmNYGT7w+3RbdgBu
	 Sr6MbQ3wj3HPfhhDIvexx9pXzG7Mapuml78/oqfwpnjdv36sL/rFzwjJYqm4DTsDF4uNO
	 Y18/izKDt6ffqZ7qeperrxi7OSkka3iGhKvjmDR2t6gTePbR25iAONu06RKO+pitqzqNy
	 QHGwSNm4fwehgbzjdUHHy/AtRkNHl0et8r16N9aNoNaf87NBPsim4ujULzdkGC/GtlX+C
	 6rTHseK3MqvQRg6romXHqNS0LHOhAiLegjiLPYn4Q8A/xsrTu3QraemkHwR4L/08+kA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798393133;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=UHeMZVMx8sdDDcRV7+gFFgtHsMlaT/mkNXjrOs+7RLQ=;
	b=X/jD29umOuj5xi9Z8jvoK2RL80J0jrHxmzh8AhbXP42Z/fdDmMxDhSR3Fupf416Dkj00
	 UneJiHtERate+BBwDZG6/VO7zfShhx63L6k4o8lNi0C3F0UyMX8ocY1U95+uLHqzxqYsl
	 YjbVTGDuI+Z5crLdPPhytn6UI7ffv3Z7ieIxj5ILokmzO/1mIGJdvbs/26Wu39oUGvt/u
	 qD600IF1LVDTQZJ+fzZVUrk4/9hCEyPRhqxdKI2kAUwYWxIRGgFk4Mnb+SS9Jv9RcX64H
	 AEqN/yd3BlL7Vhq3xeJ3LbarAyKxgNonovOgFSoqfLyXOdUbl/lixIVhJAINGGa7/Vg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798393133;
	bh=UHeMZVMx8sdDDcRV7+gFFgtHsMlaT/mkNXjrOs+7RLQ=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=qEU4NEy2c0z1M85RPxqwVBRuwzVyuo6/CtRtFi3aq1STs9Lioyv1ljVaNSjXLeFAt
	 fJWw38LX83KRkbCNmXXNnjln1hhRr3zB9ravJit5COw5xwQOWZX+h0kWdWDCXIxt8H
	 COV3BBxj4qjlmCrpDoksi7taKT19wkM08ny5OaD6qqbVh4x6G4kbzg72R5NnPPyCjg
	 oPaWd1SUT1fcfbQXhJstMhW5CVSaX1BjstN7SxBhhgOKG8iaOABdwdtDHcqSWZBntd
	 sMlMnS8KUccZG3UACFpduHz/zCpKNbOteR/EkPtxA51aOpFnuNVMu/VN3oySDJhgGe
	 2oWBBSN/88mLw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 80F88404FF;
	Sun, 27 Dec 2026 17:38:53 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5ED3A345
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 17:38:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 44461605D2
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 17:38:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id li-WzqspT8pl for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 17:38:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org AE256605AC
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id AE256605AC
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 17:38:49 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 13DB91A1C67
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 17:38:47 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id CD94F604C9;
 Sun, 27 Dec 2026 17:38:46 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 97F591155006C; Sun, 27 Dec 2026 18:38:45 +0100 (CET)
Date: Sun, 27 Dec 2026 18:38:44 +0100
To: Julien Olivain <ju.o@free.fr>
Cc: buildroot@buildroot.org
Message-ID: <azFNH5W5f0M33Eh1@windsurf>
References: <20261227142734.773284-1-ju.o@free.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261227142734.773284-1-ju.o@free.fr>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/1] linux: introduce support for 7.3.x LTS
 series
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

On Sun, Dec 27, 2026 at 03:27:34PM +0100, Julien Olivain via buildroot wrote:
> Buildroot commit [1] introduced a Kconfig support to select the
> latest version of each Kernel long term maintenance version.
> 
> Upstream Linux Kernel 7.3 series were announced as such long term
> maintenance in [2].
> 
> This commit adds the option to select the latest LTS 7.3
> kernel version.
> 
> [1] https://gitlab.com/buildroot.org/buildroot/-/commit/5e8705263cf4592d8c02fac71803053e17d4f83b
> [2] https://git.kernel.org/pub/scm/docs/kernel/website.git/commit/?id=5e27fae6ccecb8d85221c87e600e028eec755dcb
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
