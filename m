Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 622D3606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 22:51:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=i6Ptq7ua
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3D12B605F7;
	Sat, 26 Dec 2026 22:51:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BhtdnHqS7JFV; Sat, 26 Dec 2026 22:51:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 6B88E605FF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798325498;
	b=JYIEMmMbNcbv/60w+9LQ3d162EKn1DaatsmKGZ3n6DCvei3mc9V5RU3lUy5uYHjOgaVs
	 fVpj2p0LAps25nxjiM5t3n89gLCkAcfYGyn9RKc5BpkAi2iiVudvbWQoX2x1YIvdnczwh
	 e4LQgmuLp9a/ky0sEfWFaX3Ihy3yJT/I9zsmYPjOXq5g8veQ2aw3di6B+T8W1m67GlIND
	 OgWOYXQaFL9vl9GbffiICxdV5NOFn2pJEdi8L/LbQZTl4kI4KDIe90N2VCxVvj7ayEFHk
	 mAVgvNvGJ61k1dcllA4+Itwj+3opxRLWENXcDWeewFsibJz5oyKDKKkjmf9v2BhFYZQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798325498;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=VPBmfz54JrQic0kMDVslsDyQn/IrGTw7OBDQkq/ZRY4=;
	b=iRpJOETig398wC0zIHje3LIVYVUvnGWZSargga/dJ3f1QfoCir5MK+gYHLe78PmMS+l3
	 wCbXuQZB5ivwMgS4JlGe5m/Cn/tfxneqo4jM1RLsuIgyV8YO93eWPP/9wVSuzngO2P2OI
	 mT88/kjj/Z2yUZ149x/VaF1kBoHQGplB799Ga1g9xBjKqKa0NQs82TQnvjWJqPjYH+n8D
	 94Ut2db4V2db2hXtdfaG2umino68Oxh49l51wN8ihQFbhBQYQ1czjU4eYhH6HCNVa2LfE
	 iN/iZaMiFTwv34Tp733OGijryahM2cDUk0/Zt4M8u4N5gmIHi4V9gjpIHMHlXune8vA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798325498;
	bh=VPBmfz54JrQic0kMDVslsDyQn/IrGTw7OBDQkq/ZRY4=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=i6Ptq7uaN5ASQ3DazxD/E+5tvrtCNExSJ1XazwzjujfKRMF1UlI+WENyR2bbPYQS0
	 LJhGS4P+sQgVLlUwZp+LNCFVUU3Gw9kX0CrdxMB9G/gHYgKpLEfAiKYz15kMAvHkuy
	 YUas/SuOGyecj0q8xX7HTXdSE8wv3sadPXl3jQ+YEF14+YTICZirQ3IgOR7NcvSnHs
	 6mTlRY0+3ViZl9cRDoRqpHLGwUxGbcGmlRfyT3/GsBC4h/zwbxZb2eozfSquX7lUDw
	 n57euypvhuO69+VNVTUMhnqP4pkRlOSAQK8mZJqeLcO4VJq99ZblAdTcXaP0SGx09L
	 f2LXlMTkjNKhw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6B88E605FF;
	Sat, 26 Dec 2026 22:51:38 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id EBB602A8
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:51:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id DD55B805EC
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:51:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JmZleUP9D0OO for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 22:51:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 00250805B2
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 00250805B2
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:51:36 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id B22C24E41AD7;
 Sat, 26 Dec 2026 22:51:34 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 7F34B608A6;
 Sat, 26 Dec 2026 22:51:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 728B011550051; Sat, 26 Dec 2026 23:51:33 +0100 (CET)
Date: Sat, 26 Dec 2026 23:51:33 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, 
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Message-ID: <azBE7uxV0SPqgsYN@windsurf>
References: <20261226221621.3957861-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261226221621.3957861-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2 1/2] package/openntpd: fix static build
 with GCC >= 14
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

On Sat, Dec 26, 2026 at 11:16:20PM +0100, Yegor Yefremov wrote:
> Backport the upstream fix for the __progname configure check, which
> always failed with GCC >= 14 due to a missing include, so libcompat
> defined its own __progname, clashing with the one from the static C
> library.
> 
> Affects 2024.05 and later, including all maintenance branches.
> 
> Fixes:
> https://autobuild.buildroot.org/results/bfcd46dc8d0b6799c7408845ba05737f039cddc0
> 
> Fixes: 5eb0203cb05c0a65bdb7f89a2644eef7cff2dd27 ("package/gcc: add version 14.x")
> Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

Both applied to master, thanks!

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
