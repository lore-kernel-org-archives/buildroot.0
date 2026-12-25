Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4313606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 14:31:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LhCjyJBo
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B2B2A80E27;
	Fri, 25 Dec 2026 14:31:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CtODtH39BNHo; Fri, 25 Dec 2026 14:31:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C520680CED
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798209110;
	b=rlACUILZJZBGGGFu5F3Qa1FuKJdytXdyptkfr/xODRYPWsWt9wg95X1I0AezAfnsgDqJ
	 IMIwPWavYxDuByPB5G7BcJT9vjSl+rtq5+eKPHQfOfGcab/v4mWN1dVX683/VyDsFv5/7
	 SvaH1OevnFJSKuLL9lrRxhgaev9g+NOWp7xHlTEBu6LAJpYOpadXXgoQp9s/fz4vd4lXq
	 4jsSRKmaaJR7kEo8O0ugOuyzlaTfSsOzDqM3XAuPAv52nqb0q8ct7emWnlzpFPiaZ133+
	 ozEsxWZalYTo1aPED220NwNNKnODNqxJv+QjF9sOsyyqXRaM1/kRZ9uv2SwPEFynvVQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798209110;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=3FLNMsl6XIOvbbNL/8rLxUnPx18/nMWDlKgaGzuTVzM=;
	b=Y/ynxX8XglGwDeGCDkhQ30b3aV2ySh9tLE3KJ8au9JT9UhRoI9ioC4cCGKfMLaMPwx67
	 QRwo294IXXqgDEcUT+yXY4h0m5SYUjg3ar1+/lD4UBXMumwVLk4l6p/lK5RIoPV0l3N7S
	 lrFXdlY7U88/2SeBd1qWU0EkD9JrfKBLbydM1yzTOCW8/PRAjca1tbagxbIixC99bh6hL
	 bg80mE2oRxL4gtNtf1FZhTsxC/RP3QFL+5HtU6gB7TvsZwBL+nij9V9EzPWgC3WHq3swv
	 IdgseiDy3LzIW7gzN7ia/5YdLD0U/FXUUGsWBDJQKd1HbVbhGs0DuOasLtYF+6EU89w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798209110;
	bh=3FLNMsl6XIOvbbNL/8rLxUnPx18/nMWDlKgaGzuTVzM=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=LhCjyJBor8EmyminLX28g8w+ER7+hgCUZ9KDo6/ka2ODs8CtMgKvJk40f3cB5k0hI
	 ycu+r9vKUox2cxwmC5FrjN/AiYWXd4f+QiAvcX8o+WjFmIRZHyfGcE7tzFF9DVJtYm
	 YSCEHXTK+N6VaO0QWWJ8447q+fkP1MlkaaImL52M0wUQIjfHx6sU4P9IC0Wy3X2hbY
	 097Wu6UFCKu0rhGk7IJuh3rk2n1B+VhNetYGTPvFSAjsTCRfo84X4++j9lMAWuxWq1
	 SZpo5e7/TNJUOxdr7uOxpeJfhlFqLK/3QnfyNqk746SnJRhPwwqPDfnMbMFevn5vOA
	 BjFF/bmuwbSxg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C520680CED;
	Fri, 25 Dec 2026 14:31:50 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id BA531266
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:31:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A09E7606C8
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:31:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZVswfq95RnUG for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 14:31:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C3B3F606C0
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C3B3F606C0
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:31:48 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id E01EA1A1C08
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:31:46 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id B3F69602EC;
 Fri, 25 Dec 2026 14:31:46 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 1A01211550051; Fri, 25 Dec 2026 15:31:45 +0100 (CET)
Date: Fri, 25 Dec 2026 15:31:45 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Message-ID: <ay5-Tue_IZOw9eAc@windsurf>
References: <20261221170621.2174930-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261221170621.2174930-1-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/rtl8723bu: bump to 2026-12-21
 version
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

On Mon, Dec 21, 2026 at 06:06:21PM +0100, Giulio Benetti wrote:
> This commit fixes the build with Linux 6.6.157+ and 6.1.188+, where
> the removal of drvwrap from struct usb_driver has been backported.
> 
> Fixes:
> https://autobuild.buildroot.org/results/b45a02312444b9f140950047c09ac83d2c35ed6b
> 
> Assisted-by: Claude Fable 5.2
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
