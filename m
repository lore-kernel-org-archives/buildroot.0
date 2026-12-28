Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE099606A682
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 08:48:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=G8tGhXoN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A63C2405E8;
	Mon, 28 Dec 2026 08:48:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tKYk6ulGx5eH; Mon, 28 Dec 2026 08:48:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org C4E484046D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798447710;
	b=Y76t6rbHjycYKu/stTUBX8aoQFvCK5hd6MCauHCB+xN9DDHoap+6eOB4hMPy9XXMVLJY
	 4pDTDGnepp3nSPFkPu7BYVEAAhkW5jryWw0Qp9bgFSgLxE+v5MPMuC1UvzL5XW7mAktMC
	 9pxNVL6XCu7qWxFz6vFKkwPM3+jArnaxmBVn2OUsEOp79GDRnRSscKopqQo24vpIJDMjk
	 NPVk25A7+yCpDzso+wlrh3SkKQPpoHMlnmkL44lqlaauL17oj9PCE3cBfyOQtoMIh1l70
	 VsP9LmCv5WBjPFvEgzDhpitCmep7uJQ4YQdcfzya1QIPCh7z87su3fcNcyomqk+DWAA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798447710;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=ZtER8Mxickcg2FMdCvCJCYQ+2azVJ6qVmjQtJ5rxtHs=;
	b=k5QMcrRfdYyHK3SC6EVa3LI1BsGOmjMtJSlDy68imRt5SplOlGJO9QUTiq8MHItU2XVC
	 Ez/4FG6KQa+KamAuDyoi2eoauKxovkfEu9Zrjjhzq6tQMlIqvK/QWDwdGgIgwbr3U+P+J
	 091B499OpxmoqFPHqhrQKeHCsEbMUUcgDrG5kPnBptJB69VnbCgyYr4k+nR/zUSRxyuYJ
	 IYngyPqfukPRryKO2ob10qMQcHnuEtJFqC+Q2t+ML+8poaOqwwkY423uDwcMjzGRqyog+
	 oJog70VHZE1Wud9W94FaCnlvHIiwWNEXeQHoCdYd/RC5NBicBisnmk4uXLBMj8RhVoA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798447710;
	bh=ZtER8Mxickcg2FMdCvCJCYQ+2azVJ6qVmjQtJ5rxtHs=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=G8tGhXoNEleV+fp30tB0PVIOY/0GvR66luO7gt2cTWh0U/wbfUJo5SRT/+JFB3oqZ
	 Kw2PtEvQOElwSCFg1LbLIAtTfPB7aNAISD29lUMlb2jl5kgPnQvwKeqSIK56x+nOrF
	 1/7Kr51TpuSfB9Axhpb+P3WJnUCMfZ/8v6pMN+O0K5esdoIJ/O22iOoyzQbsvE7g6+
	 6iReXv1IW8PsN/1Zxg1Be/PeiC1N0FFTGO1tNrlJjqEuW47DelX9pMmeFm5zWdjuRg
	 TFW1jk5kpDjkqcJZUevCxgVC8Fc6vTa7fmkWs1lpH0Olcyid4U8CK8olO/rzs7k0Cr
	 d0ESQAhZucYrQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C4E484046D;
	Mon, 28 Dec 2026 08:48:30 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0CA1E2FE
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 08:48:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E6B768081B
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 08:48:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TrXvzYaZhrk1 for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 08:48:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 16EB68079E
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 16EB68079E
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 08:48:27 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 0DB41C12D55
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 08:48:25 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 35FFD60776;
 Mon, 28 Dec 2026 08:48:26 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 2128C11550051; Mon, 28 Dec 2026 09:48:24 +0100 (CET)
Date: Mon, 28 Dec 2026 09:48:24 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, James Hilliard <james.hilliard1@gmail.com>
Message-ID: <azIiT3uMNvSI5tHL@windsurf>
References: <20261228000941.2726506-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261228000941.2726506-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2 1/2] package/fwupd: fix the modem-manager
 plugin condition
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

On Mon, Dec 28, 2026 at 01:09:40AM +0100, Yegor Yefremov wrote:
> The condition compares three options to "yyyy", so the plugin was never
> enabled. Fix it, and backport the upstream fix for the plugin build
> failure that this uncovers.
> 
> Affects 2024.08 and later, including all maintenance branches.
> 
> Fixes: 3ec6223b14f70beca551c5551d22f118db54c2aa ("package/fwupd: new package")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

Both patches applied, thanks!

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
