Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06737606A682
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 11:30:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=QqbE8O74
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D310F80C04;
	Mon, 28 Dec 2026 11:30:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vUN5kUYrtxft; Mon, 28 Dec 2026 11:30:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 8FBC280BB0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798457442;
	b=gfGMLiMrL28vPg7PzcEp1C459d1zv8LrglF0RbKkNx0a4jLxXnFu/dXermLUj+Iry8vU
	 hhQDZqAWwFIPTaTJQCTqteE7ahXStoW9FJFRZQeT8d9VPW9Zp/GisctAVN83znC7okp+i
	 kQFWcv3dwkiMxGXTelNxSTFx8vIlxs/v03GmXtG5AgKEA7l3nUz5DicFYNM1W3KaX7BrW
	 FS/A6dKeQ5ehVkafETcxx3i2DwK7OhB7XmNKzZ1R/4igu9NGTscx80Zjt0csrz3MWyuL0
	 h7fe+9dtC7JO2g4rZXBc1TsyzuibgAC9uzx5fmgQidPPITQXbrP99ftoO8HAqVp9x7A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798457442;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=8ghuEwY4Oph6gBsBEPDkD+H9Nj6AKX+EDwHL493nM7Y=;
	b=ryKuxstkRh4apPGy3irD39K95LrACXdzy5LNiuiiDP7VBRD7O8jr/lVCkhxflw0MReUf
	 8oKUIlaasXcIBZbwm9TqeuBk3YJDg74lldTaVkIK6gAzvIrc1oVxEDtlhMWAMfHS2WnEL
	 dSiWGozDAaAVQTkHL1dgV+xuxNFo5yz6RAvVqAZOAcuHSglNcxWxY9rpohmdiYrXKF55C
	 P6m3E5SXGDc27kwIbu8KM5iY8DQZcEwFMOxNNrRsctINoNzBaZvASjaq6PGIbPsyFe11d
	 srRIf8fsDDm1uWxi16lMco58xzdK1KtD1pq0exb+Cbeyt0FVFIGc53QPTD8A2zOeEig==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798457442;
	bh=8ghuEwY4Oph6gBsBEPDkD+H9Nj6AKX+EDwHL493nM7Y=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=QqbE8O74y7pPXSq92R2g4DkEtM2TUVYaLTgjgVD910DzGSOQCGdQ0cRW1Y5RwapYV
	 /Ctv2rTTLTPwtr8/62fF/b2ia1coSliuMBFLIEsq2mr9MJ969iDnS+Psp+B3jDJFQb
	 eFDq/f3egdtzcnWtdGRYgBkvLu8ae+ZsKcgI5IHhXoHoot+yalKE9FVWTcsH4Osbfe
	 PIAS3XVUQv08RqaiCN2N5FwrZpNjxFPLDIlbnZnkLUbpzUpVQ6vt2neFSiCvWUIoT3
	 ZHM9xpoqVRuHOrwZj4vAxOc2uWMs0Ly9Xe6fQMQZGkdTq/bq9IprxBscwlPJsYmG0K
	 9L4I3QnfDSkXw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8FBC280BB0;
	Mon, 28 Dec 2026 11:30:42 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 96C9996F
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 11:30:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7AE47605E8
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 11:30:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FeUroMfaQlLU for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 11:30:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 5EF05605E6
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5EF05605E6
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 11:30:37 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 6E06BC12D5B;
 Mon, 28 Dec 2026 11:30:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 8427F60776;
 Mon, 28 Dec 2026 11:30:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id BB4A111550051; Mon, 28 Dec 2026 12:30:32 +0100 (CET)
Date: Mon, 28 Dec 2026 12:30:31 +0100
To: Fengwei Tan <tfx2001@outlook.com>
Cc: buildroot@buildroot.org, Chris Packham <judge.packham@gmail.com>, 
 Eric Le Bihan <eric.le.bihan.dev@free.fr>
Message-ID: <azJIPvTMnpqlFA8k@windsurf>
References: <SY8P300MB00412DD422D8BD36E975CD4BB522A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
 <azIv0C0VfGgFf3pm@windsurf>
 <SY8P300MB004176200A1DDB5CA0A31FAEB522A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <SY8P300MB004176200A1DDB5CA0A31FAEB522A@SY8P300MB0041.AUSP300.PROD.OUTLOOK.COM>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/2] package/gstreamer1/gst1-shark: switch
 to meson-package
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
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 06:19:42PM +0800, Fengwei Tan wrote:

> Yes, though it can only be split into 2 patches because switching to
> meson introduces the libxml2 dependency, which is marked as required in
> meson.build [1]. So we have to keep them in the same patch to avoid
> breaking the build. It would look like this:
> 
> 1. Switch to meson and drop libxml2 dependency
> 2. Switch to GitHub download

ACK, sounds good! Wasn't clear to me that the libxml2 dependency was
brought by the meson migration.

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
