Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A07EA606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 13:17:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=pVfOgcB6
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 689D960AF9;
	Wed, 23 Dec 2026 13:17:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bBIJTVi9Loyb; Wed, 23 Dec 2026 13:17:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 845EB60ABC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798031858;
	b=k1kgi/ysApPbaxBZPP3nFHSC2b8XzAKURV5zqxkfXH5sPYwrL95Do799qA8Mv0BjoPWG
	 p+Jz0L5mLDe+pyB1wYaaHSpihsTDSG54pT4wgcDyFA7CMmv4mStVGgmFmHpuaDxbCcDhe
	 92o2GbgmAWLHSvMSG2YmqD1WdPPPNGKpb06EbXp8HLXhppV6U53+ACfa2GzegNzWeWxr/
	 OgaUQBTOnRB65j/ycFdE5/gC5y3gHNzZhHhN/WGyiZqZQRtupUqNkd9rr6Vg4611RiiD7
	 cxekzITtEKKz71LxU6KW0TH/TECLu4Wty+VMbBaOY5CKg3m3tgZo5KUpQLaMGc+48fw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798031858;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=pLDs8hNkd4Qg37/Hv6N7kOU+Agxj4ByxfLW398lR53E=;
	b=jzDJEp8BvG7igYldkbgXofpF4wDJYX/hypdMq3GUtSaO6J1N1RI8ae1FaNsvlIpQio/W
	 jpiDj8IJXxE9/1okgdWqNlcO80uoxrIQ1Rk3mrkOh+QhUs0xw3qm87ED1qp88XXeKS+bo
	 jn6+SrSoIiMJTQ2zY6+RIGMpK7Vwqg7BdOY6R3tooNvFuOpGxV2huceW93LqVS3cRoz0V
	 vf2geuVFll9j7b3L/Z97Dgip/ySTmDgQ+38+ntRPOV6A5f1nR7q7lOzVtjDmq8tjVyUmY
	 2LP2gyRmIVT1ZNSvCQNdR3+zUGwJfpDt3xPQHS5+3RwQgAihZsX1B8EPqV0Jk8aNr+w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798031858;
	bh=pLDs8hNkd4Qg37/Hv6N7kOU+Agxj4ByxfLW398lR53E=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=pVfOgcB6RKfbmHPZBfXh0kqdxglrzRDarvZpsdeFXjgBetOYpDWpsxHk9ZOwvhBDJ
	 alaCjFpzS14WtIcboO8VcSLSqBOgtbyOGckQ90NmhOPu40KAj5kVWVGVUGTCFI8suB
	 k7j8n+0JcO2UGA9zIAc74aradj54UzW3oJOM/gQftO4Qt/Fh4xlcIb57Bm0mRfa7Qh
	 Ycx+IL+nXz0eASP47qJqPpaZ0kLJ7vCKArvVwq9mHQ3ZcmMopI7FSi6PbpIWT+sajY
	 toUnrU1nmc32WqIx4XLkBx07oOgHjN5iINZUTQqnm90Y16X7nDu2pwggbrOUZ4BTQA
	 CeekKmTDPMt7Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 845EB60ABC;
	Wed, 23 Dec 2026 13:17:38 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C4681D3
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 13:17:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id AA01E80EC7
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 13:17:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OD-elLih0Ggh for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 13:17:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2846680DB1
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2846680DB1
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 13:17:33 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 224714E41A8C;
 Wed, 23 Dec 2026 13:17:31 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id EA0CB6088F;
 Wed, 23 Dec 2026 13:17:30 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 3E3A4103C14EE; Wed, 23 Dec 2026 14:17:27 +0100 (CET)
Date: Wed, 23 Dec 2026 14:17:26 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: Bram Vlerick <bram.vlerick@openpixelsystems.org>, buildroot@buildroot.org
Message-ID: <ayvJazAtIUhnaw8P@windsurf>
References: <20260616-package-kernel-hardening-checker-v1-1-f12e90749b0f@openpixelsystems.org>
 <20261223110934.1742780-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261223110934.1742780-1-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/kernel-hardening-checker: new
 package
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

On Wed, Dec 23, 2026 at 12:09:34PM +0100, Giulio Benetti wrote:

> > +KERNEL_HARDENING_CHECKER_LICENSE = GPL-3.0
> 
> The upstream pyproject.toml specifies GPL-3.0-only. Please use that SPDX
> identifier here.

Quick note: we don't use SPDX on this specific topic. You won't find
any package in Buildroot that uses GPL-3.0-only in its LICENSE
value. We use GPL-3.0 to indicate GPL-3.0 only and GPL-3.0+ to
indicate GPL-3.0 or later. This is one point where we deviate from
SPDX.

I'm not saying it's great to deviate from SPDX, but:

1. If we change this, we need to change it consistently across all
   packages

2. If we change this, we need to careful consider the fact that we are
   introducing a potentially breaking changes: people who have
   existing script/logic that parse our license information and test
   for GPL-3.0 or GPL-3.0+ (or variations of these) would no longer
   work. THis is the main reason we have not moved to the SPDX
   encoding on this topic.

Best regards,

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
