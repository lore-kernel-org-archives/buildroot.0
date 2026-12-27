Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA554606A31F
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 20:57:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=T7GqgTxk
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 893E9605D4;
	Sun, 27 Dec 2026 20:57:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GKd9TvQMWjP6; Sun, 27 Dec 2026 20:57:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org AF69E605F4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798405076;
	b=sFr6OtR7gEWsR4gg0Idv4aP2KQMJYRJgiTAARd09F7Mske6r4qNwyE5jZyHU5Y5jiblq
	 MuNWR4H1EEtlgaD+61czuA79GVBsyG4+hFMYBz/jm1q3NbfE9iqfpgczBMc31mFXLy5pb
	 ypaFeqOe6+QoMDav1aya02GeNsWh0vmjBQzq28gS1EGKeDVtbEdXY2ffAjL2Qhn945EOc
	 04rLrOuyf5iZ2o2g8evCUOLHteeN6qPeWm7VYgSWpcMnM/UNjnHFoEmRxj8FtlLj5j7LN
	 GKZMInL90ayt18HfIANFnuvs1cLwYySBXWyHc8dNVewZbGNnm3LOqNZ01LAX4hoX53w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798405076;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=mDyfbIAjyRfOQ1b38BUbPRypZ4Nx3BHnZ/uaKrgUYiQ=;
	b=YSPsX7IHvFRkdmpY3xtPha6EOuRXmkcEj6dhgexdqd/TKAr/AF9zUDPy1fS+PyDixE2X
	 JX8lilISiajo1kat9tzRBryyqX0XipfV9VSgzdtx3njuKYKeLzHY72iPoPyig/S0cHIDd
	 MXbZbigRA6AGTShMHWcNp1hSc2hX3NFddsvlfyLz73MaDGB8sGx+LROKmhUjVJm5zX5lW
	 Oh/PFGanZ/gcQpIuQisCnCivgNsX8H7ZDw+K64PKfbMqE2peIgfq+6nMhGHGEd3cJuJ7H
	 hjCDdxVLPuzW5Ngr0ZmR4FJ3eHR7qerWaVpoU3931QZDml2M8CSQIr9C9xEAz1GNRXQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798405076;
	bh=mDyfbIAjyRfOQ1b38BUbPRypZ4Nx3BHnZ/uaKrgUYiQ=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=T7GqgTxkrWL0CA5YRumihHoFBXAIKG7RARIL9JNk3EhOChDNj+Zl3TRJ3WMzXlzmV
	 fH/Bxes5XSDSeLqZ/UrW6eQT6FT8PMYLwpa/TXegLei6QA4NxB9PSBk0BIikxPYh7i
	 3x50RuhmhSOzJ0q9nKGCt5Oxx/85u5jx3IVAohX50ueehNaLKhM8VKEfyXESAkV+vx
	 E+cjA7vK3kQIHBytMifH7UlE8oncmM5NRqObxEcmmVyMz7yZVyyMNWw8JJKR07Cmjg
	 59HvGdDeKxP9rMNOsk44a3S3TnAPWQ5DhmH4WNL2ggR+i6/dGpcQv6Am/k+EiOZuc6
	 SpmAQ1oTsPhYA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AF69E605F4;
	Sun, 27 Dec 2026 20:57:56 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0A063D3
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 20:57:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E53F9605D4
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 20:57:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AnozR2rYW_q6 for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 20:57:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 0199F6060B
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0199F6060B
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 20:57:53 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id CCCC54E41AEA;
 Sun, 27 Dec 2026 20:57:51 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 99966604C9;
 Sun, 27 Dec 2026 20:57:51 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id B223E11550051; Sun, 27 Dec 2026 21:57:50 +0100 (CET)
Date: Sun, 27 Dec 2026 21:57:50 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org
Message-ID: <azF7yqn3ib7iJXOr@windsurf>
References: <20261227191542.1479533-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261227191542.1479533-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/ndisc6: download from the archive
 directory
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

On Sun, Dec 27, 2026 at 08:15:42PM +0100, Yegor Yefremov via buildroot wrote:
> remlab.net removes older releases from the top-level directory, which
> breaks the download after each new upstream release, but archive/ has
> all releases, including the current one, so use it.
> 
> Suggested-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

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
