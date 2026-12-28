Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ED65606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 13:24:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MVMTuwci
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 26504405C0;
	Mon, 28 Dec 2026 13:24:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bYpwDyl1_zJf; Mon, 28 Dec 2026 13:24:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 96A5A4052F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798464256;
	b=BaEEVee2IY+EKhlYTkOzsYbnWGFPNPVxG2rPR9FnLySVKX5p1IMNazXhio0SOzLhN6P/
	 2QueMWSJqoXSblB04oMTa8ZoGYCtMml3nbl37g94W5d4a++ElMgDxU0Ur5VvaOHQNGhaN
	 eK0RB/rYnleEUUahGY7KVK7P4t+3EAZBEALssjhvLjJX1vFUUjjW1GSNYm7Gkg0at+5Xw
	 nj1eezCT8czUe8ClABo6lkiRStP9xM2JS7GGYFSng/WXpLAWdPvaU7Qca/M+a7UxeAPR6
	 nTPHCN5v+u2qPt8SumVLPmsYFbT6E7nFsDdJxuzUi/hmTQJAbt1wUTfxTczS6ljgl6g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798464256;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=P+kSuZoUqNex1+o0qe1EBT5ko3MEgcipAGRkDX4BHw8=;
	b=NcFvjXJ85QoHqtI2yXW01E/fRTpjvqkAfAH6PffT1ZK2YR5aG6Ckl07sHpQDc88la/nw
	 TBixeQDjXJMffQ6kRcK+Y6VipBOD3glmHa+dLjlQTjTq8mW6DRRk7QtDAKMjPYgk8fnNC
	 ISJ1qoxouhHvfdqEd0pYZKPkN+zN7IRxn9RozqetsgclhN1OtiXQ3z6YW08Qjn9ZS5Jnj
	 1hDIobOLaf4ZuMLcPDla0SHzElhr9y1sYXIPCzKyy1yxcqmrj4EKvC8AQIZ/9XSZS+/XH
	 zMjXyMK7mIq5ktRZtpFJf9JvbxUKb9t63IhMiWSXipvjsCWmAYhzuaYIY1FfzVJNSxA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798464256;
	bh=P+kSuZoUqNex1+o0qe1EBT5ko3MEgcipAGRkDX4BHw8=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=MVMTuwciw9ewWwiKKlCjQHwhifJCtKHTP28kc3jGro9qF9ZeQtH5ipPTWpe/EjNSz
	 2myb0f32inzfCCcOpRGsIDg8DuYwd5I/lMo3w+aqnfEAse6DJZpczDf0zt3QN4MoWC
	 M+TPpnGy8fa8PvxNReXcoBBdXW7YadSrEM8DIqgnXcLSyXt9biljrjmbL0TBBDnAtD
	 P0YjaZhQKsND4g5MKHL4zObZ2B3YRd3Tngse2e2eKQxaKTkbj+ymYPZcoDu95mnrR7
	 pH+yyyrCxglMC+2AvOYjUEyj7rgcgNBW4sZysgCypiFiJyZ8tOQzK28nf0L3ffds2n
	 Mtab3EFzZMP0Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 96A5A4052F;
	Mon, 28 Dec 2026 13:24:16 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5D40B2A8
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 13:24:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4F687400A9
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 13:24:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ex7owsqtTf2I for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 13:24:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org C0B5240081
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C0B5240081
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 13:24:12 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 26E2EC12D64
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 13:24:09 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 4F70660776;
 Mon, 28 Dec 2026 13:24:10 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id F154F11550051; Mon, 28 Dec 2026 14:24:06 +0100 (CET)
Date: Mon, 28 Dec 2026 14:24:05 +0100
To: Bastien Curutchet <bastien.curutchet@bootlin.com>
Cc: buildroot@buildroot.org, Eric Le Bihan <eric.le.bihan.dev@free.fr>, 
 Fiona Klute <fiona.klute@gmx.de>,
 Thomas Bonnefille <thomas.bonnefille@bootlin.com>
Message-ID: <azJizHI9FdhV2GoI@windsurf>
References: <20261214-rasdaemon-bump-v3-1-6b80688fbaf1@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261214-rasdaemon-bump-v3-1-6b80688fbaf1@bootlin.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v3] package/rasdaemon: bump version to 1.0.1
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

On Mon, Dec 14, 2026 at 09:51:11AM +0100, Bastien Curutchet via buildroot wrote:
> A new release is available.
> 
> Bump the package version:
> - replace autotools with meson
> - update the start script to check that tracefs is mounted instead of
>   debugfs.
> - remove the SQLite fix patch.
> - add a patch to fix uClibc build failures
> - add a tweak in the .mk to fix the uClibc's static_assert issue
> 
> Signed-off-by: Bastien Curutchet <bastien.curutchet@bootlin.com>

I've taken the $(TARGET_NLS_LIBS) fixup outside of this patch, as it
is needed to fix a build issue that occurs with the current version of
rasdaemon. I've reapplied/adjusted your patch on top of this, and
merged into master. Thanks!

Thomas Petazzoni
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
