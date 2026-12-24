Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54C37606A322
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 08:50:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XwNl8t0U
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 219BC40D18;
	Thu, 24 Dec 2026 08:50:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 47MT0BgYhYro; Thu, 24 Dec 2026 08:50:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2BC6840D24
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798102238;
	b=kMNl1N6gfCvThIjFdg292/UhQp4dk8edMG3LTYRuR5fK2JpJjiIv/xCBmhOILon6BmCo
	 gOeKhujMV/J896cfINAuDvwYXp7FOl6ELugyV60KswpyzWr1SBpmioLnzpaN9o7ksTPNA
	 w4L3dzaXWpxQDn3csgc9PPpCE6qVTKwp+7OhEH546k8a/P9zfS0cjnOdQRI1CdElxUsB5
	 6jXMOxdHS1J0HviWKxHz4WE0XHHdtCMg9CCPVA4d3CTRQA1Ep/qdyrPjt6Wp1B4DnKM3R
	 S2003xR8eA5NqfouYTAfeZcrZMQPclJrLI8Kcy3N1X2EIUW4L6RAtAme8MP2GK7W/ag==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798102238;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=JpHwkpAiD0WmQFtJsjXN4x7YYlEXPgTfYckdrtz3RkQ=;
	b=JF9GNwd2wV0uzwbKWmUKkdE/9YSEkpzmejPPQ9OyKazTdw9ZT8Oy1zZ3QBo7o9kmPS2R
	 +6pjnRkS7Ov7j+uC356R8z2vRtQMMwXrvoRj32wJOPV6hLRI2iO/fCMQiwYnhEw/QqBgV
	 oPsLu7pkmYsJLjvpUg6nHLFm7TOgBwcvPaVLA+gQIlQRzsEOtlVgBX/FoE4QAgJUMH+cH
	 JZMBUYeIURwgQVROU6uY3o3jTjRpSLrWCnffnFeF2UHGqAMoXWeQa+28bY4rzSCTIPGmk
	 c7gq0U5hXZUztKhR6t+YjVBIUhnu0pf3F9CBmarX8TUhzS1f8mYxKkeu7lciRg6QcDw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798102238;
	bh=JpHwkpAiD0WmQFtJsjXN4x7YYlEXPgTfYckdrtz3RkQ=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=XwNl8t0UcugyK4G5vZrtWCF/7lUGPETwgWfWO9VrCIHdpzfSXoNa8xvSit8fzJ0w7
	 yUuhUhCSZRyVk3+2x4gmpkGN/IzPmKm0m+cs9dOxKOtU/SZBDVV6c6R8TyJDSV/coS
	 tzAswMi6a2uGxJy/asjldAfS47gFKDX5hO+tf5BzqE/QcXKJmS3x9gz3tXvMfe1SPo
	 lzJsBxiiOGGQ5CymfYDpxbpyHF62wshsdEzBmAt+GbDlUDKFK/Ytt+2FEY5LgCfaFL
	 6bb8xpgqk/PJbSBeorqxxIrxlJJ2ObhK8kLb2sm7v0r1mNRQRqCPFgDxOyU8cZjJ4O
	 9mgy9cS41+xeQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2BC6840D24;
	Thu, 24 Dec 2026 08:50:38 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8EDFB2F5
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:50:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 808BD4042B
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:50:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4nfiD0rsIleb for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 08:50:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 0DA8B4008F
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0DA8B4008F
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:50:34 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id B64C11A1B49
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:50:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 7D444604ED;
 Thu, 24 Dec 2026 08:50:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id D4D84103C0F9C; Thu, 24 Dec 2026 09:50:29 +0100 (CET)
Date: Thu, 24 Dec 2026 09:50:29 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Fabrice Fontaine <fontaine.fabrice@gmail.com>
Message-ID: <ayzc0bqGQvEA0Byn@windsurf>
References: <b1b07d25df0bbd4c0ad6d46f9f162bbf20d4d350.1798058051.git.giulio.benetti@benettiengineering.com>
 <97b07f4a68c37e8b2a97b8a18f8455678d7fa44f.1798058051.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <97b07f4a68c37e8b2a97b8a18f8455678d7fa44f.1798058051.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 03/10] package/lftp: fix build with LibreSSL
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 09:34:38PM +0100, Giulio Benetti wrote:
> The OpenSSL 4 backport made the subject and issuer pointers const.
> LibreSSL still requires mutable names in X509_STORE_CTX_get_by_subject.
> 
> Pass the names directly from the X509 accessors to keep the types
> provided by the selected TLS library.
> 
> Fixes:
> https://autobuild.buildroot.org/results/a5624ed0afa0dc99f297220da4d2fb5b3967eafb
> 
> Fixes: a16d792813d4 ("package/lftp: add support for OpenSSL 4.0.0")
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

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
