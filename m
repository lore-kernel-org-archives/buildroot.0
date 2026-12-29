Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B2E2606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 21:52:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=sRJ+Fanq
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 244424056F;
	Tue, 29 Dec 2026 21:52:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yAs4WDCEdkdO; Tue, 29 Dec 2026 21:52:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 306EC40573
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798581171;
	b=WuXLDbFiQBW0Kd+gRr6xqJz6bk/urh8RR7RDeWU2749NvbpWzi+KAy+fZKuSOVk+GM2x
	 4r05aJm8lrPtnycxrlu7Dk//tDSHOKrX6L0RaP2XAFTu9UpmU1AMW0GNeMbhQqJ6/ZqO5
	 O23gndHXuJJnat2+2icN5ATlRdfIQsjV+HMC9u1h2GzID57VzhzIXb8OmMR1SrmISbiXF
	 6UX0TncWrkFW1tApk/C1gUjuQfbUf/mv/tiQuyRxGvqmC4TKNBi1+SU9KcyMNk++J1R21
	 +a5glWfudesyJAP9csoAQQ6WZkW8zJOxl5pb+g+jdl/HZ+C3emQz01ZR74nj1ZmVdDA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798581171;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=TtGfBbROPFGJHtpbT26C7ZmEx1IbqwtT5u4pThBuj6A=;
	b=QhbEDd4KjcnSxITo2UDtI85x4Ewo8oTfwapsfrHak9WJsdInh+fzKGx9HKnlHgJfHHDZ
	 6VYKLNZcFnHSP+9NCUJBgfIzpUe7sHs3l9MatahUoa/KL79A/7uhIagODACJejzLUY49T
	 N8LoCQ6z+JrnvoG3Ok21UmcHN1CpBwYlCzktaoF/358nPKXjip0p7DmSSmesN1s6YNA2P
	 9rvFFntjtBM7k3dEla3yA7cvHr7WUE6SX9maHcJm99Lx+W8y0VsZczwSC236tbSD8Ldfk
	 3EmuclzA1JJP/HzG04jiM78Ok181oXVFMPPB4ZDPkAM6ZnCZD8AZUGxL1vMHOsDc7VA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798581171;
	bh=TtGfBbROPFGJHtpbT26C7ZmEx1IbqwtT5u4pThBuj6A=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=sRJ+FanqAR7xNZrW8BuGLQdLIvEd69B21E1xcYIItwDwi8vezBbS32e+2Q0Xb0+A/
	 6JQArgulgJLOPBS9LN51KFoRbScochjA62K6mVwIcy/inyKlfHEyBYmAWmclzRD1j1
	 xR7KhgsTx7lDDcfrxcZprm426wMHkrn3yUlIgMx/aHwx9LljL7cLFekipHzMY2bmIO
	 OweKbK8w3ysifuA782S5mBR82e8kZfBSMXhatGWAU1axhEszA4rGwMyyaQ1y7pTMye
	 6Zu7rp9lcX5fTAD1VNJDozRMBn6IJaELB7ZdhQIDm18093Y/1x6gyUSWnW7MdnvKyc
	 vPjSSAIKoclwQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 306EC40573;
	Tue, 29 Dec 2026 21:52:51 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B8447760
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 21:52:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B542E80AA1
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 21:52:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PfAptn0AvXC8 for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 21:52:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org BAB6480880
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BAB6480880
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 21:52:48 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 33459C1BDE2;
 Tue, 29 Dec 2026 21:52:45 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id C20FA604CB;
 Tue, 29 Dec 2026 21:52:45 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 3F7EF11550051; Tue, 29 Dec 2026 22:52:39 +0100 (CET)
Date: Tue, 29 Dec 2026 22:52:39 +0100
To: Thomas Devoogdt <thomas@devoogdt.com>
Cc: buildroot@buildroot.org, Hendrik De Vloed <hendrik.devloed@dekimo.com>, 
 Thomas Devoogdt <thomas.devoogdt@barco.com>
Message-ID: <azQk2-LKVKKmrgiu@windsurf>
References: <20251223221507.62183-1-thomas@devoogdt.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20251223221507.62183-1-thomas@devoogdt.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/efitools: new package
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 23, 2025 at 11:15:01PM +0100, Thomas Devoogdt wrote:
> From: Hendrik De Vloed <hendrik.devloed@dekimo.com>
> 
> The efitools package provides utilities for managing UEFI
> Secure Boot keys and includes sample EFI applications.
> Binaries such as efi-readvar, efi-updatevar and
> cert-to-efi-sig-list are built for the target system.
> 
> Inspired by https://lists.buildroot.org/pipermail/buildroot/2018-July/213212.html.
> 
> Patch series can be found here:
> https://github.com/Wind-River/meta-secure-core/tree/c4f7798/meta-efi-secure-boot/recipes-bsp/efitools/efitools
> 
> Note that 0001-add-binary-only-make-rules.patch has been moved to
> 0018-add-binary-only-make-rules.patch, because two patches start
> with 0001, and buildroot prepares the lowercase first while applying.
> 
> Signed-off-by: Hendrik De Vloed <hendrik.devloed@dekimo.com>
> Signed-off-by: Thomas Devoogdt <thomas.devoogdt@barco.com>

The packaging looks mostly good, but I have two major issues with this
proposal:

- efitools has seen no commit since 2020 in its upstream repo at
  https://git.kernel.org/pub/scm/linux/kernel/git/jejb/efitools.git. It
  feels like it's completely abandoned, even though it is a critical
  piece for security.

- you have more than 20 patches, many of them have not been submitted
  upstream. I see Thomas you did post at least some of them on the
  mailing list. Many patches are marked "inappropriate,
  embedded-specific", and this justification while used sometimes in
  the Yocto world doesn't fly in the Buildroot world. We want changes
  to be upstream and there is no reason for changes to be
  embedded-specific.

There is at https://github.com/pbatard/efitools a fork that received
updates 2 months ago. They even made 1.9.3 and 1.9.4 releases. But I
don't know how trustworthy this "random" fork can be.

But clearly 20+ non-upstream patches on an unmaintained piece of
software, that's really not good.

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
