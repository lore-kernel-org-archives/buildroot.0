Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7E83606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 15:49:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=iMRjJ6l0
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C589940520;
	Mon, 28 Dec 2026 15:49:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4-sngYdPHl3a; Mon, 28 Dec 2026 15:49:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org DEAF7404C8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798472951;
	b=aeQH7r2Gp7dyTObYUR/VhBIHdhO35oUA64YI+oqAp9Ul9z/0qneei4698yBMPg2YrCQT
	 JowiA/Aoxn8awntVd3K+e3yhCOtH7MfVXlrscUQQrPFcxaY2XgPX8BIYgRzNkkiNiqSJF
	 5493CaWcc9QvFUw6+ZkzlnQztxhu2tZUdN9V+lgz5332AfHrGEliAJe2Elt9Fm+Lk8Cvr
	 nhfs+SGvo4DvURfxay4oPLDp7F/1j+6hgEo/s7TUjdQaOUmv/J42by04sln5O+LNfzHqo
	 MeaZRUHnpqTOa6HZxSPdMTmhXhia42V/tczrPlFH0uiapU1O6ABlgSB4ZfRSLDPifYw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798472951;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=1qgbvo3a7KQTQJmyloZv0rMbhwY1iuVUE+J0o2lLPQ8=;
	b=n7eZboCZpe+GVJSjV57W7uPctSZerzHCorVFp/d8eBilCoqUaUYa10wrBaRXaZHoWKRZ
	 Lkp5EPHKRfZsuYuv8MBOP3lcMBzpa3pvccvicTXBw/VhCbED7fxoy57IKmobN7ivZnSqn
	 otafByRWj9Mny+u9mT1nq4PHVHTylh5g4p+zhRP3Nc2CJSDnXQyzGzhGNL41GB7ok2dSa
	 S3Q84f3Hr4XsRzThmkJazCGTElRJwLJbXj3CPl6kvXs9mQyH25V/SGcnk/uw2OA5J8TEq
	 ezIfSdJOvN/vCtZ4DFpVIgr+i+85txLlakLIe1h86uMUUUSS1ZVN7GjNUotrscjbdIw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798472950;
	bh=1qgbvo3a7KQTQJmyloZv0rMbhwY1iuVUE+J0o2lLPQ8=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=iMRjJ6l0jFkbQR8xbNGeyJd3nFUdC3G+l3kijS5GBulS5Hq1Cn+CRoaCvHcgr8s2X
	 xmwTUI37C69bg0lb0158kyQXRI35WdR2PDpvCW04UGdUxGjBfBw/NnTYvDvQROQ9Rh
	 FHJomNoFwfF+cZHzpPLUqmIlNFn5N4PAs0lqVFwaP6hacwPMLBDsi/02gIugiiW74x
	 uHwx/jq8nyFbKIQUbwntaRWWoWNCO0A/B1IqA5fqmArDbHTamOq2CCe+O9qKkOvBPM
	 h7IVDIT2JvqG/7ijl7dltX1/UL8DIH/INYnsUm5m0QC8XnGd3duE89bmg5HuLss1G2
	 HYLRA60893aZQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DEAF7404C8;
	Mon, 28 Dec 2026 15:49:10 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A082FA0F
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 15:49:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 85EB240142
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 15:49:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Zg9x4jknp41R for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 15:49:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org ABFF140135
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp2.osuosl.org (Postfix) with ESMTPS id ABFF140135
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 15:49:08 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 1448C4E41B04;
 Mon, 28 Dec 2026 15:49:07 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id DD13460776;
 Mon, 28 Dec 2026 15:49:06 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 79E7C11550051; Mon, 28 Dec 2026 16:49:05 +0100 (CET)
Date: Mon, 28 Dec 2026 16:49:04 +0100
To: Fengwei Tan <tfx2001@outlook.com>
Cc: buildroot@buildroot.org, Chris Packham <judge.packham@gmail.com>, 
 Eric Le Bihan <eric.le.bihan.dev@free.fr>
Message-ID: <azKE5QYoqPD4xwrf@windsurf>
References: <SY8P300MB00412A5E8436454063E3AB8DB522A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <SY8P300MB00412A5E8436454063E3AB8DB522A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2 1/3] package/gstreamer1/gst1-shark:
 switch to meson-package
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

On Mon, Dec 28, 2026 at 08:45:51PM +0800, Fengwei Tan wrote:
> Switch to meson-package to match the other GStreamer packages.
> 
> Add a patch to drop unnecessary dependency on libxml2 in Meson build.
> 
> Signed-off-by: Fengwei Tan <tfx2001@outlook.com>

Series applied to master, thanks!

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
