Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FD0F606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 22:44:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=DBcvuzkc
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 65BEA6070A;
	Tue, 22 Dec 2026 22:44:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aVPlpXecYAKI; Tue, 22 Dec 2026 22:44:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 806F4608D9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797979497;
	b=aXjWEImD4F1CkxJ49agILaou04fvpQVU61ffjMgeGzNCXWDtcwyyVbq7LTCiZMR1z+PE
	 Te+2enBgV1Ir2abfgOH1VlNjO8OxGWkdNGH5AK1QLe3QKGBQ2b8sQEZZ715yOaAsqz52c
	 P9nVPV3yTCOzOdlPr1pDFQZ9hQdb57zBe4omiDBv2enkPkmSXsrQ9/ZlwToLWCfwO1Esi
	 Mao6N/LfB9c+HSINFps8eGsNHQMMErwRu8POY/XS2s5CgsTWzm+D7WQ6qfiiyXtazLR0j
	 NDlKUvAgXgJDnTZ5PxenX/uuEAjj9oEnQKjW/acOF26WlPy+5lk+AH+SCKlbD8mXblg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797979497;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=hAAcBQEyjf0cGkA1CngxePtfCzAcVyhXdy6uVEIziLY=;
	b=jKVB8echKAudaUQPoPCYJ0sKH74ALWH74jYmxJ861B1KdlbBvcS0D2nUruhex68nte2N
	 2Cu3HXWesjYt6J3pFb/2shoeahsEtEXKx55CwCcRQ7d65xI0tFU+AMHIaM8GAcyHwoFSd
	 h8KeEIzNqoS6Rufp9gj/2qaAjy1LqZJKUr7ENdC3PWo9yclkcQdQAjBsQS6bz9qISXUMj
	 zBTWgQRZMOq1wsGU+evTS3+EE+fXPM59JsYT37EOY0MD3wqus3XvoxwHAuHxBs0qqWARY
	 CVr84aP1kG/f0KpqmgEjWwvbgy4Nk4p6hxAszj7ACFcbQxzgXcoeH6vXvgGq7r8ovlQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797979497;
	bh=hAAcBQEyjf0cGkA1CngxePtfCzAcVyhXdy6uVEIziLY=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=DBcvuzkcRcIPshb5QTr0/9UQCH+gPXzzC6Lg9uq8cnc0DsYr38kZ82PMbdV9X6Zu5
	 J+2V4nEke1MbDfMWElr1zd+qGvlvAcU1/nhPu3LsV4zPqnJEEPuoiYb7ng2GGM/F6r
	 Jn2eGdnMPQVPEHmXSEnpzjhCTUGhb5GQOAT7vA45N2lE81PiHAHLTiKke/jkgut10t
	 pHIYk+MecDcoUEzDDNSHoMWHi2hZYFyPMdUwFh35o/P+KDAI9MF0fXEiqFu086uqIj
	 lmschRi0ucj6EjgSC6dQXAaJuGi490V9DNzKaWv80jHxns7X1kCQinMl57f83BMmEI
	 wS4194xyuvGJA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 806F4608D9;
	Tue, 22 Dec 2026 22:44:57 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 68C6F3F0
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:44:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5A46A40201
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:44:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Blq_5cZhQeCv for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 22:44:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org AC2364029F
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp2.osuosl.org (Postfix) with ESMTPS id AC2364029F
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:44:54 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 3FD954E419EE
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:44:52 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id F2F4B602E5;
 Tue, 22 Dec 2026 22:44:51 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 51ABC103C0F83; Tue, 22 Dec 2026 23:44:51 +0100 (CET)
Date: Tue, 22 Dec 2026 23:44:50 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Message-ID: <ayr9W8qhL6JxXQKG@windsurf>
References: <cover.1797694348.git.giulio.benetti@benettiengineering.com>
 <f0fb9bd40bf0f5c1f979b1dbf904b89fa8ff8d8c.1797694348.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <f0fb9bd40bf0f5c1f979b1dbf904b89fa8ff8d8c.1797694348.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v3 07/15] package/lldpd: fix build with
 kernel headers >= 7.0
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 19, 2026 at 04:32:38PM +0100, Giulio Benetti wrote:
> lldpd uses SCHAR_MAX without including limits.h. linux/ethtool.h used to
> include it, but it doesn't since Linux commit a8a11e5237ae ("ethtool:
> uapi: Use UAPI definition of INT_MAX"), so the build fails when
> BR2_PACKAGE_LLDPD_DOT3 is enabled:
> 
> interfaces-linux.c:391:51: error: 'SCHAR_MAX' undeclared here (not in a function)
> 
> Backport upstream patch to fix this.
> 
> Fixes:
> https://autobuild.buildroot.org/results/683/683b8f75f09dd68551ae33364335c9248f58a76b/
> 
> Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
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
