Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D147606A31F
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 22:55:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fl7kUUga
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 28B1280898;
	Sun, 27 Dec 2026 22:55:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id krnCp-JLLfGN; Sun, 27 Dec 2026 22:55:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 68B028084F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798412154;
	b=aR9r554Zou2Cxw2md+C0iKiUoNtJy6WfwD/MiVsw8V1Suan2crkWZfwrR9PlE28PxazS
	 OhixmIG1/XR2VKQ95W+NrGtQGpHOsm5M/3EXSXNX7+QMF31EtLOjE+KwqVbEPgFfBHa2o
	 uh6LxJrPbLG1Ol/Y27B+zLRuzeIJScpZMOqo1q5E1vbK0WFR0UDClbZ4jkEDGrxmqBYEU
	 lfjPycYQpkuxfPsiBgmuIaBQgNoF2jOn+zCXzN55YPYQTfN2ba4zXRmJ+q7C2/7PqceQa
	 wey3pt0fqLoCNoiYQWliF9SFfYGbMRVohQ8Z5OJxoieOT5y8zQNTSMB3ecwUlE9JvoQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798412154;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=i/gvRveFnK230/scirKC7ciwwUyQIew3CFuFyBwPOGw=;
	b=ssU3DH22jT1obnpnok/PM0YomXf7KqePE5Sb/3ethfI5Z6pH4g2PK3G2gsskFZoYnELP
	 xwouijawBPukkPB/2Oc0Lp5eNjay15wQ3kDXZCGX2O0PqDkr28lNIYdYU+2wm48uokZPv
	 aLmSu8BVE4G/wfA4fj6PdkbabCLmikkhNvmnyw5RhV7lTZhJ4mIWd/ffQCEJB827MUxTp
	 JjD0F5rIilcH7wFBPWL2p1Z0KczPGjIrIeczkgRYBilFuwZRDdXLH6NXzDEq6znWLUcXK
	 dHF1Wl6S18TL2f96nAL8YO39H1XhRuww//sUVca7YsVFD6UWlpYWmpgBZgarp6QbGDA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798412154;
	bh=i/gvRveFnK230/scirKC7ciwwUyQIew3CFuFyBwPOGw=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=fl7kUUgaK4MC2lPoZD4IgoogeA8dTuBU5EFkJB9RxbTqNsnwUbtf3dOg4Decr6NlI
	 sEGVMRpR2yeTlwdySUVeQMg6mNkA3hF9OJyB505Jmzd3XRnyJr20mdXlvX+WQfm9Qq
	 fIq07MWgyGtCkL3ZJOFn5LNaZu7OK13qFtuOMp5exgdqrG8UmE4MAudmvlPI/I0T/6
	 CKgGuQ2fIVuiDpqKgQ0ZTe5uxNL5NzboZLAAf7Vc1o/NECyANdn68wf2O43LIO5Aq9
	 O3kNWbQQnEw/eLxHPobXMJoEXbiQGZGIoxmIKrUhxbzXbzTs5NTNbQNt8Hbmxs3BWe
	 oVdiZ6XZskKTw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 68B028084F;
	Sun, 27 Dec 2026 22:55:54 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 97EFB2A8
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 22:55:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 899B18084F
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 22:55:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lgc_lsdaDHXf for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 22:55:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A51D78082C
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A51D78082C
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 22:55:50 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id ACE234E41AF0;
 Sun, 27 Dec 2026 22:55:48 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 66434604C9;
 Sun, 27 Dec 2026 22:55:48 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 6EE4A11550051; Sun, 27 Dec 2026 23:55:46 +0100 (CET)
Date: Sun, 27 Dec 2026 23:55:46 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, Julien Olivain <ju.o@free.fr>
Message-ID: <azGXYtsuiaQfJhPn@windsurf>
References: <20261227223708.2207390-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261227223708.2207390-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2 1/2] package/openmpi: only enable on
 64-bit architectures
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

On Sun, Dec 27, 2026 at 11:37:07PM +0100, Yegor Yefremov wrote:
> Open MPI 4.1 fails to build on 32-bit targets with GCC >= 14, and its
> ROMIO is broken there anyway, as MPI_Offset and ADIO_Offset have
> different sizes. Upstream no longer supports 32-bit builds, and 5.0
> refuses them, so only enable it on 64-bit architectures, excluding
> MIPS n32.
> 
> Affects all maintenance branches.
> 
> Fixes:
> https://autobuild.buildroot.org/results/7ef87e57a460c1ea2ffb4fde6c142d25b6dce5a9
> https://autobuild.buildroot.org/results/c2683f563e1b85339dfca6338cceb9696d17ae6f
> https://autobuild.buildroot.org/results/69cf754b3e383aae40a38d437db48b32baf726ee
> https://autobuild.buildroot.org/results/2c846c82b7dd6d005bc3985ae318e72fc822bb18
> 
> Fixes: 366e7f1ecb4343ef8b18aef2a11c49055cc89abe ("package/openmpi: bump to version 4.0.0")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

Thanks for the new iteration, both patches applied!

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
